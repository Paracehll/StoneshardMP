blockGUI = scr_guiCreateSimple(global.guiBaseContainerHidden, 6850, -12500);

with (o_inventory)
    event_user(2);

with (o_skillmenu)
    event_user(2);

with (o_character_panel)
    event_user(2);

sight = -4;
key = ds_map_find_first(global.sight_text);

clipboardUpdate = function()
{
    if (sight == -4)
    {
        clipboard_set_text("");
    }
    else
    {
        var _string = "text = global.sight_text[? \"" + key + "\"];\r\n";
        
        with (sight)
        {
            var _placelistLength = array_length(placelist);
            _string += "placelist = [";
            
            for (var _i = 0; _i < _placelistLength; _i++)
            {
                _string += string(placelist[_i]);
                
                if ((_i + 1) != _placelistLength)
                    _string += ", ";
            }
            
            _string += "];";
        }
        
        clipboard_set_text(_string);
    }
};
