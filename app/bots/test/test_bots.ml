(** Scaffolding for bot tests. *)

open! Core
open! Async
open Jsip_types
open Jsip_fundamental
open Jsip_bot_runtime
open! Jsip_bots
module Noise_trader = Noise_trader_hansel

let aapl = Symbol.of_string "AAPL"
let alice = Participant.of_string "Alice"

let oracle_config ~initial_price_cents =
  Symbol.Map.of_alist_exn
    [ ( aapl
      , { Fundamental_oracle.Config.initial_price_cents
        ; volatility_cents_per_sec = 0.0
        ; mean_reversion_strength = 0.0
        ; tick_interval = Time_ns.Span.of_sec 1.0
        } )
    ]
;;

(* Build a runtime around a bot module with a mock submit/cancel that records
   what the bot does. *)
let make_recording_bot
  (type cfg)
  (bot_module : (module Bot_runtime.Bot with type Config.t = cfg))
  (config : cfg)
  ?(initial_price_cents = 15000)
  ()
  =
  let submitted = ref [] in
  let cancelled = ref [] in
  let submit request =
    submitted := request :: !submitted;
    return (Ok ())
  in
  let cancel order_id =
    cancelled := order_id :: !cancelled;
    return (Ok ())
  in
  let oracle =
    Fundamental_oracle.create (oracle_config ~initial_price_cents) ~seed:42
  in
  let bot =
    Bot_runtime.create
      bot_module
      config
      ~participant:alice
      ~oracle
      ~rng:(Splittable_random.of_int 7)
      ~submit
      ~cancel
      ~tick_interval:(Time_ns.Span.of_sec 1.0)
  in
  bot, submitted, cancelled
;;

let print_submitted (submitted : Order.Request.t list ref) =
  let recent = List.rev !submitted in
  List.iter recent ~f:(fun req ->
    printf
      !"%{Side} %{Symbol} %d@%{Price#dollar} %{Time_in_force}\n"
      req.side
      req.symbol
      (Size.to_int req.size)
      req.price
      req.time_in_force)
;;

(* Smoke test: drive the do-nothing reference bot through one event so the
   runtest target exercises the helpers above. Replace or extend with
   bot-specific tests as concrete strategies are added to [Jsip_bots]. *)
module Inert_bot = struct
  module Config = struct
    type t = unit
  end

  let name = "inert"
  let on_start () _ctx = return ()
  let on_tick () _ctx = return ()
  let on_event () _ctx _event = return ()
end

let%expect_test "make_recording_bot wires up a runnable bot" =
  let bot, submitted, _cancelled =
    make_recording_bot (module Inert_bot) () ()
  in
  let%bind () =
    Bot_runtime.feed_event
      bot
      (Order_accept
         { order_id = Order_id.For_testing.of_int 1
         ; participant = alice
         ; request =
             { client_order_id = Client_order_id.of_int 1
             ; symbol = aapl
             ; participant = alice
             ; side = Buy
             ; price = Price.of_int_cents 15000
             ; size = Size.of_int 10
             ; time_in_force = Day
             }
         })
  in
  print_submitted submitted;
  [%expect {| |}];
  return ()
;;

(* A fixed two-sided market to prime the noise trader's BBO cache before we
   tick it, so its price choices react to a book rather than only the
   fundamental. *)
let best_bid_cents = 14990
let best_ask_cents = 15010

let feed_fixed_bbo bot =
  Bot_runtime.feed_event
    bot
    (Best_bid_offer_update
       { symbol = aapl
       ; bbo =
           { bid =
               Some
                 { price = Price.of_int_cents best_bid_cents
                 ; size = Size.of_int 100
                 }
           ; ask =
               Some
                 { price = Price.of_int_cents best_ask_cents
                 ; size = Size.of_int 100
                 }
           }
       })
;;

