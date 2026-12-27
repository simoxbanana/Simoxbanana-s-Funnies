
SMODS.Joker{ --SimoxBanana
    key = "simoxbanana",
    config = {
        extra = {
            chipsadd = 50,
            xmult0 = 3,
            repetitions0 = 1
        }
    },
    loc_txt = {
        ['name'] = 'SimoxBanana',
        ['text'] = {
            [1] = '\"I LOVE FLUSHES!!!\"',
            [2] = 'Grants the following effects:',
            [3] = 'When hand played is {C:attention}any type of Flush{}, gain',
            [4] = '{X:red,C:white}X3{} Mult',
            [5] = 'Any {C:attention}Lucky{} card is retriggered once',
            [6] = '{C:blue}+#1#{} Chips, increases by {C:blue}+5{} permanently per {C:planet}Planet{} card used',
            [7] = '(increased to {C:blue}+10{} instead if {C:planet}Planet{} card used is Jupiter, Neptune,',
            [8] = 'Ceres or Eris)'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 5,
        y = 5
    },
    display_size = {
        w = 71 * 2.22, 
        h = 95 * 0.44
    },
    cost = 21,
    rarity = 4,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_sim_jokers"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {card.ability.extra.chipsadd}}
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if (next(context.poker_hands["Flush"]) or next(context.poker_hands["Straight Flush"]) or next(context.poker_hands["Flush House"]) or next(context.poker_hands["Flush Five"])) then
                return {
                    Xmult = 3,
                    extra = {
                        chips = card.ability.extra.chipsadd,
                        colour = G.C.CHIPS
                    }
                }
            else
                return {
                    chips = card.ability.extra.chipsadd
                }
            end
        end
        if context.repetition and context.cardarea == G.play  then
            if SMODS.get_enhancements(context.other_card)["m_lucky"] == true then
                return {
                    repetitions = 1,
                    message = localize('k_again_ex')
                }
            end
        end
        if context.using_consumeable  then
            if (context.consumeable and context.consumeable.ability.set == 'Planet' and context.consumeable.config.center.key == 'c_ceres' or context.consumeable and context.consumeable.ability.set == 'Planet' and context.consumeable.config.center.key == 'c_jupiter' or context.consumeable and context.consumeable.ability.set == 'Planet' and context.consumeable.config.center.key == 'c_neptune' or context.consumeable and context.consumeable.ability.set == 'Planet' and context.consumeable.config.center.key == 'c_eris') then
                return {
                    func = function()
                        card.ability.extra.chipsadd = (card.ability.extra.chipsadd) + 10
                        return true
                    end
                }
            elseif context.consumeable and context.consumeable.ability.set == 'Planet' then
                return {
                    func = function()
                        card.ability.extra.chipsadd = (card.ability.extra.chipsadd) + 5
                        return true
                    end
                }
            end
        end
    end
}

local check_for_buy_space_ref = G.FUNCS.check_for_buy_space
G.FUNCS.check_for_buy_space = function(card)
    if card.config.center.key == "j_sim_simoxbanana" then -- ignore slot limit when bought
        return true
    end
    return check_for_buy_space_ref(card)
end

local can_select_card_ref = G.FUNCS.can_select_card
G.FUNCS.can_select_card = function(e)
    	if e.config.ref_table.config.center.key == "j_sim_simoxbanana" then
        		e.config.colour = G.C.GREEN
        		e.config.button = "use_card"
    	else
        		can_select_card_ref(e)
    	end
end