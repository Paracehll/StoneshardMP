function scr_controlActionKeyLoad(arg0, arg1, arg2, arg3, arg4, arg5 = false)
{
    var _macroKeyString = string(arg0);
    global.control_buttons[arg0] = [scr_controlActionKeyValidate(ini_read_real("control", _macroKeyString + "_0", arg1)), scr_controlActionKeyValidate(ini_read_real("control", _macroKeyString + "_1", arg2)), ini_read_real("control", _macroKeyString + "_0_m", arg3), ini_read_real("control", _macroKeyString + "_1_m", arg4), arg5];
}
