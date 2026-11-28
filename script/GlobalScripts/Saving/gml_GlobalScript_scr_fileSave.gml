function scr_fileSave(arg0, arg1, arg2, arg3 = false)
{
    var _filePath = arg0 + arg1;
    var _file = -1;
    
    if (arg3)
        _file = file_text_open_append(_filePath);
    else
        _file = file_text_open_write(_filePath);
    
    file_text_write_string(_file, arg2);
    file_text_close(_file);
}
