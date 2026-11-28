if (instance_exists(o_player))
{
    var _x = scr_round_cell(mouse_x);
    var _y = scr_round_cell(mouse_y);
    
    if (!scr_pat_prototype(_x, _y, 0, 0) && scr_is_ground(x, y))
    {
        with (parent)
        {
            var _room_entity_type = roomEntityType;
            var _room_entity_tag = roomEntityTag;
            var _room_entity_preset_tag = roomEntityPresetTag;
            
            with (scr_enemy_create(_x, _y, object_index, false))
            {
                depth = other.depth;
                scr_collision_add(o_controller.newgrid, x div 26, y div 26);
                scr_animationCreate(x, y - 4, 14782, depth - 15, false, false, false);
                scr_audio_play_at(1146);
                scr_locationRoomEntityGenerateType(id, _room_entity_type);
                scr_locationRoomEntityGenerateTag(id, _room_entity_tag);
                scr_locationRoomEntityGeneratePresetTag(id, _room_entity_preset_tag);
            }
            
            instance_destroy_enemy_not_execute();
        }
        
        scr_allturn();
        
        with (o_floor_target)
            alarm[2] = 1;
    }
    else
    {
        audio_play_sound(snd_mouse_skill_denied, 3, 0);
    }
}

event_user(15);