(* Classify a submitted order as marketable against the fixed BBO above. This
   is an independent check on the resulting price -- it does not reimplement
   the strategy's price-picking logic. *)
let is_marketable (req : Order.Request.t) =
  match req.side with
  | Buy -> Price.( >= ) req.price (Price.of_int_cents best_ask_cents)
  | Sell -> Price.( <= ) req.price (Price.of_int_cents best_bid_cents)
;;

let run_ticks (config : Noise_trader.Config.t) ctx ~ticks =
  Deferred.List.iter ~how:`Sequential (List.init ticks ~f:Fn.id) ~f:(fun _ ->
    Noise_trader.on_tick config ctx)
;;

(* [day_pct]% resting [Day] orders, the balance [Ioc]. *)
let day_ioc_mix ~day_pct =
  [ Time_in_force.Day, Percent.of_percentage day_pct
  ; Ioc, Percent.of_percentage (100. -. day_pct)
  ]
;;

let%expect_test "noise trader submits a randomized ladder" =
  let config =
    Noise_trader.Config.create
      ~symbols:[ aapl ]
      ~mean_size:10
      ~tick_chance:(Percent.of_percentage 100.)
      ~aggressiveness:(Percent.of_percentage 50.)
      ~time_in_force_distribution:(day_ioc_mix ~day_pct:50.)
  in
  let bot, submitted, _cancelled =
    make_recording_bot (module Noise_trader) config ()
  in
  let%bind () = feed_fixed_bbo bot in
  let%bind () =
    run_ticks config (Bot_runtime.For_testing.context_of bot) ~ticks:15
  in
  print_submitted submitted;
  [%expect
    {|
    BUY AAPL 7@$150.12 IOC
    SELL AAPL 13@$150.11 IOC
    SELL AAPL 12@$149.87 DAY
    SELL AAPL 9@$150.13 IOC
    SELL AAPL 12@$149.88 IOC
    BUY AAPL 13@$150.13 IOC
    BUY AAPL 12@$149.89 DAY
    SELL AAPL 10@$150.13 DAY
    BUY AAPL 10@$150.11 IOC
    SELL AAPL 7@$150.11 IOC
    BUY AAPL 10@$150.13 DAY
    BUY AAPL 7@$150.11 DAY
    SELL AAPL 9@$149.89 DAY
    BUY AAPL 13@$149.88 IOC
    BUY AAPL 12@$149.88 IOC
    |}];
  return ()
;;

let%expect_test "distributions look right over many ticks" =
  let aggressiveness_pct = 0.7 in
  let ioc_pct = 0.4 in
  let mean_size = 10 in
  let config =
    Noise_trader.Config.create
      ~symbols:[ aapl ]
      ~mean_size
      ~tick_chance:(Percent.of_percentage 100.)
      ~aggressiveness:(Percent.of_percentage (aggressiveness_pct *. 100.))
      ~time_in_force_distribution:
        (day_ioc_mix ~day_pct:((1. -. ioc_pct) *. 100.))
  in
  let bot, submitted, _cancelled =
    make_recording_bot (module Noise_trader) config ()
  in
  let%bind () = feed_fixed_bbo bot in
  let ticks = 400 in
  let%bind () =
    run_ticks config (Bot_runtime.For_testing.context_of bot) ~ticks
  in
  let requests = List.rev !submitted in
  let total = List.length requests in
  let buys = List.count requests ~f:(fun r -> Side.equal r.side Buy) in
  let marketable = List.count requests ~f:is_marketable in
  let ioc =
    List.count requests ~f:(fun r -> Time_in_force.equal r.time_in_force Ioc)
  in
  let mean_of counts = Float.of_int counts /. Float.of_int total in
  let avg_size =
    Float.of_int
      (List.sum (module Int) requests ~f:(fun r -> Size.to_int r.size))
    /. Float.of_int total
  in
  printf "orders: %d\n" total;
  printf "buy fraction: %.2f (target 0.50)\n" (mean_of buys);
  printf "avg size: %.2f (target %d)\n" avg_size mean_size;
  printf
    "marketable fraction: %.2f (target %.2f)\n"
    (mean_of marketable)
    aggressiveness_pct;
  printf "ioc fraction: %.2f (target %.2f)\n" (mean_of ioc) ioc_pct;
  [%expect
    {|
    orders: 400
    buy fraction: 0.47 (target 0.50)
    avg size: 10.04 (target 10)
    marketable fraction: 0.66 (target 0.70)
    ioc fraction: 0.40 (target 0.40)
    |}];
  return ()
;;

let%expect_test "tick_chance gates whether any order is sent" =
  let config =
    Noise_trader.Config.create
      ~symbols:[ aapl ]
      ~mean_size:10
      ~tick_chance:(Percent.of_percentage 0.)
      ~aggressiveness:(Percent.of_percentage 50.)
      ~time_in_force_distribution:(day_ioc_mix ~day_pct:50.)
  in
  let bot, submitted, _cancelled =
    make_recording_bot (module Noise_trader) config ()
  in
  let%bind () = feed_fixed_bbo bot in
  let%bind () =
    run_ticks config (Bot_runtime.For_testing.context_of bot) ~ticks:50
  in
  printf "orders sent with tick_chance 0.0: %d\n" (List.length !submitted);
  [%expect {| orders sent with tick_chance 0.0: 0 |}];
  return ()
;;

let%expect_test "categorically_weighted_exn honors the weights" =
  let rng = Splittable_random.of_int 7 in
  let distribution =
    [ "day", Percent.of_percentage 60.
    ; "ioc", Percent.of_percentage 40.
    ; "never", Percent.of_percentage 0.
    ]
  in
  let counts = String.Table.create () in
  for _ = 1 to 10_000 do
    let drawn = Bot_random.categorically_weighted_exn rng distribution in
    Hashtbl.incr counts drawn
  done;
  List.iter [ "day"; "ioc"; "never" ] ~f:(fun key ->
    let count = Option.value (Hashtbl.find counts key) ~default:0 in
    printf "%s: %.2f\n" key (Float.of_int count /. 10_000.));
  [%expect {|
    day: 0.60
    ioc: 0.40
    never: 0.00
    |}];
  return ()
;;

(* --- Spammer --- *)

(* Build a [Resource_exhaustion] spammer config. The knob percentages are
   passed as plain floats; [price_jitter_cents] is fixed since it spreads
   orders across levels without changing whether they cross. *)
let spammer_config
  ~orders_per_burst
  ~buy_pct
  ~marketable_pct
  ~day_pct
  ~mean_size
  =
  let params : Spammer.Config.resource_exhaustion_params =
    { orders_per_burst
    ; buy_chance = Percent.of_percentage buy_pct
    ; marketable_chance = Percent.of_percentage marketable_pct
    ; time_in_force_distribution = day_ioc_mix ~day_pct
    ; mean_size
    ; price_jitter_cents = 20
    }
  in
  Spammer.Config.create
    ~symbols:[ aapl ]
    ~behavior:(Spammer.Config.Resource_exhaustion params)
;;

let run_spammer_ticks (config : Spammer.Config.t) ctx ~ticks =
  Deferred.List.iter ~how:`Sequential (List.init ticks ~f:Fn.id) ~f:(fun _ ->
    Spammer.on_tick config ctx)
;;

(* The core stress lever: each tick fires exactly [orders_per_burst] orders,
   so the count grows deterministically regardless of the random knobs. *)
let%expect_test "spammer fires a full burst of orders every tick" =
  let orders_per_burst = 25 in
  let config =
    spammer_config
      ~orders_per_burst
      ~buy_pct:50.
      ~marketable_pct:50.
      ~day_pct:50.
      ~mean_size:5
  in
  let bot, submitted, _cancelled =
    make_recording_bot (module Spammer) config ()
  in
  let%bind () = feed_fixed_bbo bot in
  let ticks = 4 in
  let%bind () =
    run_spammer_ticks config (Bot_runtime.For_testing.context_of bot) ~ticks
  in
  printf
    "orders after %d ticks of %d: %d\n"
    ticks
    orders_per_burst
    (List.length !submitted);
  [%expect {| orders after 4 ticks of 25: 100 |}];
  return ()
;;

(* Each knob at 100%/0% should fully determine its dimension of every order:
   side (buy_chance), whether it crosses the primed BBO (marketable_chance),
   and time-in-force (the distribution). This pins each knob to one property
   without reimplementing the price/side/tif picking. *)
let%expect_test "spammer knobs at their extremes fully determine each order" =
  let report label ~buy_pct ~marketable_pct ~day_pct =
    let config =
      spammer_config
        ~orders_per_burst:40
        ~buy_pct
        ~marketable_pct
        ~day_pct
        ~mean_size:6
    in
    let bot, submitted, _cancelled =
      make_recording_bot (module Spammer) config ()
    in
    let%bind () = feed_fixed_bbo bot in
    let%bind () =
      run_spammer_ticks
        config
        (Bot_runtime.For_testing.context_of bot)
        ~ticks:1
    in
    let requests = !submitted in
    let total = List.length requests in
    let buys = List.count requests ~f:(fun r -> Side.equal r.side Buy) in
    let marketable = List.count requests ~f:is_marketable in
    let day =
      List.count requests ~f:(fun r ->
        Time_in_force.equal r.time_in_force Day)
    in
    printf
      "%s: total=%d buys=%d marketable=%d day=%d\n"
      label
      total
      buys
      marketable
      day;
    return ()
  in
  let%bind () =
    report
      "all buy / marketable / day"
      ~buy_pct:100.
      ~marketable_pct:100.
      ~day_pct:100.
  in
  let%bind () =
    report
      "all sell / resting / ioc"
      ~buy_pct:0.
      ~marketable_pct:0.
      ~day_pct:0.
  in
  [%expect
    {|
    all buy / marketable / day: total=40 buys=40 marketable=40 day=40
    all sell / resting / ioc: total=40 buys=0 marketable=0 day=0
    |}];
  return ()
;;

(* At intermediate settings the knobs should hold as frequencies across a
   large sample, and sizes should center on [mean_size]. Same shape as the
   noise-trader distribution test above. *)
let%expect_test "spammer knob distributions match their targets" =
  let buy_pct = 0.5 in
  let marketable_pct = 0.3 in
  let ioc_pct = 0.5 in
  let mean_size = 8 in
  let config =
    spammer_config
      ~orders_per_burst:40
      ~buy_pct:(buy_pct *. 100.)
      ~marketable_pct:(marketable_pct *. 100.)
      ~day_pct:((1. -. ioc_pct) *. 100.)
      ~mean_size
  in
  let bot, submitted, _cancelled =
    make_recording_bot (module Spammer) config ()
  in
  let%bind () = feed_fixed_bbo bot in
  let%bind () =
    run_spammer_ticks
      config
      (Bot_runtime.For_testing.context_of bot)
      ~ticks:25
  in
  let requests = List.rev !submitted in
  let total = List.length requests in
  let buys = List.count requests ~f:(fun r -> Side.equal r.side Buy) in
  let marketable = List.count requests ~f:is_marketable in
  let ioc =
    List.count requests ~f:(fun r -> Time_in_force.equal r.time_in_force Ioc)
  in
  let mean_of counts = Float.of_int counts /. Float.of_int total in
  let avg_size =
    Float.of_int
      (List.sum (module Int) requests ~f:(fun r -> Size.to_int r.size))
    /. Float.of_int total
  in
  printf "orders: %d\n" total;
  printf "buy fraction: %.2f (target %.2f)\n" (mean_of buys) buy_pct;
  printf "avg size: %.2f (target %d)\n" avg_size mean_size;
  printf
    "marketable fraction: %.2f (target %.2f)\n"
    (mean_of marketable)
    marketable_pct;
  printf "ioc fraction: %.2f (target %.2f)\n" (mean_of ioc) ioc_pct;
  [%expect
    {|
    orders: 1000
    buy fraction: 0.49 (target 0.50)
    avg size: 7.94 (target 8)
    marketable fraction: 0.30 (target 0.30)
    ioc fraction: 0.51 (target 0.50)
    |}];
  return ()
;;

(* Momentum trader tests. Each test builds a fresh config (fresh ring and
   position), feeds events via [feed_event], and drives [on_tick] directly --
   [Bot_runtime.start]'s clock loop never returns, so it is unusable here. *)

let bob = Participant.of_string "Bob"
let goog = Symbol.of_string "GOOG"

let momentum_config ?cooldown_ticks ?(max_order_size = 100) ?max_position () =
  Momentum_trader_hansel.Config.create_exn
    ?cooldown_ticks
    ~symbol:aapl
    ~window_capacity:3
    ~threshold_cents:5
    ~max_order_size
    ~max_position:(Option.value max_position ~default:1000)
    ()
;;

let trade ?(symbol = aapl) price_cents =
  Exchange_event.Trade_report
    { symbol; price = Price.of_int_cents price_cents; size = Size.of_int 10 }
;;

let feed_trades bot price_cents_list =
  Deferred.List.iter ~how:`Sequential price_cents_list ~f:(fun p ->
    Bot_runtime.feed_event bot (trade p))
;;

let tick config bot =
  Momentum_trader_hansel.on_tick
    config
    (Bot_runtime.For_testing.context_of bot)
;;

(* A fill between alice (the bot under test) and bob. [alice_is_aggressor]
   picks alice's role; [aggressor_side] is the side the aggressor traded, so
   e.g. alice resting against a [Buy] aggressor means alice sold. *)
let fill_event ~aggressor_side ~alice_is_aggressor ~size =
  let aggressor, resting =
    if alice_is_aggressor then alice, bob else bob, alice
  in
  Exchange_event.Fill
    { fill_id = 1
    ; symbol = aapl
    ; price = Price.of_int_cents 15000
    ; size = Size.of_int size
    ; aggressor_order_id = Order_id.For_testing.of_int 1
    ; aggressor_client_order_id = Client_order_id.of_int 1
    ; aggressor_participant = aggressor
    ; aggressor_side
    ; resting_order_id = Order_id.For_testing.of_int 2
    ; resting_client_order_id = Client_order_id.of_int 2
    ; resting_participant = resting
    }
;;

let%expect_test "momentum: does nothing until the window is full" =
  let config = momentum_config () in
  let bot, submitted, _cancelled =
    make_recording_bot (module Momentum_trader_hansel) config ()
  in
  let%bind () = feed_trades bot [ 15000; 15010 ] in
  let%bind () = tick config bot in
  print_submitted submitted;
  [%expect {| |}];
  return ()
;;

let%expect_test "momentum: rising prices trigger a buy" =
  let config = momentum_config () in
  let bot, submitted, _cancelled =
    make_recording_bot (module Momentum_trader_hansel) config ()
  in
  let%bind () = feed_trades bot [ 15000; 15004; 15010 ] in
  let%bind () = tick config bot in
  print_submitted submitted;
  [%expect {| BUY AAPL 10@$150.11 IOC |}];
  return ()
;;

let%expect_test "momentum: falling prices trigger a sell" =
  let config = momentum_config () in
  let bot, submitted, _cancelled =
    make_recording_bot (module Momentum_trader_hansel) config ()
  in
  let%bind () = feed_trades bot [ 15010; 15004; 15000 ] in
  let%bind () = tick config bot in
  print_submitted submitted;
  [%expect {| SELL AAPL 10@$149.99 IOC |}];
  return ()
;;

let%expect_test "momentum: a signal below the threshold does nothing" =
  let config = momentum_config () in
  let bot, submitted, _cancelled =
    make_recording_bot (module Momentum_trader_hansel) config ()
  in
  let%bind () = feed_trades bot [ 15000; 15001; 15003 ] in
  let%bind () = tick config bot in
  print_submitted submitted;
  [%expect {| |}];
  return ()
;;

let%expect_test "momentum: the signal decays as the ring rolls over" =
  let config = momentum_config () in
  let bot, submitted, _cancelled =
    make_recording_bot (module Momentum_trader_hansel) config ()
  in
  let%bind () = feed_trades bot [ 15000; 15004; 15010 ] in
  let%bind () = tick config bot in
  (* Two flat prints roll the early prices out; the window is now all 15010,
     so the signal is zero and the second tick stays quiet. *)
  let%bind () = feed_trades bot [ 15010; 15010 ] in
  let%bind () = tick config bot in
  print_submitted submitted;
  [%expect {| BUY AAPL 10@$150.11 IOC |}];
  return ()
;;

let%expect_test "momentum: order size is capped by max_order_size" =
  let config = momentum_config ~max_order_size:5 () in
  let bot, submitted, _cancelled =
    make_recording_bot (module Momentum_trader_hansel) config ()
  in
  let%bind () = feed_trades bot [ 15000; 15010; 15050 ] in
  let%bind () = tick config bot in
  print_submitted submitted;
  [%expect {| BUY AAPL 5@$150.51 IOC |}];
  return ()
;;

let%expect_test "momentum: the position limit clamps and then blocks" =
  let config = momentum_config ~max_position:10 () in
  let bot, submitted, _cancelled =
    make_recording_bot (module Momentum_trader_hansel) config ()
  in
  (* Alice takes 8 shares as the aggressor: 2 shares of room left. *)
  let%bind () =
    Bot_runtime.feed_event
      bot
      (fill_event ~aggressor_side:Buy ~alice_is_aggressor:true ~size:8)
  in
  let%bind () = feed_trades bot [ 15000; 15004; 15010 ] in
  let%bind () = tick config bot in
  (* That entry fills too; the limit is now exhausted, so the same strong
     signal submits nothing more. *)
  let%bind () =
    Bot_runtime.feed_event
      bot
      (fill_event ~aggressor_side:Buy ~alice_is_aggressor:true ~size:2)
  in
  let%bind () = tick config bot in
  print_submitted submitted;
  [%expect {| BUY AAPL 2@$150.11 IOC |}];
  return ()
;;

let%expect_test "momentum: a fill where we rested also updates position" =
  let config = momentum_config ~max_position:10 () in
  let bot, submitted, _cancelled =
    make_recording_bot (module Momentum_trader_hansel) config ()
  in
  (* Bob's buy lifts alice's resting offer, so alice sold 8: short 8, with 2
     shares of room left on the sell side. *)
  let%bind () =
    Bot_runtime.feed_event
      bot
      (fill_event ~aggressor_side:Buy ~alice_is_aggressor:false ~size:8)
  in
  let%bind () = feed_trades bot [ 15010; 15004; 15000 ] in
  let%bind () = tick config bot in
  print_submitted submitted;
  [%expect {| SELL AAPL 2@$149.99 IOC |}];
  return ()
;;

let%expect_test "momentum: the cooldown skips ticks after an entry" =
  let config = momentum_config ~cooldown_ticks:2 () in
  let bot, submitted, _cancelled =
    make_recording_bot (module Momentum_trader_hansel) config ()
  in
  (* No further trades arrive, so the window (and signal) stay the same
     across all four ticks: entry, two cooldown skips, entry again. *)
  let%bind () = feed_trades bot [ 15000; 15004; 15010 ] in
  let%bind () = tick config bot in
  let%bind () = tick config bot in
  let%bind () = tick config bot in
  let%bind () = tick config bot in
  print_submitted submitted;
  [%expect {|
    BUY AAPL 10@$150.11 IOC
    BUY AAPL 10@$150.11 IOC
    |}];
  return ()
;;

let%expect_test "momentum: trades in other symbols never enter the window" =
  let config = momentum_config () in
  let bot, submitted, _cancelled =
    make_recording_bot (module Momentum_trader_hansel) config ()
  in
  let%bind () =
    Deferred.List.iter ~how:`Sequential [ 20000; 20010; 20020 ] ~f:(fun p ->
      Bot_runtime.feed_event bot (trade ~symbol:goog p))
  in
  let%bind () = tick config bot in
  let%bind () = feed_trades bot [ 15000; 15004 ] in
  let%bind () = Bot_runtime.feed_event bot (trade ~symbol:goog 20030) in
  let%bind () = tick config bot in
  (* Only now does a third AAPL print complete the window. *)
  let%bind () = feed_trades bot [ 15010 ] in
  let%bind () = tick config bot in
  print_submitted submitted;
  [%expect {| BUY AAPL 10@$150.11 IOC |}];
  return ()
;;
