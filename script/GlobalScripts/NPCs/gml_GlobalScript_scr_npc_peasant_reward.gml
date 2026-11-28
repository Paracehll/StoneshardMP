function scr_npc_peasant_reward()
{
    static __create_reward = function(arg0, arg1 = 20, arg2 = 40)
    {
        if (arg0 == 4776)
        {
            with (scr_inventory_add_item(4776, id, irandom_range(arg1, arg2)))
                return id;
        }
        
        with (scr_inventory_add_item(arg0))
        {
            i_index = 0;
            return id;
        }
        
        return -4;
    };
    
    with (owner)
    {
        var _occupation = occupation;
        
        with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        {
            switch (_occupation)
            {
                case "peasant":
                    repeat (irandom_range(1, 2))
                    {
                        var _reward_type = choose(4993, 5209, 4914, 4927, 4995, 5196, 5186, 2038, 4776);
                        __create_reward(_reward_type, 20, 40);
                    }
                    
                    break;
                
                case "bouncer":
                    var _reward_type = choose(5228, 5234, 5198, 5197, 5232, 5238, 5200, 5217, 5188, 5187, 4776);
                    __create_reward(_reward_type, 50, 100);
                    break;
                
                case "vegetable_trader":
                    repeat (irandom_range(5, 7))
                    {
                        var _reward_type = choose(4945, 4948, 4952, 4942, 4937, 4959, 4960, 1701, 4776);
                        __create_reward(_reward_type, 40, 80);
                    }
                    
                    break;
                
                default:
                    var _reward_type = choose(4993, 5209, 4914, 4927, 4995, 5196, 4776);
                    __create_reward(_reward_type);
                    break;
            }
        }
    }
}
