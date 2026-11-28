function can_press(arg0 = true, arg1 = true, arg2 = true)
{
    if (instance_exists(o_black_overlay) || global.scrollbar_drag)
        return false;
    
    if (arg0)
    {
        if (arg1 && instance_exists(o_hint))
        {
            var _hintMeeting = instance_position(mouse_x, mouse_y, o_hint);
            
            if (_hintMeeting)
            {
                var _hintClose = _hintMeeting.buttonClose;
                var _hintContinue = _hintMeeting.buttonContinue;
                
                if (id != _hintClose && id != _hintContinue)
                    return false;
            }
        }
        
        if (arg2 && instance_exists(o_invisible_skill))
            return false;
        
        if (global.inv_select || global.skill_select || instance_exists(o_globalmap) || instance_exists(o_confirm_panel) || instance_exists(o_open_book) || instance_exists(o_exploreMenu) || instance_exists(o_journal) || instance_exists(o_close_panel) || instance_exists(o_music_menu))
            return false;
        else
            return true;
    }
    
    return true;
}
