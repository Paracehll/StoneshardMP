if (keyboard_check_pressed(vk_enter))
{
    dsDebuggerPrintEvent(1, "CREATE");
    dsDebuggerPrintEvent(2, "CREATE");
    dsDebuggerPrintEvent(5, "CREATE");
}

if (keyboard_check_pressed(vk_backspace))
{
    dsDebuggerPrintEvent(1, "DESTROY");
    dsDebuggerPrintEvent(2, "DESTROY");
    dsDebuggerPrintEvent(5, "DESTROY");
}
