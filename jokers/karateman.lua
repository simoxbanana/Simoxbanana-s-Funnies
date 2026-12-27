
SMODS.Joker{ --karate man
    key = "karateman",
    config = {
        extra = {
            cardamount = 1,
            xmult0 = 2
        }
    },
    loc_txt = {
        ['name'] = 'karate man',
        ['text'] = {
            [1] = 'When hand has exactly {C:attention}#1#{} cards, gain {X:red,C:white}X2{} Mult',
            [2] = '(changes every round)',
            [3] = '{f:sim_emojifont}😳{}{f:sim_emojifont}😳{}{f:sim_emojifont}😳{}{f:sim_emojifont}😳{}{f:sim_emojifont}😳{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 0,
        y = 4
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 5,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_sim_jokers"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {card.ability.extra.cardamount}}
    end,
    
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval  then
            return {
                func = function()
                    card.ability.extra.cardamount = pseudorandom('RANGE:1|5', 1, 5)
                    return true
                end
            }
        end
        if context.cardarea == G.jokers and context.joker_main  then
            if to_big(#context.scoring_hand) == to_big(card.ability.extra.cardamount) then
                return {
                    Xmult = 2
                }
            end
        end
    end
}