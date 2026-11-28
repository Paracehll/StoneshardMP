function detailed_items_process_potion_desc(arg0, arg1)
{
    var _item = arg0;
    var _desc = arg1;
    
    if (!instance_exists(_item))
        return _desc;
    
    var _showPotion = true;
    
    if (variable_global_exists("detailed_items_show_potion"))
        _showPotion = global.detailed_items_show_potion;
    
    var _showValue = true;
    
    if (variable_global_exists("detailed_items_show_value"))
        _showValue = global.detailed_items_show_value;
    
    var _extra = "";
    
    if (_showValue)
    {
        var _valInfo = gml_Script_detailed_items_get_value_info(_item);
        
        if (_valInfo != "")
            _extra += _valInfo;
    }
    
    if (_showPotion)
    {
        var _ptInfo = gml_Script_detailed_items_get_potion_info(_item);
        
        if (_ptInfo != "")
        {
            if (_extra != "")
                _extra += "\n\n";
            
            _extra += _ptInfo;
        }
    }
    
    if (_extra != "")
    {
        if (_desc != "" && _desc != "N/A")
            _desc = _extra + "\n\n" + _desc;
        else
            _desc = _extra;
    }
    
    return _desc;
}
