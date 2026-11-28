with (owner)
{
    if (ds_list_empty(lock_turn))
    {
        scr_audio_play_at(2411);
        scr_movementDust();
        scr_change_coordinat(other.xx, other.yy);
        scr_collision_add_enemy(o_controller.newgrid, xx / 26, yy / 26);
        
        if (is_player())
        {
            scr_skill_call_buff(6102);
            scr_skill_call_buff(1663);
            scr_skill_call_buff(8012);
            event_user(5);
        }
    }
}

alarm[2] = 5;
