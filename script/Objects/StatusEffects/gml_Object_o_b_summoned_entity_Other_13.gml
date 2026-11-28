var _skill = scr_passive_skill_is_open(6865, owner, true);

if (_skill)
{
    if (scr_attack_result_is_melee() && instance_exists(attacker) && instance_exists(owner))
    {
        scr_damage_init();
        Arcane_Damage = 0.1 * owner.max_hp;
        scr_damage_with_calc(attacker, true, 0, _skill, false);
    }
}
