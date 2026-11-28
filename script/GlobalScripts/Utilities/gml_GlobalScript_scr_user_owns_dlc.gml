function scr_user_owns_dlc(arg0)
{
    var _dlc_product_id = scr_dlc_product_resolve_id(arg0);
    
    if (__is_undefined(_dlc_product_id))
        return false;
    
    if (steam_initialised())
    {
        return steam_user_owns_dlc(_dlc_product_id);
    }
    else if (galaxy_initialised() || os_type == os_linux)
    {
        if (os_type == os_linux)
        {
            if (arg0 == UnknownEnum.Value_0)
                return file_exists(program_directory + "supporter_pack.txt");
            else if (arg0 == UnknownEnum.Value_1)
                return file_exists(program_directory + "character_pack.txt");
        }
        
        return galaxy_dlc_is_installed(_dlc_product_id);
    }
    else if (epicgames_initialised())
    {
        if (arg0 == UnknownEnum.Value_0)
            return file_exists("supporter_pack.txt");
        else if (arg0 == UnknownEnum.Value_1)
            return file_exists("character_pack.txt");
    }
    
    return false;
}

enum UnknownEnum
{
    Value_0,
    Value_1
}
