
SMODS.Joker{ --Manifestation
    key = "manifestation",
    config = {
        extra = {
            chipsmult = 1.25,
            xchips0 = 1.5
        }
    },
    loc_txt = {
        ['name'] = 'Manifestation',
        ['text'] = {
            [1] = 'Gain {X:blue,C:white}x1.5{} Chips if played hand contains exactly three cards'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 0,
        y = 1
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
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {card.ability.extra.chipsmult}}
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if to_big(#context.full_hand) == to_big(3) then
                return {
                    x_chips = 1.5
                }
            end
        end
    end
}