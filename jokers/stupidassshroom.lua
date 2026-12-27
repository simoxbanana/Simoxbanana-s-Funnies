
SMODS.Joker{ --stupid ass shroom
    key = "stupidassshroom",
    config = {
        extra = {
        }
    },
    loc_txt = {
        ['name'] = 'stupid ass shroom',
        ['text'] = {
            [1] = 'Transforms all scoring cards in first played hand',
            [2] = 'in {C:attention}Drooled{} cards'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 7,
        y = 1
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 3,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_sim_jokers"] = true },
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if G.GAME.current_round.hands_played == 0 then
                local scored_card = context.other_card
                G.E_MANAGER:add_event(Event({
                    func = function()
                        
                        scored_card:set_ability(G.P_CENTERS.m_sim_drooled)
                        card_eval_status_text(scored_card, 'extra', nil, nil, nil, {message = "DURRRRRRRR", colour = G.C.ORANGE})
                        return true
                    end
                }))
                G.E_MANAGER:add_event(Event({
                    func = function()
                        play_sound("sim_drool")
                        
                        return true
                    end,
                }))
            end
        end
    end
}