(** Student-written trading bots. This is the library's explicit main module,
    so each concrete bot must be re-exported here to be visible to callers. *)

module Bot_random = Bot_random
module Noise_trader = Noise_trader
module Spammer = Spammer
