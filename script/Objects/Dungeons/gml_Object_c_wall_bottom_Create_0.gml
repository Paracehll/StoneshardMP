event_inherited();
inFog = 0;
grid_x = x div 26;
grid_y = y div 26;
fogCornerMod = 0;
parameters = undefined;
checkWoodWall = false;
fogCutSprite = false;
fogRayOffset = true;

try
{
    wallgrid_add(x / 26, y / 26, 5);
}
catch (_error)
{
    __show_debug_message("Сould not find any instance o_controller");
}

depth = -y + 18;
image_speed = 0;
