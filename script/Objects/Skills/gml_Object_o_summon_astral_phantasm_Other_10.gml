if (!is_execute && instance_exists(owner))
{
    var _scale_x = owner.image_xscale;
    xx = point.x;
    yy = point.y;
    
    with (scr_enemy_summon(xx, yy, 9346, 9502, owner))
        image_xscale = _scale_x;
    
    is_execute = true;
}
