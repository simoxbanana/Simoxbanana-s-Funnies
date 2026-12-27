
SMODS.Joker{ --Masterline Rod
    key = "masterlinerod",
    config = {
        extra = {
            anim_timer = 0,
            anim_frame = 0,
            frame_count = 19,
            frame_delay = 0.58,
            xchips0 = 1.75,
            odds = 6,
            xmult0 = 2,
            odds2 = 3,
            chips0 = 300,
            odds3 = 2
        }
    },
    loc_txt = {
        ['name'] = 'Masterline Rod',
        ['text'] = {
            [1] = '\"No catch is too strong for the Masterline...\"',
            [2] = 'Grants {X:chips,C:white}x1.75{} Chips on all hands',
            [3] = 'Copies the ability of the first, second and third Joker every hand scored',
            [4] = 'Each card scored has a {C:green}1 in 6 chance{} of becoming Ascended and granting {X:red,C:white}X2{} Mult',
            [5] = 'Each Boss Blind {C:green}has a 1 in 3 chance{} of being nullified (cannot be modified)',
            [6] = 'Each card scored {C:green}has a 1 in 2 chance{} of granting {C:blue}+300{} Chips (cannot be modified)'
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
    atlas = 'Masterline',
    pools = { ["sim_sim_jokers"] = true },
    in_pool = function(self, args)
        return (
            not args
            or args.source ~= 'sho' and args.source ~= 'buf' and args.source ~= 'jud'
            or args.source == 'rif' or args.source == 'rta' or args.source == 'sou' or args.source == 'uta' or args.source == 'wra'
        )
        and true
    end,

    loc_vars = function(self, info_queue, card)
        local extra = card.ability.extra
        local new_numerator, new_denominator = SMODS.get_probability_vars(card, 1, extra.odds, 'j_sim_masterlinerod')
        local new_numerator2, new_denominator2 = SMODS.get_probability_vars(card, 1, extra.odds2, 'j_sim_masterlinerod')
        local new_numerator3, new_denominator3 = SMODS.get_probability_vars(card, 1, extra.odds3, 'j_sim_masterlinerod')
        return {vars = {new_numerator, new_denominator, new_numerator2, new_denominator2, new_numerator3, new_denominator3}}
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
        local extra = card.ability.extra

        if context.cardarea == G.jokers and context.joker_main then
            return {
                x_chips = extra.xchips0 or 1.75
            }
        end

        if context.individual and context.cardarea == G.play then
            if SMODS.pseudorandom_probability(card, 'group_0_db2607f8', 1, extra.odds, 'j_sim_masterlinerod', false) then
                local scored_card = context.other_card
                G.E_MANAGER:add_event(Event({
                    func = function()
                        if scored_card and G.P_CENTERS.m_sim_ascended then
                            scored_card:set_ability(G.P_CENTERS.m_sim_ascended)
                            card_eval_status_text(scored_card, 'extra', nil, nil, nil, {message = "Card Modified!", colour = G.C.ORANGE})
                        end
                        return true
                    end
                }))
                SMODS.calculate_effect({ x_mult = extra.xmult0 or 2 }, card)
            end

            if SMODS.pseudorandom_probability(card, 'group_0_1c35dad0', 1, extra.odds3, 'j_sim_masterlinerod', false) then
            G.E_MANAGER:add_event(Event({
            func = function()
            play_sound('sim_choppedmasterline', 1, 1.5)
            return true
        end
    }))
    return { chips = extra.chips0 or 300 }
end

        if context.setting_blind then
            if G.GAME.blind and G.GAME.blind.boss then
                if SMODS.pseudorandom_probability(card, 'group_0_f4b72f62', 1, extra.odds2, 'j_sim_masterlinerod', true) then
                    SMODS.calculate_effect({func = function()
                        if G.GAME.blind and G.GAME.blind.boss and not G.GAME.blind.disabled then
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    G.GAME.blind:disable()
                                    play_sound('timpani')
                                    return true
                                end
                            }))
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('ph_boss_disabled'), colour = G.C.GREEN})
                        end
                        return true
                    end}, card)
                end
            end
        end

        if G.jokers and G.jokers.cards then
            for idx = 1, 3 do
                local target_joker = G.jokers.cards[idx]
                if target_joker and target_joker ~= card then
                    local ret = SMODS.blueprint_effect(card, target_joker, context)
                    if ret then
                        SMODS.calculate_effect(ret, card)
                    end
                end
            end
        end
    end
end	
}

local check_for_buy_space_ref = G.FUNCS.check_for_buy_space
G.FUNCS.check_for_buy_space = function(card)
    if card.config.center.key == "j_sim_masterlinerod" then -- ignore slot limit when bought
        return true
    end
    return check_for_buy_space_ref(card)
end

local can_select_card_ref = G.FUNCS.can_select_card
G.FUNCS.can_select_card = function(e)
    if e.config.ref_table.config.center.key == "j_sim_masterlinerod" then
        e.config.colour = G.C.GREEN
        e.config.button = "use_card"
    else
        can_select_card_ref(e)
    end
end