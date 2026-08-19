
SMODS.Seal {
    key = 'redseal',
    pos = { x = 0, y = 0 },
    badge_colour = HEX('DC143C'),
    loc_txt = {
        name = 'red seal?',
        label = 'red seal?',
        text = {
            [1] = 'idk bro'
        }
    },
    atlas = 'CustomSeals',
    unlocked = true,
    discovered = true,
    no_collection = false,
    sound = { sound = "crumple1", per = 1.2, vol = 5 },
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            card.should_retrigger = true
            card.ability.seal.extra.retrigger_times =
            return {
                message = "haha again"
            }
        end
    end
}