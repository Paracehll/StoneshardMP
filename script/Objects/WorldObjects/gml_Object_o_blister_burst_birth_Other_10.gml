if (!is_execute)
{
    if (instance_exists(owner))
    {
        var _id = id;
        
        with (o_skill_aoe_zone)
        {
            if (main_owner == other.owner)
                instance_destroy();
        }
        
        is_execute = true;
        
        with (owner)
            scr_pure_damage(_id, id, 0.06 * max_hp);
        
        var k = 0;
        
        for (var i = -1; i <= 1; i += 1)
        {
            for (var j = -1; j <= 1; j += 1)
            {
                if (i == 0 && j == 0)
                    continue;
                
                with (instance_create_depth(x, y, 0, o_blister_burst_impact))
                {
                    damage = other.damage;
                    owner = other.owner;
                    name = other.name;
                    xx = x + (26 * j);
                    yy = y + (26 * i);
                    k++;
                    is_crit = other.is_crit;
                }
            }
        }
    }
}
