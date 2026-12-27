
SMODS.Consumable {
    key = 'soulforge',
    set = 'manifestational',
    pos = { x = 1, y = 0 },
    loc_txt = {
        name = 'Soulforge',
        text = {
            [1] = 'Manifests the truest forms of some Jokers.',
            [2] = 'Delve deeper and you may find which ones.',
            [3] = 'I left a file for you, disciple of Jimbo. Find it.'
        }
    },
    cost = 22,
    unlocked = false,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'CustomConsumables',
    use = function(self, card, area, copier)
        local used_card = copier or card
        if #G.jokers.highlighted > 0 and G.jokers.highlighted[1].config.center.key == "j_sim_simoxbanana" then
            local target_joker = G.jokers.highlighted[1]
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('timpani')
                    local new_joker = SMODS.add_card({ set = 'Joker', key = 'j_sim_immortalsimoxbanana' })
                    if new_joker then
                    end
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            delay(0.6)
            
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('tarot1')
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            
            local _first_dissolve = nil
            G.E_MANAGER:add_event(Event({
                trigger = 'before',
                delay = 0.75,
                func = function()
                    if target_joker and not target_joker.REMOVED then
                        target_joker:start_dissolve(nil, _first_dissolve)
                        _first_dissolve = true
                    end
                    return true
                end
            }))
            delay(0.6)
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound("sim_primordialawakening")
                    SMODS.calculate_effect({message = "WAKE."}, card)
                    return true
                end,
            }))
        end
        if #G.jokers.highlighted > 0 and G.jokers.highlighted[1].config.center.key == "j_sim_isshinashina" then
            local target_joker = G.jokers.highlighted[1]
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('timpani')
                    local new_joker = SMODS.add_card({ set = 'Joker', key = 'j_sim_ultimateisshin' })
                    if new_joker then
                    end
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            delay(0.6)
            
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('tarot1')
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            
            local _first_dissolve = nil
            G.E_MANAGER:add_event(Event({
                trigger = 'before',
                delay = 0.75,
                func = function()
                    if target_joker and not target_joker.REMOVED then
                        target_joker:start_dissolve(nil, _first_dissolve)
                        _first_dissolve = true
                    end
                    return true
                end
            }))
            delay(0.6)
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound("sim_primordialawakening")
                    SMODS.calculate_effect({message = "WAKE."}, card)
                    return true
                end,
            }))
        end
        if #G.jokers.highlighted > 0 and G.jokers.highlighted[1].config.center.key == "j_sim_flimsyrod" then
            local target_joker = G.jokers.highlighted[1]
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('timpani')
                    local new_joker = SMODS.add_card({ set = 'Joker', key = 'j_sim_masterlinerod' })
                    if new_joker then
                    end
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            delay(0.6)
            
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('tarot1')
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            
            local _first_dissolve = nil
            G.E_MANAGER:add_event(Event({
                trigger = 'before',
                delay = 0.75,
                func = function()
                    if target_joker and not target_joker.REMOVED then
                        target_joker:start_dissolve(nil, _first_dissolve)
                        _first_dissolve = true
                    end
                    return true
                end
            }))
            delay(0.6)
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound("sim_primordialawakening")
                    SMODS.calculate_effect({message = "WAKE."}, card)
                    return true
                end,
            }))
        end
        if #G.jokers.highlighted > 0 and G.jokers.highlighted[1].config.center.key == "j_sim_samtheusbartholomuelslimqauriosenivesquire" then
            local target_joker = G.jokers.highlighted[1]
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('timpani')
                    local new_joker = SMODS.add_card({ set = 'Joker', key = 'j_sim_tier0slime' })
                    if new_joker then
                    end
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            delay(0.6)
            
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('tarot1')
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            
            local _first_dissolve = nil
            G.E_MANAGER:add_event(Event({
                trigger = 'before',
                delay = 0.75,
                func = function()
                    if target_joker and not target_joker.REMOVED then
                        target_joker:start_dissolve(nil, _first_dissolve)
                        _first_dissolve = true
                    end
                    return true
                end
            }))
            delay(0.6)
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound("sim_primordialawakening")
                    SMODS.calculate_effect({message = "WAKE."}, card)
                    return true
                end,
            }))
        end
        if #G.jokers.highlighted > 0 and G.jokers.highlighted[1].config.center.key == "j_sim_awakenedwillpower" then
            local target_joker = G.jokers.highlighted[1]
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('timpani')
                    local new_joker = SMODS.add_card({ set = 'Joker', key = 'j_sim_truestformofself' })
                    if new_joker then
                    end
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            delay(0.6)
            
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('tarot1')
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            
            local _first_dissolve = nil
            G.E_MANAGER:add_event(Event({
                trigger = 'before',
                delay = 0.75,
                func = function()
                    if target_joker and not target_joker.REMOVED then
                        target_joker:start_dissolve(nil, _first_dissolve)
                        _first_dissolve = true
                    end
                    return true
                end
            }))
            delay(0.6)
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound("sim_primordialawakening")
                    SMODS.calculate_effect({message = "WAKE."}, card)
                    return true
                end,
            }))
        end
    end,
    can_use = function(self, card)
        return (#G.jokers.highlighted > 0 and G.jokers.highlighted[1].config.center.key == "j_sim_simoxbanana") or (#G.jokers.highlighted > 0 and G.jokers.highlighted[1].config.center.key == "j_sim_isshinashina") or (#G.jokers.highlighted > 0 and G.jokers.highlighted[1].config.center.key == "j_sim_flimsyrod") or (#G.jokers.highlighted > 0 and G.jokers.highlighted[1].config.center.key == "j_sim_kingslime") or (#G.jokers.highlighted > 0 and G.jokers.highlighted[1].config.center.key == "j_sim_awakenedwillpower")
    end
}