
SMODS.Seal {
    key = 'flameblessing',
    pos = { x = 2, y = 0 },
    config = {
        extra = {
            chips0 = 50,
            mult0 = 10,
            xmult0 = 1.5,
            check = 1
        }
    },
    badge_colour = HEX('FF4500'),
    loc_txt = {
        name = 'Flame Blessing',
        label = 'Flame Blessing',
        text = {
            [1] = 'When scored, grants a random {C:dark_edition}Edition{} effect'
        }
    },
    atlas = 'CustomSeals',
    unlocked = true,
    discovered = true,
    no_collection = false,
    loc_vars = function(self, info_queue, card)
        local extra = card and card.ability and card.ability.seal and card.ability.seal.extra or self.config.extra
        return { vars = { extra.check } }
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            local extra = card.ability.seal.extra
            local roll = pseudorandom('sim_flameblessing', 1, 3)
            extra.check = roll

            if roll == 1 then
                return { chips = extra.chips0 or 50 }
            elseif roll == 2 then
                return { mult = extra.mult0 or 10 }
            else
                return { x_mult = extra.xmult0 or 1.5 }
            end
        end
    end
}