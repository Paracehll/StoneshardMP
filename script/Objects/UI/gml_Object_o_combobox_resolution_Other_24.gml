event_inherited();
var _resolutionsOrderListSize = ds_list_size(global.resolutionsOrderList);

for (var _i = 0; _i < _resolutionsOrderListSize; _i++)
{
    var _resolutionKey = ds_list_find_value(global.resolutionsOrderList, _i);
    ds_list_add(optionsNamesList, _resolutionKey);
    ds_list_add(optionsValuesList, _resolutionKey);
}

optionIndex = ds_list_find_index(optionsValuesList, global.resolution);

if (optionIndex == -1)
{
    optionIndex = 0;
    global.resolution = ds_list_find_value(optionsValuesList, 0);
}
