SMODS.Joker {
    key = "jewprivelege",
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    rarity = 1,
    atlas = "BrainrotJokers",
    pos = { x = 0, y = 1 },
    cost = 4,
    config = { extra = { money_multiplier = 1, cost_tax = 1  } },
    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.extra.money_multiplier, self.config.extra.cost_multiplier, self.config.extra.luck_penalty } }
    end,

    calculate = function(self, card, context)
    end,

    calc_dollar_bonus = function(self, card)
        self.config.extra.cost_tax = self.config.extra.cost_tax + 1
        card.sell_cost = card.sell_cost - self.config.extra.cost_tax
        return math.floor(G.GAME.dollars * (0.25)) 
    end,



}
