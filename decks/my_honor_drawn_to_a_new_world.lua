
SMODS.Back {
    key = 'my_honor_drawn_to_a_new_world',
    pos = { x = 0, y = 0 },
    config = {
        vouchers = { "v_overstock_norm" , "v_overstock_plus" },
        consumables = {"c_magician","c_magician"},
        no_interest = true,
    },
    loc_txt = {
        name = 'My Honor Drawn To A New World',
        text = {
            [1] = 'Spawn with {C:attention}SimoxBanana Joker{} and {C:red}-4{} Joker Slots,',
            [2] = 'Earn no {C:attention}Interest{}',
            [3] = 'Every Boss Blind Clear, gain an {C:attention}additional Joker Slot{}',
            [4] = 'Start with {C:rare}both Overstocks{} and {C:tarot}2 Magicians{}'
        },
    },
    unlocked = true,
    discovered = true,
    no_collection = false,
    atlas = 'CustomDecks',
    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and G.GAME.blind and G.GAME.blind.boss then
            G.GAME.starting_params.joker_slots = G.GAME.starting_params.joker_slots + 1
            G.E_MANAGER:add_event(Event({
                func = function()
                    if G.jokers then
                        G.jokers.config.card_limit = G.jokers.config.card_limit + 1
                    end
                    return true
                end
            }))
        end
    end,
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('timpani')
                if #G.jokers.cards + G.GAME.joker_buffer < G.jokers.config.card_limit then
                    G.GAME.joker_buffer = G.GAME.joker_buffer + 1
                    local new_joker = SMODS.add_card({ set = 'Joker', key = 'j_sim_simoxbanana' })
                    if new_joker then
                    end
                    G.GAME.joker_buffer = 0
                end
                return true
            end
        }))
        G.GAME.starting_params.joker_slots = G.GAME.starting_params.joker_slots - 4
    end
}