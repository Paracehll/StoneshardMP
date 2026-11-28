if (instance_exists(owner) && instance_exists(target))
{
    with (owner)
    {
        var _tile = skill_move_coords;
        
        if (_tile != -4)
        {
            scr_change_coordinat(_tile[0], _tile[1], id, true);
            var _spr = __asset_get_index(sprite_get_name(default_sprite) + "_tunneltrough_out");
            
            if (_spr == -1)
                _spr = 3616;
            
            scr_skill_set_animation(_spr, "tunneltrough_out", 1, 0);
            scr_setside(other.target);
            scr_audio_play_at(sound_out);
            scr_temp_incr_atr("Healing_Received", 15, 6);
            scr_temp_incr_atr("MP_Restoration", 15, 6);
        }
    }
}

event_inherited();
