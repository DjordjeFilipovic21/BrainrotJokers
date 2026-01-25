SMODS.Joker {
    key = "lockedinalien",
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    rarity = 2,
    atlas = "BrainrotJokers",
    pos = { x = 2, y = 0 },
    cost = 4,
    config = { extra = { odds = 10 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { G.GAME.probabilities.normal * 1, card.ability.extra.odds } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local random_mult = pseudorandom('lockedinalien_mult', 5, 15)
            local random_chips = pseudorandom('lockedinalien_chips', 50, 150)
            local random_xmult = pseudorandom('lockedinalien_xmult', 5, 15) / 10

            -- First message - chips
            card_eval_status_text(card, 'extra', nil, nil, nil, {
                        message = localize { type = 'variable', key = 'a_chips', vars = { random_chips } },
                        colour = G.C.CHIPS,
                        delay = 1,
                        sound = 'chips1'
                    })

                    -- Second message - mult
                    card_eval_status_text(card, 'extra', nil, nil, nil, {
                        message = localize { type = 'variable', key = 'a_mult', vars = { random_mult } },
                        colour = G.C.MULT,
                        delay = 1,
                        sound = 'multhit1'
                    })

                    -- Third message - xmult
                    card_eval_status_text(card, 'extra', nil, nil, nil, {
                        message = localize { type = 'variable', key = 'a_xmult', vars = { random_xmult } },
                        colour = G.C.XMULT,
                        delay = 1,
                        sound = 'multhit2'
                    })

            -- Apply all effects
            return {
                mult_mod = random_mult,
                chip_mod = random_chips,
                Xmult_mod = random_xmult,
                card = card
            }
        end
    end

}
