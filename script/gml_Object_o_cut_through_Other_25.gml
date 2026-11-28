var WD = 0;
var _block_chance_debuff = -2 * owner.AGL;
var _block_power_debuff = -2 * owner.STR;

with (target)
{
    scr_temp_effect_update(other.object_index, id, "PRR", _block_chance_debuff, 3);
    scr_temp_effect_update(other.object_index, id, "Block_Power", (_block_power_debuff * Block_PowerMax) / 100, 3);
    scr_atr_calc(id);
    var _wound = scr_instance_in_list(5965, buffs, 1);
    
    if (is_array(_wound))
    {
        for (var i = 0; i < array_length(_wound); i++)
            WD += _wound[i].form;
    }
    
    WD += scr_instance_in_list(6043, buffs, 0);
}

var _damage = 5 + (1.5 * owner.STR) + (WD * (5 + (0.5 * owner.PRC) + (0.5 * owner.AGL)));
var _armor_piercing = 5 + owner.STR + owner.AGL;
var _armor_damage = 20 + (3 * owner.PRC);

with (owner)
{
    Armor_Piercing += _armor_piercing;
    Armor_Damage += _armor_damage;
    Weapon_Damage += _damage;
}
