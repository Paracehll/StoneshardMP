function scr_skill_destroy_carpet()
{
    var _id = id;
    
    with (c_dungeoncapert_simple)
    {
        if (place_meeting(x, y, _id))
            event_user(0);
    }
}
