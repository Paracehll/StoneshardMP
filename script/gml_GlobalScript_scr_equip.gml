function scr_equip()
{
    var quality = -4;
    
    if (argument_count > 1)
        quality = argument[1];
    
    var _item = scr_inventory_add_weapon(argument[0], quality);
    
    with (_item)
    {
        onStart_equipped = true;
        
        if (!equipped)
            event_user(5);
        
        return id;
    }
    
    return -4;
}
