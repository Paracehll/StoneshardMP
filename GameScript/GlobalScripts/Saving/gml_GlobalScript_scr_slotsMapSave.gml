function scr_slotsMapSave(arg0)
{
    var _salt = scr_slotsGetSalt();
    scr_dsMapSave(working_directory + "characters_v1" + "/", "characters.map", arg0, _salt, 1);
}
