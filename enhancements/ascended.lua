
SMODS.Enhancement {
    key = 'ascended',
    pos = { x = 0, y = 0 },
    config = {
        extra = {
            xchips0 = 1.25,
            dollars0 = 4
        }
    },
    loc_txt = {
        name = 'Ascended',
        text = {
            [1] = 'When scored, grants {X:blue,C:white}X1.25{} Chips and {C:money}$4{}'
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
                x_chips = 1.25,
                extra = {
                    
                    func = function()
                        
                        local current_dollars = G.GAME.dollars
                        local target_dollars = G.GAME.dollars + 4
                        local dollar_value = target_dollars - current_dollars
                        ease_dollars(dollar_value)
                        card_eval_status_text(card, 'extra', nil, nil, nil, {message = "+"..tostring(4), colour = G.C.MONEY})
                        return true
                    end,
                    colour = G.C.MONEY
                }
            }
        end
    end
}