
SMODS.Joker{ --Juicy Yams
    key = "juicyyams",
    config = {
        extra = {
            mult0 = 10
        }
    },
    loc_txt = {
        ['name'] = 'Juicy Yams',
        ['text'] = {
            [1] = '\"THE YAMS DID IT!!!\"',
            [2] = 'Gain {C:red}+10{} Mult when below {C:money}$5'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 2,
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
            if to_big(G.GAME.dollars) <= to_big(5) then
                return {
                    mult = 10
                }
            end
        end
    end
}