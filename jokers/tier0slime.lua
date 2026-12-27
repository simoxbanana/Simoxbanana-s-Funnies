local destroy_messages = {
    "Destroyed.",
    "Begone.",
    "We both know how this ends.",
    "What do you have to show for yourself?",
	"Like the ones before you.",
	"It's time.",
	"You made this decision long ago.",
	"You can't back out of this deal.",
}

SMODS.Joker{ --Tier 0 Slime
    key = "tier0slime",
    config = {
        extra = {
		    anim_timer = 0,
            anim_frame = 0,
            frame_count = 113,
            frame_delay = 0.42,
            destruction = 2,
            destructionretrigger = 0,
            xmult0 = 2,
            odds = 3,
            odds2 = 3
        }
    },
    loc_txt = {
        ['name'] = 'Tier 0 Slime',
        ['text'] = {
            [1] = '\"BEGONE, LIKE THE EXPEDITIONERS BEFORE YOU.\"',
            [2] = 'Grants {X:red,C:white}X2{} Mult',
            [3] = 'Cards discarded have a {C:green}1 in 3 chance{} of being destroyed (cannot be modified)',
            [4] = 'Any joker has a {C:green}1 in 3 chance{} of being destroyed per Blind (cannot be modified)',
            [5] = 'Anytime a Card is destroyed, this Joker grants {X:blue,C:white}x0.25{} Chips',
            [6] = '(starts at {X:blue,C:white}x2{}, currently #1#)',
            [7] = 'Anytime a Joker is destroyed by this card, this Joker gains 1',
            [8] = 'retrigger on the first scoring card (currently #2#)'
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
    cost = 100,
    rarity = "sim_primordial",
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = false,
    discovered = false,
    atlas = 'TierZero',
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
        
        local new_numerator, new_denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'j_sim_tier0slime')
        local new_numerator2, new_denominator2 = SMODS.get_probability_vars(card, 1, card.ability.extra.odds2, 'j_sim_tier0slime')
        return {vars = {card.ability.extra.destruction, card.ability.extra.destructionretrigger, new_numerator, new_denominator, new_numerator2, new_denominator2}}
    end,
    
    set_ability = function(self, card, initial)
        card:set_eternal(true)
    end,
	
	update = function(self, card, dt)
        if not card or not card.children or not card.ability or not card.ability.extra or not card.children.center then
            return
        end
        local extra = card.ability.extra
        local frame_count = extra.frame_count or 1
        local frame_delay = extra.frame_delay or 0.58
        if frame_count <= 0 or frame_delay <= 0 then return end

        extra.anim_timer = (extra.anim_timer or 0) + (dt or 0)
        if extra.anim_timer >= frame_delay then
            extra.anim_timer = extra.anim_timer - frame_delay
            extra.anim_frame = ((extra.anim_frame or 0) + 1) % frame_count
            card.children.center:set_sprite_pos({ x = extra.anim_frame, y = 0 })
        end
    end,
    
calculate = function(self, card, context)
        if not context then return end

        if context.cardarea == G.jokers and context.joker_main then
            return {
                Xmult = 2,
                extra = {
                    x_chips = card.ability.extra.destruction,
                    colour = G.C.DARK_EDITION
                }
            }
        end

        if context.discard and context.other_card and not context.other_card.REMOVED then
            if pseudorandom('sim_tier0slime_discard') < (1 / card.ability.extra.odds) then
                card.ability.extra.destruction = (card.ability.extra.destruction or 2) + 0.25
                return {
                    message = pseudorandom_element(destroy_messages, pseudoseed('sim_tier0slime_msg')),
                    colour = G.C.RED,
                    remove = true
                }
            end
        end

        if context.setting_blind and not context.blueprint then
            if pseudorandom('sim_tier0slime_blind') < (1 / card.ability.extra.odds) then
                local destructable_jokers = {}
                if G.jokers and G.jokers.cards then
                    for _, joker in ipairs(G.jokers.cards) do
                        local is_eternal = (joker.ability and joker.ability.eternal) or false
                        if not is_eternal and SMODS.is_eternal then
                            is_eternal = SMODS.is_eternal(joker, card)
                        end
                        if joker ~= card and not is_eternal and not joker.getting_sliced then
                            table.insert(destructable_jokers, joker)
                        end
                    end
                end

                local target_joker = #destructable_jokers > 0 and pseudorandom_element(destructable_jokers, pseudoseed('destroy_joker')) or nil
                if target_joker then
                    target_joker.getting_sliced = true
                    card.ability.extra.destructionretrigger = (card.ability.extra.destructionretrigger or 0) + 1
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            if target_joker and not target_joker.REMOVED then
                                target_joker:start_dissolve({G.C.RED}, nil, 1.6)
                            end
                            return true
                        end
                    }))
                    card_eval_status_text(card, 'extra', nil, nil, nil, {message = pseudorandom_element(destroy_messages, pseudoseed('sim_tier0slime_msg')), colour = G.C.RED})
                end
            end
        end

        if context.repetition and context.cardarea == G.play then
            if (card.ability.extra.destructionretrigger or 0) > 0 and context.other_card == context.scoring_hand[1] then
                return {
                    repetitions = card.ability.extra.destructionretrigger,
                    message = localize('k_again_ex')
                }
            end
        end
    end
}

local check_for_buy_space_ref = G.FUNCS.check_for_buy_space
G.FUNCS.check_for_buy_space = function(card)
    if card.config.center.key == "j_sim_tier0slime" then -- ignore slot limit when bought
        return true
    end
    return check_for_buy_space_ref(card)
end

local can_select_card_ref = G.FUNCS.can_select_card
G.FUNCS.can_select_card = function(e)
    	if e.config.ref_table.config.center.key == "j_sim_tier0slime" then
        		e.config.colour = G.C.GREEN
        		e.config.button = "use_card"
    	else
        		can_select_card_ref(e)
    	end
end