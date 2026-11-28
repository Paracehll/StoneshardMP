event_inherited();

if (global.floor_counter == 0 && !o_controller.inhouse)
{
    with (target)
    {
        if (!is_player())
            scr_enemy_toggle_torch(true);
    }
}

event_user(0);

if (room != r_p_tutorial)
    scr_hint_darkness();
