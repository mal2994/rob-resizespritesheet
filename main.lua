---@diagnostic disable: lowercase-global

-- PICO-8

ratio = 1.0

-- TODO: Set palettes here.
-- pal(3,15)
pal(15,3)

cls()

sspr(0, 0, 128, 128, 0, 0, 128 * ratio, 128 * ratio)

-- extcmd("screen", nil, 1) -- save sprites to current folder

memcpy(0, 0x6000, 0x2000) -- copy screen to sprites
-- memset(0, 0, 0x2000) -- clear sprite sheet

-- cstore(0, 0, 0x4300, "output.p8") -- overwrite new sprite cart.
cstore(0, 0, 0x4300)   -- overwrite current cart. can be useful for repeat reruns.
