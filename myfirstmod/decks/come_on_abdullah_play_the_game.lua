
SMODS.Back {
    key = 'come_on_abdullah_play_the_game',
    pos = { x = 0, y = 0 },
    config = {
        vouchers = { "v_overstock" , "v_grabber" , "v_wasteful" },
        consumables = {"c_fool"},
    },
    loc_txt = {
        name = 'come on abdullah play the game',
        text = {
            [1] = '{X:blue,C:white}1 hand{} and  {X:red,C:white}1 discard{} AND {X:tarot,C:white}2JOKERSLOTS{}'
        },
    },
    unlocked = true,
    discovered = true,
    no_collection = false,
    atlas = 'CustomDecks',
    apply = function(self, back)
        G.GAME.starting_params.hands = G.GAME.starting_params.hands + 1
        G.GAME.starting_params.hands = G.GAME.starting_params.hands + 1
        G.GAME.starting_params.joker_slots = G.GAME.starting_params.joker_slots + 2
    end
}