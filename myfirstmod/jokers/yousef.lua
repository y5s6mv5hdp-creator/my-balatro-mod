
SMODS.Joker{ --yousef
    key = "yousef",
    config = {
        extra = {
            xmult0 = 10000000,
            odds = 4,
            emult0 = 1.5,
            levels0 = 5,
            odds2 = 4
        }
    },
    loc_txt = {
        ['name'] = 'yousef',
        ['text'] = {
            [1] = '{C:tarot}{}{C:planet}{C:planet}{}{}is{} THAT',
            [2] = '{C:blue}YOUSEF{} GAIN  10',
            [3] = '{C:red}{X:red,C:white',
            [4] = '{}xmult{} every round{X:red,C:red',
            [5] = '}{}?',
            [6] = ''
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 0,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 5,
    rarity = "myfirstm_arabic",
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["myfirstm_myfirstm_jokers"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        local new_numerator, new_denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'j_myfirstm_yousef')
        local new_numerator2, new_denominator2 = SMODS.get_probability_vars(card, 1, card.ability.extra.odds2, 'j_myfirstm_yousef')
        return {vars = {new_numerator, new_denominator, new_numerator2, new_denominator2}}
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if true then
                return {
                    Xmult = 10000000,
                    message = "HAHAHAHAHAHAHA"
                    ,
                    func = function()
                        if SMODS.pseudorandom_probability(card, 'group_0_52e1456d', 1, card.ability.extra.odds, 'j_myfirstm_yousef', false) then
                            SMODS.calculate_effect({e_mult = 1.5}, card)
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "HUH", colour = G.C.DARK_EDITION})
                        end
                        return true
                    end
                }
            end
        end
        if context.setting_blind  then
            if true then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        play_sound("arabic_ringtone")
                        SMODS.calculate_effect({message = "lol"}, card)
                        return true
                    end,
                }))
                local temp_played = 0
                local temp_order = math.huge
                local target_hand
                for hand, value in pairs(G.GAME.hands) do 
                    if value.played > temp_played and value.visible then
                        temp_played = value.played
                        temp_order = value.order
                        target_hand = hand
                    elseif value.played == temp_played and value.visible then
                        if value.order < temp_order then
                            temp_order = value.order
                            target_hand = hand
                        end
                    end
                end
                
                level_up_hand(card, target_hand, true, 5)
                return {
                    message = "LV UP"
                }
            end
        end
    end
}

local check_for_buy_space_ref = G.FUNCS.check_for_buy_space
G.FUNCS.check_for_buy_space = function(card)
    if card.config.center.key == "j_myfirstm_yousef" then -- ignore slot limit when bought
        return true
    end
    return check_for_buy_space_ref(card)
end

local can_select_card_ref = G.FUNCS.can_select_card
G.FUNCS.can_select_card = function(e)
    	if e.config.ref_table.config.center.key == "j_myfirstm_yousef" then
        		e.config.colour = G.C.GREEN
        		e.config.button = "use_card"
    	else
        		can_select_card_ref(e)
    	end
end