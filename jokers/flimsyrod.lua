
SMODS.Joker{ --Flimsy Rod
    key = "flimsyrod",
    config = {
        extra = {
            dollars0_min = NaN,
            dollars0_max = 6
        }
    },
    loc_txt = {
        ['name'] = 'Flimsy Rod',
        ['text'] = {
            [1] = 'Gain a random amount of Dollars every Round (from {C:money}$0 {}to {C:money}$6{})'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 4,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 3,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_sim_jokers"] = true },
    
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval  then
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound("sim_catch")
                    
                    return true
                end,
            }))
            return {
                
                func = function()
                    
                    local current_dollars = G.GAME.dollars
                    local target_dollars = G.GAME.dollars + pseudorandom('RANGE:0|6', 0, 6)
                    local dollar_value = target_dollars - current_dollars
                    ease_dollars(dollar_value)
                    card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "+"..tostring(pseudorandom('RANGE:0|6', 0, 6)), colour = G.C.MONEY})
                    return true
                end
            }
        end
    end
}