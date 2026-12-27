SMODS.Rarity {
    key = "primordial",
    pools = {
        ["Joker"] = true
    },
    default_weight = 0,
    badge_colour = HEX('f8ffba'),
    loc_txt = {
        name = "Primordial"
    },
    get_weight = function(self, weight, object_type)
        return weight
    end,
}