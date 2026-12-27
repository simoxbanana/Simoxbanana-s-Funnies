
SMODS.Joker{ --Willie
    key = "willie",
    config = {
        extra = {
            xmult0 = 1.15,
            chips0 = 40,
            repetitions0 = 1
        }
    },
    loc_txt = {
        ['name'] = 'Willie',
        ['text'] = {
            [1] = 'Grants different effects depending on position',
            [2] = 'Leftmost: {X:red,C:white}X1.15{} Mult',
            [3] = 'Center (2nd-4th joker): {C:blue}+40{} Chips',
            [4] = 'Rightmost: Retriggers 1st scoring card once'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 8,
        y = 1
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 4,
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
            if (function()
                return G.jokers.cards[1] == card
            end)() then
                return {
                    Xmult = 1.15
                }
            elseif ((function()
                return G.jokers.cards[3] == card
            end)() or (function()
                return G.jokers.cards[2] == card
            end)() or (function()
                return G.jokers.cards[4] == card
            end)()) then
                return {
                    chips = 40
                }
            end
        end
        if context.repetition and context.cardarea == G.play  then
            if ((function()
                return G.jokers.cards[#G.jokers.cards] == card
            end)() and context.other_card == context.scoring_hand[1]) then
                return {
                    repetitions = 1,
                    message = localize('k_again_ex')
                }
            end
        end
    end
}