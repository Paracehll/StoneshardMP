function scr_npc_guard_choose_sprite(arg0, arg1, arg2)
{
    var _spr = arg2 + arg0 + arg1;
    sprite_index = __asset_get_index(_spr);
    idle_spr = sprite_index;
    default_sprite = idle_spr;
    fight_sprite = __asset_get_index(_spr + "_fight");
    
    if (fight_sprite == -1)
        fight_sprite = -4;
    
    scr_set_hl();
    avatar = __asset_get_index(arg2 + arg0 + "P");
    
    if (!avatar)
        avatar = __asset_get_index(arg2 + arg0 + "_P");
    
    if (!avatar)
        avatar = 6785;
    
    spr_work = __asset_get_index(_spr + "_idle");
    _spr = sprite_get_name(avatar);
    spr_sleep = __asset_get_index(string_delete(_spr, string_length(_spr), 1) + "_sleep");
    corpse_sprite = __asset_get_index(arg2 + arg0 + "_dead");
    head_sprite = __asset_get_index(arg2 + arg0 + "_head");
    ko_sprite = __asset_get_index(arg2 + arg0 + "_ko");
    jailed_spr = __asset_get_index(arg2 + arg0 + "_jailed");
}
