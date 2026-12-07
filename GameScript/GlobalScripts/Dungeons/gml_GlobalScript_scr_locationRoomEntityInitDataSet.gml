global.locationRoomEntityType = "N/A";
global.locationRoomEntityTag = "N/A";
global.locationRoomEntityPresetTag = "N/A";
global.locationRoomEntityTypePrevious = "N/A";
global.locationRoomEntityTagPrevious = "N/A";
global.locationRoomEntityPresetTagPrevious = "N/A";

function scr_locationRoomEntityInitDataSet(arg0, arg1, arg2)
{
    global.locationRoomEntityTypePrevious = global.locationRoomEntityType;
    global.locationRoomEntityTagPrevious = global.locationRoomEntityTag;
    global.locationRoomEntityPresetTagPrevious = global.locationRoomEntityPresetTag;
    global.locationRoomEntityType = arg0;
    global.locationRoomEntityTag = arg1;
    global.locationRoomEntityPresetTag = arg2;
}
