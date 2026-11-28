event_inherited();

if (target != owner)
{
    if (!instance_exists(owner))
        instance_destroy();
}
else if (!instance_exists(binding_target))
{
    if (binding_target == -4)
    {
        with (o_b_binding_sigil)
        {
            if (owner == other.owner && id != other.id)
                other.binding_target = target;
        }
    }
    
    if (!instance_exists(binding_target))
        instance_destroy();
}
