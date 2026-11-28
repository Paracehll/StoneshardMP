if (!is_execute && instance_exists(o_player) && instance_exists(point))
{
    if (can_reflect)
        point = scr_skill_reflection(point, -4, check_tp);
    
    var _xx = x;
    var _yy = y - 10;
    
    if (!is_flying)
    {
        _xx = point.x;
        _yy = point.y;
    }
    
    is_execute = true;
    
    with (instance_create_depth(_xx, _yy, 0, spell))
    {
        damage = other.damage;
        var _pointCenter = scr_findMaskCenter(other.point);
        direction = point_direction(x, y, _pointCenter[0], _pointCenter[1]);
        owner = other.owner;
        target = other.point;
        is_crit = other.is_crit;
        
        if (variable_instance_get_ext(id, "name", "N/A") == "N/A")
            name = other.name;
    }
    
    with (owner)
        scr_unitInterractImpact(id, other.point);
}
