function scr_unit_try_invoke_post_damage(arg0, arg1)
{
    with (arg0)
    {
        if (is_player(arg1))
            scr_perkTriggerCall(UnknownEnum.Value_1, arg0);
        
        var _method = variable_struct_get(self, "postTakeDamage");
        
        if (is_method(_method))
        {
            if (!instance_is(arg1, 3804))
            {
                if (!variable_instance_exists(arg1, "owner"))
                    break;
                
                arg1 = arg1.owner;
            }
            
            _method(arg1);
            return true;
        }
    }
    
    return false;
}

enum UnknownEnum
{
    Value_1 = 1
}
