event_inherited();

if (!is_load)
{
    if (is_player(target))
    {
        var _player_class = scr_atr("classKey");
        
        switch (_player_class)
        {
            case "Agemon":
                scr_random_speech("injuryLeo");
                break;
            
            case "Dervish":
                scr_random_speech("painInjuryMahir");
                break;
            
            case "Beastslayer":
                scr_random_speech("painInjuryHilda");
                break;
        }
        
        switch (object_index)
        {
            case o_db_light_wound:
                scr_random_speech("injuryLight");
                break;
            
            case o_db_inj_tors2:
            case o_db_inj_tors3:
                scr_random_speech("injuryTorso");
                break;
            
            case o_db_inj_lhand3:
            case o_db_inj_rhand3:
            case o_db_inj_lhand2:
            case o_db_inj_rhand2:
                scr_random_speech("injuryArm");
                break;
            
            case o_db_inj_head3:
            case o_db_inj_head2:
                scr_random_speech("injuryHead");
                break;
            
            case o_db_inj_legs3:
            case o_db_inj_legs2:
                scr_random_speech("injuryLeg");
                break;
        }
    }
    else if (instance_exists(target))
    {
        if (target.faction_key == "Brigand")
        {
            switch (object_index)
            {
                case o_db_light_wound:
                    scr_random_speech("injuryBandit", -4, target);
                    break;
                
                case o_db_inj_tors2:
                case o_db_inj_tors3:
                    scr_random_speech("injuryTorsoBandit", -4, target);
                    break;
                
                case o_db_inj_lhand3:
                case o_db_inj_rhand3:
                case o_db_inj_lhand2:
                case o_db_inj_rhand2:
                    scr_random_speech("injuryHandBandit", -4, target);
                    break;
                
                case o_db_inj_head3:
                case o_db_inj_head2:
                    scr_random_speech("injuryHeadBandit", -4, target);
                    break;
                
                case o_db_inj_legs3:
                case o_db_inj_legs2:
                    scr_random_speech("injuryLegBandit", -4, target);
                    break;
            }
        }
        else
        {
            with (target)
                scr_random_speech(injury_voice_tag, 100, id);
        }
    }
}
