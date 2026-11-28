if (!is_execute && instance_exists(owner) && instance_exists(point))
{
    var own;
    
    if (is_player(owner))
    {
        if (instance_exists(o_skill_boulder_toss) && instance_exists(o_skill_boulder_toss.main_target))
            own = o_skill_boulder_toss.main_target;
    }
    else
    {
        own = point;
        
        if (instance_exists(owner.target))
            point = owner.target;
    }
    
    var xx = own.x;
    var yy = own.y;
    is_execute = true;
    
    with (instance_create_depth(xx, yy, 0, spell))
    {
        damage = other.damage;
        direction = point_direction(x, y, other.point.x, other.point.y);
        name = other.name;
        owner = other.owner;
        target = other.point;
        is_crit = other.is_crit;
        
        if (instance_is(own, 5473))
            add_damage = 0.1 * own.duration;
    }
    
    with (owner)
        scr_setside(other.point);
    
    with (own)
    {
        if (object_index == o_runic_boulder)
        {
            last_attacker = -4;
            instance_destroy();
        }
    }
    
    with (o_skill_boulder_toss)
        main_target = -4;
}
