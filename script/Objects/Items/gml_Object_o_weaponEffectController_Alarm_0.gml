if (ds_list_size(effectList))
{
    with (target)
    {
        var _array = scr_findMaskCenter(id);
        scr_animationCreate(_array[0], _array[1], ds_list_find_value(other.effectList, 0), depth - 1, false, true, false);
    }
    
    ds_list_delete(effectList, 0);
}
else
{
    instance_destroy();
}

alarm[0] = timeDelay;
