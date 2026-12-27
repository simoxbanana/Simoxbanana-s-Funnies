
SMODS.Joker{ --The joker who doesnt like ANYTHING
    key = "thejokerwhodoesntlikeanything",
    config = {
        extra = {
            chips0 = 100,
            mult0 = 10
        }
    },
    loc_txt = {
        ['name'] = 'The joker who doesnt like ANYTHING',
        ['text'] = {
            [1] = '{C:blue}+100{} Chips and {C:red}+10{} Mult if alone,',
            [2] = 'self destructs otherwise'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 9,
        y = 3
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 6,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_sim_jokers"] = true },
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if to_big(#G.jokers.cards) == to_big(1) then
                return {
                    chips = 100,
                    extra = {
                        mult = 10
                    }
                }
            elseif to_big(#G.jokers.cards) >= to_big(2) then
                local target_joker = card
                
                if target_joker then
                    target_joker.getting_sliced = true
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            target_joker:start_dissolve({G.C.RED}, nil, 1.6)
                            return true
                        end
                    }))
                    card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed!", colour = G.C.RED})
                end
            end
        end
    end
}