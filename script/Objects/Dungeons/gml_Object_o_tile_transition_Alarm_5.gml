scr_atr_set_simple("localX", x);
scr_atr_set_simple("localY", y);

if (image_angle == 0)
{
    scr_atr_set_simple("localY", 2288);
}
else if (image_angle == 90)
{
    scr_atr_set_simple("localX", 2288);
    global.enemyChasePattern = "vertical";
}
else if (image_angle == 180)
{
    scr_atr_set_simple("localY", 26);
}
else if (image_angle == -90 || image_angle == 270)
{
    scr_atr_set_simple("localX", 26);
    global.enemyChasePattern = "vertical";
}

global.playerGridX += dX;
global.playerGridY += dY;

with (o_player)
    scr_atr_set_simple("image_xscale", image_xscale);

scr_selfcell_swap(0);
target = scr_globaltile_get_room();
