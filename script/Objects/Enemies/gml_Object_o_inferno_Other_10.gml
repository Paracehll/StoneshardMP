scr_damage_init();

if (instance_exists(o_player))
{
    if (instance_exists(target) && instance_exists(owner))
    {
        if (!disable)
        {
            if (instance_is(target, 677))
            {
                Fire_Damage = 10 * (1 + (owner.Pyromantic_Power / 100));
                scr_skill_damage();
            }
            
            damage = 10 * (1 + (owner.Pyromantic_Power / 100));
            
            if (scr_water_filter(x, y, x, y))
            {
                with (instance_create_depth(x, y, 0, o_inferno_tile))
                {
                    damage = other.damage;
                    owner = other.owner;
                    duration = scr_skill_get_duration(duration, owner);
                }
            }
            
            var count = 0;
            
            with (object_index)
            {
                if (main_owner == other.main_owner)
                    count++;
            }
            
            if (count == 1 && is_player(owner))
                scr_allturn();
        }
    }
}
