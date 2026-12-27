
SMODS.Joker{ --Samtheus Bartholomuel Slimqauriosen IV Esquire
    key = "samtheusbartholomuelslimqauriosenivesquire",
    config = {
        extra = {
            stance = 0,
            xchips0 = 1.25,
            chips0 = 50,
            mult0 = 10,
            repetitions0 = 1
        }
    },
    loc_txt = {
        ['name'] = 'Samtheus Bartholomuel Slimqauriosen IV Esquire',
        ['text'] = {
            [1] = '{C:red}+10{} Mult, {C:blue}+50{} Chips',
            [2] = 'Every round, swaps between gem power:',
            [3] = '{C:diamonds}Fire Gem{}: {X:blue,C:white}x1.25{} Chips',
            [4] = '{C:spectral}Frost Gem{}: Retriggers 3rd Played Card once',
            [5] = '{C:green}Poison Gem{}: Grants {C:tarot}Judgement{} upon Blind completion'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 2,
        y = 4
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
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
        return { vars = { card.ability.extra.stance } }
    end,
    
    calculate = function(self, card, context)
        if context.setting_blind and not context.blueprint then
            local prev = card.ability.extra.stance or 0
            local next_stance = pseudorandom('sam_gem', 0, 1)
            if next_stance >= prev then
                next_stance = next_stance + 1
            end
            card.ability.extra.stance = next_stance

            local gem_msg = "Fire Gem Active!"
            local gem_col = G.C.ORANGE
            if card.ability.extra.stance == 1 then
                gem_msg = "Frost Gem Active!"
                gem_col = G.C.BLUE
            elseif card.ability.extra.stance == 2 then
                gem_msg = "Poison Gem Active!"
                gem_col = G.C.GREEN
            end

            return {
                message = gem_msg,
                colour = gem_col
            }
        end

        if context.cardarea == G.jokers and context.joker_main then
            if (card.ability.extra.stance or 0) == 0 then
                return {
                    chips = card.ability.extra.chips0,
                    mult = card.ability.extra.mult0,
                    x_chips = card.ability.extra.xchips0,
                    message = "Fire Gem Proc!",
                    colour = G.C.ORANGE
                }
            else
                return {
                    chips = card.ability.extra.chips0,
                    mult = card.ability.extra.mult0
                }
            end
        end

        if context.repetition and context.cardarea == G.play then
            if (card.ability.extra.stance or 0) == 1 and context.scoring_hand and context.other_card == context.scoring_hand[3] then
                return {
                    repetitions = card.ability.extra.repetitions0,
                    message = "Frost Gem Proc!",
                    colour = G.C.BLUE
                }
            end
        end

        if context.end_of_round and context.game_over == false and context.main_eval then
            if (card.ability.extra.stance or 0) == 2 then
                if G.consumeables and #G.consumeables.cards + (G.GAME.consumeable_buffer or 0) < G.consumeables.config.card_limit then
                    G.GAME.consumeable_buffer = (G.GAME.consumeable_buffer or 0) + 1
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.4,
                        func = function()
                            play_sound('timpani')
                            SMODS.add_card({ set = 'Tarot', key = 'c_judgement' })
                            card:juice_up(0.3, 0.5)
                            G.GAME.consumeable_buffer = 0
                            return true
                        end
                    }))
                    return {
                        message = "Poison Gem Proc!",
                        colour = G.C.GREEN
                    }
                end
            end
        end
    end
}