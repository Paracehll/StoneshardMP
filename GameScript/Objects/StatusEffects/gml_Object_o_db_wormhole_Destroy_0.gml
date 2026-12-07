event_inherited();
effect_id = scr_onUnitEffectDestroy(effect_id);

if (instance_exists(target) && instance_exists(owner))
{
    var _value = save_counter;
    
    if (target.id != owner.id)
        _value = stage;
    
    scr_skill_call_passive(2933, owner, target, false, "", _value);
    
    if (duration > 0)
    {
        with (o_wormhole_mark)
        {
            if (!is_delete && target == other.target.id)
                instance_destroy();
        }
    }
}
