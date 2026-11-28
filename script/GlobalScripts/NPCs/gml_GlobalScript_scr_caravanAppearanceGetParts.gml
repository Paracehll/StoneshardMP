function scr_caravanAppearanceGetParts(arg0)
{
    var _array = [];
    
    if (__asset_get_index("s_inv_appearance_base_" + arg0) != -1)
        array_push(_array, "base");
    
    if (__asset_get_index("s_inv_appearance_tent_" + arg0) != -1)
        array_push(_array, "tent");
    
    if (__asset_get_index("s_inv_appearance_cart_" + arg0) != -1)
        array_push(_array, "cart");
    
    if (__asset_get_index("s_inv_flag_" + arg0) != -1)
        array_push(_array, "flag");
    
    return _array;
}
