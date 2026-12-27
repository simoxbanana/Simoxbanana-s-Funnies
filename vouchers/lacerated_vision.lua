
SMODS.Voucher {
    key = 'lacerated_vision',
    pos = { x = 0, y = 0 },
    config = { 
        extra = {
            item_rate0 = 0.5
        } 
    },
    loc_txt = {
        name = 'Lacerated Vision',
        text = {
            [1] = '{X:green,C:white}Manifestational{} cards will appear slightly more frequently.'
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
    atlas = 'CustomVouchers',
    redeem = function(self, card)
        return {
            
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.GAME.manifestational_rate = G.GAME.manifestational_rate + 0.5               
                    return true
                end
            }))
        }
    end
}