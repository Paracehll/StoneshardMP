function scr_locationRoomGenerateTagRandomDebugRoom(arg0, arg1)
{
    return scr_locationGenerateTag(global.playerGridX, global.playerGridY) + "!" + scr_locationRoomGenerateTagRoom(arg1) + "!" + arg0;
}
