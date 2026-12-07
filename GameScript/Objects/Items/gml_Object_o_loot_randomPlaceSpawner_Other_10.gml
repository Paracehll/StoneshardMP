if (isDeleted)
    exit;

event_inherited();
var _list = __dsDebuggerListCreate();

with (object_index)
    ds_list_add(_list, id);

ds_list_shuffle(_list);
var _inst = ds_list_find_value(_list, 0);
var _entityID = -4;

with (_inst)
    _entityID = instance_create_depth(x, y, 0, other.object);

array_push(entitiesIDsArray, _entityID);

with (object_index)
{
    isDeleted = true;
    instance_destroy();
}

_list = __dsDebuggerListDestroy(_list);
