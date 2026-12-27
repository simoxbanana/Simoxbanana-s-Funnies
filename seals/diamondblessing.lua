
SMODS.Seal {
    key = 'diamondblessing',
    pos = { x = 3, y = 0 },
    config = {
        extra = {
            xmult0_min = NaN,
            xmult0_max = 1.65
        }
    },
    badge_colour = HEX('000000'),
    loc_txt = {
        name = 'Diamond Blessing',
        label = 'Diamond Blessing',
        text = {
            [1] = 'When scored, applies a random amount of {X:red,C:white}XMult{}',
            [2] = '(ranging from {X:red,C:white}x0.75{} to {X:red,C:white}x1.65{})'
        }
    },
    atlas = 'CustomSeals',
    unlocked = true,
    discovered = true,
    no_collection = false,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            return {
                Xmult = pseudorandom('RANGE:0.75|1.65', 0.75, 1.65)
            }
        end
    end
}