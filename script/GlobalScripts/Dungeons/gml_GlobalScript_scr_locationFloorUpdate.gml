function scr_locationFloorUpdate(arg0)
{
    global.locationPreviousFloor = global.locationFloor;
    global.locationFloor = arg0;
    scr_locationFloorTrigger(global.locationFloor, global.locationPreviousFloor);
    __show_debug_message("[LOCATION FLOOR UPDATE] floor: " + string(global.locationFloor) + ", " + "floorPrevious: " + string(global.locationPreviousFloor));
}
