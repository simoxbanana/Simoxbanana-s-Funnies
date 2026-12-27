
SMODS.Enhancement {
    key = 'drooled',
    pos = { x = 1, y = 0 },
    config = {
        extra = {
            chips0_min = NaN,
            chips0_max = 322,
            xchips0_min = NaN,
            xchips0_max = 2.44,
            dollars0_min = NaN,
            dollars0_max = 34
        }
    },
    loc_txt = {
        name = 'Drooled',
        text = {
            [1] = 'When card is scored, gain a random amount of {C:blue}Chips{}, {X:blue,C:white}XChips{}',
            [2] = 'and lose a random amount of {C:money}Dollars{}'
        }
    },
    atlas = 'CustomEnhancements',
    any_suit = false,
    replace_base_card = false,
    no_rank = false,
    no_suit = false,
    always_scores = false,
    unlocked = true,
    discovered = true,
    no_collection = false,
    weight = 0.25,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            return {
                chips = pseudorandom('RANGE:1|322', 1, 322),
                extra = {
                    x_chips = pseudorandom('RANGE:1|2.44', 1, 2.44),
                    colour = G.C.DARK_EDITION,
                    extra = {
                        
                        func = function()
                            
                            local current_dollars = G.GAME.dollars
                            local target_dollars = G.GAME.dollars - pseudorandom('RANGE:1|34', 1, 34)
                            local dollar_value = target_dollars - current_dollars
                            ease_dollars(dollar_value)
                            card_eval_status_text(card, 'extra', nil, nil, nil, {message = "-"..tostring(pseudorandom('RANGE:1|34', 1, 34)), colour = G.C.MONEY})
                            return true
                        end,
                        colour = G.C.MONEY
                    }
                }
            }
        end
    end
}