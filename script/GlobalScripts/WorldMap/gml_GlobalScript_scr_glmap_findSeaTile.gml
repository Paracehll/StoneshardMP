function scr_glmap_findSeaTile(arg0, arg1)
{
    var rawIndex = scr_glmap_getRawIndex(arg0, arg1, "Water", "Sea", true);
    return rawIndex;
}
