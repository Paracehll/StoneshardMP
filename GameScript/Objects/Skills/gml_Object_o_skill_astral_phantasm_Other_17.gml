event_inherited();

if (instance_exists(owner))
{
    var _mob_index = scr_enemy_get_index("Phantasm");
    
    if (_mob_index != -1)
    {
        var _arcane_damage = scr_GetMobParametr("Arcane_Damage", _mob_index);
        var _hit_chance = scr_GetMobParametr("Hit_Chance", _mob_index);
        var _crt = scr_GetMobParametr("CRT", _mob_index);
        var _crtd = scr_GetMobParametr("CRTD", _mob_index);
        var _prc = scr_GetMobParametr("PRC", _mob_index);
        ds_map_replace(data, "Arcane_Damage", (1 + (owner.Arcanistic_Power / 100)) * _arcane_damage);
        ds_map_replace(data, "Hit_Chance", -owner.Miscast_Chance + _hit_chance);
        ds_map_replace(data, "CRT", (0.5 * owner.Miracle_Chance) + _crt);
        ds_map_replace(data, "CRTD", (0.5 * owner.Miracle_Power) + _crtd);
        ds_map_replace(data, "Armor_Piercing", (owner.PRC - 10) + _prc);
    }
}
