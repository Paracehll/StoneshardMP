event_inherited();

if (instance_exists(owner) && damage && can_deal_damage)
{
    can_deal_damage = false;
    scr_pure_damage(id, target, math_round(6 * (1 + (owner.Geomantic_Power / 100))));
    
    with (target)
    {
        var key = ds_map_find_first(Body_Parts_map);
        
        repeat (ds_map_size(Body_Parts_map))
        {
            scr_injuryChange(id, key, -3);
            key = ds_map_find_next(Body_Parts_map, key);
        }
    }
}
