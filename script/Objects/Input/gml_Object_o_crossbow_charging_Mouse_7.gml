var _availible = false;

with (o_player)
{
    if (ds_list_empty(lock_items) && isCrossbowman)
        _availible = true;
}

if (_availible)
    event_inherited();
