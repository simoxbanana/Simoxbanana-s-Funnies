
SMODS.Joker{ --chat gee pee tee
    key = "chatgeepeetee",
    config = {
        extra = {
            yesmult = 0,
            odds = 5,
            mult0 = 15,
            odds2 = 10,
            mult_min = NaN,
            mult_max = -999
        }
    },
    loc_txt = {
        ['name'] = 'chat gee pee tee',
        ['text'] = {
            [1] = '{C:red}+15{} Mult after first discard',
            [2] = '...most of the time'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 1,
        y = 2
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
        
        local new_numerator, new_denominator = SMODS.get_probability_vars(card, 4, card.ability.extra.odds, 'j_sim_chatgeepeetee')
        local new_numerator2, new_denominator2 = SMODS.get_probability_vars(card, 1, card.ability.extra.odds2, 'j_sim_chatgeepeetee')
        return {vars = {card.ability.extra.yesmult, new_numerator, new_denominator, new_numerator2, new_denominator2}}
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if true then
                if SMODS.pseudorandom_probability(card, 'group_0_0d9b3fac', 4, card.ability.extra.odds, 'j_sim_chatgeepeetee', true) then
                    SMODS.calculate_effect({mult = 15}, card)
                end
            elseif true then
                if SMODS.pseudorandom_probability(card, 'group_0_8b7a3a79', 1, card.ability.extra.odds2, 'j_sim_chatgeepeetee', false) then
                    local target_joker = card
                    
                    if target_joker then
                        if target_joker.ability.eternal then
                            target_joker.ability.eternal = nil
                        end
                        target_joker.getting_sliced = true
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                target_joker:explode({G.C.RED}, nil, 1.6)
                                return true
                            end
                        }))
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed!", colour = G.C.RED})
                    end
                    SMODS.calculate_effect({mult = pseudorandom('RANGE:-1|-999', -1, -999)}, card)
                    card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Yes, you were right.", colour = G.C.WHITE})
                    card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "I was not meant to add Negative Mult to your hand.", colour = G.C.WHITE})
                end
            end
        end
    end
}