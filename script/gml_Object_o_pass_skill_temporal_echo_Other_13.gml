event_inherited();

if (instance_exists(owner) && instance_exists(target))
{
    if (target.id != owner.id)
    {
        if (target.object_index != o_mana_crystal)
        {
            scr_damage_init();
            Arcane_Damage = 0.33 * damage;
            scr_damage_with_calc(target, true, 0, id, true);
        }
    }
    else
    {
        var _name = scr_actionsLogGetName(id);
        scr_restore_hp(owner, 0.5 * save_counter, _name);
        scr_restore_mp(owner, 0.5 * damage, _name);
    }
    
    save_counter = 0;
    damage = 0;
}
