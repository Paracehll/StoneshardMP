function scr_weapon_array(arg0)
{
    var num = ds_map_find_value(data, "arrayPosition");
    var array = scr_weapon_array_type();
    return array[num][arg0];
}
