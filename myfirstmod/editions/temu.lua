
SMODS.Shader({ key = 'flipped', path = 'flipped.fs' })

SMODS.Edition {
    key = 'temu',
    shader = 'flipped',
    config = {
        extra = {
            dollars0 = 5,
            echips0 = 1.1
        }
    },
    in_shop = true,
    apply_to_float = true,
    sound = { sound = "explosion1", per = 1.2, vol = 5 },
    disable_shadow = false,
    disable_base_shader = false,
    loc_txt = {
        name = 'temu',
        label = 'temu',
        text = {
            [1] = '{X:money,C:white}10${} every time this card is activated',
            [2] = ''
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
                
                func = function()
                    
                    local current_dollars = G.GAME.dollars
                    local target_dollars = G.GAME.dollars - 5
                    local dollar_value = target_dollars - current_dollars
                    ease_dollars(dollar_value)
                    card_eval_status_text(card, 'extra', nil, nil, nil, {message = "you need more", colour = G.C.MONEY})
                    return true
                end,
                extra = {
                    e_chips = 1.1,
                    colour = G.C.DARK_EDITION
                }
            }
        end
    end
}