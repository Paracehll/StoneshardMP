if (!is_execute && instance_exists(owner))
{
    var _x = owner.x;
    var _y = owner.y;
    
    with (o_skill_aoe_zone)
    {
        if (main_owner == other.owner)
            instance_destroy();
    }
    
    instance_create_depth(_x, _y, 0, o_explosion_hole);
    is_execute = true;
    var _array = [1284, 1282, 1283, 1293, 1279, 1292, 1285, 1286];
    var _k = 0;
    
    for (var i = -1; i <= 1; i += 1)
    {
        for (var j = -1; j <= 1; j += 1)
        {
            if (i == 0 && j == 0)
                continue;
            
            var _xx = _x + (26 * j);
            var _yy = _y + (26 * i);
            
            if (scr_pat_prototype(_xx, _yy) && !scr_tile_get_instance(_xx, _yy))
            {
                _k++;
            }
            else if (scr_water_filter(_xx, _yy, _xx, _yy))
            {
                with (instance_create_depth(_x, _y, 0, o_flame_ring_impact))
                {
                    damage = other.damage;
                    owner = other.owner;
                    name = other.name;
                    xx = _xx;
                    yy = _yy;
                    sprite_index = _array[_k];
                    scr_set_lt();
                    _k++;
                    is_crit = other.is_crit;
                    len = point_distance(x, y, owner.x, owner.y);
                }
            }
            else
            {
                _k++;
            }
        }
    }
}
