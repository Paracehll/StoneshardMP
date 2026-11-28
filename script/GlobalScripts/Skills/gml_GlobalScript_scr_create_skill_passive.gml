function scr_create_skill_passive(arg0, arg1 = UnknownEnum.Value_0)
{
    var _branch = "";
    
    if (instance_exists(arg0))
        _branch = arg0.branch;
    
    with (arg0)
    {
        if (owner == other.id)
        {
            with (owner)
                scr_enemy_skill_add_to_set(arg1, other.id);
            
            return false;
        }
    }
    
    with (scr_guiCreateInteractive(-4, arg0))
    {
        owner = other.id;
        var _id = id;
        
        with (owner)
        {
            ds_list_add(pass_skill, _id);
            scr_enemy_skill_add_to_set(arg1, _id);
        }
        
        visible = false;
        is_enemy_skill = true;
        is_open = arg1 == UnknownEnum.Value_0 || arg1 == UnknownEnum.Value_1;
        branch = _branch;
        persistent = false;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1
}
