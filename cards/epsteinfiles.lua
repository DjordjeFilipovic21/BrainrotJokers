SMODS.Joker {
    key = "epsteinfiles",
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    rarity = 1,
    atlas = "BrainrotJokers",
    pos = { x = 0, y = 0 },
    cost = 4,
    config = { extra = { odds = 7, mult = 67 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { G.GAME.probabilities.normal * 1, card.ability.extra.odds, card.ability.extra.mult } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local has_six = false
            local has_seven = false

            for _, v in ipairs(context.scoring_hand) do
                if v:get_id() == 6 then has_six = true end
                if v:get_id() == 7 then has_seven = true end
            end

            if has_six and has_seven then
                if pseudorandom('epsteinfiles') < (G.GAME.probabilities.normal * 1) / card.ability.extra.odds then
                    return {
                        mult_mod = card.ability.extra.mult,
                        message = localize { type = 'variable', key = 'a_mult', vars = { card.ability.extra.mult } },
                        card = card
                    }
                    else
                                            return {
                                                message = ':(',
                                                colour = G.C.RED,
                                                card = card
                                            }
                end


            end
        end
    end
}
