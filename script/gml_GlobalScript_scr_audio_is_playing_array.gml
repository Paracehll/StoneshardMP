function scr_audio_is_playing_array(arg0)
{
    var _arrayLength = array_length(arg0);
    var _playing = false;
    
    for (var _i = 0; _i < _arrayLength; _i++)
    {
        if (audio_is_playing(arg0[_i]))
        {
            _playing = true;
            break;
        }
    }
    
    return _playing;
}
