event_inherited();
instance_destroy(block_gui);
scr_escapeButtonListRemove();

if (!is_delete)
{
    var _current_left = scr_inventory_get_left_current();
    var _current_right = scr_inventory_get_right_current();
    
    if (instance_is(_current_right, 2229))
    {
        with (_current_right)
            scr_adaptiveMenusPositionUpdate();
    }
    
    if (global.auto_inventory_close && !global.inv_select && _current_left == -4)
    {
        with (o_inventory)
            event_user(2);
    }
    
    with (parent)
        is_open = false;
    
    with (o_skill_ico)
        event_user(15);
}

scr_gold_count();
