function scr_locationRoomGenerateTagRandomDebugGlobal(arg0)
{
    return scr_locationGenerateTag(global.playerGridX, global.playerGridY) + "!" + scr_locationRoomGenerateTagGlobal() + "!" + arg0;
}
