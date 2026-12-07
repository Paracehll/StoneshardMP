var _parent_object_index = parent.object_index;
var _list = parent.loot_list;
var _size = ds_list_size(_list);

if (_size > 0)
    scr_loadContainerContent(_list, object_index, -4, id, false, false);

if (object_is_ancestor(_parent_object_index, o_fireinn_parent))
{
    rightContainerBG = 15429;
    
    if (_size == 0)
        scr_inventory_add_item(5259);
    
    is_static_pot = true;
}
else if (_size == 0)
{
    if (array_length(parent.sprite_array) > 0)
    {
        if (parent.sprite_index == parent.sprite_array[0])
        {
            scr_inventory_add_item(5259);
            have_pot = true;
        }
    }
}
else
{
    with (parent)
    {
        if (array_length(sprite_array) > 0)
        {
            if (sprite_index == sprite_array[0])
                other.have_pot = true;
        }
    }
}

if (scr_caravanPositionGetDistance() == 0)
{
    inventoryCategories = scr_guiCreateContainer(global.guiBaseContainerVisible, 3762, 0, 0, 0, 2);
    
    with (inventoryCategories)
        event_user(0);
}

with (foodContainer)
    contentType = 4100;

event_inherited();
