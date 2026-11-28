if (instance_exists(owner))
{
    var _caster = owner;
    var _name = scr_actionsLogGetNameSkill(id);
    
    with (o_Dead_March)
    {
        if (visible && scr_tile_distance(id, _caster) < _caster.VSN)
        {
            with (scr_guiAnimation_ext(x, y, 1629, 1, 1, 0, 16777215, 0))
            {
                scr_set_lt();
                scr_audio_play_at(1806);
            }
            
            scr_restore_hp(id, other.steal, _name);
        }
    }
}

instance_destroy();
