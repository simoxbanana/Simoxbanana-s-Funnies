
SMODS.Joker{ --#whoremembers
    key = "whoremembers",
    config = {
        extra = {
            played = 0.5,
            dollars0 = 15
        }
    },
    loc_txt = {
        ['name'] = '#1#whoremembers',
        ['text'] = {
            [1] = '\"bro is a goth mommy who drinks white',
            [2] = 'monster {f:sim_emojifont}💀{} nahhhh get out {f:sim_emojifont}😳{}\"',
            [3] = 'Adds {X:red,C:white}x0.25{} Mult to this card per hand played',
            [4] = '(currently at {X:mult,C:white}x#2#{})',
            [5] = 'Grants {C:money}$15{} every Shop if you\'re on Linux'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 1,
        y = 4
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 8,
    rarity = 3,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_sim_jokers"] = true },
    
    loc_vars = function(self, info_queue, card)
        return { vars = { '#', card.ability.extra.played } }
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main then
            if not context.blueprint then
                card.ability.extra.played = card.ability.extra.played + 0.25
            end
            return {
                Xmult = card.ability.extra.played
            }
        end
        if context.starting_shop and not context.blueprint then
            if love.system.getOS() == "Linux" then
                return {
                    func = function()
                        ease_dollars(card.ability.extra.dollars0)
                        card_eval_status_text(card, 'extra', nil, nil, nil, {
                            message = "+" .. tostring(card.ability.extra.dollars0),
                            colour = G.C.MONEY
                        })
                        return true
                    end
                }
            end
        end
    end
}