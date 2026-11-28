with (o_skill_aoe_zone)
{
    if (main_owner == other.owner)
    {
        if (instance_exists(main_owner) && is_visible(main_owner))
        {
            var _alarm_count = point_distance(x, y, main_owner.x, main_owner.y) div 5;
            
            with (scr_animationCreate(x, y, 15263, -y + 18))
            {
                alarm[0] = _alarm_count;
                visible = false;
                image_speed = 0;
                image_xscale = -sign(x - other.main_owner.x);
            }
            
            alarm[1] = _alarm_count;
        }
        else
        {
            alarm[1] = 1;
        }
    }
}
