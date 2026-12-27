-- dev's note: tall women dm me 👀👀👀👀
SMODS.Joker{ --Immortal SimoxBanana
    key = "immortalsimoxbanana",
    config = {
        extra = {
            anim_timer = 0,
            anim_frame = 0,
            frame_count = 19,
            frame_delay = 0.95,
            hands_change = '3',
            triumph = 0,
            repetitions0 = 2,
            repetitions = 3,
            pb_bonus_882a4b6f = 10,
            pb_mult_15903905 = 4,
            dollars0 = 3,
            repetitions2 = 1,
            blind_size0 = 0.2,
            xchips0 = 2,
            xmult0 = 3,
            xmult = 2,
            levels0 = 3,
            var1 = 0
        }
    },
    loc_txt = {
        ['name'] = 'Immortal SimoxBanana',
        ['text'] = {
            [1] = '\"Do... what is necessary.\"',
            [2] = 'Passively grants {C:blue}+3 Hands{}',
            [3] = 'Any scoring {C:enhanced}Enhanced{} card is retriggered twice',
            [4] = 'Swap between Triumphs (stances) every Blind:',
            [5] = 'Motion: Retrigger first scoring card three times',
            [6] = 'Joy: {X:blue,C:white}x2{} Chips',
            [7] = 'Agape: All scored cards gain {C:blue}+10{} Chips and {C:red}+4{} Mult permanently',
            [8] = 'Vision: Create a random {C:attention}Negative Joker{} upon scoring',
            [9] = 'Soul: {X:red,C:white}x3{} Mult',
            [10] = 'Legacy: Blind requirement is reduced by 80%',
            [11] = 'Glory: Each scored card grants {C:money}$3{}',
            [12] = 'Forgiveness: Retrigger any {C:enhanced}Enhanced{} card an additional time',
            [13] = 'Ouroboros: {X:red,C:white}X2{} Mult and creates a random Negative {C:spectral}Spectral{} card upon scoring',
            [14] = 'Time: Upgrade played poker hand by three levels'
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
    cost = 199131524,
    rarity = "sim_primordial",
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = false,
    discovered = false,
    atlas = 'Immortal',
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
        return {vars = {card.ability.extra.triumph, card.ability.extra.var1}}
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
        local extra = card.ability.extra
        local triumph_val = tonumber(tostring(extra.triumph or 0)) or 0

        local function is_enhanced(target_card)
            if not target_card then return false end
            local enhancements = SMODS.get_enhancements(target_card)
            for _, v in pairs(enhancements) do
                if v then
                    return true
                end
            end
            return false
        end

        if context.repetition and context.cardarea == G.play then
            local reps = 0
            local enhanced = is_enhanced(context.other_card)

            if enhanced then
                reps = reps + (extra.repetitions0 or 2)
            end

            if context.other_card == context.scoring_hand[1] and triumph_val == 0 then
                reps = reps + (extra.repetitions or 3)
            end

            if triumph_val == 7 and enhanced then
                reps = reps + (extra.repetitions2 or 1)
            end

            if reps > 0 then
                return {
                    repetitions = reps,
                    message = localize('k_again_ex')
                }
            end
        end

        if context.individual and context.cardarea == G.play then
            if triumph_val == 2 then
                local bonus_chips = extra.pb_bonus_882a4b6f or 10
                local bonus_mult = extra.pb_mult_15903905 or 4
                context.other_card.ability.perma_bonus = (context.other_card.ability.perma_bonus or 0) + bonus_chips
                context.other_card.ability.perma_mult = (context.other_card.ability.perma_mult or 0) + bonus_mult
                return {
                    extra = { message = localize('k_upgrade_ex'), colour = G.C.CHIPS },
                    card = card
                }
            elseif triumph_val == 6 then
                local payout = extra.dollars0 or 3
                return {
                    func = function()
                        ease_dollars(payout)
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {
                            message = "+" .. tostring(payout),
                            colour = G.C.MONEY
                        })
                        return true
                    end
                }
            end
        end

        if context.setting_blind then
            local quotes = {
                [0] = "The Motion that I saw was my own.",
                [1] = "To live is to understand Joy.",
                [2] = "Evil shall be felled by Agape.",
                [3] = "Shift your Vision.",
                [4] = "To understand the Soul, you must understand your own.",
                [5] = "Carry your Legacy to the stars.",
                [6] = "The steps you take blaze with your Glory.",
                [7] = "To bear Forgiveness is to win.",
                [8] = "An Ouroboros of your mind, broken and dead.",
                [9] = "Let Time carry your dust to a new life."
            }
			
			G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound("sim_triumphstanceswap")
                    return true
                end
            }))

            if triumph_val == 5 then
                local mult_size = extra.blind_size0 or 0.2
                return {
                    message = quotes[5],
                    func = function()
                        if G.GAME.blind and G.GAME.blind.in_blind then
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {
                                message = "X" .. tostring(mult_size) .. " Blind Size",
                                colour = G.C.GREEN
                            })
                            G.GAME.blind.chips = G.GAME.blind.chips * mult_size
                            G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
                            G.HUD_blind:recalculate()
                        end
                        return true
                    end
                }
            elseif quotes[triumph_val] then
                return {
                    message = quotes[triumph_val]
                }
            end
        end

        if context.cardarea == G.jokers and context.joker_main then
            if triumph_val == 1 then
                return {
                    x_chips = extra.xchips0 or 2
                }
            elseif triumph_val == 3 then
                local created_joker = false
                if #G.jokers.cards + G.GAME.joker_buffer < G.jokers.config.card_limit then
                    created_joker = true
                    G.GAME.joker_buffer = G.GAME.joker_buffer + 1
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            local joker_card = SMODS.add_card({ set = 'Joker' })
                            if joker_card then
                                joker_card:set_edition("e_negative", true)
                            end
                            G.GAME.joker_buffer = 0
                            return true
                        end
                    }))
                end
                if created_joker then
                    return {
                        message = localize('k_plus_joker'),
                        colour = G.C.BLUE
                    }
                end
            elseif triumph_val == 4 then
                return {
                    Xmult = extra.xmult0 or 3
                }
            elseif triumph_val == 8 then
                local created_consumable = false
                if G.consumeables.config.card_limit > #G.consumeables.cards + G.GAME.consumeable_buffer then
                    created_consumable = true
                    G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.4,
                        func = function()
                            play_sound('timpani')
                            SMODS.add_card({ set = 'Spectral', edition = 'e_negative' })
                            card:juice_up(0.3, 0.5)
                            return true
                        end
                    }))
                    delay(0.6)
                end
                return {
                    Xmult = extra.xmult or 2,
                    extra = created_consumable and {
                        message = localize('k_plus_spectral'),
                        colour = G.C.SECONDARY_SET.Spectral
                    } or nil
                }
            elseif triumph_val == 9 then
                local target_hand = context.scoring_name or "High Card"
                local levels = extra.levels0 or 3
                level_up_hand(card, target_hand, true, levels)
                return {
                    message = localize('k_level_up_ex')
                }
            end
        end

        if context.end_of_round and context.game_over == false and context.main_eval then
            extra.triumph = pseudorandom('RANGE:0|9', 0, 9)
        end
    end,
    
    add_to_deck = function(self, card, from_debuff)
        G.GAME.round_resets.hands = G.GAME.round_resets.hands + 3
    end,
    
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.round_resets.hands = G.GAME.round_resets.hands - 3
    end
}

local check_for_buy_space_ref = G.FUNCS.check_for_buy_space
G.FUNCS.check_for_buy_space = function(card)
    if card.config.center.key == "j_sim_immortalsimoxbanana" then -- ignore slot limit when bought
        return true
    end
    return check_for_buy_space_ref(card)
end

local can_select_card_ref = G.FUNCS.can_select_card
G.FUNCS.can_select_card = function(e)
    if e.config.ref_table.config.center.key == "j_sim_immortalsimoxbanana" then
        e.config.colour = G.C.GREEN
        e.config.button = "use_card"
    else
        can_select_card_ref(e)
    end
end