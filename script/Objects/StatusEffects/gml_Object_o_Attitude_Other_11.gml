var msize = ds_map_size(data);
var key = ds_map_find_first(data);
__dsDebuggerListClear(negative);
__dsDebuggerListClear(neg_text);
__dsDebuggerListClear(positive);
__dsDebuggerListClear(pos_text);
__dsDebuggerListClear(mid_text);

for (var i = 0; i < msize; i++)
{
    var value = ds_map_find_value(data, key);
    
    if (!__is_undefined(ds_map_find_value(global.attribute_negative, key)))
    {
        if (value > 0)
        {
            ds_list_add(negative, "+" + string(value) + scr_atr_percent(key));
            ds_list_add(neg_text, ds_map_find_value(global.attribute, key));
        }
        else
        {
            ds_list_add(positive, string(value) + scr_atr_percent(key));
            ds_list_add(pos_text, ds_map_find_value(global.attribute, key));
        }
    }
    else if (value > 0)
    {
        ds_list_add(positive, "+" + string(value) + scr_atr_percent(key));
        ds_list_add(pos_text, ds_map_find_value(global.attribute, key));
    }
    else
    {
        ds_list_add(negative, string(value) + scr_atr_percent(key));
        ds_list_add(neg_text, ds_map_find_value(global.attribute, key));
    }
    
    key = ds_map_find_next(data, key);
}

ds_list_copy(mid_text, pos_text);

for (var i = 0; i < ds_list_size(neg_text); i++)
    ds_list_add(mid_text, ds_list_find_value(neg_text, i));
