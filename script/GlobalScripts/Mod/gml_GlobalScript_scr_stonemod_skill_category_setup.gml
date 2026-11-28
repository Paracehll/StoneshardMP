function scr_stonemod_skill_category_setup(arg0, arg1, arg2, arg3)
{
    var _list = arg2;
    
    with (arg0)
    {
        text = arg1;
        skill = [];
        
        for (var _i = 0; _i < ds_list_size(_list); _i++)
            array_push(skill, ds_list_find_value(_list, _i));
        
        if (array_length(skill) == 0)
            skill = ["1"];
        
        if (sprite_exists(arg3))
            branch_sprite = arg3;
    }
}
