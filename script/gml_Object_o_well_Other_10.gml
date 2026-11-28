var _data = ds_map_find_value(global.consum_stat_data, "wineskin");

if (!__is_undefined(_data))
{
    scr_actionsLog("drinkWell", [scr_actionsLogGetName(5376), scr_actionsLogGetWord(actionsLogName)]);
    var _duration = ds_map_find_value(_data, "Duration");
    var _stack = ds_map_find_value(_data, "Stacks");
    scr_atr_incr("Thirsty", ds_map_find_value(_data, "Thirsty"));
    scr_temp_effect_update(object_index, 5376, "Toxicity_Change", ds_map_find_value(_data, "Toxicity_Change"), _duration, _stack);
    audio_play_sound(choose(snd_water_burden_drink, snd_water_burden_drink_2, snd_water_burden_drink_3, snd_water_burden_drink_4), 3, 0);
    scr_allturn();
}
