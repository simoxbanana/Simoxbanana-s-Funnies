
SMODS.Joker{ --El Condor Pasa [Champions Passion]
    key = "stupidasspowercard",
    config = {
        extra = {
            xmult0 = 1.5,
            xmult = 1.15
        }
    },
    loc_txt = {
        ['name'] = 'El Condor Pasa [Champions Passion]',
        ['text'] = {
            [1] = '\"I PULLED THIS CARD LIKE 7 TIMES ALREADY\"',
            [2] = 'Grants {X:red,C:white}X1.5{} Mult when positioned',
            [3] = 'at the rightmost side, {X:red,C:white}X1.15{} Mult anywhere else'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 6,
        y = 2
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
    pools = { ["sim_mycustom_jokers"] = true },
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if (function()
                return G.jokers.cards[#G.jokers.cards] == card
            end)() then
                return {
                    Xmult = 1.5
                }
            elseif ((function()
                return G.jokers.cards[1] == card
            end)() or (function()
                return G.jokers.cards[2] == card
            end)() or (function()
                return G.jokers.cards[3] == card
            end)() or (function()
                return G.jokers.cards[4] == card
            end)()) then
                return {
                    Xmult = 1.15
                }
            end
        end
    end
}