function scr_skills_check_simple_targets(arg0 = true)
{
    var _id = id;
    
    with (o_rat_new)
    {
        if (place_meeting(x, y, _id))
        {
            if (point_distance(x, y, _id.x, _id.y) < 13)
                event_user(4);
        }
    }
}
