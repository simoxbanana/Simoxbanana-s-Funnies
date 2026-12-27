
SMODS.Joker{ --Shard Bow
    key = "shardbow",
    config = {
        extra = {
            mult0_min = NaN,
            mult0_max = 15,
            odds = 3,
            mult_min = NaN,
            mult_max = 15,
            mult2_min = NaN,
            mult2_max = 15
        }
    },
    loc_txt = {
        ['name'] = 'Shard Bow',
        ['text'] = {
            [1] = '\"my personal favorite bell\"',
            [2] = 'Grants between {C:red}+5{} Mult and {C:red}+15{} Mult 1-3 times'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 6,
        y = 3
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 6,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_sim_jokers"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        local new_numerator, new_denominator = SMODS.get_probability_vars(card, 2, card.ability.extra.odds, 'j_sim_shardbow')
        local new_numerator2, new_denominator2 = SMODS.get_probability_vars(card, 1, card.ability.extra.odds2, 'j_sim_shardbow')
        return {vars = {new_numerator, new_denominator, new_numerator2, new_denominator2}}
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if true then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        play_sound("sim_shardbowhit")
                        
                        return true
                    end,
                }))
                return {
                    mult = pseudorandom('RANGE:5|15', 5, 15)
                    ,
                    func = function()
                        if SMODS.pseudorandom_probability(card, 'group_0_5effdcef', 2, card.ability.extra.odds, 'j_sim_shardbow', true) then
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    play_sound("sim_shardbowhit")
                                    
                                    return true
                                end,
                            }))
                            SMODS.calculate_effect({mult = pseudorandom('RANGE:5|15', 5, 15)}, card)
                        end
                        if SMODS.pseudorandom_probability(card, 'group_1_6a3c07ac', 1, card.ability.extra.odds, 'j_sim_shardbow', true) then
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    play_sound("sim_shardbowhit")
                                    
                                    return true
                                end,
                            }))
                            SMODS.calculate_effect({mult = pseudorandom('RANGE:5|15', 5, 15)}, card)
                        end
                        return true
                    end
                }
            end
        end
    end
}