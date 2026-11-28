function scr_dungeon_get_processed_name(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _name = scr_globaltile_dungeon_get("dungeon_name", arg0, arg1, "N/A");
    
    if (_name == "N/A")
    {
        var _id = scr_globaltile_dungeon_get("id", arg0, arg1);
        return "MISSING_" + string(_id);
    }
    
    var _dungeon_type = scr_globaltile_dungeon_get("dungeon_type", arg0, arg1);
    var _name_index = -1;
    var _name_list = undefined;
    var _article_list = undefined;
    var _article = undefined;
    
    switch (_dungeon_type)
    {
        case "Crypt":
            _name_list = global.crypt_preset_name;
            _article_list = global.crypt_article;
            break;
        
        case "Bastion":
            _name_list = global.bastion_preset_name;
            _article_list = global.bastion_article;
            break;
        
        case "Catacombs":
            _name_list = global.dungeon_preset_name;
            _article_list = global.catacombs_article;
            break;
        
        case "Cave":
            _name_list = global.cave_preset_name;
            _article_list = global.cave_article;
            break;
    }
    
    if (!__is_undefined(_name_list))
    {
        _name_index = ds_list_find_index(_name_list, _name);
        
        if (_name_index >= 0)
            _article = ds_list_find_value(_article_list, _name_index);
    }
    
    if (is_string(_article) && _article != "")
        return _article + " " + _name;
    
    return _name;
}
