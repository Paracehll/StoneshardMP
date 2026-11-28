event_inherited();

if (global.floor_counter > 0)
{
    var _spr_name = sprite_get_name(sprite_index);
    var _spr = __asset_get_index(_spr_name + "_noweapon");
    jailed_spr = __asset_get_index(_spr_name + "_jailed");
    ko_sprite = __asset_get_index(_spr_name + "_ko");
    
    if (sprite_exists(_spr))
    {
        sprite_index = _spr;
        spr = sprite_index;
        idle_spr = sprite_index;
        default_sprite = sprite_index;
    }
}
