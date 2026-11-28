function detailed_items_process_hover(arg0, arg1)
{
    var _item = arg0;
    var _middleText = arg1;
    
    if (!instance_exists(_item))
        return _middleText;
    
    var _showValue = true;
    
    if (variable_global_exists("detailed_items_show_value"))
        _showValue = global.detailed_items_show_value;
    
    var _showQuest = true;
    
    if (variable_global_exists("detailed_items_show_quest"))
        _showQuest = global.detailed_items_show_quest;
    
    var _showCaravan = true;
    
    if (variable_global_exists("detailed_items_show_caravan"))
        _showCaravan = global.detailed_items_show_caravan;
    
    if (_showValue)
    {
        var _valueInfo = gml_Script_detailed_items_get_value_info(_item);
        
        if (_valueInfo != "")
        {
            if (_middleText != "" && _middleText != "N/A")
                _middleText += "\n\n";
            else if (_middleText == "N/A")
                _middleText = "";
            
            _middleText += _valueInfo;
        }
    }
    
    if (_showQuest)
    {
        var _questInfo = gml_Script_detailed_items_get_quest_info(_item);
        
        if (_questInfo != "")
        {
            if (_middleText != "" && _middleText != "N/A")
                _middleText += "\n\n";
            else if (_middleText == "N/A")
                _middleText = "";
            
            _middleText += _questInfo;
        }
    }
    
    if (_showCaravan)
    {
        var _caravanInfo = gml_Script_detailed_items_get_caravan_info(_item);
        
        if (_caravanInfo != "")
        {
            if (_middleText != "" && _middleText != "N/A")
                _middleText += "\n\n";
            else if (_middleText == "N/A")
                _middleText = "";
            
            _middleText += _caravanInfo;
        }
    }
    
    return _middleText;
}
