var _target1 = target_array[0];
var _target2 = target_array[1];

with (_target1)
{
    if (object_index == o_mana_crystal)
        mana_crystal_call_cast(other.id);
    
    scr_unitRenderHiddenUpdate(id, false);
    image_alpha = 1;
}

with (_target2)
{
    if (object_index == o_mana_crystal)
        mana_crystal_call_cast(other.id);
    
    scr_unitRenderHiddenUpdate(id, false);
    image_alpha = 1;
}

instance_destroy();
