function scr_fontAdd(arg0, arg1)
{
    var _fontPath = working_directory + "fonts/" + arg0;
    return font_add(_fontPath, arg1, false, false, 0, 65311);
}
