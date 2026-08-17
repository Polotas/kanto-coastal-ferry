return function(mod)
-- Safe ferry test: preserves the original Pallet/Cinnabar implementation.
-- Fuchsia additions are isolated so an invalid Fuchsia map or coordinate
-- does not hide the original NPCs.

local PALLET_X, PALLET_Y = 6, 13
local PALLET_ARRIVAL_X, PALLET_ARRIVAL_Y = 7, 13
local CINNABAR_X, CINNABAR_Y = 12, 0
local CINNABAR_ARRIVAL_X, CINNABAR_ARRIVAL_Y = 11, 0

-- Replace these after confirming the actual Fuchsia dock tiles.
local FUCHSIA_X, FUCHSIA_Y = 9, 11
local FUCHSIA_ARRIVAL_X, FUCHSIA_ARRIVAL_Y = 10, 11

local BOAT_SPRITE = "SPRITE_SNORLAX"

-- Keep the original Pallet patch unchanged.
mod.content.maps:patch("PALLET_TOWN", {
  objects = { __append = {
    {
      index = 95, x = PALLET_X, y = PALLET_Y,
      sprite = "SPRITE_SAILOR", movement = "STAY", range = "NONE",
      text = "TEXT_PALLET_PORT_SAILOR",
    },
    {
      index = 97, x = PALLET_X + 1, y = PALLET_Y + 1,
      sprite = BOAT_SPRITE, movement = "STAY", range = "NONE",
      text = "TEXT_PALLET_FERRY_BOAT",
    },
  } },
})

-- Keep the original Cinnabar objects unchanged first.
mod.content.maps:patch("CINNABAR_ISLAND", {
  objects = { __append = {
    {
      index = 96, x = CINNABAR_X, y = CINNABAR_Y,
      sprite = "SPRITE_SAILOR", movement = "STAY", range = "NONE",
      text = "TEXT_CINNABAR_PORT_SAILOR",
    },
    {
      index = 98, x = CINNABAR_X, y = CINNABAR_Y - 1,
      sprite = BOAT_SPRITE, movement = "STAY", range = "NONE",
      text = "TEXT_CINNABAR_FERRY_BOAT",
    },
  } },
})

-- Experimental second Cinnabar dock. If these coordinates or IDs are invalid,
-- the original Cinnabar NPC and boat remain available.
local cinnabar_fuchsia_objects_ok, cinnabar_fuchsia_objects_err = pcall(function()
  mod.content.maps:patch("CINNABAR_ISLAND", {
    objects = { __append = {
      {
        index = 99, x = CINNABAR_X + 7, y = CINNABAR_Y + 5,
        sprite = "SPRITE_SAILOR", movement = "STAY", range = "NONE",
        text = "TEXT_CINNABAR_FUCHSIA_SAILOR",
      },
      {
        index = 100, x = CINNABAR_X + 8, y = CINNABAR_Y + 6,
        sprite = BOAT_SPRITE, movement = "STAY", range = "NONE",
        text = "TEXT_CINNABAR_FUCHSIA_BOAT",
      },
    } },
  })
end)

if not cinnabar_fuchsia_objects_ok then
  mod.log:warn("Cinnabar -> Fuchsia objects were not added: " .. tostring(cinnabar_fuchsia_objects_err))
end

-- Fuchsia objects are isolated from the original working maps.
local fuchsia_objects_ok, fuchsia_objects_err = pcall(function()
  mod.content.maps:patch("ROUTE_19", {
    objects = { __append = {
      {
        index = 101, x = FUCHSIA_X, y = FUCHSIA_Y,
        sprite = "SPRITE_SAILOR", movement = "STAY", range = "NONE",
        text = "TEXT_FUCHSIA_PORT_SAILOR",
      },
      {
        index = 102, x = FUCHSIA_X + 1, y = FUCHSIA_Y + 1,
        sprite = BOAT_SPRITE, movement = "STAY", range = "NONE",
        text = "TEXT_FUCHSIA_FERRY_BOAT",
      },
    } },
  })
end)

if not fuchsia_objects_ok then
  mod.log:warn("Fuchsia objects were not added. Check the map ID and coordinates: " .. tostring(fuchsia_objects_err))
end

mod.content.transitions:patch("warp_fade", { frames = 30 })

