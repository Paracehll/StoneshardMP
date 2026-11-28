function scr_locationRoomGenerateTagRandomDebug(arg0)
{
    return scr_locationGenerateTag(global.playerGridX, global.playerGridY) + "_" + scr_locationRoomGenerateTag() + "_" + arg0;
}
