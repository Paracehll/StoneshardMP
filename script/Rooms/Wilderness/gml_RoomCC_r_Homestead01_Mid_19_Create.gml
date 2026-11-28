target_tag = "S1";

with (o_npc_osbr_peasantmale_random)
{
    var _spr = sprite_get_name(sprite_index) + "_work";
    _spr = __asset_get_index(_spr);
    
    if (!_spr)
        _spr = sprite_index;
    
    other.npc_sprite = _spr;
}
