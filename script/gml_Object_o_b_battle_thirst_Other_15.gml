event_inherited();

with (target)
{
    var _hp = 100 - ((HP / max_hp) * 100);
    ds_map_replace(other.data, "Weapon_Damage", 0.4 * _hp);
    ds_map_replace(other.data, "CRT", 0.2 * _hp);
    ds_map_replace(other.data, "CRTD", 0.5 * _hp);
    ds_map_replace(other.data, "Lifesteal", 0.2 * _hp);
    ds_map_replace(other.data, "Manasteal", 0.4 * _hp);
}
