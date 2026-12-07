if (!is_execute)
{
    if (instance_exists(o_player))
    {
        xx = point_x;
        yy = point_y;
        is_execute = true;
        
        with (instance_create_depth(xx, yy, 0, spell))
        {
            damage = other.damage;
            direction = point_direction(x, y, other.target.x, other.target.y);
            name = other.name;
            owner = other.owner;
            target = other.target;
            is_crit = other.is_crit;
        }
        
        with (owner)
            scr_setside(other.target);
    }
}
