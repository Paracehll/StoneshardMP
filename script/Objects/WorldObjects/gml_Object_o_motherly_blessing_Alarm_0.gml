if (instance_exists(owner) && instance_exists(target))
{
    with (owner)
        scr_skill_change_KD_enemy("Summon_the_Hive", -3);
    
    with (target)
    {
        if (!is_player())
        {
            var _array = skill_id_name;
            var _size = array_length(skill_id_name);
            _array = array_shuffle(_array);
            
            for (var i = 0; i < _size; i++)
            {
                var _skill = skill_id_name[i];
                var _current_kd = scr_get_value_Dmap(_skill, "KD");
                
                if (_current_kd > 0)
                {
                    scr_skill_change_KD_enemy(_skill, -100);
                    break;
                }
            }
            
            with (scr_instance_exists_in_list(6118))
                duration *= 2;
            
            with (scr_guiAnimation(12752, 1, 1, 0))
            {
                scr_audio_play_at(519);
                scr_set_lt();
            }
        }
    }
}

event_inherited();
