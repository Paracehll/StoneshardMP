with (o_player)
    lock_movement = false;

if (instance_exists(door) && instance_exists(parent))
{
    var _door_key_array = scr_choose_door_key(parent.object_index);
    var _can_open = _door_key_array[0];
    var _name = _door_key_array[1];
    
    if (_can_open && scr_tile_distance_min(5376, door) <= 1)
    {
        with (door)
        {
            if (!object_is_ancestor(object_index, o_trap))
            {
                audio_play_sound(snd_unlocking_success, 3, 0);
                
                if (object_index != o_door_ContractBastion_3lock)
                    is_lock--;
                
                diss = 200;
                ediss = diss;
                event_user(3);
            }
            else
            {
                disarm_chance += 100;
                inside_preditor = true;
                event_user(5);
                inside_preditor = false;
            }
        }
        
        with (parent)
        {
            if (object_index != o_inv_key && object_index != o_inv_key_questRC01)
                charge++;
        }
        
        event_inherited();
    }
}
else
{
    event_user(15);
}
