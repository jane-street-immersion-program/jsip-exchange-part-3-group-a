open! Core
open! Async
open Jsip_types

(** A pathological order spammer used to stress-test the exchange.

    On every tick it fires a tight burst of many orders, deliberately loading
    the server's bounded request queue, the dispatcher's per-event fan-out,
    and the (unbounded) subscriber pipes. It has no trading strategy and does
    not try to make money.

    The behavior is data-driven via {!Config.behavior} so new pathologies can
    be added as new variants without changing the runtime wiring. Today the
    only behavior is [Resource_exhaustion]; a future pump-and-dump behavior
    would be a new variant with its own parameter record.

    A single scenario can run several independent spammers by adding several
    [Bot_spec.t] entries: each entry sets that instance's participant name
    and RNG seed (both live on the spec, and the seeded RNG is reached
    through [Context.random]) and its own [Config.t], so instances tune
    independently. *)
module Config : sig
  (** Parameters for the [Resource_exhaustion] behavior. *)
  type resource_exhaustion_params =
    { orders_per_burst : int
    ; buy_chance : Percent.t
    ; marketable_chance : Percent.t
    ; time_in_force_distribution : Time_in_force.t Bot_random.distribution
    ; mean_size : int
    ; price_jitter_cents : int
    }

  type behavior = Resource_exhaustion of resource_exhaustion_params
  type t

  val create : symbols:Symbol.t list -> behavior:behavior -> t
end

include Jsip_bot_runtime.Bot_runtime.Bot with module Config := Config
