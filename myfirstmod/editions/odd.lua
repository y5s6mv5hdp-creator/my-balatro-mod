
SMODS.Shader({ key = 'laminated', path = 'laminated.fs' })

SMODS.Edition {
    key = 'odd',
    shader = 'laminated',
    config = {
        extra = {
            hypermult_n0 = 1.5,
            hypermult_arrows0 = 1
        }
    },
    in_shop = true,
    weight = 7.75,
    apply_to_float = true,
    badge_colour = HEX('ffffff'),
    sound = { sound = "crumple1", per = 1.2, vol = 5 },
    disable_shadow = true,
    disable_base_shader = false,
    loc_txt = {
        name = 'odd',
        label = 'odd',
        text = {
            [1] = '{X:tarot,C:white}???',
            [2] = '{}'
        }
    },
    unlocked = true,
    discovered = true,
    no_collection = false,
    get_weight = function(self)
        return G.GAME.edition_rate * self.weight
    end,
    
    calculate = function(self, card, context)
        if (context.pre_joker or (context.main_scoring and context.cardarea == G.play)) then
            return {
                hypermult = {
                    1,
                    1.5
                }
            }
        end
    end
}