event_inherited();

if (instance_exists(owner))
    Unholy_Damage = 9;

var _knockback_chance = 66;
var _bleed_chance = 99;
scr_damage_with_calc();

with (target)
{
    if (scr_chance_value(_knockback_chance - Knockback_Resistance))
        scr_effect_create(5922, 2, id, other.owner);
    
    var _resistance = scr_get_body_resistance(id, Body_Part);
    
    if (scr_chance_value(_bleed_chance - _resistance))
        scr_bleedChange(id, Body_Part, irandom_range(4, 8), _resistance, other.owner);
}

instance_destroy();
