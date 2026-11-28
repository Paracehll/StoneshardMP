function scr_bufferLoad(arg0, arg1)
{
    var _filePath = arg0 + arg1;
    var _string = "";
    
    if (file_exists(_filePath))
    {
        var _compressedBuffer = buffer_load(_filePath);
        
        if (buffer_exists(_compressedBuffer))
        {
            var _buffer = buffer_decompress(_compressedBuffer);
            
            if (buffer_exists(_buffer))
            {
                _string = buffer_read(_buffer, buffer_string);
                buffer_delete(_buffer);
            }
            
            buffer_delete(_compressedBuffer);
        }
    }
    
    return _string;
}
