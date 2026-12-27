
SMODS.Joker{ --mcchicken
    key = "mcchicken",
    config = {
        extra = {
            retrigger = 1
        }
    },
    loc_txt = {
        ['name'] = 'mcchicken',
        ['text'] = {
            [1] = '\"i go mcdonald',
            [2] = 'i get mcchicken',
            [3] = 'i eat mcchicken',
            [4] = 'im happy\"',
            [5] = 'Accumulates {C:green}1 retrigger{} per Ante',
            [6] = 'When positioned as the rightmost joker, use all',
            [7] = '{C:green}retriggers{} on all cards and destroy this joker',
            [8] = '(currently {C:green}#1#{})'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 7,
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
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {card.ability.extra.retrigger}}
    end,
    
    calculate = function(self, card, context)
        if context.ante_change  then
            return {
                func = function()
                    card.ability.extra.retrigger = (card.ability.extra.retrigger) + 1
                    return true
                end
            }
        end
        if context.repetition and context.cardarea == G.play  then
            if (function()
                return G.jokers.cards[#G.jokers.cards] == card
            end)() then
                local target_joker = card
                
                if target_joker then
                    target_joker.getting_sliced = true
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            target_joker:start_dissolve({G.C.RED}, nil, 1.6)
                            return true
                        end
                    }))
                    card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed!", colour = G.C.RED})
                end
                return {
                    repetitions = card.ability.extra.retrigger,
                    message = localize('k_again_ex')
                }
            end
        end
    end
}