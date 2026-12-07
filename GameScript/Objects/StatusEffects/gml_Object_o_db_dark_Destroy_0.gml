event_inherited();

if (global.floor_counter == 0)
{
    with (target)
    {
        if (!is_player())
            scr_enemy_toggle_torch(false);
    }
}
