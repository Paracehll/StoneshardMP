try
{
    event_inherited();
}
catch (e)
{
    if (variable_struct_get(self, "__show_error"))
        exit;
    
    __surface_reset_target();
    show_error_message("DIALOGUE RENDER CRASH", e.longMessage);
    print_exception(e);
    variable_struct_set(self, "__show_error", true);
}
