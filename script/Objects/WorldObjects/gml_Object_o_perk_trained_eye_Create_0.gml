event_inherited();
scr_atr_add_simple("Hunter's Grit", 20);
scr_atr_add_simple("Survaval Skills Learned", 0);

if (__is_undefined(scr_atr("UnicDenList")))
    scr_atr_add_list("UnicDenList", __dsDebuggerListCreate());

scr_perkTriggerAdd(UnknownEnum.Value_12, function(arg0, arg1, arg2, arg3, arg4)
{
    if ((arg2 == "PointOfInterest" && (arg3 == "Animal" || arg3 == "Monster")) || arg3 == "Cave")
    {
        if (scr_atr("Hunter's Grit") < 40)
        {
            scr_atr_incr_simple("Received_XP", 1);
            scr_atr_incr_simple("Hunter's Grit", 1);
        }
        
        var _list = scr_atr("UnicDenList");
        
        if (ds_list_find_index(_list, arg4) == -1)
        {
            ds_list_add(_list, arg4);
            var _size = ds_list_size(_list);
            
            if (_size <= 12 && (_size % 4) == 0)
                scr_atr_incr("AP", 1);
        }
    }
});
scr_perkTriggerAdd(UnknownEnum.Value_13, function(arg0)
{
    if (arg0.branch == "survival" && !arg0.created_on_start)
    {
        if ((global.open_survival_skill - scr_atr("Survaval Skills Learned")) >= 3)
        {
            scr_atr_set("Survaval Skills Learned", global.open_survival_skill);
            scr_atr_incr_simple("SP", 1);
        }
    }
});

enum UnknownEnum
{
    Value_12 = 12,
    Value_13
}
