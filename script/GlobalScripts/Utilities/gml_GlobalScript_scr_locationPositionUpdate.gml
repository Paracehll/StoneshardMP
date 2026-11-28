function scr_locationPositionUpdate(arg0, arg1)
{
    global.locationPreviousX = global.locationX;
    global.locationPreviousY = global.locationY;
    global.locationX = arg0;
    global.locationY = arg1;
    global.locationPositionType = global.locationPositionTypeNext;
    global.locationPositionTypeNext = "N/A";
    scr_locationPositionTrigger(global.locationX, global.locationY, global.locationPreviousX, global.locationPreviousY, global.locationPositionType);
    __show_debug_message("[LOCATION POSITION UPDATE] x: " + string(global.locationX) + ", " + "y: " + string(global.locationY) + " | " + "previousX: " + string(global.locationPreviousX) + ", " + "previousY: " + string(global.locationPreviousY) + " | " + "type: " + string(global.locationPositionType) + ", " + "typeNext: " + string(global.locationPositionTypeNext));
}
