function scr_guiNameUpdate(arg0, arg1)
{
    with (arg0)
        guiName = __is_undefined(arg1) ? object_get_name(id) : arg1;
}
