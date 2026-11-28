event_inherited();
scr_random_speech("catharsis");
var _name = scr_actionsLogGetName(id);

with (o_player)
{
    scr_restore_hp(id, max_hp * 0.1, _name);
    scr_restore_mp(id, max_mp * 0.1, _name);
}
