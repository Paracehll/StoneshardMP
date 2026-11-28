if (!is_execute)
{
    if (instance_exists(o_player))
    {
        if (instance_exists(point))
        {
            var dur = 1;
            
            if (object_is_ancestor(point.object_index, o_unit))
            {
                var buff = scr_instance_exists_in_list(5912, point.buffs);
                
                if (instance_exists(buff))
                {
                    dur = buff.duration;
                    instance_destroy(buff);
                }
            }
            
            var dmg = 10 * (1 + (owner.Pyromantic_Power / 100)) * (1 + (0.3 * dur));
            
            with (owner)
                scr_audio_play_at(choose(1991, 1992));
            
            is_execute = true;
            var k = 0;
            
            for (var i = -1; i <= 1; i += 1)
            {
                for (var j = -1; j <= 1; j += 1)
                {
                    var _x = point.x + (26 * i);
                    var _y = point.y + (26 * j);
                    
                    if (!scr_pat_prototype(_x, _y, 0, 0) || scr_tile_get_instance(_x, _y, 0, 0))
                    {
                        with (instance_create_depth(_x, _y, 0, o_incineration_impact))
                        {
                            owner = other.owner;
                            name = other.name;
                            damage = dmg;
                            
                            if (dur > 0)
                                chance_add = dur;
                            
                            is_crit = other.is_crit;
                            
                            if (!(i == 0 && j == 0))
                            {
                                visible = false;
                                scr_light_off();
                            }
                            else
                            {
                                always_visible = true;
                                instance_create_depth(x, y, 0, o_explosion_hole);
                                scr_create_fire_on_tile(x, y, owner);
                                scr_set_lt();
                            }
                        }
                    }
                }
            }
        }
    }
}
