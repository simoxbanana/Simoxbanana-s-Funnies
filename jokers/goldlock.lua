
SMODS.Joker{ --Goldlock
    key = "goldlock",
    config = {
        extra = {
            rampup = 1.5
        }
    },
    loc_txt = {
        ['name'] = 'Goldlock',
        ['text'] = {
            [1] = 'Gains {X:red,C:white}X1.5{} Mult per Defeated Boss Blind',
            [2] = '(currently {X:mult,C:white}x#1#{})'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 5,
        y = 4
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 5,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_sim_jokers"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {card.ability.extra.rampup}}
    end,
    
    set_ability = function(self, card, initial)
        card:add_sticker('rental', true)
    end,
    
    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and G.GAME.blind.boss  then
            return {
                func = function()
                    card.ability.extra.rampup = (card.ability.extra.rampup) + 1.5
                    return true
                end
            }
        end
        if context.cardarea == G.jokers and context.joker_main  then
            return {
                Xmult = card.ability.extra.rampup
            }
        end
    end
}