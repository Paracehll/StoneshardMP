var _buffsArray = -1;
var _buffsArrayLength = 0;
var _buffsArrayEqual = true;

with (o_player)
{
    var _buffsList = buffs;
    var _buffsListSize = ds_list_size(_buffsList);
    
    if (_buffsListSize)
    {
        var _megalomaniaExists = false;
        _buffsArray = [];
        _buffsArrayLength = 0;
        
        for (var _i = 0; _i < _buffsListSize; _i++)
        {
            var _buff = ds_list_find_value(_buffsList, _i);
            var _buffObjectIndex = _buff.object_index;
            var _buffInvisible = object_is_ancestor(_buffObjectIndex, o_invisible_buff);
            var _megalomaniaInvisible = _megalomaniaExists && (object_is_ancestor(_buffObjectIndex, o_physical_debuff) || object_is_ancestor(_buffObjectIndex, o_mental_debuff) || object_is_ancestor(_buffObjectIndex, o_magical_debuff));
            
            if ((!_buffInvisible || global.buff_info || gml_Script_scr_he_hud(_buff, _buffsList)) && !_megalomaniaInvisible)
            {
                _buffsArray[_buffsArrayLength] = _buff;
                _buffsArrayLength++;
            }
        }
    }
}

if (_buffsArray != -1)
    _buffsArrayEqual = array_equals(buffsArray, _buffsArray);

if (_buffsArrayEqual)
{
    event_user(2);
}
else
{
    buffsArray = _buffsArray;
    buffsArrayLength = _buffsArrayLength;
    event_user(0);
}
