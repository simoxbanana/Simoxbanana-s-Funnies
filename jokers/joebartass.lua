
SMODS.Joker{ --joe bart ass
    key = "joebartass",
    config = {
        extra = {
            mult0 = 20
        }
    },
    loc_txt = {
        ['name'] = 'joe bart ass',
        ['text'] = {
            [1] = 'Grants {C:red}+20{} Mult on when {C:red}Discards{} are 3 or above'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 3,
        y = 1
    },
    display_size = {
        w = 71 * 1.44, 
        h = 95 * 0.9
    },
    cost = 2,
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
            if to_big(G.GAME.current_round.discards_left) >= to_big(3) then
                return {
                    mult = 20
                }
            end
        end
    end
}