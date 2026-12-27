
SMODS.Joker{ --Lollipop
    key = "lollipop",
    config = {
        extra = {
            mult = 0,
            xmult0 = 1.25
        }
    },
    loc_txt = {
        ['name'] = 'Lollipop',
        ['text'] = {
            [1] = 'Gain {X:red,C:white}X1.25{} Mult per {C:attention}Wild{} Card in hand'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 0,
        y = 3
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
        
        return {vars = {card.ability.extra.mult}}
    end,
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.hand and not context.end_of_round  then
            if SMODS.get_enhancements(context.other_card)["m_wild"] == true then
                return {
                    Xmult = 1.25
                }
            end
        end
    end
}