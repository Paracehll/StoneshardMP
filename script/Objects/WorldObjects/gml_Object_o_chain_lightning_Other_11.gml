if (instance_exists(owner))
    Shock_Damage = math_round(10 * ((100 + owner.Electromantic_Power) / 100));

if (instance_exists(target))
{
    if (!object_is_ancestor(target.object_index, o_unit))
        scr_skill_electromancy_water(-4, Shock_Damage / 2);
}
else
{
    scr_skill_electromancy_water(-4, Shock_Damage / 2);
    instance_destroy();
}
