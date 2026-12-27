
SMODS.Joker{ --Mimoumai
    key = "mimoumai",
    config = {
        extra = {
            check = 2
        }
    },
    loc_txt = {
        ['name'] = 'Mimoumai',
        ['text'] = {
            [1] = 'Copies the ability of whichever Joker is in the {C:attention}[#1#]{} position',
            [2] = '(resets every round)'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 9,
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
        
        return {vars = {card.ability.extra.check}}
    end,
	
	set_ability = function(self, card, initial, delay_sprites)
        local count = (G.jokers and G.jokers.cards) and #G.jokers.cards or 0
        card.ability.extra.check = (count >= 2) and math.random(2, count) or 2
    end,
    
    calculate = function(self, card, context)
        if context.setting_blind then
            return {
            G.E_MANAGER:add_event(Event({
                func = function()
				    play_sound("sim_mimoumaiproc")
                    local count = (G.jokers and G.jokers.cards) and #G.jokers.cards or 0
                    card.ability.extra.check = (count >= 2) and math.random(2, count) or 2
                    return true
                end
            }))
		}
    end
        
        local target_joker = nil
		local slot = card.ability.extra.check
		if G.jokers and G.jokers.cards and type(slot) == "number" then
		  	 target_joker = G.jokers.cards[slot]
		end
        
        if target_joker == card then
            target_joker = nil
        end
		
		if not target_joker == card then
            return
        end
        
		if context.repetition then
		    local ret = SMODS.blueprint_effect(card, target_joker, context)
			if type(ret) == "table" and type(ret.repetitions) == "number" and ret.repitions then
		    return ret
			end
			return
		end
		
        local ret = SMODS.blueprint_effect(card, target_joker, context)
        if ret then
            SMODS.calculate_effect(ret, card)
        end
    end
}