if (!global.skill_select && !global.scrollbar_drag && !scr_is_cutscene())
{
    var _instancesListSize = ds_list_size(instancesList);
    
    if (_instancesListSize)
    {
        var _index = _instancesListSize - 1;
        var _id = ds_list_find_value(instancesList, _index);
        var _event = ds_list_find_value(eventsList, _index);
        var _name = ds_list_find_value(namesList, _index);
        
        if (instance_exists(_id))
        {
            with (_id)
                event_user(_event);
        }
        else
        {
            show_error_message("ESCAPE CONTROLLER ERROR", "Instance (" + string(id) + ", " + string(_name) + ") doesn't exist!");
            scr_escapeButtonListRemove(_id);
        }
    }
    else
    {
        with (o_gui_button_settings)
            event_user(0);
    }
}
