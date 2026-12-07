if (!instance_exists(o_player))
    exit;

var _state = scr_bed_get_state(id);

switch (_state)
{
    case 0:
        audio_play_sound(snd_mouse_skill_denied, 4, 0);
        var _key = "player_bed";
        
        if (scr_globaltile_get("Owner") == "Denbrie")
            _key = "player_bed_kh";
        
        scr_random_speech(_key, 100);
        scr_actionsLog("bedUnpaid", [scr_actionsLogGetName(5376)]);
        break;
    
    case 1:
        audio_play_sound(snd_mouse_skill_denied, 4, 0);
        scr_random_speech("player_bedCrime", 100);
        scr_actionsLog("sleepCrime", [scr_actionsLogGetName(5376)]);
        break;
    
    case 2:
        audio_play_sound(snd_mouse_skill_denied, 4, 0);
        scr_actionsLog("sleepDanger", [scr_actionsLogGetName(5376)]);
        break;
    
    case 3:
        audio_play_sound(snd_mouse_skill_denied, 4, 0);
        scr_actionsLog("sleepDebuff", [scr_actionsLogGetName(5376)]);
        break;
    
    case 4:
        scr_skipTimePanelCreate(id, sleepType);
        break;
}
