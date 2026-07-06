(** A minimal, well-behaved liquidity source.

    On {!on_start} it posts a single fixed two-sided ladder around
    [fair_value_cents] — a bid and an ask at each of [num_levels] price
    levels, widening one cent per level out from [half_spread_cents] — and
    then does nothing: it never re-quotes on a tick and never reacts to
    events. Because it also never cancels, the ladder simply rests, holding a
    stable BBO in place.

    That stability is the point. Contrast {!Jsip_bots.Market_maker_bot},
    which re-quotes and cancels on every tick; a churning BBO would move the
    target out from under a bot pegging to it. This quoter exists to give
    {!Jsip_bots.Quote_stuffer} a fixed two-sided market to peg one tick
    inside of. Wire it into a scenario as a non-market-data bot (it needs no
    feed): see the [quote-stuff] scenario, where it seeds the BBO the stuffer
    preys on.

    It implements {!Jsip_bot_runtime.Bot_runtime.Bot}, so it drops into a
    [Bot_spec.t] like any other bot. *)

open! Core
open! Async
open Jsip_types
module Bot_runtime = Jsip_bot_runtime.Bot_runtime

module Config : sig
  (** Tunables plus a monotonic client-order-id counter. Build one with
      {!create}; a scenario supplies only the tunables. *)
  type t

  (** [create ~symbol ~fair_value_cents ~half_spread_cents ~size_per_level ~num_levels]
      posts, on start, [num_levels] bids and [num_levels] asks on [symbol]
      straddling [fair_value_cents]. The tightest quotes sit
      [half_spread_cents] off fair value and each further level widens by one
      cent; every order is [size_per_level] shares. The id counter starts at
      zero. *)
  val create
    :  symbol:Symbol.t
    -> fair_value_cents:int
    -> half_spread_cents:int
    -> size_per_level:Size.t
    -> num_levels:int
    -> t
end

include Bot_runtime.Bot with module Config := Config
