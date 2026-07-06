(*_ Top-level module for the [jsip_bots] library. Re-exports each bot so that
    [open Jsip_bots] brings them into scope, matching the pattern in
    {!Jsip_types}. *)

module Bot_random = Bot_random
module Cancel_storm = Cancel_storm
module Robyn_market_maker_bot = Robyn_market_maker_bot
module Market_maker_bot_hansel = Market_maker_bot_hansel
module Robyn_noise_trader = Robyn_noise_trader
module Market_maker_bot_lijia = Market_maker_bot_lijia
module Momentum_trader_hansel = Momentum_trader_hansel
module Noise_trader_hansel = Noise_trader_hansel
module Slow_consumer = Slow_consumer
module Spammer = Spammer
