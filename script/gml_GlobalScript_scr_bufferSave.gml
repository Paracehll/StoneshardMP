function scr_bufferSave(arg0, arg1, arg2)
{
    var _filePath = arg0 + arg1;
    var _buffer = buffer_create(1, buffer_grow, 1);
    buffer_write(_buffer, buffer_string, arg2);
    var _compressedBuffer = buffer_compress(_buffer, 0, buffer_get_size(_buffer));
    buffer_save(_compressedBuffer, _filePath);
    buffer_delete(_buffer);
    buffer_delete(_compressedBuffer);
}
