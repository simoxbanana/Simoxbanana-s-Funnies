
SMODS.Consumable {
    key = 'thecoordinatesmind',
    set = 'manifestational',
    pos = { x = 3, y = 0 },
    loc_txt = {
        name = 'The Coordinates Mind',
        text = {
            [1] = 'Grants {C:attention}2 Double Tags{} and applies Mind Blessing to',
            [2] = '{C:attention}2 cards{} of your choice'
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
        if (to_big(#G.hand.highlighted) <= to_big(2) and to_big(#G.hand.highlighted) > to_big(0)) then
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('tarot1')
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            for i = 1, #G.hand.highlighted do
                local percent = 1.15 - (i - 0.999) / (#G.hand.highlighted - 0.998) * 0.3
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.15,
                    func = function()
                        G.hand.highlighted[i]:flip()
                        play_sound('card1', percent)
                        G.hand.highlighted[i]:juice_up(0.3, 0.3)
                        return true
                    end
                }))
            end
            delay(0.2)
            for i = 1, #G.hand.highlighted do
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.1,
                    func = function()
                        G.hand.highlighted[i]:set_seal("sim_mindblessing", nil, true)
                        return true
                    end
                }))
            end
            for i = 1, #G.hand.highlighted do
                local percent = 0.85 + (i - 0.999) / (#G.hand.highlighted - 0.998) * 0.3
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.15,
                    func = function()
                        G.hand.highlighted[i]:flip()
                        play_sound('tarot2', percent, 0.6)
                        G.hand.highlighted[i]:juice_up(0.3, 0.3)
                        return true
                    end
                }))
            end
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.2,
                func = function()
                    G.hand:unhighlight_all()
                    return true
                end
            }))
            delay(0.5)
            for t = 1, 2 do
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.15 * t,
                    func = function()
                        local tag = Tag('tag_double')
                        add_tag(tag)
                        play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                        attention_text({
                            text = "Created Tag!",
                            scale = 0.8,
                            hold = 0.8,
                            backdrop_colour = G.C.GREEN,
                            align = 'cm',
                            cover = used_card,
                            cover_colour = G.C.GREEN
                        })
                        return true
                    end
                }))
            end
        end
    end,
    can_use = function(self, card)
        return ((to_big(#G.hand.highlighted) <= to_big(2) and to_big(#G.hand.highlighted) > to_big(0)))
    end
}