event_inherited();

if (instance_exists(target))
{
    with (o_player)
    {
        var _count = instance_number(object_index);
        scr_temp_effect_update(other.object_index, id, "Sanity_Change", -0.005, 1, _count);
        scr_temp_effect_update(other.object_index, id, "Morale_Change", -0.005, 1, _count);
    }
}

if (stage == 1)
{
    with (owner)
    {
        if (visible && (scr_enemy_vision_check(5376) || last_attacker))
        {
            if (other.ritual_snd != -4)
                audio_stop_sound(other.ritual_snd);
            
            stage = 2;
            
            with (o_b_ascension_ritual)
            {
                if (stage == 1)
                {
                    if (ritual_snd != -4)
                        audio_stop_sound(ritual_snd);
                    
                    with (owner)
                        scr_agred(100);
                    
                    stage = 2;
                }
            }
            
            with (o_db_deaf)
            {
                if (target == other.target)
                    instance_destroy();
            }
            
            with (o_db_immob_ritual)
                instance_destroy();
        }
    }
}
