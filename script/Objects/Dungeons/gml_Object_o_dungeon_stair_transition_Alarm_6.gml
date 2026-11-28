try
{
    with (o_fogrender)
        event_user(2);
}
catch (_error)
{
    __show_debug_message("Сould not find any instance o_controller");
}
