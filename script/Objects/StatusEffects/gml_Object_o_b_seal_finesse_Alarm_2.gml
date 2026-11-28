event_inherited();
event_user(5);
first_turn = false;

if (instance_exists(target))
{
    target_x = target.xx;
    target_y = target.yy;
}

if (!is_load)
{
    with (target)
    {
        scr_guiAnimation_ext(x, y, 6598);
        scr_backfire_damage_change(id, -40);
    }
}
