function scr_guiCreateText(arg0, arg1, arg2 = 0, arg3 = 0, arg4 = "N/A", arg5 = 16777215, arg6 = global.f_dmg)
{
    var _guiText = scr_guiCreateSimple(arg0, 6787, arg1, arg2, arg3);
    
    with (_guiText)
    {
        text = arg4;
        color = arg5;
        font = arg6;
        event_user(15);
    }
}
