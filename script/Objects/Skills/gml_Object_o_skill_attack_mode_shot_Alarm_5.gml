event_inherited();

if (instance_exists(owner))
{
    if (!ds_list_empty(owner.lock_attack))
        image_index = 1;
}
