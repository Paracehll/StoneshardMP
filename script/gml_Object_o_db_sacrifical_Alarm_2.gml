event_inherited();

with (target)
    other.target_hp = HP;

if (is_load && instance_exists(target))
{
    var _owner = instance_nearest(target.x, target.y, o_proselyte_adept_dagger);
    
    if (_owner)
        owner = _owner;
}
