function scr_console_output_list(arg0, arg1)
{
    print_set_style(33554432 | arg1);
    print(arg0);
    print_reset_style();
}
