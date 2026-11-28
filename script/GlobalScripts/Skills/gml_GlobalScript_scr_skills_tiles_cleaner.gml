function scr_skills_tiles_cleaner(arg0 = false, arg1 = -4, arg2 = 1)
{
    var _obj_count = 0;
    var _array = global.__skill_tiles_clean;
    var _count = array_length(_array);
    
    for (var i = 0; i < _count; i++)
    {
        var _object_data = _array[i];
        
        with (_object_data.object)
        {
            if (!arg0 || scr_tile_distance(id, arg1) <= arg2)
            {
                _obj_count++;
                
                if (variable_struct_exists(_object_data, "destroy_func"))
                    method(self, _object_data.destroy_func)();
                else
                    instance_destroy();
            }
        }
    }
    
    return _obj_count;
}

function scr_skills_tiles_region_clear(arg0, arg1, arg2, arg3, arg4 = false)
{
    if (!arg4)
    {
        arg0 = arg0 div 26;
        arg1 = arg1 div 26;
        arg2 = arg2 div 26;
        arg3 = arg3 div 26;
    }
    
    var _obj_count = 0;
    var _array = global.__skill_tiles_clean;
    var _count = array_length(_array);
    
    for (var i = 0; i < _count; i++)
    {
        var _object_data = _array[i];
        
        with (_object_data.object)
        {
            if (grid_x >= arg0 && grid_y >= arg1 && grid_x <= arg2 && grid_y <= arg3)
            {
                _obj_count++;
                
                if (variable_struct_exists(_object_data, "destroy_func"))
                    method(self, _object_data.destroy_func)();
                else
                    instance_destroy();
            }
        }
    }
    
    return _obj_count;
}

global.__skill_tiles_clean = [
{
    object: 5411,
    
    destroy_func: function()
    {
        if (object_is_ancestor(object_index, c_skill_aura_smoke))
            event_user(5);
        
        if (!animation_destroy)
        {
            instance_destroy();
        }
        else
        {
            is_execute = true;
            duration = 0;
        }
    }
}, 
{
    object: 5473,
    
    destroy_func: function()
    {
        last_attacker = -4;
        event_user(3);
    }
}, 
{
    object: 9479
}, 
{
    object: 3284
}, 
{
    object: 2699,
    
    destroy_func: function()
    {
        HP = 0;
        corpse_sprite = 4394;
    }
}, 
{
    object: 9346,
    
    destroy_func: function()
    {
        HP = 0;
    }
}, 
{
    object: 226
}];
