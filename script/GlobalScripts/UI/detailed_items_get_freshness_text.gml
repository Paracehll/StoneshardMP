function detailed_items_get_freshness_text(arg0)
{
    var _fresh = arg0;
    
    if (!is_numeric(_fresh) || _fresh <= 0)
        return "0 " + gml_Script_detailed_items_text("hour_short");
    
    var _showDetail = true;
    
    if (variable_global_exists("detailed_items_show_freshness"))
        _showDetail = global.detailed_items_show_freshness;
    
    if (!_showDetail)
    {
        var _freshDays = ceil(_fresh / 24);
        
        if (variable_global_exists("other_hover") && ds_exists(global.other_hover, ds_type_list))
            return string(_freshDays) + scr_actionsLogGetSpace() + scr_pluralFormChoose(_freshDays, ds_list_find_value(global.other_hover, 53));
        else
            return string(_freshDays) + " " + gml_Script_detailed_items_text("day_short");
    }
    
    var _totalHours = max(0, _fresh);
    var _days = floor(_totalHours / 24);
    var _hours = floor(_totalHours) % 24;
    var _dayText = gml_Script_detailed_items_text("day_short");
    var _hourText = gml_Script_detailed_items_text("hour_short");
    
    if (_days > 0 && _hours > 0)
    {
        return string(_days) + _dayText + " " + string(_hours) + _hourText;
    }
    else if (_days > 0)
    {
        return string(_days) + _dayText;
    }
    else
    {
        var _h = max(1, round(_totalHours));
        return string(_h) + _hourText;
    }
}
