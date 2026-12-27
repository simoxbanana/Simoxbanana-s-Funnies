
SMODS.Joker{ --phobos 92
    key = "phobos92",
    config = {
        extra = {
            odds = 25,
            chips0 = 9.2
        }
    },
    loc_txt = {
        ['name'] = 'phobos 92',
        ['text'] = {
            [1] = '{C:green}92% chance{} to grant {C:blue}+9.2{} Chips on every card scored'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 4,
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
        
        local new_numerator, new_denominator = SMODS.get_probability_vars(card, 23, card.ability.extra.odds, 'j_sim_phobos92') 
        return {vars = {new_numerator, new_denominator}}
    end,
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if true then
                if SMODS.pseudorandom_probability(card, 'group_0_150520a6', 23, card.ability.extra.odds, 'j_sim_phobos92', true) then
                    SMODS.calculate_effect({chips = 9.2}, card)
                end
            end
        end
    end
}