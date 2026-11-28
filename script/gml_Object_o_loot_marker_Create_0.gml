event_inherited();
image_speed = 0;
loot = -4;
chance = 100;
isWeapon = false;
duration = 100;
depthshift = 10;
quality = UnknownEnum.Value_1;
hasOwner = scr_globaltile_get("reputation") != -4;
category = "";
tags = "all";

if (global.floor_counter == 0)
    tierMax = scr_globaltile_generation_get("spawnTier", global.playerGridX, global.playerGridY, 1);
else
    tierMax = scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1);

tierMin = math_round(tierMax * 0.5);

enum UnknownEnum
{
    Value_1 = 1
}
