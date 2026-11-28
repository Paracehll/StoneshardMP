function scr_locationPositionFloorUpdate(arg0, arg1, arg2)
{
    global.locationPreviousX = global.locationX;
    global.locationPreviousY = global.locationY;
    global.locationX = arg0;
    global.locationY = arg1;
    
    if (global.locationX != global.locationPreviousX || global.locationY != global.locationPreviousY)
    {
        scr_locationPositionChangeTrigger(global.locationX, global.locationY, global.locationPreviousX, global.locationPreviousY);
        __show_debug_message("[LOCATION POSITION UPDATE]  X: " + string(global.locationX) + " Y: " + string(global.locationY) + " PREV X: " + string(global.locationPreviousX) + " PREV Y: " + string(global.locationPreviousY));
    }
    
    global.locationPreviousFloor = global.locationFloor;
    global.locationFloor = arg2;
    
    if (global.locationFloor != global.locationPreviousFloor)
    {
        scr_locationFloorChangeTrigger(global.locationFloor, global.locationPreviousFloor);
        __show_debug_message("[LOCATION FLOOR UPDATE]  FLOOR: " + string(global.locationFloor) + " PREV FLOOR: " + string(global.locationPreviousFloor));
    }
}
