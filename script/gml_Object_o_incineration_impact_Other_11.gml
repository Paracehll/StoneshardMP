if (!instance_exists(owner))
    exit;

event_inherited();
var _crit = is_crit ? max(1, owner.Miracle_Power / 100) : 1;
Fire_Damage = damage;
scr_skill_damage();
scr_noise_produce(scr_noise_spell_cast(14), x div 26, y div 26);
chance = ((20 * (owner.Magic_Power + owner.Pyromantic_Power)) / 100) * chance_add * (1 - (target.Fire_Resistance / 100));

if (scr_chance_value(chance))
    scr_effect_create(5912, irandom_range(2, 3) * _crit, target, owner);

with (o_pass_skill_excess_heat)
{
    target = other.target;
    event_user(3);
}
