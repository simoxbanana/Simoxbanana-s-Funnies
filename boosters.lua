
--why cant jokerforge code this correctly :broken_heart:
SMODS.Booster {
    key = 'simoxian_pack',
    loc_txt = {
        name = "Simoxian Pack",
        text = {
            [1] = 'Get ANY SimoxBanana Joker! (1 out of 3)'
        },
        group_name = "sim_boosters"
    },
    config = { extra = 3, choose = 1 },
    cost = 7,
    atlas = "CustomBoosters",
    pos = { x = 0, y = 0 },
    discovered = true,
    loc_vars = function(self, info_queue, card)
        local cfg = (card and card.ability) or self.config
        return {
            vars = { cfg.choose, cfg.extra }
        }
    end,
create_card = function(self, card, i)
        local weights = {
            1.5,
            0.8,
            0.5,
            0.05,
            0.005
        }
        local rarities = {
            1,
            2,
            3,
            4,
            "sim_primordial"
        }

        local total_weight = 0
        for _, weight in ipairs(weights) do
            total_weight = total_weight + weight
        end

        local random_value = pseudorandom('sim_simoxian_pack_card') * total_weight
        local cumulative_weight = 0
        local selected_index = 1
        for j, weight in ipairs(weights) do
            cumulative_weight = cumulative_weight + weight
            if random_value <= cumulative_weight then
                selected_index = j
                break
            end
        end

        local target_rarity = rarities[selected_index]

        local matching_keys = {}
        local pool = G.P_CENTER_POOLS["sim_sim_jokers"] or {}
        for _, center in ipairs(pool) do
            if center.rarity == target_rarity and (center.unlocked ~= false) then
                if not G.GAME.used_jokers[center.key] or next(find_joker("Showman")) then
                    matching_keys[#matching_keys + 1] = center.key
                end
            end
        end

        local chosen_key = pseudorandom_element(matching_keys, pseudoseed('sim_simoxian_pack_pick'))

        return {
            set = "Joker",
            key = chosen_key,
            area = G.pack_cards,
            skip_materialize = true,
            soulable = false,
            key_append = "sim_simoxian_pack"
        }
    end,
    particles = function(self)
        -- No particles for joker packs
        end,
    }
    
    
    SMODS.Booster {
        key = 'conjuring_paths',
        loc_txt = {
            name = "Conjuring Paths",
            text = {
                [1] = 'Grants a Manifestational card of your choice. (1 out of 2)'
            },
            group_name = "sim_boosters"
        },
        config = { extra = 2, choose = 1 },
        cost = 15,
        weight = 0.75,
        atlas = "CustomBoosters",
        pos = { x = 1, y = 0 },
        select_card = "consumeables",
        discovered = true,
        loc_vars = function(self, info_queue, card)
            local cfg = (card and card.ability) or self.config
            return {
                vars = { cfg.choose, cfg.extra }
            }
        end,
        create_card = function(self, card, i)
            local weights = {
                0.4,
                0.05,
                1,
                1,
                1
            }
            local total_weight = 0
            for _, weight in ipairs(weights) do
                total_weight = total_weight + weight
            end
            local random_value = pseudorandom('sim_conjuring_paths_card') * total_weight
            local cumulative_weight = 0
            local selected_index = 1
            for j, weight in ipairs(weights) do
                cumulative_weight = cumulative_weight + weight
                if random_value <= cumulative_weight then
                    selected_index = j
                    break
                end
            end
            if selected_index == 1 then
                return {
                    key = "c_sim_greatskeletonhand",
                    set = "Tarot",
                    area = G.pack_cards,
                    skip_materialize = true,
                    soulable = true,
                    key_append = "sim_conjuring_paths"
                }
            elseif selected_index == 2 then
                return {
                    key = "c_sim_soulforge",
                    set = "manifestational",
                    area = G.pack_cards,
                    skip_materialize = true,
                    soulable = true,
                    key_append = "sim_conjuring_paths"
                }
            elseif selected_index == 3 then
                return {
                    key = "c_sim_crowndiamond",
                    set = "Tarot",
                    area = G.pack_cards,
                    skip_materialize = true,
                    soulable = true,
                    key_append = "sim_conjuring_paths"
                }
            elseif selected_index == 4 then
                return {
                    key = "c_sim_thecoordinatesmind",
                    set = "Tarot",
                    area = G.pack_cards,
                    skip_materialize = true,
                    soulable = true,
                    key_append = "sim_conjuring_paths"
                }
            elseif selected_index == 5 then
                return {
                    key = "c_sim_flameofscars",
                    set = "Tarot",
                    area = G.pack_cards,
                    skip_materialize = true,
                    soulable = true,
                    key_append = "sim_conjuring_paths"
                }
            end
        end,
        particles = function(self)
            G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
                timer = 0.015,
                scale = 0.2,
                initialize = true,
                lifespan = 1,
                speed = 1.1,
                padding = -1,
                attach = G.ROOM_ATTACH,
                colours = { G.C.WHITE, lighten(G.C.PURPLE, 0.4), lighten(G.C.PURPLE, 0.2), lighten(G.C.GOLD, 0.2) },
                fill = true
            })
            G.booster_pack_sparkles.fade_alpha = 1
            G.booster_pack_sparkles:fade(1, 0)
        end,
    }
    