scr_characterStatsUpdateAdd("usedElixirs", 1);
audio_play_sound(snd_gui_drink_potion, 3, 0);

with (o_player)
{
    var key = ds_map_find_first(Body_Parts_map);
    var _size = ds_map_size(Body_Parts_map);
    
    repeat (_size)
    {
        ds_map_replace(Body_Parts_map, key, 100);
        key = ds_map_find_next(Body_Parts_map, key);
    }
    
    Health_Threshold = clamp(100 - scr_Health_Threshold_calc(), 0, 100);
}

with (o_physical_debuff)
{
    if (is_player(target))
        instance_destroy();
}

with (o_mental_debuff)
{
    if (is_player(target))
        instance_destroy();
}

with (o_wound_debuff)
{
    if (is_player(target))
        instance_destroy();
}

event_inherited();

with (o_db_hunger0)
{
    destroy_anim = false;
    instance_destroy();
}
