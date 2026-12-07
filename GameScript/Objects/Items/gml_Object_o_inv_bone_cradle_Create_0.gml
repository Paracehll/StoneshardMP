event_inherited();
scr_consum_atr(342);
is_execute = false;
ds_map_set(data, "quality", UnknownEnum.Value_7);
ds_map_set(data, "Colour", make_colour_rgb(229, 193, 85));

execute = function(arg0 = false)
{
    if (arg0)
    {
        scr_psy_change("SanitySituational", -0.01);
    }
    else
    {
        if (scr_chance_value(33))
            scr_effect_create(6120, 9);
        
        scr_psy_change("SanitySituational", -6);
        scr_temp_incr_atr("Lifesteal", 9, 9);
        scr_temp_incr_atr("Damage_Received", -9, 9);
        scr_temp_incr_atr("Received_XP", 9, 9);
    }
};

drop_gui_sound = 1133;
pickup_sound = 1131;

enum UnknownEnum
{
    Value_7 = 7
}
