function scr_loot_drop_consum_category()
{
    var _id_name = argument[0];
    var _tags = argument[1];
    var _is_identified = argument[2];
    var _chance = argument[3];
    var _consum = scr_weapon_array_get_consum(_id_name, _tags);
    
    if (_consum != -4)
    {
        var _asset = __asset_get_index("o_loot_" + _consum);
        
        if (!object_exists(_asset))
        {
            __show_debug_message(_consum + "  not exist");
        }
        else
        {
            with (scr_loot(_asset, x, y, _chance))
            {
                if (_is_identified)
                    identified = true;
                
                return id;
            }
        }
    }
}
