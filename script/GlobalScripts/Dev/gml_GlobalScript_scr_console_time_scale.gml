function scr_console_time_scale()
{
    var _argumentsArray = argument[0];
    var _scale = abs(string_to_real(_argumentsArray[0]));
    global.timeScale = _scale;
    scr_console_output_list("Time scale changed to " + string(_scale), green);
}
