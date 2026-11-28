if (!is_execute && instance_exists(owner) && instance_exists(target))
{
    first_target = target;
    target = scr_shoot_target_miss(target, owner, 75 - owner.Miscast_Chance, false);
    
    if (!instance_exists(target))
    {
        target = instance_create_depth(target_x, target_y, 0, o_attacked_target);
        first_target = target;
    }
    
    if (can_reflect)
        target = scr_skill_reflection(target);
    
    var _xx = x;
    var _yy = y - 10;
    
    if (!is_flying)
    {
        _xx = target.x;
        _yy = target.y;
    }
    
    with (instance_create_depth(_xx, _yy, 0, spell))
    {
        damage = other.damage;
        var _targetCenter = scr_findMaskCenter(other.target);
        direction = point_direction(x, y, _targetCenter[0], _targetCenter[1]);
        visible = other.visible;
        name = other.name;
        owner = other.owner;
        is_crit = other.is_crit;
        target_array = other.target_array;
        count_of_bolts = owner.max_target_count - 1;
        target = other.target;
    }
    
    with (owner)
        scr_unitInterractImpact(id, other.target);
}
