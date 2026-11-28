event_inherited();
layersNamesPrefix = "Situation_";
var _situationsKeysArray = scr_globaltile_situations_get(global.locationX, global.locationY);
var _situationsKeysArrayLength = array_length(_situationsKeysArray);

if (scr_array_get_index(_situationsKeysArray, "fair") != -1)
    ds_list_add(layersNamesDestroyList, "Market");
else if (scr_array_get_index(_situationsKeysArray, "occultConsilium") != -1)
    ds_list_add(layersNamesDestroyList, "Misc");

for (var _i = 0; _i < _situationsKeysArrayLength; _i++)
    ds_list_add(layersNamesInitList, layersNamesPrefix + _situationsKeysArray[_i]);
