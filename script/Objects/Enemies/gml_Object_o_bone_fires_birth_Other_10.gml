if (!is_execute)
{
    if (instance_exists(o_player))
    {
        if (instance_exists(point))
        {
            var _id = id;
            is_execute = true;
            
            with (o_skeleton_manticore)
            {
                scr_animationCreate(x, y, 13607, depth, false, true);
                instance_create_depth(x, y, 0, o_explosion_hole);
                instance_destroy_enemy_not_execute();
                
                with (instance_create_depth(x, y, 0, o_bone_fire))
                {
                    owner = _id.owner;
                    duration = 8;
                }
                
                var r = 3;
                var i = -r;
                
                while (i <= r)
                {
                    var j = -r;
                    
                    while (j <= r)
                    {
                        if (i == 0 && j == 0)
                        {
                        }
                        else
                        {
                            var _x = x + (26 * i);
                            var _y = y + (26 * j);
                            
                            with (instance_create_depth(_x, _y, 0, o_bone_fires_impact))
                            {
                                owner = _id.owner;
                                name = _id.name;
                                damage = _id.damage;
                                is_crit = _id.is_crit;
                            }
                        }
                        
                        j += 1;
                    }
                    
                    i += 1;
                }
            }
        }
    }
}
