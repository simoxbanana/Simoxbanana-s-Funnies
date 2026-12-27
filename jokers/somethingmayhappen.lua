
SMODS.Joker{ --Something May Happen
    key = "somethingmayhappen",
    config = {
        extra = {
            odds = 4,
            repetitions0 = 3
        }
    },
    loc_txt = {
        ['name'] = 'Something May Happen',
        ['text'] = {
            [1] = '{C:green}1 in 4 chance{} to retrigger a card 3 times',
            [2] = '(chance cannot be increased)'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 8,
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
    pools = { ["sim_sim_jokers"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        local new_numerator, new_denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'j_sim_somethingmayhappen') 
        return {vars = {new_numerator, new_denominator}}
    end,
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if true then
                if SMODS.pseudorandom_probability(card, 'group_0_9495d1fd', 1, card.ability.extra.odds, 'j_sim_somethingmayhappen', true) then
                    
                    return {repetitions = 3}
                end
            end
        end
    end
}