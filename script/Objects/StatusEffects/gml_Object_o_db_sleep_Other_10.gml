with (target)
{
    if (!is_player())
    {
        scr_enemy_buff_buffer();
        VSN = clamp(bVSN + scr_buff_param("VSN"), 0, 15);
    }
}

event_inherited();
