
SMODS.Joker{ --Mark: Lament
    key = "marklament",
    config = {
        extra = {
            count = 0,
            repetitions0 = 2
        }
    },
    loc_txt = {
        ['name'] = 'Mark: Lament',
        ['text'] = {
            [1] = 'All scoring cards will trigger an additional time',
            [2] = 'on your 4th hand and beyond'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 3,
        y = 5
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
        
        return {vars = {card.ability.extra.count}}
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            card.ability.extra.count = (card.ability.extra.count) + 1
        end
        if context.repetition and context.cardarea == G.play  then
            if to_big((card.ability.extra.count or 0)) > to_big(3) then
                return {
                    repetitions = 2,
                    message = localize('k_again_ex')
                }
            end
        end
        if context.end_of_round and context.game_over == false and context.main_eval  then
            return {
                func = function()
                    card.ability.extra.count = 0
                    return true
                end
            }
        end
    end
}