var _parent_object_index = -1;

if (instance_exists(parent))
{
    _parent_object_index = parent.object_index;
    
    if (object_is_ancestor(_parent_object_index, c_container))
    {
        var _list = parent.loot_list;
        var _size = ds_list_size(_list);
        
        if (_size > 0)
            scr_loadContainerContent(_list, object_index, -4, id, false, false);
        
        workbench = true;
    }
    
    if (_parent_object_index == 3317)
        rightContainerBG = 13641;
}

if (scr_caravanPositionGetDistance() == 0)
{
    inventoryCategories = scr_guiCreateContainer(global.guiBaseContainerVisible, 3762, 0, 0, 0, 2);
    
    with (inventoryCategories)
        event_user(0);
}

with (consumsContainer)
    contentType = 4100;

event_inherited();
