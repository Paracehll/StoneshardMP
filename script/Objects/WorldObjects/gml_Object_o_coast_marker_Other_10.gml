for (var _i = 0; _i < image_xscale; _i++)
{
    for (var _j = 0; _j < image_yscale; _j++)
    {
        var _x = x + (_i * 26);
        var _y = y + (_j * 26);
        
        if (!scr_pat_prototype(_x, _y, 0, 0))
        {
            with (scr_loot(383, _x, _y, 1, true, "static", "biome", "default"))
            {
                x = _x;
                y = _y;
                event_user(2);
            }
        }
    }
}
