if (instance_exists(target) && instance_exists(owner))
{
    if (is_player(owner))
        owner = o_player.id;
    
    with (target)
    {
        if (id == other.owner)
        {
            if (object_is_ancestor(object_index, o_unit))
            {
                if (!other.is_execute)
                {
                    if (is_player(id))
                    {
                        scr_skill_category_change_KD(6749, 2, -4, "", "Spell");
                        scr_skill_category_change_KD(5840, 2, -4, "", "Spell");
                    }
                    else
                    {
                        scr_skill_category_change_KD_enemy(id, -2, -4, -4, "Spell");
                    }
                    
                    other.is_execute = true;
                }
                
                var _buff = scr_instance_exists_in_list(9540);
                
                if (!_buff)
                {
                    scr_guiAnimation_ext(x, y, 6140, 1, 1, 0, 16777215, 0);
                    scr_audio_play_at(2349);
                    scr_effect_create(9540, 3, id, id);
                }
                else
                {
                    with (_buff)
                    {
                        duration++;
                        stage++;
                        event_user(5);
                    }
                }
            }
        }
    }
}
