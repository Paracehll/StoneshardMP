event_inherited();

if (instance_exists(owner))
{
    var _hp_restore = 2.5 * owner.Vitality;
    var _mp_restore = 2.5 * owner.WIL;
    var _name = scr_actionsLogGetName(id);
    
    with (owner)
    {
        scr_restore_hp(id, (_hp_restore * max_hp) / 100, _name);
        scr_restore_mp(id, (_mp_restore * max_mp) / 100, _name);
        scr_guiAnimation_ext(x, y, 1055, 1, 1);
    }
}
