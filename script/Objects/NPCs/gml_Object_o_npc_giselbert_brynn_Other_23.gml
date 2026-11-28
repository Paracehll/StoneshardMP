if (is_array(target_array) && array_try_get(target_array, 0) == 154201)
{
    var _tx, _ty;
    
    with (target_array[0])
    {
        _tx = x;
        _ty = y;
    }
    
    if (scr_tile_distance_xy(x, y, _tx, _ty) > 0)
    {
        scr_random_speech("lowcreyInterrupt", 100, id, true);
        exit;
    }
}

event_inherited();

if (instance_exists(o_dialogue) && (sprite_index == s_npc_Giselbert_cellarwaiting || sprite_index == s_npc_Giselbert_startquest))
    scr_setside(5376, false);
