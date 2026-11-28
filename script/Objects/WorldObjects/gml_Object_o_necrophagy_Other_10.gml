if (!instance_exists(o_player) || !instance_exists(o_controller))
{
    instance_destroy();
    exit;
}

with (owner)
{
    scr_audio_play_at(409);
    other.x = x;
    other.y = y;
    scr_guiAnimation(88, 2);
    
    if (object_index == o_ghoul_small)
    {
        ds_list_delete(o_player.enemylist, ds_list_find_index(o_player.enemylist, id));
        scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
        var _newSprite = 7752;
        
        with (scr_guiAnimation(_newSprite, 1, 1, 0))
        {
            depth_update = false;
            depth = other.depth;
        }
        
        other.spawn = 3886;
        
        with (scr_instance_exists_in_list(5204))
            can_save = false;
        
        saveSelfBuffs(other.buff_list);
        instance_destroy_enemy_not_execute();
        other.alarm[1] = sprite_get_number(_newSprite) / sprite_get_speed(_newSprite);
    }
    else if (object_index == o_ghoul_medium)
    {
        ds_list_delete(o_player.enemylist, ds_list_find_index(o_player.enemylist, id));
        scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
        var _newSprite = 7749;
        
        with (scr_guiAnimation(_newSprite, 1, 1, 0))
        {
            depth_update = false;
            depth = other.depth;
        }
        
        other.spawn = 3884;
        
        with (scr_instance_exists_in_list(5204))
            can_save = false;
        
        saveSelfBuffs(other.buff_list);
        instance_destroy_enemy_not_execute();
        other.alarm[1] = sprite_get_number(_newSprite) / sprite_get_speed(_newSprite);
    }
    else
    {
        var _name = scr_actionsLogGetNameSkill(other.id);
        scr_restore_hp(id, 0.5 * max_hp, _name);
        scr_restore_mp(id, 0.5 * max_mp, _name);
        scr_effect_create(choose(6108, 6107, 6118), 30, id, id);
        instance_destroy(other.id);
    }
}

with (target)
    scr_corpseDestroy();
