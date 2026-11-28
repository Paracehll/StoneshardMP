event_inherited();

if (__is_undefined(ds_map_find_value(data, "is_execute")))
    scr_perkTriggerCall(UnknownEnum.Value_10, id);

enum UnknownEnum
{
    Value_10 = 10
}
