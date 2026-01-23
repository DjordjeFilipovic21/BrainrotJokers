SMODS.Joker {
    key = "lockedinalien",
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    rarity = 1,
    atlas = "BrainrotJokers",
    pos = { x = 2, y = 0 },
    cost = 4,
    config = { extra = { odds = 10} },
    loc_vars = function(self, info_queue, card)
        return { vars = { G.GAME.probabilities.normal * 1, card.ability.extra.odds, card.ability.extra.mult } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                message = 'Nothing lol',
                colour = G.C.RED,
                card = card
            }
        end
    end
}
