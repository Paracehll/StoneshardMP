function scr_bs_path(arg0, arg1)
{
    var seedText = string(int64(arg0));
    return "bestiary_" + seedText + (arg1 ? ".bak" : ".json");
}
