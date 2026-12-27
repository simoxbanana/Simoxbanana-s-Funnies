
local function sim_is_two_fives(scoring_hand)
    if not scoring_hand or #scoring_hand ~= 2 then
        return false
    end
    local fives = 0
    for _, playing_card in ipairs(scoring_hand) do
        if playing_card:get_id() == 5 then
            fives = fives + 1
        end
    end
    return fives == 2
end

local function sim_both_have_red_seal(scoring_hand)
    if not sim_is_two_fives(scoring_hand) then
        return false
    end
    for _, playing_card in ipairs(scoring_hand) do
        if playing_card.seal ~= "Red" then
            return false
        end
    end
    return true
end

SMODS.Joker{ --FIVE FIVE
    key = "fivefive",
    config = {
        extra = {
            repetitions0 = 2,
            pb_bonus_e5f2c914 = 5.5
        }
    },
    loc_txt = {
        ['name'] = 'FIVE FIVE',
        ['text'] = {
            [1] = 'When played hand is exactly two 5s, apply {C:attention}Red{} Seal on them',
            [2] = 'After scoring, if both 5s already had {C:attention}Red{} Seal, permanently grant them {C:blue}+5.5{} Chips'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 8,
        y = 0
    },
    display_size = {
        w = 71 * 1,
        h = 95 * 1
    },
    cost = 5,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sim_sim_jokers"] = true },

    calculate = function(self, card, context)
        if context.before and not context.blueprint and sim_is_two_fives(context.scoring_hand) then
            local applied_any = false
            for _, playing_card in ipairs(context.scoring_hand) do
                if playing_card.seal ~= "Red" then
                    applied_any = true
                    local target = playing_card
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            if target and not target.REMOVED then
                                target:set_seal("Red", true, true)
                                target:juice_up(0.3, 0.3)
                            end
                            return true
                        end
                    }))
                end
            end
            if applied_any then
                return {
                    message = "NEW MEME 55?",
                    colour = G.C.ORANGE
                }
            end
        end

        if context.repetition and context.cardarea == G.play and sim_is_two_fives(context.scoring_hand) then
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound("sim_fivefive")
                    return true
                end
            }))
            return {
                repetitions = (card.ability and card.ability.extra and card.ability.extra.repetitions0) or 2,
                message = localize('k_again_ex')
            }
        end

        if context.after and context.cardarea == G.jokers and not context.blueprint and sim_both_have_red_seal(context.scoring_hand) then
            local bonus = (card.ability and card.ability.extra and card.ability.extra.pb_bonus_e5f2c914) or 5.5
            local targets = {}
            for _, playing_card in ipairs(context.scoring_hand) do
                if playing_card and not playing_card.REMOVED then
                    targets[#targets + 1] = playing_card
                end
            end

            G.E_MANAGER:add_event(Event({
                func = function()
                    for _, target in ipairs(targets) do
                        if target and not target.REMOVED then
                            target.ability.perma_bonus = (target.ability.perma_bonus or 0) + bonus
                            target:juice_up(0.3, 0.3)
                        end
                    end
                    play_sound("sim_fivefive")
                    return true
                end
            }))

            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.CHIPS
            }
        end
    end
}

--FIVE FIVE
--FIVE FIVE
--FIVE FIVE
--FIVE FIVE
--FIVE FIVE