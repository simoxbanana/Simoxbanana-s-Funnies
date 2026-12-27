
SMODS.Consumable {
    key = 'flameofscars',
    set = 'manifestational',
    pos = { x = 4, y = 0 },
    loc_txt = {
        name = 'Flame of Scars',
        text = {
            [1] = 'Applies {C:attention}Flame Blessing{} and ranks up cards twice (up to 3)'
        }
    },
    cost = 10,
    unlocked = true,
    discovered = true,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'CustomConsumables',
    use = function(self, card, area, copier)
        local used_card = copier or card
        local targets = {}
        if G.hand and G.hand.highlighted then
            for i = 1, #G.hand.highlighted do
                targets[#targets + 1] = G.hand.highlighted[i]
            end
        end

        if #targets > 0 and #targets <= 3 then
            local count = #targets
            local denom = (count - 0.998)

            local function queue_flips(flip_back, sound_key, volume)
                for i = 1, count do
                    local target_card = targets[i]
                    local base = flip_back and 0.85 or 1.15
                    local sign = flip_back and 1 or -1
                    local percent = denom ~= 0 and (base + sign * (i - 0.999) / denom * 0.3) or 1
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.15,
                        func = function()
                            if target_card and not target_card.REMOVED then
                                target_card:flip()
                                if volume then
                                    play_sound(sound_key, percent, volume)
                                else
                                    play_sound(sound_key, percent)
                                end
                                target_card:juice_up(0.3, 0.3)
                            end
                            return true
                        end
                    }))
                end
            end

            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('tarot1')
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            queue_flips(false, 'card1')
            delay(0.2)
            for i = 1, count do
                local target_card = targets[i]
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.1,
                    func = function()
                        if target_card and not target_card.REMOVED then
                            assert(SMODS.modify_rank(target_card, 2))
                        end
                        return true
                    end
                }))
            end
            queue_flips(true, 'tarot2', 0.6)
            delay(0.3)

            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('tarot1')
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            queue_flips(false, 'card1', 0.6)
            delay(0.2)
            for i = 1, count do
                local target_card = targets[i]
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.1,
                    func = function()
                        if target_card and not target_card.REMOVED then
                            target_card:set_seal("sim_flameblessing", nil, true)
                        end
                        return true
                    end
                }))
            end
            queue_flips(true, 'tarot2', 0.6)

            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.2,
                func = function()
                    if G.hand then
                        G.hand:unhighlight_all()
                    end
                    return true
                end
            }))
            delay(0.5)
        end
    end,
    can_use = function(self, card)
        return ((to_big(#G.hand.highlighted) <= to_big(3) and to_big(#G.hand.highlighted) > to_big(0)))
    end
}