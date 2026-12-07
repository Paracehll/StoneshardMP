function scr_console_setSeed_help()
{
    return [["setseed", green], ["Задает сид генерации данжена", gray]];
}

function scr_console_setSeed()
{
    var _string = string(argument[0][0]);
    var _stringArray = string_split_ext(_string, ["-", ">", "<", "|", " "], true, infinity);
    var _size = array_length(_stringArray);
    var _result = string_join_ext("<", _stringArray);
    global.customDungeonSeed = _result;
    
    if (instance_exists(o_dungeon_controller))
        scr_dungeonManualRestart(true);
}
