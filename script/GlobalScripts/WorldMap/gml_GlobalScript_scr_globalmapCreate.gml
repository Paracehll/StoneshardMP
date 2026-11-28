function scr_globalmapCreate(arg0 = 0, arg1 = true, arg2 = -4)
{
    if (instance_exists(o_globalmap))
        return -4;
    
    var _globalmap = scr_guiCreateContainer(global.guiBaseContainerGlobalmap, 6785);
    
    with (_globalmap)
    {
        fullscreen = arg1;
        journal = arg2;
        scr_globalmapStateUpdate(arg0);
        event_user(0);
    }
    
    return _globalmap;
}
