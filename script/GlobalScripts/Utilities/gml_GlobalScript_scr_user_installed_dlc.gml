function scr_user_installed_dlc(arg0)
{
    var _dlc_product_id = scr_dlc_product_resolve_id(arg0);
    
    if (__is_undefined(_dlc_product_id))
        return false;
    
    if (steam_initialised())
        return steam_user_installed_dlc(_dlc_product_id);
    else
        return scr_user_owns_dlc(_dlc_product_id);
}
