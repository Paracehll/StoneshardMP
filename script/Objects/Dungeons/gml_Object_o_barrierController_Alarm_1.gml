var _instancesList = global.instancesList;
var _instancesListSize = 0;
event_user(0);

with (c_barrierTree)
{
    unitMeeting = false;
    
    if (!visible && !scr_isInFog(grid_x, grid_y))
        visible = true;
}

with (c_barrierFade)
    unitMeeting = false;

with (o_wall)
    unitMeeting = false;

with (o_doubledoor_hor_down)
    unitMeeting = false;

with (o_barrier_wall_fade)
    unitMeeting = false;

with (o_unit)
{
    if (!visible)
        continue;
    
    var _unitX = x;
    var _unitY = y;
    var _unitID = id;
    _instancesListSize = instance_place_list(_unitX, _unitY, 6994, _instancesList, false);
    
    for (var _i = 0; _i < _instancesListSize; _i++)
    {
        with (ds_list_find_value(_instancesList, _i))
        {
            if (!unitMeeting)
                unitMeeting = visible && spriteBottom && _unitY < y;
        }
    }
    
    __dsDebuggerListClear(_instancesList);
    _instancesListSize = instance_place_list(_unitX, _unitY, 6995, _instancesList, false);
    
    for (var _i = 0; _i < _instancesListSize; _i++)
    {
        with (ds_list_find_value(_instancesList, _i))
        {
            if (!unitMeeting)
                unitMeeting = visible && _unitY < y;
        }
    }
    
    __dsDebuggerListClear(_instancesList);
    
    with (o_wall)
    {
        if (!unitMeeting)
        {
            if (_unitY < (y + 26) && (image_index == 1 || image_index == 2 || image_index == 8 || object_is(object_index, 3634)))
                unitMeeting = true;
        }
    }
    
    with (o_barrier_wall_fade)
    {
        if (!unitMeeting)
            unitMeeting = _unitY < (y + 26);
    }
    
    with (o_doubledoor_hor_down)
    {
        if (!unitMeeting)
            unitMeeting = _unitY < (y + 26);
    }
    
    if (sprite_index_mask_fade != -1)
    {
        fade_unit_meeting = false;
        _instancesListSize = instance_place_list(_unitX, _unitY, 3804, _instancesList, false);
        
        for (var _i = 0; _i < _instancesListSize; _i++)
        {
            with (ds_list_find_value(_instancesList, _i))
            {
                if (_unitID != id && _unitY > y)
                    other.fade_unit_meeting = true;
            }
            
            if (fade_unit_meeting)
                break;
        }
        
        __dsDebuggerListClear(_instancesList);
    }
}

event_user(1);
alarm[1] = unitDelay;
