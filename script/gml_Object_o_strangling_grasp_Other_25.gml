var _immob_chance = 50 + (1.5 * owner.STR);
var _hit_chance = owner.PRC;
var _hit_fmb = -owner.AGL;
var _bonus = 1;
var _weaponK = 0.5;

if (scr_instance_exists_in_list(5929, target.buffs))
    _bonus = 2;

if (scr_instance_exists_in_list(2078, target.buffs))
    _weaponK = 1;

with (owner)
{
    Weapon_Damage *= _weaponK;
    Immob_Chance = _immob_chance * _bonus;
    Hit_Chance += _hit_chance;
    FMB += _hit_fmb;
}
