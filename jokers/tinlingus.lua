
SMODS.Joker{ --tinlingus
    key = "tinlingus",
    config = {
        extra = {
            mult = 1
        }
    },
    loc_txt = {
        ['name'] = 'tinlingus',
        ['text'] = {
            [1] = 'First played hand has all scoring cards destroyed',
            [2] = 'Gain {X:red,C:white}X0.1{} Mult per card destroyed',
            [3] = '(currently {X:red,C:white}x#1#{})'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 6,
        y = 4
    },
    display_size = {
        w = 71 * 1.3, 
        h = 95 * 0.8
    },
    cost = 9,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_sim_jokers"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {card.ability.extra.mult}}
    end,
    
    calculate = function(self, card, context)
        if context.destroy_card and context.destroy_card.should_destroy  then
            return { remove = true }
        end
        if context.individual and context.cardarea == G.play  then
            context.other_card.should_destroy = false
            if G.GAME.current_round.hands_played == 0 then
                context.other_card.should_destroy = true
                return {
                    message = "Destroyed!"
                }
            end
        end
        if context.remove_playing_cards  then
            return {
                func = function()
                    card.ability.extra.mult = (card.ability.extra.mult) + 0.1
                    return true
                end
            }
        end
        if context.cardarea == G.jokers and context.joker_main  then
            return {
                Xmult = card.ability.extra.mult
            }
        end
    end
}