event_inherited();
scr_consum_atr(1);
use_text = ds_list_find_value(global.context_menu, 12);
drop_gui_sound = 2328;
pickup_sound = 2337;
can_change = true;

pigeon_check_enemy = function()
{
    if (instance_exists(o_player))
    {
        var _player = o_player.id;
        
        with (o_enemy)
        {
            if (persistent || (!is_neutral && !object_is_ancestor(object_index, o_dummy_parent) && scr_tile_distance(id, _player) <= 25 && state == "attack"))
                return true;
        }
    }
    
    return false;
};
