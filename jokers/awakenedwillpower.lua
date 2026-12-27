
SMODS.Joker{ --Awakened Willpower
    key = "awakenedwillpower",
    config = {
        extra = {
            hands_change = '2',
            discards_change = '2',
            repetitions0 = 1,
            repetitions = 3,
            chips0 = 50,
            mult0 = 25
        }
    },
    loc_txt = {
        ['name'] = 'Awakened Willpower',
        ['text'] = {
            [1] = '\"Wake.\"',
            [2] = '{C:blue}+2 Hands{}, {C:red}+2 Discards{}',
            [3] = 'Retrigger all scored {C:enhanced}Enhanced{} cards once',
            [4] = 'Grants the following effects for Suits:',
            [5] = '{C:clubs}Clubs:{} {C:blue}+50{} Chips per card played',
            [6] = '{C:diamonds}Diamonds:{} Retrigger first played card three times',
            [7] = '{C:hearts}Hearts:{} {C:red}+25{} Mult per card held in hand',
            [8] = '{C:spades}Spades:{} Create a random {C:attention}Negative Joker{} if',
            [9] = 'all cards scored are of this suit'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 6,
        y = 5
    },
    display_size = {
        w = 71 * 0.8, 
        h = 95 * 0.6
    },
    cost = 23,
    rarity = 4,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_sim_jokers"] = true },
    in_pool = function(self, args)
        return (
            not args 
            or args.source ~= 'sho' and args.source ~= 'buf' and args.source ~= 'jud' and args.source ~= 'sou' 
            or args.source == 'rif' or args.source == 'rta' or args.source == 'uta' or args.source == 'wra'
        )
        and true
    end,
    
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play  then
            if (function()
                local enhancements = SMODS.get_enhancements(context.other_card)
                for k, v in pairs(enhancements) do
                    if v then
                        return true
                    end
                end
                return false
            end)() then
                return {
                    repetitions = 1,
                    message = localize('k_again_ex')
                }
            elseif (context.other_card:is_suit("Diamonds") and context.other_card == context.scoring_hand[1]) then
                return {
                    repetitions = 3,
                    message = localize('k_again_ex')
                }
            end
        end
        if context.cardarea == G.jokers and context.joker_main  then
            if (function()
                local count = 0
                for _, playing_card in pairs(context.scoring_hand or {}) do
                    if playing_card:is_suit("Spades") then
                        count = count + 1
                    end
                end
                return count == #context.scoring_hand
            end)() then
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
                return {
                    message = created_joker and localize('k_plus_joker') or nil
                }
            elseif (function()
                local count = 0
                for _, playing_card in pairs(context.full_hand or {}) do
                    if playing_card:is_suit("Clubs") then
                        count = count + 1
                    end
                end
                return count == #context.full_hand
            end)() then
                return {
                    chips = 50
                }
            end
        end
        if context.individual and context.cardarea == G.hand and not context.end_of_round  then
            if context.other_card:is_suit("Hearts") then
                return {
                    mult = 25
                }
            end
        end
    end,
    
    add_to_deck = function(self, card, from_debuff)
        G.GAME.round_resets.hands = G.GAME.round_resets.hands + 2
        G.GAME.round_resets.discards = G.GAME.round_resets.discards + 2
    end,
    
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.round_resets.hands = G.GAME.round_resets.hands - 2
        G.GAME.round_resets.discards = G.GAME.round_resets.discards - 2
    end
}

local check_for_buy_space_ref = G.FUNCS.check_for_buy_space
G.FUNCS.check_for_buy_space = function(card)
    if card.config.center.key == "j_sim_awakenedwillpower" then -- ignore slot limit when bought
        return true
    end
    return check_for_buy_space_ref(card)
end

local can_select_card_ref = G.FUNCS.can_select_card
G.FUNCS.can_select_card = function(e)
    	if e.config.ref_table.config.center.key == "j_sim_awakenedwillpower" then
        		e.config.colour = G.C.GREEN
        		e.config.button = "use_card"
    	else
        		can_select_card_ref(e)
    	end
end