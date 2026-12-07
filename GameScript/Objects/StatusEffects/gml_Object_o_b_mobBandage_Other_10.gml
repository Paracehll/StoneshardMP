event_inherited();
var bleed_index = __asset_get_index("o_db_bleed_head");
var _bleed = scr_instance_exists_in_list(bleed_index, owner.buffs);

if (!_bleed)
{
    bleed_index = __asset_get_index("o_db_bleed_tors");
    _bleed = scr_instance_exists_in_list(bleed_index, owner.buffs);
    
    if (!_bleed)
        _bleed = scr_instance_exists_in_list(6043, owner.buffs);
}

with (_bleed)
{
    instance_destroy();
    break;
}

with (owner)
{
    if (visible)
    {
        with (instance_create_depth(x, y - 26 - 13, 0, o_gui_animation))
            charges = 1;
        
        scr_audio_play_at(966, 30);
    }
}
