event_inherited();

if (instance_exists(owner))
{
    var _owner = owner.owner;
    var _damage = damage;
    var _atacker = attacker;
    var _id = id;
    
    if (_owner)
    {
        with (_owner)
        {
            last_attacker = _atacker;
            scr_pure_damage(_id, id, _damage * 0.33);
        }
    }
    else
    {
        with (o_proselyte_anmarrak_tentacle)
        {
            if (owner == other.owner)
            {
                last_attacker = _atacker;
                scr_pure_damage(_id, id, _damage * 0.66);
            }
        }
    }
}
