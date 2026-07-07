(** Exchange server.

    Runs the matching engine and listens for RPC connections from clients..

    Run with: dune exec app/server/bin/main.exe -- -port 12345

    Optionally seed the book with a market maker: dune exec
    app/server/bin/main.exe -- -port 12345 -seed-market-maker *)

open! Core
open! Async
open Jsip_types
open Jsip_gateway
open Jsip_market_maker
module Fundamental_oracle = Jsip_fundamental.Fundamental_oracle
module Bot_runtime = Jsip_bot_runtime.Bot_runtime
module Market_maker_bot = Jsip_bots.Market_maker_bot_hansel

let default_symbols =
  [ Symbol.of_string "AAPL"
  ; Symbol.of_string "TSLA"
  ; Symbol.of_string "GOOG"
  ; Symbol.of_string "MSFT"
  ]
;;

let connect_as ~where_to_connect participant =
  (* TODO: once login_rpc exists (week 2, exercise 1), dispatch it here so
     the server knows which participant this connection belongs to. For now
     we just open the TCP connection. *)
  ignore participant;
  Rpc.Connection.client where_to_connect >>| Result.ok_exn
;;

let seed_market_maker ~where_to_connect =
  let aapl = Symbol.of_string "AAPL" in
  let mm_participant = Participant.of_string "MarketMaker" in
  let config : Market_maker.Config.t =
    { participant = mm_participant
    ; symbol = aapl
    ; fair_value_cents = 15000
    ; half_spread_cents = 10
    ; size_per_level = 100
    ; num_levels = 5
    }
  in
  let%bind conn = connect_as ~where_to_connect mm_participant in
  Market_maker.seed_book config conn
;;

(* Bring up one [Market_maker_bot] end-to-end against [where_to_connect]:
   open a connection, log in as [participant], subscribe to its session feed
   and to market data for [symbols], then run the bot forever. Mirrors
   [Jsip_scenario_runner.Runner.start_bot] — that function isn't exposed
   outside the scenario runner, and it only supports a single shared oracle
   for every bot, which [trade_back_and_forth] below can't use (each of its
   two market makers needs its own, differently-anchored oracle). *)
let start_market_maker_bot
  ~where_to_connect
  ~participant
  ~oracle
  ~rng_seed
  ~config
  ~symbols
  =
  let%bind connection =
    Rpc.Connection.client where_to_connect >>| Result.ok_exn
  in
  let submit request =
    Rpc.Rpc.dispatch_exn Rpc_protocol.submit_order_rpc connection request
  in
  let cancel order_id =
    Rpc.Rpc.dispatch_exn Rpc_protocol.cancel_order_rpc connection order_id
  in
  let bot =
    Bot_runtime.create
      (module Market_maker_bot)
      config
      ~participant
      ~oracle
      ~rng:(Splittable_random.of_int rng_seed)
      ~submit
      ~cancel
      ~tick_interval:(Time_ns.Span.of_sec 1.)
  in
  let%bind login =
    Rpc.Rpc.dispatch_exn
      Rpc_protocol.login_rpc
      connection
      (Participant.to_string participant)
  in
  let%bind () =
    match login with
    | Ok (_ : Participant.t) -> return ()
    | Error error ->
      raise_s
        [%message
          "market maker bot login failed"
            (participant : Participant.t)
            (error : Error.t)]
  in
  let subscribe_and_iter ~feed_name pipe_rpc_result =
    let pipe, metadata =
      match pipe_rpc_result with
      | Ok (Ok (pipe, metadata)) -> pipe, metadata
      | Ok (Error err) | Error err ->
        raise_s [%message "failed to start feed" feed_name (err : Error.t)]
    in
    don't_wait_for
      (let%bind () = Pipe.iter pipe ~f:(Bot_runtime.feed_event bot) in
       match%map Rpc.Pipe_rpc.close_reason metadata with
       | Rpc.Pipe_close_reason.Closed_locally
       | Rpc.Pipe_close_reason.Closed_remotely ->
         ()
       | Rpc.Pipe_close_reason.Error err ->
         [%log.error "feed pipe closed with error" feed_name (err : Error.t)])
  in
  let%bind () =
    let%map pipe_rpc_result =
      Rpc.Pipe_rpc.dispatch Rpc_protocol.session_feed_rpc connection ()
    in
    subscribe_and_iter ~feed_name:"session" pipe_rpc_result
  in
  let%bind () =
    let%map pipe_rpc_result =
      Rpc.Pipe_rpc.dispatch Rpc_protocol.market_data_rpc connection symbols
    in
    subscribe_and_iter ~feed_name:"marketdata" pipe_rpc_result
  in
  don't_wait_for (Bot_runtime.start bot);
  return ()
;;

