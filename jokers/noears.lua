
SMODS.Joker{ --No Ears
    key = "noears",
    config = {
        extra = {
            chips0 = 50,
            chips = 25
        }
    },
    loc_txt = {
        ['name'] = 'No Ears',
        ['text'] = {
            [1] = '\"nuh uh\"',
            [2] = '{C:blue}+25{} Chips, doubled if no Consumables are present'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 1,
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
        if context.cardarea == G.jokers and context.joker_main  then
            if to_big(#G.consumeables.cards) == to_big(0) then
                return {
                    chips = 50
                }
            else
                return {
                    chips = 25
                }
            end
        end
    end
}