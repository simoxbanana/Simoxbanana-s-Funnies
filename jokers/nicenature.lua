
SMODS.Joker{ --Nice Nature
    key = "nicenature",
    config = {
        extra = {
            chips0 = 30
        }
    },
    loc_txt = {
        ['name'] = 'Nice Nature',
        ['text'] = {
            [1] = '\"oisu\"',
            [2] = '{C:blue}+30{} Chips if this Joker',
            [3] = 'is positioned in 3rd'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 6,
        y = 0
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
                return G.jokers.cards[3] == card
            end)() then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        play_sound("sim_oisu")
                        
                        return true
                    end,
                }))
                return {
                    chips = 30
                }
            end
        end
    end
}