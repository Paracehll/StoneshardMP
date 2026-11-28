event_inherited();

if (!is_load)
{
    if (instance_exists(target))
    {
        with (target)
        {
            if (is_player())
            {
                with (o_proselyte)
                {
                    if (visible && can_speak && faction_key == "Vampire")
                    {
                        var _ally = scr_enemy_find_ally_target(false, false, VSN, false, false);
                        
                        if (_ally)
                        {
                            if (Tier > 2)
                                scr_random_speech("bleedAlliesProselyteMonster", -4, id);
                            else
                                scr_random_speech("bleedAlliesProselyteHuman", -4, id);
                        }
                        else if (!object_is(object_index, 9288))
                        {
                            if (Tier > 2)
                                scr_random_speech("bleedProselyteMonster", -4, id);
                            else
                                scr_random_speech("bleedProselyteHuman", -4, id);
                        }
                        
                        break;
                    }
                }
            }
            
            scr_random_speech(bleed_voice_tag, -4, id);
        }
    }
}
