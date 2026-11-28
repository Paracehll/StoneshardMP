event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(text_map, "HP_Regen", 2.5 * owner.Vitality);
    ds_map_replace(text_map, "MP_Regen", 2.5 * owner.WIL);
    ds_map_replace(text_map, "HP", 2.5 * owner.Vitality);
}
