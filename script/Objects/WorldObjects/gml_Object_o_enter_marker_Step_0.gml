if (!enter && alarm[0] == -1 && place_meeting(x, y, o_player))
{
    if (!scr_enterMarkerExists(tag))
    {
        scr_enterMarkerAdd(tag);
        event_user(0);
    }
    
    enter = true;
    instance_destroy();
}
