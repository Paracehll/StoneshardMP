function scr_glmap_removeZone(arg0, arg1, arg2)
{
    var zone = scr_glmap_getZone(arg0, arg1, arg2);
    array_delete(arg0, zone.number, 1);
}
