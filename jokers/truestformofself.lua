
SMODS.Joker{ --Truest Form of Self
    key = "truestformofself",
    config = {
        extra = {
		    anim_timer = 0,
            anim_frame = 0,
            frame_count = 48,
            frame_delay = 0.33,
            hands_change = '3',
            discards_change = '3',
            hand_size_increase = '5',
            play_size_increase = '20',
            discard_size_increase = '20',
            mod_probability0 = 3,
            joker_slots0 = 1,
            dollars0 = 2
        }
    },
    loc_txt = {
        ['name'] = 'Truest Form of Self',
        ['text'] = {
            [1] = '\"Show them the You that you are.\"',
            [2] = 'Passively grants {C:blue}+3 Hands{}, {C:red}+3 Discards{} and {C:attention}+5 Hand Size{}',
            [3] = 'Triples all listed probabilities (similar to Oops! All 6s)',
            [4] = 'Every Blind, create a random {C:attention}Negative Joker{} and a random {C:attention}Negative Consumable{}',
            [5] = 'Every Boss Blind, create an {C:attention}additional Joker Slot{}',
            [6] = 'Allows you to {C:blue}Play{} and {C:red}Discard{} up to {C:attention}25 Cards{}',
            [7] = 'Passively grants the effects of {C:attention}Showman{} and {C:attention}Splash{}'
        },
        ['unlock'] = {
            [1] = '...'
        }
    },
    pos = {
        x = 0,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 100,
    rarity = "sim_primordial",
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = false,
    discovered = false,
    atlas = 'Quattro',
    pools = { ["sim_sim_jokers"] = true },
    in_pool = function(self, args)
        return (
            not args 
            or args.source ~= 'sho' and args.source ~= 'buf' and args.source ~= 'jud' 
            or args.source == 'rif' or args.source == 'rta' or args.source == 'sou' or args.source == 'uta' or args.source == 'wra'
        )
        and true
    end,
    
    set_ability = function(self, card, initial)
        card:set_eternal(true)
    end,
	
	update = function(self, card, dt)
        if not card or not card.children or not card.ability or not card.ability.extra or not card.children.center then
            return end
        local extra = card.ability.extra
        extra.anim_timer = (extra.anim_timer or 0) + dt
        if extra.anim_timer >= extra.frame_delay then
            extra.anim_timer = extra.anim_timer - extra.frame_delay
            extra.anim_frame = ((extra.anim_frame or 0) + 1) % extra.frame_count
            card.children.center:set_sprite_pos({ x = extra.anim_frame, y = 0})
        end
    end,
    
    calculate = function(self, card, context)
        if context.mod_probability  then
            local numerator, denominator = context.numerator, context.denominator
            numerator = numerator * (3)
            return {
                numerator = numerator, 
                denominator = denominator
            }
        end
        if context.setting_blind  then
            if G.GAME.blind.boss then
                return {
                    func = function()
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "+"..tostring(1).." Joker Slot", colour = G.C.DARK_EDITION})
                        G.jokers.config.card_limit = G.jokers.config.card_limit + 1
                        return true
                    end
                }
            else
                return {
                    func = function()
                        
                        local created_joker = true
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                local joker_card = SMODS.add_card({ set = 'Joker' })
                                if joker_card then
                                    joker_card:set_edition("e_negative", true)
                                    
                                end
                                
                                return true
                            end
                        }))
                        
                        if created_joker then
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_joker'), colour = G.C.BLUE})
                        end
                        return true
                    end,
                    extra = {
                        func = function()
                            
                            for i = 1, 1 do
                                G.E_MANAGER:add_event(Event({
                                    trigger = 'after',
                                    delay = 0.4,
                                    func = function()
                                        if G.consumeables.config.card_limit > #G.consumeables.cards + G.GAME.consumeable_buffer then
                                            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                                        end
                                        
                                        play_sound('timpani')
                                        local sets = {'Tarot', 'Planet', 'Spectral'}
                                        local random_set = pseudorandom_element(sets, 'random_consumable_set')
                                        SMODS.add_card({ set = random_set, edition = 'e_negative', })                            
                                        card:juice_up(0.3, 0.5)
                                        return true
                                    end
                                }))
                            end
                            delay(0.6)
                            
                            if created_consumable then
                                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_consumable'), colour = G.C.PURPLE})
                            end
                            return true
                        end,
                        colour = G.C.PURPLE
                    }
                }
            end
        end
        
        if context.modify_scoring_hand and not context.blueprint then
            return {
                add_to_hand = true
            }
        end
    end,
    
    add_to_deck = function(self, card, from_debuff)
        G.GAME.round_resets.hands = G.GAME.round_resets.hands + 3
        G.GAME.round_resets.discards = G.GAME.round_resets.discards + 3
        G.hand:change_size(5)
        SMODS.change_play_limit(20)
        SMODS.change_discard_limit(20)
        -- Showman effect enabled (allow duplicate cards)
    end,
    
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.round_resets.hands = G.GAME.round_resets.hands - 3
        G.GAME.round_resets.discards = G.GAME.round_resets.discards - 3
        G.hand:change_size(-5)
        SMODS.change_play_limit(-20)
        SMODS.change_discard_limit(-20)
        -- Showman effect disabled
    end
}

local check_for_buy_space_ref = G.FUNCS.check_for_buy_space
G.FUNCS.check_for_buy_space = function(card)
    if card.config.center.key == "j_sim_truestformofself" then -- ignore slot limit when bought
        return true
    end
    return check_for_buy_space_ref(card)
end

local can_select_card_ref = G.FUNCS.can_select_card
G.FUNCS.can_select_card = function(e)
    	if e.config.ref_table.config.center.key == "j_sim_truestformofself" then
        		e.config.colour = G.C.GREEN
        		e.config.button = "use_card"
    	else
        		can_select_card_ref(e)
    	end
end 
      
local smods_showman_ref = SMODS.showman
function SMODS.showman(card_key)
    if next(SMODS.find_card("j_sim_truestformofself")) then
        return true
    end
    return smods_showman_ref(card_key)
end