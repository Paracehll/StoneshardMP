function scr_locationRoomGenerateTagRandomDebugDungeon(arg0)
{
    return scr_locationGenerateTag(global.playerGridX, global.playerGridY) + "!" + scr_locationRoomGenerateTagDungeon(global.floor_counter) + "!" + arg0;
}
