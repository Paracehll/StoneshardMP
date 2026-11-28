alarm[0] = 5;
var _wave = scr_globaltile_get("blacktablet_spawn_wave");

if (_wave > 0)
{
    if (!scr_npc_lines_black_tablet_is_enemy_present())
        _wave++;
}
else
{
    _wave = 1;
}

switch (_wave)
{
    case 1:
        scr_quest_set_progress("BlackTablet", "BlackTablet_PrepareRitual", 1);
        scr_quest_set_progress("BlackTablet", "BlackTablet_FirstWave", 0);
        break;
    
    case 2:
        scr_quest_set_progress("BlackTablet", "BlackTablet_FirstWave", 1);
        scr_quest_set_progress("BlackTablet", "BlackTablet_SecondWave", 0);
        break;
    
    case 3:
        scr_quest_set_progress("BlackTablet", "BlackTablet_SecondWave", 1);
        scr_quest_set_progress("BlackTablet", "BlackTablet_ThirdWave", 0);
        break;
}
