event_inherited();
var _speechIndex = ds_list_find_index(global.speech_text, "deadGuardBrynnHunt");

if (_speechIndex != -1)
    text = ds_list_find_value(global.speech_text, _speechIndex + 1);
