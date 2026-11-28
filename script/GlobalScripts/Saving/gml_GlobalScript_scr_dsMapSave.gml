function scr_dsMapSave(arg0, arg1, arg2, arg3 = "", arg4 = true)
{
    if (ds_exists(arg2, ds_type_map))
    {
        var _mapStringHash = scr_stringHashSave(json_encode(arg2), arg3);
        
        if (arg4)
            scr_bufferSave(arg0, arg1, _mapStringHash);
        else
            scr_fileSave(arg0, arg1, _mapStringHash);
    }
    else
    {
        show_error_message("DS MAP " + string(arg1) + " ERROR (DOESN'T EXIST)", "File will not be overwritten!");
    }
}
