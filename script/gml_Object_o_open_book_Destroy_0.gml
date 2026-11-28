event_inherited();

if (instance_exists(parent))
{
    var _id_name = parent.idName;
    var _did_execute = false;
    
    with (parent.object_index)
    {
        if (idName == _id_name)
        {
            if (!ds_map_find_value(data, "is_execute"))
            {
                ds_map_replace(data, "is_execute", true);
                _did_execute = true;
            }
            
            var _list = scr_atr("Books_Read");
            var _index = ds_list_find_index(_list, idName);
            
            if (_index < 0)
            {
                ds_list_add(_list, idName);
                
                if (object_is_ancestor(object_index, o_inv_treatise))
                    scr_characterStatsUpdateAdd("readTreatises", 1);
                else
                    scr_characterStatsUpdateAdd("readBooks", 1);
            }
            
            generate_mid_text();
        }
    }
    
    with (parent)
    {
        if (_did_execute && script_after_close != -4)
            script_after_close();
    }
}

with (o_inv_slot)
{
    can_pick = true;
    empty = false;
}

with (o_floor_target)
    can_move = true;

instance_destroy(block_gui);
instance_destroy(background);

with (o_modificatorsMenu)
{
    bookActive = false;
    event_user(1);
}

scr_escapeButtonListRemove();
var _snd = (object_index == o_open_book) ? 2365 : 2221;
audio_play_sound(_snd, 4, 0);
