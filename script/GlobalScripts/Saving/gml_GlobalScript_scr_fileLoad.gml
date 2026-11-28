function scr_fileLoad(arg0, arg1)
{
    var _filePath = arg0 + arg1;
    var _string = "";
    
    if (file_exists(_filePath))
    {
        var _file = file_text_open_read(_filePath);
        _string = file_text_read_string(_file);
        file_text_close(_file);
    }
    
    return _string;
}
