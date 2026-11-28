event_inherited();
camera_apply(global.cameraSurface);

for (var _i = 0; _i < corpsesArrayLength; _i++)
{
    with (corpsesArray[_i])
        event_perform(ev_draw, ev_draw_normal);
}

for (var _i = 0; _i < lootArrayLength; _i++)
{
    with (lootArray[_i])
        event_perform(ev_draw, ev_draw_normal);
}

var _blendmodeNormalPrevious = gpu_get_blendmode_normal();

for (var _i = 0; _i < unitsArrayLength; _i++)
{
    with (unitsArray[_i])
    {
        if (isGround == 0)
        {
            gpu_set_blendmode_normal((surfaceIndex == -1) ? 100 : 101);
            waterDrawState = 2;
            event_perform(ev_draw, ev_draw_normal);
            waterDrawState = 1;
        }
    }
}

gpu_set_blendmode_normal(_blendmodeNormalPrevious);
