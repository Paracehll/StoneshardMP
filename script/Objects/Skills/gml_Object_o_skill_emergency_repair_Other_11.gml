var interact_id = collision_point(mouse_x, mouse_y, o_inv_slot, 0, 0);
var is_ok = false;

with (interact_id)
{
    if (scr_inv_atr("Duration") != scr_inv_atr("MaxDuration"))
        is_ok = true;
}

if (interact_id)
{
    if (!object_is_ancestor(interact_id.object_index, o_inv_consum) && is_ok)
    {
        yscale = 1;
        o_player.MP = max(0, o_player.MP - MPcost);
        
        with (o_player)
            lock_movement = true;
        
        event_user(3);
        is_activate = false;
        global.skill_activate = false;
    }
    else
    {
        audio_play_sound(snd_mouse_skill_denied, 3, 0);
        
        with (o_player)
            lock_movement = false;
    }
}

interact_id = -4;