local pallet_talk = {
  TEXT_PALLET_PORT_SAILOR = {
    { "face_player" },
    { "ask", "Would you like to sail to\nCinnabar Island?" },
    { "jump_if_false", "decline" },
    { "show_text", "All aboard!\nNext stop: Cinnabar Island!" },
    { "walk_npc", "player", { "down" } },
    { "fade", "out", 30 },
    { "warp", "CINNABAR_ISLAND", CINNABAR_ARRIVAL_X, CINNABAR_ARRIVAL_Y, "up" },
    { "fade", "in", 30 },
    { "jump", "done" },
    { "label", "decline" },
    { "show_text", "Maybe next time.\nThe ferry will be waiting." },
    { "label", "done" },
  },
  TEXT_PALLET_FERRY_BOAT = {
    { "show_text", "The ferry is ready to sail." },
  },
}

mod.content.map_scripts:register("PALLET_TOWN", { talk = pallet_talk })

local original_cinnabar_talk = {
  TEXT_CINNABAR_PORT_SAILOR = {
    { "face_player" },
    { "ask", "Would you like to sail back\nto Pallet Town?" },
    { "jump_if_false", "decline" },
    { "show_text", "All aboard!\nNext stop: Pallet Town!" },
    { "walk_npc", "player", { "right" } },
    { "fade", "out", 30 },
    { "warp", "PALLET_TOWN", PALLET_ARRIVAL_X, PALLET_ARRIVAL_Y, "up" },
    { "fade", "in", 30 },
    { "jump", "done" },
    { "label", "decline" },
    { "show_text", "Take your time.\nThe ferry will be waiting." },
    { "label", "done" },
  },
  TEXT_CINNABAR_FERRY_BOAT = {
    { "show_text", "The ferry is ready to sail." },
  },
}

local extended_cinnabar_talk = {
  TEXT_CINNABAR_PORT_SAILOR = original_cinnabar_talk.TEXT_CINNABAR_PORT_SAILOR,
  TEXT_CINNABAR_FERRY_BOAT = original_cinnabar_talk.TEXT_CINNABAR_FERRY_BOAT,
  TEXT_CINNABAR_FUCHSIA_SAILOR = {
    { "face_player" },
    { "ask", "Would you like to sail to\nFuchsia City?" },
    { "jump_if_false", "decline" },
    { "show_text", "All aboard!\nNext stop: Fuchsia City!" },
    { "walk_npc", "player", { "right" } },
    { "fade", "out", 30 },
    { "warp", "ROUTE_19", FUCHSIA_ARRIVAL_X, FUCHSIA_ARRIVAL_Y, "up" },
    { "fade", "in", 30 },
    { "jump", "done" },
    { "label", "decline" },
    { "show_text", "Take your time.\nThe ferry will be waiting." },
    { "label", "done" },
  },
  TEXT_CINNABAR_FUCHSIA_BOAT = {
    { "show_text", "This ferry sails to Fuchsia City." },
  },
}

local cinnabar_scripts_ok, cinnabar_scripts_err = pcall(function()
  mod.content.map_scripts:register("CINNABAR_ISLAND", { talk = extended_cinnabar_talk })
end)

if not cinnabar_scripts_ok then
  mod.log:warn("Extended Cinnabar dialogue failed; restoring Pallet dialogue only: " .. tostring(cinnabar_scripts_err))
  mod.content.map_scripts:register("CINNABAR_ISLAND", { talk = original_cinnabar_talk })
end

local fuchsia_scripts_ok, fuchsia_scripts_err = pcall(function()
  mod.content.map_scripts:register("ROUTE_19", {
    talk = {
      TEXT_FUCHSIA_PORT_SAILOR = {
        { "face_player" },
        { "ask", "Would you like to sail back\nto Cinnabar Island?" },
        { "jump_if_false", "decline" },
        { "show_text", "All aboard!\nNext stop: Cinnabar Island!" },
        { "walk_npc", "player", { "left" } },
        { "fade", "out", 30 },
        { "warp", "CINNABAR_ISLAND", CINNABAR_X, CINNABAR_Y, "up" },
        { "fade", "in", 30 },
        { "jump", "done" },
        { "label", "decline" },
        { "show_text", "Take your time.\nThe ferry will be waiting." },
        { "label", "done" },
      },
      TEXT_FUCHSIA_FERRY_BOAT = {
        { "show_text", "This ferry sails to Cinnabar Island." },
      },
    },
  })
end)

if not fuchsia_scripts_ok then
  mod.log:warn("Fuchsia dialogue was not registered: " .. tostring(fuchsia_scripts_err))
end

mod.log:info("Safe ferry test loaded. Pallet/Cinnabar objects were applied before Fuchsia tests.")
end
