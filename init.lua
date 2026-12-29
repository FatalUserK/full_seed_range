local nxml = dofile_once("mods/full_seed_range/nxml/nxml.lua") ---@type nxml


--improved seeding from yui
local a,b,c,d,e,f = GameGetDateAndTimeUTC()
local g = GameGetRealWorldTimeSinceStarted()

local seed = 0
for _,n in ipairs({ a,b,c,d,e,f,g }) do
  seed = (seed * 65599 + n) % 4294967296
end

math.randomseed(seed)

for xml in nxml.edit_file("data/magic_numbers.xml") do
	xml.attr.WORLD_SEED = tostring(math.random(1, 4294967295))
end