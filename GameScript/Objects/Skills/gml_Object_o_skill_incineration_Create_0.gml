event_inherited();
cast_speech = "incineration";
xx = 0;
button = "4";
skill = "Incineration";
ds_list_add(attribute, ds_map_find_value(global.attribute, "Magic_Power"), ds_map_find_value(global.attribute, "Pyromantic_Power"), ds_map_find_value(global.attribute, "Bonus_Range"));
scr_skill_atr(69);
startcast_sprite_tag = "s_incenerationcast_";
ignore_interact = true;
damage_type = "Fire_Damage";
indication_enemy = true;
click_snd = 1983;
target_group = 3804;

check_condition = function(arg0)
{
    with (arg0)
        return scr_instance_exists_in_list(5912);
    
    return -4;
};
