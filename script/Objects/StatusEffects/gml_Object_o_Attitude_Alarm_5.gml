event_inherited();

if (image_index == 0 && instance_exists(o_player))
{
    if (!ds_list_empty(o_player.lock_items))
        image_index = 1;
}
