function scr_glmap_createChunkArray(arg0 = 0)
{
    var len = array_length(global.encounterZone);
    var newChunkArray = array_create(len);
    array_copy(newChunkArray, 0, global.encounterZone, 0, len);
    return newChunkArray;
}
