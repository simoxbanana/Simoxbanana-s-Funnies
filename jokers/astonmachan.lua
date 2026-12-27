
SMODS.Joker{ --Aston Machan
    key = "astonmachan",
    config = {
        extra = {
            handsize = 5,
            dollars0 = 3
        }
    },
    loc_txt = {
        ['name'] = 'Aston Machan',
        ['text'] = {
            [1] = 'Allows you to have a minimum of {C:money}$3{}',
            [2] = 'at the start of a round'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 0,
        y = 2
    },
    display_size = {
        w = 71 * 1.11, 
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
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {card.ability.extra.handsize}}
    end,
    
    calculate = function(self, card, context)
        if context.setting_blind  then
            if to_big(G.GAME.dollars) <= to_big(2) then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        play_sound("sim_machanalert")
                        
                        return true
                    end,
                }))
                return {
                    
                    func = function()
                        
                        local current_dollars = G.GAME.dollars
                        local target_dollars = 3
                        local dollar_value = target_dollars - current_dollars
                        ease_dollars(dollar_value)
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Set to $"..tostring(3), colour = G.C.MONEY})
                        return true
                    end,
                    extra = {
                        message = "HYEEEEEH",
                        colour = G.C.WHITE
                    }
                }
            end
        end
    end
}