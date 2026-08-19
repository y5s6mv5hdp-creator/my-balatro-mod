
SMODS.Enhancement {
    key = 'temu2',
    pos = { x = 0, y = 0 },
    config = {
        extra = {
            xchips0 = 1.5,
            xmult0 = 1.5
        }
    },
    loc_txt = {
        name = 'temu 2',
        text = {
            [1] = 'is {X:money,C:white}temu',
            [2] = '{}'
        }
    },
    atlas = 'CustomEnhancements',
    any_suit = true,
    replace_base_card = false,
    no_rank = false,
    no_suit = false,
    always_scores = true,
    unlocked = true,
    discovered = true,
    no_collection = false,
    weight = 5,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            return {
                x_chips = 1.5,
                extra = {
                    Xmult = 1.5
                }
            }
        end
    end
}