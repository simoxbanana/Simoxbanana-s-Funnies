
SMODS.Back {
    key = 'my_glory_spun_in_ruins',
    pos = { x = 1, y = 0 },
    config = {
        extra = {
            all_blinds_size0 = 2
        },
    },
    loc_txt = {
        name = 'My Glory Spun In Ruins',
        text = {
            [1] = '{C:red}Blind size {}is halved',
            [2] = 'Start with {C:attention}0 Consumable slots{}'
        },
    },
    unlocked = true,
    discovered = true,
    no_collection = false,
    atlas = 'CustomDecks',
    apply = function(self, back)
        G.GAME.starting_params.consumable_slots = G.GAME.starting_params.consumable_slots - 2
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.starting_params.ante_scaling = G.GAME.starting_params.ante_scaling / 2
                return true
            end
        }))
    end
}