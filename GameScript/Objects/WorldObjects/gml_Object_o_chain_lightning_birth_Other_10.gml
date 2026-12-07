if (!is_execute && instance_exists(point) && instance_exists(owner))
{
    var xx, yy;
    
    if (is_flying)
    {
        xx = x;
        yy = y - 10;
    }
    else
    {
        xx = point.x;
        yy = point.y;
    }
    
    is_execute = true;
    
    with (instance_create_depth(xx, yy, 0, spell))
    {
        damage = other.damage;
        var _pointCenter = scr_findMaskCenter(other.point);
        direction = point_direction(x, y, _pointCenter[0], _pointCenter[1]);
        name = other.name;
        owner = other.owner;
        target = other.point;
        is_crit = other.is_crit;
        depth = owner.depth - 1;
        target_x = owner.x;
        target_y = owner.y;
    }
    
    with (owner)
        scr_unitInterractImpact(id, other.point);
}
