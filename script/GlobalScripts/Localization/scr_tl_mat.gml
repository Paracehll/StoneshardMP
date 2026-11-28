function scr_tl_mat(arg0)
{
    var _k = string(arg0);
    
    if (variable_global_exists("item_material") && is_numeric(global.item_material) && global.item_material >= 0 && ds_exists(global.item_material, ds_type_map))
    {
        var _v = ds_map_find_value(global.item_material, _k);
        
        if (is_string(_v) && _v != "")
            return _v;
    }
    
    var _t = scr_tl_t("tag_" + _k);
    
    if (_t != ("tag_" + _k))
        return _t;
    
    return _k;
}
