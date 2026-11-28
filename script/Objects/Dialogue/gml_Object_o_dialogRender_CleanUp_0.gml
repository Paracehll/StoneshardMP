event_inherited();
var _historyColorTextListSize = ds_list_size(historyColorTextList);

for (var _i = 0; _i < _historyColorTextListSize; _i++)
    __dsDebuggerMapDestroy(ds_list_find_value(historyColorTextList, _i));

speakerTextMap = __dsDebuggerMapDestroy(speakerTextMap);
historyPlainTextList = __dsDebuggerListDestroy(historyPlainTextList);
historyColorTextList = __dsDebuggerListDestroy(historyColorTextList);
historySpeakerList = __dsDebuggerListDestroy(historySpeakerList);
