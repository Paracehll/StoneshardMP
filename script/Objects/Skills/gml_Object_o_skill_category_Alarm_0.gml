if (skill[0] == "1")
{
    disabled = true;
}
else
{
    scr_guiInteractiveEventUpdate(id, 1);
    scr_guiInteractiveStateUpdate(id, 0, 1, 4);
    var _skillsArrayLength = array_length(skill);
    var _rightContainer = o_skillmenu.rightContainer;
    var _owner = id;
    var _branch = string_lower(text);
    var _category = category;
    
    for (var _i = 0; _i < _skillsArrayLength; _i++)
    {
        var _skill = skill[_i];
        
        if (!is_string(_skill))
        {
            with (scr_guiCreateInteractive(_rightContainer, _skill, depth - 1))
            {
                owner_creator = _owner;
                branch = _branch;
                category = _category;
            }
        }
    }
    
    if (connectionsRender == -4)
        connectionsRender = scr_guiCreateSimple(_rightContainer, 3026, o_skillmenu.depth - 1);
    
    event_user(14);
}
