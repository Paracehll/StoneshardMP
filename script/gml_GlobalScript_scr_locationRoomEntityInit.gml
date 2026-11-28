function scr_locationRoomEntityInit(arg0)
{
    roomEntityIsLoaded = false;
    scr_locationRoomEntityGenerateHash(arg0, "N/A");
    scr_locationRoomEntityGenerateType(arg0, global.locationRoomEntityType);
    scr_locationRoomEntityGenerateTag(arg0, global.locationRoomEntityTag);
    scr_locationRoomEntityGeneratePresetTag(arg0, global.locationRoomEntityPresetTag);
    scr_locationRoomEntityInitSavable(arg0, true);
    scr_locationRoomEntityInitDestroyable(arg0, true);
}
