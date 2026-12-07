if (instance_exists(owner))
    Shock_Damage = math_round(8 * ((100 + owner.Electromantic_Power) / 100));

if (instance_exists(target))
{
    var _dir = direction;
    
    with (scr_skill_create_impact(target.x, target.y, 13269))
    {
        image_angle = 0;
        
        repeat (8 + irandom(4))
        {
            with (instance_create_depth(x + irandom_range(-3, 3), y, 0, o_lighting_particle))
            {
                speed = 4 + random(4);
                direction = random_range(20, 160);
            }
        }
    }
    
    if (!object_is_ancestor(target.object_index, o_unit))
        scr_skill_electromancy_water(-4, Shock_Damage / 2);
}
else
{
    scr_skill_electromancy_water(-4, Shock_Damage / 2);
    instance_destroy();
}
