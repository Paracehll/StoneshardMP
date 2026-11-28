if (can_broke)
{
    var _name = name;
    var _execute = is_execute;
    var _placelist = placelist;
    var _placelist_offset = placelist_offset;
    var _is_placelist_last_force = is_placelist_last_force;
    scr_locationRoomEntityInitDataSet(roomEntityType, roomEntityTag, roomEntityPresetTag);
    event_perform_object(c_broken, ev_create, 0);
    scr_locationRoomEntityInitDataResetPrevious();
    
    if (_is_placelist_last_force)
    {
        placelist = _placelist;
        placelist_offset = _placelist_offset;
    }
    
    name = _name;
    is_execute = _execute;
    event_user(10);
    in_grid = false;
}

if (hasOwner)
    scr_locationRoomEntityGenerateTag(id, "crime");
