function scr_audio_find_free_array()
{
    var _soundIndex = argument[0];
    var _array = argument[1];
    var _arrayLength = array_length(_array);
    var _sound = -4;
    
    if (!audio_is_playing(_array[_soundIndex]))
    {
        _sound = _array[_soundIndex];
    }
    else
    {
        for (var _i = 0; _i < _arrayLength; _i++)
        {
            if (!audio_is_playing(_array[_i]))
            {
                _sound = _array[_i];
                break;
            }
        }
    }
    
    return _sound;
}
