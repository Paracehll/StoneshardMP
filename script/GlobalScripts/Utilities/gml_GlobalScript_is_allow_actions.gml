function is_allow_actions(arg0 = false)
{
    with (o_player)
    {
        if (arg0 && !in_battle)
            return true;
        
        var _is_spell = scr_is_turn_blockers_exists();
        var _unit_is_turn = scr_unitTurnGetTime();
        var _gui_no_click = instance_exists(o_gui_no_click) && !arg0;
        
        if (_unit_is_turn)
        {
            if (instance_exists(6387 && o_Meditative_Attitude.is_activate))
                _unit_is_turn = false;
            
            if (instance_exists(o_db_crowbar))
                _unit_is_turn = false;
        }
        
        return !(_is_spell || lock_movement || _unit_is_turn || instance_exists(o_black_overlay) || (_gui_no_click && !instance_exists(o_music_menu)));
    }
}

function scr_is_turn_blockers_exists()
{
    var _spell_exist = instance_exists(o_spell_animation) || instance_exists(o_search_effect);
    
    if (!_spell_exist)
    {
        var spell_check = [3110, 5330, 5635, 5291, 5634, 6894];
        var _lenght = array_length(spell_check);
        var _spell_object = -4;
        
        for (var i = 0; i < _lenght; i++)
        {
            _spell_object = spell_check[i];
            
            with (_spell_object)
            {
                switch (_spell_object)
                {
                    case 3110:
                    case 5330:
                    case 5635:
                        if (is_visible(owner, true))
                            _spell_exist = true;
                        
                        break;
                    
                    case 5291:
                        if (block_player)
                            _spell_exist = true;
                        
                        break;
                    
                    case 5634:
                        if (isBlockActions && image_index < block_disable_frame)
                            _spell_exist = true;
                        
                        break;
                    
                    case 6894:
                        if (is_player(owner))
                            _spell_exist = true;
                        
                        break;
                }
                
                if (_spell_exist)
                    break;
            }
            
            if (_spell_exist)
                break;
        }
    }
    
    with (o_wormhole_mark)
    {
        if (alarm[3] || alarm[2])
            _spell_exist = true;
    }
    
    return _spell_exist;
}
