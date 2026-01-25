SMODS.current_mod.optional_features = {
    -- enable additional SMODS contexts that can be CPU intensive
    retrigger_joker = true,  -- for blue yourself
}

SMODS.Atlas {
    key = "modicon",
    path = "mod_icon.png",
    px = 34,
    py = 34,
}

SMODS.Atlas {
    key = "BrainrotJokers",
    path = "BrainrotJokers.png",
    px = 71,
    py = 95,
}

SMODS.current_mod.optional_features = function()
    return {
        post_trigger = true
    }
end


local subdir = 'cards'
local cards = NFS.getDirectoryItems(SMODS.current_mod.path .. subdir)

for _, filename in ipairs(cards) do
  assert(SMODS.load_file(subdir .. '/' .. filename))()
end

