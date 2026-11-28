if (instance_exists(owner) && instance_exists(target))
{
    with (owner)
    {
        if (!is_array(jumpCoordsArray) && array_length(jumpCoordsArray))
            jumpCoordsArray = scr_get_back_tiles(id, other.target, 2);
        
        if (jumpCoordsArray != -4)
        {
            if (object_index == o_vampire_archont_beast)
                scr_skill_set_animation(7701, "jump_start");
            else if (object_index == o_proselyte_bloodhunter)
                scr_skill_set_animation(13096, "jump_start");
        }
        
        scr_audio_play_at(1930);
        scr_temp_incr_atr("EVS", 33, 1, id, id);
        scr_temp_incr_atr("Damage_Received", -33, 1, id, id);
    }
}

event_inherited();
