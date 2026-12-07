var _bodyDamage = math_round(2 * owner.PRC);
var _armorPiercing = math_round(2 * owner.AGL);
var _bleedChance = math_round(30 + (2 * owner.STR));

if (object_is_ancestor(target.object_index, o_unit))
{
    if (scr_instance_exists_in_list(5922, target.buffs) || scr_instance_exists_in_list(5926, target.buffs))
    {
        with (owner)
        {
            Immob_Chance -= 100;
            Weapon_Damage -= 35;
        }
        
        _bodyDamage /= 2;
        _armorPiercing /= 2;
        _bleedChance /= 2;
        
        if (is_player(owner))
        {
            with (o_skill_piercing_lunge)
            {
                scr_set_kd(skill, "KD", 0);
                
                with (owner_skill)
                    scr_set_kd(skill, "KD", 0);
            }
        }
        else
        {
            with (owner)
                scr_set_kd(skill, "KD", 0);
        }
    }
}

with (owner)
{
    Bodypart_Damage += _bodyDamage;
    Armor_Piercing += _armorPiercing;
    Bleeding_Chance += _bleedChance;
}
