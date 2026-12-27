
SMODS.Joker{ --HEY JIMMY! GIVE ME A JOKER WITH NOTHIN
    key = "heyjimmygivemeajokerwithnothin",
    config = {
        extra = {
            mult0 = 20
        }
    },
    loc_txt = {
        ['name'] = 'HEY JIMMY! GIVE ME A JOKER WITH NOTHIN',
        ['text'] = {
            [1] = '\"nothin\'???\"',
            [2] = 'Grants {C:red}+20{} Mult when it\'s not the rightmost or',
            [3] = 'leftmost joker, does nothing otherwise'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 3,
        y = 3
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 6,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_sim_jokers"] = true },
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if ((function()
                return G.jokers.cards[2] == card
            end)() or (function()
                return G.jokers.cards[3] == card
            end)() or (function()
                return G.jokers.cards[4] == card
            end)()) then
                return {
                    mult = 20
                }
            end
        end
    end
}