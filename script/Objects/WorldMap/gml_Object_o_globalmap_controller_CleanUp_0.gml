customTreeWeight = __dsDebuggerGridDestroy(customTreeWeight);
roadCollision = __dsDebuggerGridDestroy(roadCollision);
var size = ds_list_size(zoneGridList);

for (var i = 0; i < size; i++)
{
    var element = ds_list_find_value(zoneGridList, i);
    __dsDebuggerGridDestroy(element[1]);
}

zoneGridList = __dsDebuggerListDestroy(zoneGridList);
global.uniqueElement = __dsDebuggerMapDestroy(global.uniqueElement);
global.uniqueElementArhive = __dsDebuggerMapDestroy(global.uniqueElementArhive);
