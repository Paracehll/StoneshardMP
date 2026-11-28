event_inherited();

if (instance_exists(owner))
{
    var _owner = owner.owner;
    var _hp = damage * 0.66;
    var _name = scr_actionsLogGetName(id);
    
    with (_owner)
        scr_restore_hp(id, _hp, _name);
}
