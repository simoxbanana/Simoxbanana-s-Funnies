
SMODS.Joker{ --Sim Sim Sim Sahur
    key = "simsimsimsahur",
    config = {
        extra = {
            odds = 6,
            xchips0 = 1.05,
            xmult0 = 1.05,
            dollars0 = 4,
            dollars = 3,
            mult0 = -10
        }
    },
    loc_txt = {
        ['name'] = 'Sim Sim Sim Sahur',
        ['text'] = {
            [1] = '\"oh my fucking god\"',
            [2] = '{C:green}1 in 6 chance{} to proc the following effect(s) when hand is played:',
            [3] = 'Gain {C:money}$4{}',
            [4] = 'Gain a random consumable',
            [5] = 'Gain {X:blue,C:white}x1.05{} Chips and {X:red,C:white}x1.05{} Mult',
            [6] = 'Lose {C:money}$3{}',
            [7] = 'Lose {C:red}+10{} Mult',
            [8] = 'Destroy {C:attention}Joker{} to its left',
            [9] = '{C:hearts}Self destructs{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 5,
        y = 2
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 6,
    rarity = 2,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_mycustom_jokers"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        local new_numerator, new_denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'j_sim_simsimsimsahur')
        local new_numerator2, new_denominator2 = SMODS.get_probability_vars(card, 1, card.ability.extra.odds2, 'j_sim_simsimsimsahur')
        local new_numerator3, new_denominator3 = SMODS.get_probability_vars(card, 1, card.ability.extra.odds3, 'j_sim_simsimsimsahur')
        local new_numerator4, new_denominator4 = SMODS.get_probability_vars(card, 1, card.ability.extra.odds4, 'j_sim_simsimsimsahur')
        local new_numerator5, new_denominator5 = SMODS.get_probability_vars(card, 1, card.ability.extra.odds5, 'j_sim_simsimsimsahur')
        local new_numerator6, new_denominator6 = SMODS.get_probability_vars(card, 1, card.ability.extra.odds6, 'j_sim_simsimsimsahur')
        return {vars = {new_numerator, new_denominator, new_numerator2, new_denominator2, new_numerator3, new_denominator3, new_numerator4, new_denominator4, new_numerator5, new_denominator5, new_numerator6, new_denominator6}}
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if true then
                if SMODS.pseudorandom_probability(card, 'group_0_ea064bd5', 1, card.ability.extra.odds, 'j_sim_simsimsimsahur', false) then
                    SMODS.calculate_effect({x_chips = 1.05}, card)
                    SMODS.calculate_effect({Xmult = 1.05}, card)
                end
                if SMODS.pseudorandom_probability(card, 'group_1_50ad8067', 1, card.ability.extra.odds, 'j_sim_simsimsimsahur', false) then
                    SMODS.calculate_effect({
                        func = function()
                            
                            local current_dollars = G.GAME.dollars
                            local target_dollars = G.GAME.dollars + 4
                            local dollar_value = target_dollars - current_dollars
                            ease_dollars(dollar_value)
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "+"..tostring(4), colour = G.C.MONEY})
                            return true
                        end}, card)
                    end
                    if SMODS.pseudorandom_probability(card, 'group_2_0408d8b7', 1, card.ability.extra.odds, 'j_sim_simsimsimsahur', false) then
                        SMODS.calculate_effect({
                            func = function()
                                
                                local current_dollars = G.GAME.dollars
                                local target_dollars = G.GAME.dollars - 3
                                local dollar_value = target_dollars - current_dollars
                                ease_dollars(dollar_value)
                                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "-"..tostring(3), colour = G.C.MONEY})
                                return true
                            end}, card)
                        end
                        if SMODS.pseudorandom_probability(card, 'group_3_7b43e571', 1, card.ability.extra.odds, 'j_sim_simsimsimsahur', false) then
                            for i = 1, math.min(1, G.consumeables.config.card_limit - #G.consumeables.cards) do
                                G.E_MANAGER:add_event(Event({
                                    trigger = 'after',
                                    delay = 0.4,
                                    func = function()
                                        play_sound('timpani')
                                        local sets = {'Tarot', 'Planet', 'Spectral'}
                                        local random_set = pseudorandom_element(sets, 'random_consumable_set')
                                        SMODS.add_card({ set = random_set, })                            
                                        card:juice_up(0.3, 0.5)
                                        return true
                                    end
                                }))
                            end
                            delay(0.6)
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = created_consumable and localize('k_plus_consumable') or nil, colour = G.C.PURPLE})
                        end
                        if SMODS.pseudorandom_probability(card, 'group_4_d4159a1c', 1, card.ability.extra.odds, 'j_sim_simsimsimsahur', false) then
                            SMODS.calculate_effect({mult = -10}, card)
                        end
                        if SMODS.pseudorandom_probability(card, 'group_5_870105a4', 1, card.ability.extra.odds, 'j_sim_simsimsimsahur', false) then
                            local target_joker = card
                            
                            if target_joker then
                                target_joker.getting_sliced = true
                                G.E_MANAGER:add_event(Event({
                                    func = function()
                                        target_joker:explode({G.C.RED}, nil, 1.6)
                                        return true
                                    end
                                }))
                                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "AGHHHHHHHHHHHHH", colour = G.C.RED})
                            end
                            
                        end
                    end
                end
            end
        }