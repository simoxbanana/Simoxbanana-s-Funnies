
SMODS.Joker{ --Swirling Elegancy
    key = "swirlingelegancy",
    config = {
        extra = {
            money = 0
        }
    },
    loc_txt = {
        ['name'] = 'Swirling Elegancy',
        ['text'] = {
            [1] = 'Grants {C:money}$2{} at end of Round per Consumable used during round',
            [2] = '(resets per round)'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 5,
        y = 1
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
        
        return {vars = {card.ability.extra.money}}
    end,
    
    calculate = function(self, card, context)
        if context.using_consumeable  then
            return {
                func = function()
                    card.ability.extra.money = (card.ability.extra.money) + 2
                    return true
                end
            }
        end
        if context.end_of_round and context.game_over == false and context.main_eval  then
            local money_value = card.ability.extra.money
            return {
                
                func = function()
                    
                    local current_dollars = G.GAME.dollars
                    local target_dollars = G.GAME.dollars + money_value
                    local dollar_value = target_dollars - current_dollars
                    ease_dollars(dollar_value)
                    card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "+"..tostring(money_value), colour = G.C.MONEY})
                    return true
                end,
                extra = {
                    func = function()
                        card.ability.extra.money = 0
                        return true
                    end,
                    colour = G.C.BLUE
                }
            }
        end
    end
}