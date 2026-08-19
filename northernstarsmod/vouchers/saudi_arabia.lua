
SMODS.Voucher {
    key = 'saudi_arabia',
    pos = { x = 0, y = 0 },
    config = { 
        extra = {
            dollars0 = 10
        } 
    },
    loc_txt = {
        name = 'saudi arabia',
        text = {
            [1] = '{X:money,C:white}10${} every round',
            [2] = ''
        },
        unlock = {
            [1] = 'Unlocked by default.'
        }
    },
    cost = 10,
    unlocked = true,
    discovered = true,
    no_collection = false,
    can_repeat_soul = false,
    atlas = 'CustomVouchers',
    calculate = function(self, card, context)
        if context.setting_blind then
            return {
                
                func = function()
                    
                    local current_dollars = G.GAME.dollars
                    local target_dollars = G.GAME.dollars + 10
                    local dollar_value = target_dollars - current_dollars
                    ease_dollars(dollar_value, true)
                    card_eval_status_text(card, 'extra', nil, nil, nil, {message = "$10", colour = G.C.MONEY})
                    return true
                end
            }
        end
    end, 
    draw = function(self, card, layer)
        if (layer == 'card' or layer == 'both') and card.sprite_facing == 'front' and (card.config.center.discovered or card.bypass_discovery_center) then
            card.children.center:draw_shader('negative', nil, card.ARGS.send_to_shader)
            card.children.center:draw_shader('negative_shine', nil, card.ARGS.send_to_shader)
        end
    end,
}