
SMODS.Voucher {
    key = 'complete_vision',
    pos = { x = 1, y = 0 },
    config = { 
        extra = {
            item_rate0 = 1
        } 
    },
    loc_txt = {
        name = 'Complete Vision',
        text = {
            [1] = '{X:green,C:white}Manifestational{} cards will appear more frequently.'
        },
        unlock = {
            [1] = 'Unlocked by default.'
        }
    },
    cost = 10,
    unlocked = true,
    discovered = false,
    no_collection = false,
    can_repeat_soul = false,
    requires = {'v_sim_lacerated_vision'},
    atlas = 'CustomVouchers',
    redeem = function(self, card)
        return {
            
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.GAME.manifestational_rate = G.GAME.manifestational_rate + 1               
                    return true
                end
            }))
        }
    end
}