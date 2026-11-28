if (!instance_exists(o_player))
    exit;

event_inherited();
var _crit = is_crit ? max(1, owner.Miracle_Power / 100) : 1;
Blunt_Damage = (10 * (owner.Magic_Power + owner.Geomantic_Power)) / 100;
var _sec_damage = 1;
Arcane_Damage = 8 * (1 + (owner.Geomantic_Power / 100)) * _sec_damage;
var dmg = scr_skill_damage();

if (instance_exists(target))
{
    chance = ((25 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) - target.Stun_Resistance;
    var _dur = 1 + _crit;
    
    if (!is_player())
        _dur = 2;
    
    if (scr_chance_value(chance))
        scr_effect_create(5918, _dur, target, owner);
    
    if (scr_chance_value(((40 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) - target.Knockback_Resistance))
        scr_cast_knockback(id, target);
    
    if (object_is_ancestor(target.object_index, o_unit))
        scr_restore_mp(owner, owner.max_mp * 0.05, scr_actionsLogGetName(id));
}
