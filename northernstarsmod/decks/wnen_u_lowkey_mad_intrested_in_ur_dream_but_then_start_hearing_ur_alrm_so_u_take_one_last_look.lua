
SMODS.Back {
    key = 'wnen_u_lowkey_mad_intrested_in_ur_dream_but_then_start_hearing_ur_alrm_so_u_take_one_last_look',
    pos = { x = 1, y = 0 },
    config = {
        vouchers = { "v_hone" , "v_blank" , "v_antmatter" },
    },
    loc_txt = {
        name = 'wnen u lowkey mad intrested in ur dream but then start hearing ur alrm so u take one last look',
        text = {
            [1] = '{X:edition,C:white}idk{}',
            [2] = ''
        },
    },
    unlocked = true,
    discovered = true,
    no_collection = false,
    atlas = 'CustomDecks',
    apply = function(self, back)
        G.GAME.starting_params.dollars = G.GAME.starting_params.dollars +20
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('timpani')
                local new_joker = SMODS.add_card({ set = 'Joker', key = 'j_adream' })
                if new_joker then
                    new_joker:set_edition("e_negative", true)
                    new_joker:add_sticker('eternal', true)
                end
                return true
            end
        }))
        for i = 1, math.min(2, G.consumeables.config.card_limit - #G.consumeables.cards) do
            G.E_MANAGER:add_event(Event({
                func = function()
                    
                    play_sound('timpani')
                    SMODS.add_card({ set = 'Spectral', key = 'c_myfirstm_adream'
                    })
                    return true
                end
            }))
        end
    end
}