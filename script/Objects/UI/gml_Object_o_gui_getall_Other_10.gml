if (!is_activate)
    exit;

var _is_turn = true;
var _owner = owner;
var _inventory_array = scr_inventory_get_right_all();
var _length = array_length(_inventory_array);

for (var _i = 0; _i < _length; _i++)
{
    var _inventory = _inventory_array[_i];
    
    with (o_inv_slot)
    {
        if (owner == _owner && scr_can_replace_item(id, _inventory, true))
        {
            if (can_stack)
            {
                if (!select)
                {
                    if (scr_inventory_stack(_inventory, id, true))
                    {
                        if (!audio_is_playing(drop_gui_sound))
                            audio_play_sound(drop_gui_sound, 4, 0);
                        
                        scr_item_placed();
                    }
                }
            }
            else if (object_is_ancestor(object_index, o_inv_backpack_parent) && !scr_backpack_is_empty(id, _inventory))
            {
                event_user(5);
                _is_turn = false;
            }
            else if (scr_inventory_add(_inventory))
            {
                if (!audio_is_playing(drop_gui_sound))
                    audio_play_sound(drop_gui_sound, 4, 0);
                
                scr_item_placed();
                scr_steal();
            }
        }
    }
}

if (_is_turn)
{
    scr_allturn();
    _is_turn = false;
}

var _gold_count = o_player.all_money;
scr_gold_count();
scr_characterGoldIncome(o_player.all_money - _gold_count);
var opend = false;

with (o_inv_slot)
{
    if (owner == _owner)
    {
        opend = true;
        break;
    }
}

if (!opend)
    alarm[2] = 1;
