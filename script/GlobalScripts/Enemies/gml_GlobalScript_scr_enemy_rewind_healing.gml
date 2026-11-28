function scr_enemy_rewind_healing(arg0)
{
    var _value = min(arg0 / 240, 1) * max_hp;
    scr_restore_hp(id, _value);
}
