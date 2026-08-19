SMODS.Rarity {
    key = "arabic",
    pools = {
        ["Joker"] = true
    },
    default_weight = 0.208,
    badge_colour = HEX('f8e71c'),
    loc_txt = {
        name = "arabic"
    },
    get_weight = function(self, weight, object_type)
        return weight
    end,
}