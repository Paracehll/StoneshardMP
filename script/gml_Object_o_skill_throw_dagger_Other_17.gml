event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(data, "Hit_Chance", 70 + owner.PRC);
    ds_map_replace(data, "CRT", 1 + (0.25 * owner.PRC) + (0.25 * owner.AGL));
    var _params_array = scr_skill_throw_dagger_get_params(owner);
    ds_map_replace(data, "Damage", _params_array[0]);
    ds_map_replace(data, "Armor_Piercing", _params_array[1]);
    ds_map_add(data, "Range", 1);
}
