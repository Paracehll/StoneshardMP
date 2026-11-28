event_inherited();
ds_map_add(data, "FMB", 33);
ds_map_add(data, "Miscast_Chance", 66);
ds_map_add(data, "Knockback_Resistance", 200);

with (target)
{
    unit_can_swap = false;
    no_tp = true;
    Knockback_Immunity = true;
    other.field_effect_id = scr_onUnitEffectCreate(id, 6218, -303);
    
    with (scr_instance_exists_in_list(5204))
        instance_destroy();
}
