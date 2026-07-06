(** Student-written trading bots. This is the library's explicit main module,
    so each concrete bot must be re-exported here to be visible to callers. *)
open! Core

module Book_filler_sadat = Book_filler_sadat
module Bot_random = Bot_random
module Momentum_trader_hansel = Momentum_trader_hansel
module Noise_trader_hansel = Noise_trader_hansel
module Spammer = Spammer
