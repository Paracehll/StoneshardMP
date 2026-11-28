event_user(1);

if (instance_exists(owner))
    Fire_Damage = 7 * (1 + (owner.Pyromantic_Power / 100));
else
    Fire_Damage = 8;

if (target)
{
    if (instance_exists(target))
    {
        if (object_is_ancestor(target.object_index, o_enemy))
        {
            if (scr_instance_exists_in_list(5912, target.buffs))
                Fire_Damage *= 1.5;
        }
    }
}

event_inherited();

if (instance_exists(target) && !is_shield_block)
{
    if (object_is_ancestor(target.object_index, o_unit))
    {
        if (target.HP > 0)
            scr_skill_call_passive(6558, owner, target);
        
        with (o_pass_skill_excess_heat)
        {
            target = other.target;
            event_user(3);
        }
    }
}
