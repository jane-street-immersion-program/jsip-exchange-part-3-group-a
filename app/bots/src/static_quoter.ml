open! Core
open! Async
open Jsip_types
module Bot_runtime = Jsip_bot_runtime.Bot_runtime

module Config = struct
  type t =
    { symbol : Symbol.t
    ; fair_value_cents : int
    ; half_spread_cents : int
    ; size_per_level : Size.t
    ; num_levels : int
    ; next_client_order_id : int ref
    (* A fresh id per order: the matching engine permanently rejects a reused
       [client_order_id]. *)
    }

  let create
    ~symbol
    ~fair_value_cents
    ~half_spread_cents
    ~size_per_level
    ~num_levels
    =
    { symbol
    ; fair_value_cents
    ; half_spread_cents
    ; size_per_level
    ; num_levels
    ; next_client_order_id = ref 0
    }
  ;;
end

let name = "static-quoter"

let submit_one (config : Config.t) ctx ~side ~price_cents =
  let id = !(config.next_client_order_id) in
  Int.incr config.next_client_order_id;
  let request : Order.Request.t =
    { client_order_id = Client_order_id.of_int id
    ; symbol = config.symbol
    ; participant = Bot_runtime.Context.participant ctx
    ; side
    ; price = Price.of_int_cents price_cents
    ; size = config.size_per_level
    ; time_in_force = Day
    }
  in
  match%map Bot_runtime.Context.submit ctx request with
  | Ok () -> ()
  | Error e -> [%log.error "static_quoter: submit failed" (e : Error.t)]
;;

(* Post one fixed [num_levels]-deep ladder straddling [fair_value_cents]: a
   bid and an ask at each level, widening one cent per level out from
   [half_spread_cents]. This runs once and is never cancelled, so it gives
   the quote-stuffer a stable two-sided BBO to peg against. *)
let on_start (config : Config.t) ctx =
  Deferred.List.iter
    ~how:`Sequential
    (List.init config.num_levels ~f:Fn.id)
    ~f:(fun level ->
      let offset = config.half_spread_cents + level in
      let%bind () =
        submit_one
          config
          ctx
          ~side:Buy
          ~price_cents:(config.fair_value_cents - offset)
      in
      submit_one
        config
        ctx
        ~side:Sell
        ~price_cents:(config.fair_value_cents + offset))
;;

(* A static quoter never re-quotes and never reacts to events: its whole job
   is to sit still and provide liquidity. *)
let on_tick (_ : Config.t) (_ : Bot_runtime.Context.t) = return ()

let on_event
  (_ : Config.t)
  (_ : Bot_runtime.Context.t)
  (_ : Exchange_event.t)
  =
  return ()
;;
