depth = -y - 2;
var _index = scr_globaltile_get("RunicStonesIndex");

if (_index == 0)
    sprite_index = s_RunicStones_anim_varA;
else if (_index == 1)
    sprite_index = s_RunicStones_anim_varB;
else if (_index == 2)
    sprite_index = s_RunicStones_anim_varC;

if (sprite_index == s_RunicStones_anim_varC)
{
    targetGem = 5128;
    Log = "runicstonesSapphire";
}
else if (sprite_index == s_RunicStones_anim_varB)
{
    targetGem = 5129;
    Log = "runicstonesRuby";
}
else if (sprite_index == s_RunicStones_anim_varA)
{
    targetGem = 5133;
    Log = "runicstonesEmerald";
}

scr_set_lt();
image_speed = 0;
light = -4;

if (scr_globaltile_get("isRunicComplete"))
    image_index = image_number - 1;
else
    light = scr_light_constructor(x, y, depth, 5290);
