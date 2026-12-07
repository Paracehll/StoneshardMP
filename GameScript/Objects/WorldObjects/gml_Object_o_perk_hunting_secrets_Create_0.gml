event_inherited();
scr_perkTriggerAdd(UnknownEnum.Value_17, function(arg0, arg1)
{
    if (instance_is(arg0, 8345))
        arg1.multiply(1.5);
});

enum UnknownEnum
{
    Value_17 = 17
}
