
SMODS.Seal {
    key = 'mindblessing',
    pos = { x = 1, y = 0 },
    config = {
        extra = {
            odds = 4
        }
    },
    badge_colour = HEX('e3b9ea'),
    loc_txt = {
        name = 'Mind Blessing',
        label = 'Mind Blessing',
        text = {
            [1] = 'When held in hand, has a {C:green}#1# in #4#{} to',
            [2] = 'create a random tag'
        }
    },
    atlas = 'CustomSeals',
    unlocked = true,
    discovered = true,
    no_collection = false,
    loc_vars = function(self, info_queue, card)
        return {vars = {}}
    end,
    calculate = function(self, card, context)
        if context.cardarea == G.hand and context.main_scoring then
            if SMODS.pseudorandom_probability(card, 'group_0_334a841c', 1, card.ability.seal.extra.odds, 'j_sim_mindblessing', false) then
                SMODS.calculate_effect({func = function()
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            local selected_tag = pseudorandom_element(G.P_TAGS, pseudoseed("create_tag")).key
                            local tag = Tag(selected_tag)
                            if tag.name == "Orbital Tag" then
                                local _poker_hands = {}
                                for k, v in pairs(G.GAME.hands) do
                                    if v.visible then
                                        _poker_hands[#_poker_hands + 1] = k
                                    end
                                end
                                tag.ability.orbital_hand = pseudorandom_element(_poker_hands, "jokerforge_orbital")
                            end
                            tag:set_ability()
                            add_tag(tag)
                            play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                            return true
                        end
                    }))
                    return true
                end}, card)
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Created Tag!", colour = G.C.GREEN})
            end
        end
    end
}