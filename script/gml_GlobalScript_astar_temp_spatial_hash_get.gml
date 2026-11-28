function astar_temp_spatial_hash_get(arg0, arg1, arg2, arg3, arg4 = true)
{
    with (arg0.temp_spatial_hash)
    {
        if (!arg4)
        {
            arg1 = arg1 div 26;
            arg2 = arg2 div 26;
        }
        
        arg3 = string(arg1) + "_" + string(arg2) + "_" + arg3;
        return variable_struct_exists(self, arg3);
    }
    
    return false;
}