(* Two dynamic [Market_maker_bot]s per symbol, each tracking its own
   independently-anchored fundamental-price oracle: MM_Low's oracle is
   anchored [low_offset_cents] below the shared anchor, MM_High's
   [high_offset_cents] above. That persistent gap means MM_High's bid
   regularly crosses MM_Low's ask, producing a steady stream of [Fill] /
   [Trade_report] events across multiple symbols for the monitor to render —
   replacing the old pair of one-shot, non-cancelling
   [Market_maker.seed_book] calls (which also reused the same
   [Client_order_id]s on every refresh and got rejected as duplicates after
   the first cycle; see [Matching_engine.try_reserve_client_order_id]).

   Each oracle still mean-reverts toward its own anchor, but the two walk
   independently, so the gap between them isn't fixed the way the old static
   fair values were — it can narrow or (rarely) invert for a while. That's an
   acceptable, more realistic trade-off for a demo; it isn't tuned for
   guaranteed crossing over long runs. *)
let trade_back_and_forth ~where_to_connect =
  let symbol_anchors =
    [ Symbol.of_string "AAPL", 15000
    ; Symbol.of_string "TSLA", 25000
    ; Symbol.of_string "GOOG", 28000
    ]
  in
  let symbols = List.map symbol_anchors ~f:fst in
  let low_offset_cents = -10 in
  let high_offset_cents = 15 in
  let oracle_config_for ~offset_cents : Fundamental_oracle.Config.t =
    List.map symbol_anchors ~f:(fun (symbol, anchor) ->
      ( symbol
      , { Fundamental_oracle.Config.initial_price_cents =
            anchor + offset_cents
        ; volatility_cents_per_sec = 3.0
        ; mean_reversion_strength = 0.05
        ; tick_interval = Time_ns.Span.of_sec 1.0
        } ))
    |> Symbol.Map.of_alist_exn
  in
  let market_maker_config () =
    Market_maker_bot.Config.create
      ~symbols
      ~size_per_level:25
      ~num_levels:3
      ~inventory_skew_cents_per_share:1
      ~half_spread_cents:5
      ~min_half_spread_cents:2
      ~max_spread_cents:300
  in
  let oracle_low =
    Fundamental_oracle.create
      (oracle_config_for ~offset_cents:low_offset_cents)
      ~seed:4242
  in
  let oracle_high =
    Fundamental_oracle.create
      (oracle_config_for ~offset_cents:high_offset_cents)
      ~seed:4343
  in
  don't_wait_for (Fundamental_oracle.start oracle_low);
  don't_wait_for (Fundamental_oracle.start oracle_high);
  Deferred.all_unit
    [ start_market_maker_bot
        ~where_to_connect
        ~participant:(Participant.of_string "MM_Low")
        ~oracle:oracle_low
        ~rng_seed:5252
        ~config:(market_maker_config ())
        ~symbols
    ; start_market_maker_bot
        ~where_to_connect
        ~participant:(Participant.of_string "MM_High")
        ~oracle:oracle_high
        ~rng_seed:5353
        ~config:(market_maker_config ())
        ~symbols
    ]
;;

let start ~port ~market_maker_behavior =
  let%bind server =
    Exchange_server.start ~symbols:default_symbols ~port ()
  in
  let where_to_connect =
    Tcp.Where_to_connect.of_host_and_port { host = "localhost"; port }
  in
  let%bind () =
    match market_maker_behavior with
    | `Trade_back_and_forth ->
      let%map () =
        print_endline
          "=== Starting two market makers trading back-and-forth ===";
        trade_back_and_forth ~where_to_connect
      in
      print_endline ""
    | `Seed_market_maker ->
      let%map () =
        print_endline "=== Seeding book with market maker orders ===";
        seed_market_maker ~where_to_connect
      in
      print_endline ""
    | `Do_nothing -> Deferred.unit
  in
  print_endline
    [%string
      "JSIP Exchange server listening on port %{Exchange_server.port \
       server#Int}"];
  let symbols =
    List.map default_symbols ~f:Symbol.to_string |> String.concat ~sep:", "
  in
  print_endline [%string "Trading: %{symbols}"];
  Exchange_server.close_finished server
;;

let () =
  Command.async
    ~summary:"JSIP Exchange server"
    (let%map_open.Command port =
       flag "-port" (required int) ~doc:"PORT port to listen on"
     and market_maker_behavior =
       choose_one
         ~if_nothing_chosen:(Default_to `Do_nothing)
         [ flag
             "-seed-market-maker"
             (no_arg_some `Seed_market_maker)
             ~doc:
               " pre-seed the book with market maker orders (mutually \
                exclusive with -trade-back-and-forth)"
         ; flag
             "-trade-back-and-forth"
             (no_arg_some `Trade_back_and_forth)
             ~doc:
               " run two market makers in a loop, generating sustained \
                traffic for the monitor (mutually exclusive with \
                -seed-market-maker)"
         ]
     in
     fun () -> start ~port ~market_maker_behavior)
  |> Command_unix.run
;;
