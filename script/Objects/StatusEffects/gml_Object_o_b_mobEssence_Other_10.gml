event_inherited();
var _name = scr_actionsLogGetName(id);

with (owner)
{
    var _data = ds_map_find_value(global.consum_stat_data, "essence");
    scr_consum_use(_data, id, "essence");
    
    if (visible)
    {
        scr_audio_play_at(1084);
        scr_guiAnimation(1996, 1, 1, 0);
        scr_guiAnimation(107, 1, 1, 0);
    }
}
