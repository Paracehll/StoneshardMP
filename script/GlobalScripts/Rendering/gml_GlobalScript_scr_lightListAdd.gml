function scr_lightListAdd(arg0)
{
    with (o_shader_start)
    {
        var _index = ds_list_find_index(lightMaterialList, arg0);
        
        if (_index == -1)
            ds_list_add(lightMaterialList, arg0);
    }
}
