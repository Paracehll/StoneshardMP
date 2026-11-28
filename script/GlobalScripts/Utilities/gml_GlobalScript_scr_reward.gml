function scr_reward(arg0)
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        gold = arg0;
        scr_inventory_add_item(4776, id, arg0);
        return id;
    }
    
    return -4;
}

function scr_reward_ext(arg0, arg1 = true, arg2 = -4)
{
    if (!instance_exists(arg2))
        arg2 = scr_guiCreateContainer(global.guiBaseContainerVisible, 4762);
    
    with (arg2)
    {
        do
        {
            var _stack_size = min(2000, arg0);
            
            if (_stack_size > 100 && arg1)
            {
                with (scr_inventory_add_item(4774))
                    scr_container_add_gold(_stack_size);
            }
            else
            {
                if (_stack_size > 100)
                    _stack_size = 100;
                
                scr_inventory_add_item(4776, id, _stack_size);
            }
            
            arg0 -= _stack_size;
        }
        until (arg0 <= 0);
        
        return id;
    }
    
    return -4;
}
