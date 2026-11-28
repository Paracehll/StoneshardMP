event_inherited();

if (scr_chance_value(50))
{
    with (scr_guiAnimation(choose(2031, 2032), 1, 1, false))
    {
        position_update = false;
        y = other.draw_y;
        depth_update = false;
        depth = other.depth;
    }
}
