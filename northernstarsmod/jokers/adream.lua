
SMODS.Joker{ --A DREAM
    key = "adream",
    config = {
        extra = {
            xchips0 = 1.5,
            mult0 = 10
        }
    },
    loc_txt = {
        ['name'] = 'A DREAM',
        ['text'] = {
            [1] = 'dont forget',
            [2] = ''
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 1,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 6,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["northern_myfirstm_jokers"] = true },
    
    set_ability = function(self, card, initial)
        card:add_sticker('perishable', true)
    end,
    
    calculate = function(self, card, context)
        if context.setting_blind  then
            return {
                func = function()
                    
                    for i = 1, 1 do
                        G.E_MANAGER:add_event(Event({
                            trigger = 'after',
                            delay = 0.4,
                            func = function()
                                if G.consumeables.config.card_limit > #G.consumeables.cards + G.GAME.consumeable_buffer then
                                    G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                                end
                                
                                play_sound('timpani')
                                SMODS.add_card({ set = 'Spectral', edition = 'e_negative', key = 'c_myfirstm_adream'})                            
                                card:juice_up(0.3, 0.5)
                                return true
                            end
                        }))
                    end
                    delay(0.6)
                    
                    if created_consumable then
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_spectral'), colour = G.C.SECONDARY_SET.Spectral})
                    end
                    return true
                end
            }
        end
        if context.cardarea == G.jokers and context.joker_main  then
            local cards_to_copy = {}
            for i, c in ipairs(context.full_hand) do
                table.insert(cards_to_copy, c)
            end
            for i, source_card in ipairs(cards_to_copy) do
                G.playing_card = (G.playing_card and G.playing_card + 1) or 1
                local copied_card = copy_card(source_card, nil, nil, G.playing_card)
                copied_card:add_to_deck()
                G.deck.config.card_limit = G.deck.config.card_limit + 1
                table.insert(G.playing_cards, copied_card)
                G.hand:emplace(copied_card)
                playing_card_joker_effects({true})
                G.E_MANAGER:add_event(Event({
                    func = function() 
                        copied_card:start_materialize()
                        return true
                    end
                }))
            end
            local available_jokers = {}
            for i, joker in ipairs(G.jokers.cards) do
                table.insert(available_jokers, joker)
            end
            local target_joker = #available_jokers > 0 and pseudorandom_element(available_jokers, pseudoseed('copy_joker')) or nil
            
            if target_joker and #G.jokers.cards + G.GAME.joker_buffer < G.jokers.config.card_limit then
                G.GAME.joker_buffer = G.GAME.joker_buffer + 1
                G.E_MANAGER:add_event(Event({
                    func = function()
                        local copied_joker = copy_card(target_joker, nil, nil, nil, target_joker.edition and target_joker.edition.negative)
                        
                        copied_joker:add_to_deck()
                        G.jokers:emplace(copied_joker)
                        G.GAME.joker_buffer = 0
                        return true
                    end
                }))
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "copy", colour = G.C.GREEN})
            end
            return {
                message = "copy",
                extra = {
                    x_chips = 1.5,
                    message = "...",
                    colour = G.C.DARK_EDITION,
                    extra = {
                        mult = 10,
                        message = "???"
                    }
                }
            }
        end
    end
}