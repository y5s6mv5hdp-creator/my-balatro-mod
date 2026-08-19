
SMODS.Consumable {
    key = 'isthatyousef',
    set = 'Spectral',
    pos = { x = 1, y = 0 },
    config = { 
        extra = {
            odds = 100   
        } 
    },
    loc_txt = {
        name = 'IS THAT YOUSEF',
        text = {
            [1] = '1 in 100 chance to give you {X:legendary,C:white}yousef',
            [2] = '{}'
        }
    },
    cost = 3,
    unlocked = true,
    discovered = true,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'CustomConsumables',
    use = function(self, card, area, copier)
        local used_card = copier or card
        if SMODS.pseudorandom_probability(card, 'group_0_ca3a8c85', 1, card.ability.extra.odds, 'j_northern_isthatyousef', false) then
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('timpani')
                    local new_joker = SMODS.add_card({ set = 'Joker', key = 'j_yousef' })
                    if new_joker then
                        new_joker:set_edition("e_negative", true)
                    end
                    used_card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            delay(0.6)
            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "OH MY GOD!!!!!!!!!", colour = G.C.SECONDARY_SET.Tarot})
        end
    end,
    can_use = function(self, card)
        return true
    end
}