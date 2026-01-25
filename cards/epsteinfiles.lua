SMODS.Joker {
    key = "epsteinfiles",
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    rarity = 3,
    atlas = "BrainrotJokers",
    pos = { x = 0, y = 0 },
    cost = 4,
    config = { extra = { Xmult = 2 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.Xmult } }
    end,
    update = function(self, card, dt)
        if not card.area or card.area ~= G.jokers then
            return
        end


        if G.playing_cards then
            for _, v in pairs(G.playing_cards) do
                v.sprite_facing = 'back'
                v.no_ui = true
            end
        end
        if G.consumeables then
            for _, v in pairs(G.consumeables.cards) do
                v.sprite_facing = 'back'
                v.no_ui = true
            end
        end
        if G.jokers then
            for _, v in pairs(G.jokers.cards) do
                if v == card then
                    v.sprite_facing = 'front'
                    v.no_ui = false
                else
                    v.sprite_facing = 'back'
                    v.no_ui = true
                end
            end
        end
    end,
    add_to_deck = function(self, card, from_debuff)
        for _, v in pairs(G.jokers.cards) do
            v.sprite_facing = 'back'
            v.no_ui = false
        end
        if G.consumeables then
            for _, v in pairs(G.consumeables.cards) do
                v.sprite_facing = 'back'
                v.no_ui = false
            end
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        -- Unhide cards
        for _, v in pairs(G.hand.cards) do
            v.sprite_facing = 'front'
            v.no_ui = false
        end
        for _, v in pairs(G.play.cards) do
            v.sprite_facing = 'front'
            v.no_ui = false
        end
        for _, v in pairs(G.discard.cards) do
            v.sprite_facing = 'front'
            v.no_ui = false
        end
        for _, v in pairs(G.jokers.cards) do
            v.sprite_facing = 'front'
            v.no_ui = false
        end
        if G.consumeables then
            for _, v in pairs(G.consumeables.cards) do
                v.sprite_facing = 'front'
                v.no_ui = false
            end
        end
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            return {
                x_mult = card.ability.extra.Xmult,
                card = card
            }
        end

    end


}
