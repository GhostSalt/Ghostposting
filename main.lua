SMODS.Atlas {
  key = "modicon",
  path = "GhostpostingLogo.png",
  px = 34,
  py = 34
}

SMODS.current_mod.optional_features = { cardareas = { unscored = true } }

to_big = to_big or function(x) return x end
to_number = to_number or function(x) return x end

if not count_consumables then
  count_consumables = function()
    if G.consumeables.get_total_count then
      return G.consumeables:get_total_count()
    else
      return #G.consumeables.cards + G.GAME.consumeable_buffer
    end
  end
end

local allFolders = { "none", "items" }
local allFiles = { ["none"] = {}, ["items"] = { "Utility", "Jokers", "Tarots", "Decks", "Stickers" } }

for i = 1, #allFolders do
  if allFolders[i] == "none" then
    for j = 1, #allFiles[allFolders[i]] do
      assert(SMODS.load_file(allFiles[allFolders[i]][j] .. ".lua"))()
    end
  else
    for j = 1, #allFiles[allFolders[i]] do
      assert(SMODS.load_file(allFolders[i] .. "/" .. allFiles[allFolders[i]][j] .. ".lua"))()
    end
  end
end

if not Ghostposting then Ghostposting = {} end
Ghostposting.config = SMODS.current_mod.config

local gstpstConfigTab = function()
  gstpst_nodes = {}
  config = { n = G.UIT.R, config = { align = "tm", padding = 0 }, nodes = { { n = G.UIT.C, config = { align = "tm", padding = 0.05 }, nodes = {} } } }
  gstpst_nodes[#gstpst_nodes + 1] = config
  gstpst_nodes[#gstpst_nodes + 1] = create_toggle({
    label = localize("gstpst_disable_custom_music"),
    active_colour = HEX("40c76d"),
    ref_table = Ghostposting.config,
    ref_value = "custom_music_disabled",
    callback = function()
    end,
  })
  gstpst_nodes[#gstpst_nodes + 1] = create_toggle({
    label = localize("gstpst_family_friendly"),
    active_colour = HEX("40c76d"),
    ref_table = Ghostposting.config,
    ref_value = "family_friendly",
    callback = function()
    end,
  })
  return {
    n = G.UIT.ROOT,
    config = {
      emboss = 0.05,
      minh = 6,
      r = 0.1,
      minw = 10,
      align = "cm",
      padding = 0.2,
      colour = G.C.BLACK,
    },
    nodes = gstpst_nodes,
  }
end

SMODS.current_mod.config_tab = gstpstConfigTab

Ghostposting.ante_display = function ()
    local scale = 0.4
    
  return {n=G.UIT.O, config={object = DynaText({string = {{ref_table = G.GAME.round_resets, ref_value = 'ante'}}, colours = {G.C.IMPORTANT},shadow = true, font = G.LANGUAGES['en-us'].font, scale = 2*scale}),id = 'ante_UI_count'}},
not G.GAME.hide_win_ante and {n=G.UIT.T, config={text = " ", scale = 0.3*scale}} or nil,
not G.GAME.hide_win_ante and {n=G.UIT.T, config={text = "/ ", scale = 0.7*scale, colour = G.C.WHITE, shadow = true}} or nil,
not G.GAME.hide_win_ante and {n=G.UIT.T, config={ref_table = G.GAME, ref_value='win_ante', scale = scale, colour = G.C.WHITE, shadow = true}} or nil
end