event_inherited();

if (!instance_exists(owner))
    exit;

if (instance_exists(target))
{
    if (distance_from_middle != 0)
    {
        var _crit = is_crit ? max(1, owner.Miracle_Power / 100) : 1;
        Arcane_Damage = 9 * (1 + (owner.Arcanistic_Power / 100)) * _crit;
        scr_skill_damage(target, false);
        
        if (target != owner.id)
        {
            var _is_knockback = false;
            var _knockback_chance = (90 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100)) - target.Knockback_Resistance;
            
            if (scr_chance_value(_knockback_chance))
            {
                if (distance_from_middle >= 2)
                    _is_knockback = scr_cast_knockback(5266, target, 1, true);
                else if (distance_from_middle == 1)
                    _is_knockback = scr_cast_knockback(5266, target);
            }
            
            var _chance = 40 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100) * (1 - (target.Knockback_Resistance / 100));
            
            if (is_crit)
                _chance *= 2;
            
            if (scr_chance_value(_chance))
            {
                if (scr_chance_value(50))
                    scr_effect_create(5917, 2, target, target);
                else
                    scr_effect_create(5922, 3, target, target);
            }
            
            scr_skill_call_passive(654, owner, target, false, "", _is_knockback);
        }
    }
}
