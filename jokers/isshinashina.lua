
SMODS.Joker{ --Isshin Ashina
    key = "isshinashina",
    config = {
        extra = {
            chips0 = 100
        }
    },
    loc_txt = {
        ['name'] = 'Isshin Ashina',
        ['text'] = {
            [1] = 'If {C:blue}Hands{} and {C:red}Discards{} are 2 or under,',
            [2] = 'gain {C:blue}+100 {}Chips',
            [3] = ''
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 7,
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
    pools = { ["sim_sim_jokers"] = true },
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if (to_big(G.GAME.current_round.hands_left) <= to_big(2) and to_big(G.GAME.current_round.discards_left) <= to_big(2)) then
                return {
                    chips = 100
                }
            end
        end
    end
}