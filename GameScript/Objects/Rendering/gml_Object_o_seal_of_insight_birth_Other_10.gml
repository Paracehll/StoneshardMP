if (!is_execute)
{
    if (instance_exists(o_player))
    {
        if (instance_exists(owner))
        {
            with (o_seal_of_insight)
                instance_destroy();
            
            is_execute = true;
            var _radius = 1;
            
            repeat (3)
            {
                var _array = scr_tile_around_target(owner, _radius);
                var _array_length = array_length(_array);
                
                for (var i = 0; i < _array_length; i += 2)
                {
                    var xx = owner.x + _array[i];
                    var yy = owner.y + _array[i + 1];
                    
                    with (instance_create_depth(xx, yy, 0, spell))
                    {
                        damage = other.damage;
                        name = other.name;
                        owner = other.owner;
                        is_crit = other.is_crit;
                        duration = scr_skill_get_duration(20, owner) + ((is_crit * owner.Miracle_Power) / 100);
                    }
                }
                
                if (_radius == 1)
                    _radius = 2;
            }
        }
    }
}
