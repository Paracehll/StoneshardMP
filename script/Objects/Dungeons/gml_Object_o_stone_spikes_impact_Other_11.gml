if (!instance_exists(owner))
    exit;

if (!instance_exists(target))
    exit;

event_inherited();

if (target.object_index == o_runic_boulder)
    exit;

if (target.object_index == o_stone_spikes_instance)
    exit;

Blunt_Damage = scr_stone_spikes_get_dmg();
Piercing_Damage = 14 * ((owner.Magic_Power + owner.Geomantic_Power) / 100);
var dmg = scr_skill_damage();

if (dmg > 0)
{
    if (scr_chance_value(((40 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) - target.Knockback_Resistance))
    {
        if (instance_exists(target))
        {
            if (object_is_ancestor(target.object_index, o_unit))
            {
                var _inst = instance_nearest(x, y, o_runic_boulder);
                
                if (_inst)
                    scr_cast_knockback(_inst, target);
            }
        }
    }
}
