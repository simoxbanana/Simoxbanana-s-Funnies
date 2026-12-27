--poop
local function sim_is_dormant_willpower(card)
    return card
        and card.config
        and card.config.center
        and card.config.center.key == 'j_sim_dormantwillpower'
end

local function sim_get_highlighted_dormant()
    if not (G.jokers and G.jokers.highlighted and #G.jokers.highlighted > 0) then
        return nil
    end
    for _, joker in ipairs(G.jokers.highlighted) do
        if sim_is_dormant_willpower(joker) then
            return joker
        end
    end
    return nil
end

local function sim_get_hand_targets()
    local targets = {}
    if G.hand and G.hand.highlighted then
        for i = 1, #G.hand.highlighted do
            local c = G.hand.highlighted[i]
            if c and not c.REMOVED then
                targets[#targets + 1] = c
            end
        end
    end
    return targets
end

SMODS.Consumable {
    key = 'greatskeletonhand',
    set = 'manifestational',
    pos = { x = 2, y = 0 },
    loc_txt = {
        name = 'Great Skeleton Hand',
        text = {
            [1] = 'Immediately awakens Dormant Willpower.',
            [2] = 'Alternatively, apply Skeleton Blessing to (up to) 3 cards of your choice.'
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
        local dormant_joker = sim_get_highlighted_dormant()
        local targets = sim_get_hand_targets()
        local has_hand_targets = #targets > 0 and #targets <= 3

        if dormant_joker and not has_hand_targets then
            local saved_edition = dormant_joker.edition

            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('timpani')
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))

            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.5,
                func = function()
                    if G.jokers then
                        G.jokers:unhighlight_all()
                    end

                    if dormant_joker and not dormant_joker.REMOVED then
                        if dormant_joker.ability then
                            dormant_joker.ability.eternal = nil
                        end
                        dormant_joker.eternal = nil
                        dormant_joker:start_dissolve(nil, true)
                    end

                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.35,
                        func = function()
                            local awakened = SMODS.add_card({
                                set = 'Joker',
                                area = G.jokers,
                                key = 'j_sim_awakenedwillpower'
                            })
                            if awakened and saved_edition then
                                awakened:set_edition(saved_edition, true)
                            end
                            return true
                        end
                    }))
                    return true
                end
            }))
            delay(0.6)
        elseif has_hand_targets and not dormant_joker then
            local count = #targets
            local denom = count - 0.998

            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('tarot1')
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))

            for i = 1, count do
                local target_card = targets[i]
                local percent = denom ~= 0 and (1.15 - (i - 0.999) / denom * 0.3) or 1
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.15,
                    func = function()
                        if target_card and not target_card.REMOVED then
                            target_card:flip()
                            play_sound('card1', percent)
                            target_card:juice_up(0.3, 0.3)
                        end
                        return true
                    end
                }))
            end

            delay(0.2)

            for i = 1, count do
                local target_card = targets[i]
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.1,
                    func = function()
                        if target_card and not target_card.REMOVED then
                            target_card:set_seal('sim_skeletonblessing', nil, true)
                        end
                        return true
                    end
                }))
            end

            for i = 1, count do
                local target_card = targets[i]
                local percent = denom ~= 0 and (0.85 + (i - 0.999) / denom * 0.3) or 1
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.15,
                    func = function()
                        if target_card and not target_card.REMOVED then
                            target_card:flip()
                            play_sound('tarot2', percent, 0.6)
                            target_card:juice_up(0.3, 0.3)
                        end
                        return true
                    end
                }))
            end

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
        local has_dormant = sim_get_highlighted_dormant() ~= nil
        local hand_count = (G.hand and G.hand.highlighted and #G.hand.highlighted) or 0
        local has_hand_targets = hand_count > 0 and hand_count <= 3

        return (has_dormant and not has_hand_targets) or (has_hand_targets and not has_dormant)
    end
}