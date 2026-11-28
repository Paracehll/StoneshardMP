function scr_actionsLogGetTargetBodypart(arg0)
{
    var _bodypart = "N/A";
    
    with (arg0)
    {
        if (object_is(object_index, 3804) && Body_Parts_Exist)
            _bodypart = scr_actionsLogGetWord(scr_unit_wound_get_log(id, Body_Part));
    }
    
    return _bodypart;
}
