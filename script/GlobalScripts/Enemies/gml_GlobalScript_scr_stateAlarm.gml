function scr_stateAlarm()
{
    scr_suspicious();
    state = "alarm";
    
    if (suspicious_voice_tag != "")
        scr_random_speech(suspicious_voice_tag, -4, id);
    
    fsm_player_last_x = x;
    fsm_player_last_y = y;
    
    with (o_player)
    {
        other.fsm_player_last_x = x;
        other.fsm_player_last_y = y;
    }
    
    fsm_alarm_duration = fsm_attack_duration;
}
