
SMODS.Joker{ --Mark: Balance
    key = "markbalance",
    config = {
        extra = {
        }
    },
    loc_txt = {
        ['name'] = 'Mark: Balance',
        ['text'] = {
            [1] = 'Passively grants the boons of the Plasma Deck'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 1,
        y = 5
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 7,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_sim_jokers"] = true },
    
    calculate = function(self, card, context)
        if context.final_scoring_step and context.cardarea == G.jokers then
            local current_chips = to_big(hand_chips or 0)
            local current_mult = to_big(mult or 0)
            local avg = (current_chips + current_mult) / 2
            local chip_delta = avg - current_chips
            local mult_delta = avg - current_mult

            return {
                chip_mod = chip_delta,
                mult_mod = mult_delta,
                message = localize('k_balanced') or 'BALANCED.',
                colour = G.C.PURPLE
            }
        end
    end
}