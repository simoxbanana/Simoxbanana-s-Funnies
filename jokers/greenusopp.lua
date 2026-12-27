
SMODS.Joker{ --green usopp
    key = "greenusopp",
    config = {
        extra = {
        }
    },
    loc_txt = {
        ['name'] = 'green usopp',
        ['text'] = {
            [1] = '\"usopp why the fuck are you {C:green}Green{}\"',
            [2] = 'If card scored has an {C:dark_edition}Edition{} or a {C:attention}Seal{}, swaps {C:blue}Chips{} & {C:red}Mult{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 4,
        y = 3
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 4,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_sim_jokers"] = true },
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if (context.other_card.edition ~= nil or context.other_card.seal ~= nil) then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        play_sound("sim_green")
                        
                        return true
                    end,
                }))
                return {
                    swap = true,
                    message = "Its ok...",
                    extra = {
                        message = "Im Green",
                        colour = G.C.GREEN
                    }
                }
            end
        end
    end
}