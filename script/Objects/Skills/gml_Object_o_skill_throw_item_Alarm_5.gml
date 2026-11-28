event_inherited();
var _is_ready = true;

if (instance_exists(owner))
{
    if (!ds_list_empty(owner.lock_items))
        _is_ready = false;
}

image_index = !_is_ready;
