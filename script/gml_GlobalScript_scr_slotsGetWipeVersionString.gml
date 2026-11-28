function scr_slotsGetWipeVersionString(arg0)
{
    if (arg0 != "N/A")
        arg0 = (os_type == os_windows) ? (arg0 + ".X.X") : (arg0 + ".X");
    
    return arg0;
}
