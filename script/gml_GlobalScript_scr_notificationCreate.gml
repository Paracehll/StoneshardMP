function scr_notificationCreate(arg0, arg1, arg2, arg3, arg4 = true)
{
    var _notification = scr_guiCreateContainer(global.guiBaseContainerVisible, 678, -13050);
    
    with (_notification)
    {
        icon = arg0;
        title = arg1;
        subtitle = arg2;
        delay = arg3;
        event_user(0);
    }
    
    return _notification;
}
