
SMODS.Booster {
    key = 'temu',
    loc_txt = {
        name = "temu",
        text = {
            [1] = 'shop like a {X:money,C:white}MILLIONAIRE{}'
        },
        group_name = "myfirstm_boosters"
    },
    config = { extra = 6, choose = 3 },
    atlas = "CustomBoosters",
    pos = { x = 0, y = 0 },
    kind = 'temu',
    draw_hand = true,
    discovered = true,
    loc_vars = function(self, info_queue, card)
        local cfg = (card and card.ability) or self.config
        return {
            vars = { cfg.choose, cfg.extra }
        }
    end,
    create_card = function(self, card, i)
        return {
            set = "Joker",
            edition = "e_myfirstm_temu",
            area = G.pack_cards,
            skip_materialize = true,
            soulable = true,
            key_append = "myfirstm_temu"
        }
    end,
    ease_background_colour = function(self)
        ease_colour(G.C.DYN_UI.MAIN, HEX("666666"))
        ease_background_colour({ new_colour = HEX('666666'), special_colour = HEX("666666"), contrast = 2 })
    end,
    particles = function(self)
        -- No particles for joker packs
        end,
    }
    