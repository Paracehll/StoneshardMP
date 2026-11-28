event_inherited();
scr_consum_atr(342);
is_execute = false;
ds_map_set(data, "quality", UnknownEnum.Value_7);
ds_map_set(data, "Colour", make_colour_rgb(229, 193, 85));

execute = function()
{
    var _percent;
    
    with (o_player)
        _percent = scr_percent_hp(0.01);
    
    ds_map_replace(data, "Miracle_Chance", _percent * 0.33);
    ds_map_replace(data, "FMB", -_percent * 0.33);
    ds_map_replace(data, "Cooldown_Reduction", -_percent * 0.33);
};

drop_gui_sound = 1133;
pickup_sound = 1131;

enum UnknownEnum
{
    Value_7 = 7
}
