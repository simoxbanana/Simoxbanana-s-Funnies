

SMODS.Joker{ --Ultimate Isshin
    key = "ultimateisshin",
    config = {
        extra = {
		    odds = 3,
		    anim_timer = 0,
            anim_frame = 0,
            frame_count = 145,
            frame_delay = 0.18,
            hands_change = '3',
            discards_change = '5',
            hand_size_increase = '10',
            chipsdiscard = 30,
            multdiscard = 0.5,
            deathblow = 3,
            repetitions = 1,
            xchips0 = 100,
            var1 = 0
        }
    },
    loc_txt = {
        ['name'] = 'Ultimate Isshin',
        ['text'] = {
            [1] = '\"Remember, Sekiro. Hesitation is defeat.\"',
            [2] = 'Passively grants {C:red}+5{} Discards and {C:attention}+10{} Hand size',
            [3] = 'Every time a card is scored, occasionally create a new one',
            [4] = 'For every card discarded, gain {C:blue}+30{} Chips and {X:red,C:white}X0.5{} Mult (resets on {C:attention}Ante Up{})',
            [5] = 'Prevents game-over three times, with the third time destroying this Joker',
            [6] = 'Grants {X:chips,C:white}x100{} Chips if you meet at least 80% of Blind Requirement'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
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
    cost = 11989141,
    rarity = "sim_primordial",
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = false,
    discovered = false,
    atlas = 'Ultimate',
    pools = { ["sim_sim_jokers"] = true },
    in_pool = function(self, args)
        return (
            not args 
            or args.source ~= 'sho' 
            or args.source == 'buf' or args.source == 'jud' or args.source == 'rif' or args.source == 'rta' or args.source == 'sou' or args.source == 'uta' or args.source == 'wra'
        )
        and true
    end,
    
    loc_vars = function(self, info_queue, card)
        
        local new_numerator, new_denominator = SMODS.get_probability_vars(card, 2, card.ability.extra.odds or 3, 'j_sim_ultimateisshin') 
        return {vars = {card.ability.extra.chipsdiscard, card.ability.extra.multdiscard, card.ability.extra.deathblow, card.ability.extra.var1, new_numerator, new_denominator}}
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
        if context.setting_blind  then
            if true then
                for i = 1, card.ability.extra.repetitions do
                    SMODS.calculate_effect({func = function()
                        local card_front = pseudorandom_element(G.P_CARDS, pseudoseed('add_card_hand'))
                        local base_card = create_playing_card({
                            front = card_front,
                            center = G.P_CENTERS.c_base
                        }, G.discard, true, false, nil, true)
                        
                        
                        
                        G.playing_card = (G.playing_card and G.playing_card + 1) or 1
                        base_card.playing_card = G.playing_card
                        table.insert(G.playing_cards, base_card)
                        
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                G.hand:emplace(base_card)
                                base_card:start_materialize()
                                SMODS.calculate_context({ playing_card_added = true, cards = { base_card } })
                                return true
                            end
                        }))
                    end}, card)
                    card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Added Card to Hand!", colour = G.C.GREEN})
                end
            end
        end
        if context.discard  then
            return {
                func = function()
                    card.ability.extra.chipsdiscard = (card.ability.extra.chipsdiscard) + 30
                    return true
                end,
                extra = {
                    func = function()
                        card.ability.extra.multdiscard = (card.ability.extra.multdiscard) + 0.5
                        return true
                    end,
                    colour = G.C.GREEN
                }
            }
        end
        if context.end_of_round and context.game_over and context.main_eval  then
            if to_big((card.ability.extra.deathblow or 0)) > to_big(1) then
                return {
                    saved = true,
                    message = localize('k_saved_ex'),
                    extra = {
                        func = function()
                            card.ability.extra.deathblow = math.max(0, (card.ability.extra.deathblow) - 1)
                            return true
                        end,
                        colour = G.C.RED
                    }
                }
            elseif to_big((card.ability.extra.var1 or 0)) <= to_big(1) then
                return {
                    saved = true,
                    message = localize('k_saved_ex'),
                    extra = {
                        func = function()
                            local target_joker = card
                            
                            if target_joker then
                                if target_joker.ability.eternal then
                                    target_joker.ability.eternal = nil
                                end
                                target_joker.getting_sliced = true
                                G.E_MANAGER:add_event(Event({
                                    func = function()
                                        target_joker:start_dissolve({G.C.RED}, nil, 1.6)
                                        return true
                                    end
                                }))
                                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed!", colour = G.C.RED})
                            end
                            return true
                        end,
                        colour = G.C.RED
                    }
                }
            end
        end
        if context.cardarea == G.jokers and context.joker_main  then
            if to_big(G.GAME.chips / G.GAME.blind.chips) >= to_big(0.8) then
                return {
                    x_chips = 100
                }
            else
                return {
                    chips = card.ability.extra.chipsdiscard,
                    extra = {
                        Xmult = card.ability.extra.multdiscard
                    }
                }
            end
        end
        if context.ante_change  then
            return {
                func = function()
                    card.ability.extra.chipsdiscard = 30
                    return true
                end,
                extra = {
                    func = function()
                        card.ability.extra.multdiscard = 0.5
                        return true
                    end,
                    colour = G.C.BLUE
                }
            }
        end
	
	    if context.individual and context.cardarea == G.play then
            if true then
                if SMODS.pseudorandom_probability(card, 'group_0_0db205e8', 2, card.ability.extra.odds, 'j_sim_ultimateisshin', false) then
                    local card_front = pseudorandom_element(G.P_CARDS, pseudoseed('add_card_hand'))
                    local base_card = create_playing_card({
                        front = card_front,
                        center = G.P_CENTERS.c_base
                    }, G.discard, true, false, nil, true)
                    
                    
                    
                    G.playing_card = (G.playing_card and G.playing_card + 1) or 1
                    local new_card = copy_card(base_card, nil, nil, G.playing_card)
                    
                    new_card:add_to_deck()
                    
                    G.deck.config.card_limit = G.deck.config.card_limit + 1
                    G.deck:emplace(new_card)
                    table.insert(G.playing_cards, new_card)
                    
                    base_card:remove()
                    
                    G.E_MANAGER:add_event(Event({
                        func = function() 
                            new_card:start_materialize()
                            return true
                        end
                    }))
                    card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Added Card!", colour = G.C.GREEN})
                end
            end
        end
    end,
    
    add_to_deck = function(self, card, from_debuff)
        G.GAME.round_resets.discards = G.GAME.round_resets.discards + 5
        G.hand:change_size(10)
    end,
    
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.round_resets.discards = G.GAME.round_resets.discards - 5
        G.hand:change_size(-10)
    end
}

local check_for_buy_space_ref = G.FUNCS.check_for_buy_space
G.FUNCS.check_for_buy_space = function(card)
    if card.config.center.key == "j_sim_ultimateisshin" then -- ignore slot limit when bought
        return true
    end
    return check_for_buy_space_ref(card)
end

local can_select_card_ref = G.FUNCS.can_select_card
G.FUNCS.can_select_card = function(e)
    	if e.config.ref_table.config.center.key == "j_sim_ultimateisshin" then
        		e.config.colour = G.C.GREEN
        		e.config.button = "use_card"
    	else
        		can_select_card_ref(e)
    	end
end