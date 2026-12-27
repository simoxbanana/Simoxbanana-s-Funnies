
SMODS.Joker{ --9 hour krita runtime
    key = "_9hourkritaruntime",
    config = {
        extra = {
            selfdestructvalue = 0,
            selfdestructreq = 100,
            repetitions0 = 1
        }
    },
    loc_txt = {
        ['name'] = '9 hour krita runtime',
        ['text'] = {
            [1] = 'Retrigger last scored card once',
            [2] = 'Self destructs after a while',
            [3] = '(not gonna tell you when though)'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 7,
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
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {card.ability.extra.selfdestructvalue, card.ability.extra.selfdestructreq}}
    end,
    
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play  then
            if context.other_card == context.scoring_hand[#context.scoring_hand] then
                return {
                    repetitions = 1,
                    message = localize('k_again_ex')
                }
            end
        end
        if context.end_of_round and context.game_over == false and context.main_eval  then
            return {
                func = function()
                    card.ability.extra.selfdestructvalue = (card.ability.extra.selfdestructvalue) + 1
                    return true
                end,
                extra = {
                    func = function()
                        card.ability.extra.selfdestructreq = (card.ability.extra.selfdestructreq) + pseudorandom('RANGE:1|20', 1, 20)
                        return true
                    end,
                    colour = G.C.GREEN
                }
            }
        end
        if context.setting_blind  then
            if to_big((card.ability.extra.selfdestructvalue or 0)) > to_big(card.ability.extra.selfdestructreq) then
                return {
                    func = function()
                        local target_joker = card
                        
                        if target_joker then
                            target_joker.getting_sliced = true
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    target_joker:explode({G.C.RED}, nil, 1.6)
                                    return true
                                end
                            }))
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed!", colour = G.C.RED})
                        end
                        return true
                    end
                }
            end
        end
    end
}