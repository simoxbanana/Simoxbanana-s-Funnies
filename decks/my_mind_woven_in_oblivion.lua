
SMODS.Back {
    key = 'my_mind_woven_in_oblivion',
    pos = { x = 3, y = 0 },
    config = {
        extra = {
            shop_slots0 = 1,
            booster_slots0 = 1
        },
        vouchers = { "v_sim_lacerated_vision" , "v_sim_complete_vision" },
        consumables = {"c_sim_soulforge"},
    },
    loc_txt = {
        name = 'My Mind Woven in Oblivion',
        text = {
            [1] = 'Start with both {X:green,C:white}Vision Vouchers{} and {X:green,C:white}Soulforge{}',
            [2] = 'Shops are much more scarce, reducing their {C:attention}item amount{} by {C:attention}50%{}',
        },
    },
    unlocked = true,
    discovered = true,
    no_collection = false,
    atlas = 'CustomDecks',
    apply = function(self, back)
        return {
            
            G.E_MANAGER:add_event(Event({
                func = function()
                    
                    
                    change_shop_size(-1)
                    return true
                end
            })),
            extra = {
                
                G.E_MANAGER:add_event(Event({
                    func = function()
                        
                        
                        SMODS.change_booster_limit(-1)
                        return true
                    end
                })),
                colour = G.C.WHITE
            }
        }
    end
}