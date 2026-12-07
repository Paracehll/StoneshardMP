if (ds_map_find_value(data, "use_kd") == 0)
{
    with (o_player)
    {
        scr_guiAnimation(1996, 1, 1, 0, false);
        scr_restore_hp(id, max_hp * 0.25, scr_actionsLogGetName(other.id));
        scr_bodyPartsConditionChange(id, 15);
    }
    
    audio_play_sound(choose(snd_water_burden_drink, snd_water_burden_drink_2, snd_water_burden_drink_3, snd_water_burden_drink_4), 3, 0);
    scr_atr_incr("Thirsty", -50);
    ds_map_set(data, "use_kd", 24);
    charge++;
    var _timestamp = scr_timeGetTimestamp();
    ds_map_replace(data, "Timestamp", _timestamp);
    event_inherited();
}
