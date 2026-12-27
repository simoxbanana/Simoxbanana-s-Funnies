
SMODS.Joker{ --Drooler
    key = "drooler",
    config = {
        extra = {
            repetitions0 = 1,
            xchips0 = 3,
            xmult0 = 0.1
        }
    },
    loc_txt = {
        ['name'] = 'Drooler',
        ['text'] = {
            [1] = 'Retrigger all scored Drooled cards once',
            [2] = 'Grants {X:blue,C:white}x3{} Chips and {X:red,C:white}X0.1{} Mult per Drooled card held in hand'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 4,
        y = 4
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 7,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_sim_jokers"] = true },
    
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play  then
            if (function()
                local enhancements = SMODS.get_enhancements(context.other_card)
                for k, v in pairs(enhancements) do
                    if v then
                        return true
                    end
                end
                return false
            end)() then
                return {
                    repetitions = 1,
                    message = localize('k_again_ex')
                }
            end
        end
        if context.individual and context.cardarea == G.hand and not context.end_of_round  then
            if SMODS.get_enhancements(context.other_card)["m_sim_drooled"] == true then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        play_sound("sim_drooler")
                        
                        return true
                    end,
                }))
                return {
                    x_chips = 3,
                    extra = {
                        Xmult = 0.1
                    }
                }
            end
        end
    end
}