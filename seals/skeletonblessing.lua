
SMODS.Seal {
    key = 'skeletonblessing',
    pos = { x = 0, y = 0 },
    badge_colour = HEX('98FB98'),
    loc_txt = {
        name = 'Skeleton Blessing',
        label = 'Skeleton Blessing',
        text = {
            [1] = 'Retriggers twice if scored',
            [2] = 'during final hand'
        }
    },
    atlas = 'CustomSeals',
    unlocked = true,
    discovered = true,
    no_collection = false,
    sound = { sound = "slice1", per = 1.2, vol = 0.4 },
    config = { extra = { repetitions = 2 } },
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play and G.GAME.current_round.hands_left == 0 then
            return {
                message = localize('k_again_ex'),
                repetitions = card.ability.seal.extra.repetitions,
                card = card
            }
        end
    end
}