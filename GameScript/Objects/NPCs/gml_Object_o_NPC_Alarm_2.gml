if (scr_npc_get_global_info("is_quest") && scr_globaltile_dungeon_get("boss_alive") && state != "move_to_exit" && state != "KO")
    state = "jailed";

event_inherited();
var _spr_name = sprite_get_name(default_sprite);
var _spr = __asset_get_index(_spr_name + "_fight");

if (_spr)
{
    if (ai_script != scr_enemy_choose_state_npc_prey)
        fight_sprite = _spr;
}

if (avatar == 6785)
{
    var _avatar = __asset_get_index(_spr_name + "P");
    
    if (!sprite_exists(_avatar))
        _avatar = __asset_get_index(_spr_name + "_P");
    
    if (sprite_exists(_avatar))
        avatar = _avatar;
}
