scr_animation_blocker_delete();
var _is_owner_exists = instance_exists(owner);

if (instance_exists(target))
{
    var _chance = 0;
    var _nause_chance = 0;
    
    with (o_db_crowbar)
        event_user(6);
    
    if (_is_owner_exists)
    {
        Arcane_Damage = (10 * (1 + (owner.Arcanistic_Power / 100)) * (owner.id != target.id)) + (12 * (1 + (owner.Arcanistic_Power / 100)) * cell_is_busy);
        
        if (Arcane_Damage > 0 && owner.id != target.id)
            scr_skill_damage();
        
        _chance = 60 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100);
        _nause_chance = owner.Miracle_Power - 100;
    }
    
    var _x = target_x;
    var _y = target_y;
    var _skill_id = id;
    
    with (target)
    {
        if (!other.force)
            buffs_is_change = true;
        
        scr_unitRenderHiddenUpdate(id, false);
        
        if (object_index == o_mana_crystal)
            mana_crystal_call_cast(_skill_id);
        
        if (instance_is(self, 4563) && scr_npc_get_global_info("is_quest"))
            scr_dialogue_prisoner_teleport_check_start();
        
        if (_skill_id.cell_is_busy)
        {
            if (_is_owner_exists)
            {
                if (_skill_id.owner.id != _skill_id.target.id && scr_chance_value(_chance * (1 - (Stun_Resistance / 100))))
                    scr_effect_create(5918, 1, id, id);
            }
            
            scr_change_coordinat(_x, _y, id, false, true, true);
            scr_collision_add(o_controller.newgrid, _x div 26, _y div 26);
            
            with (_skill_id.tile_instance)
            {
                if (instance_is(id, 3804))
                    ds_grid_set(o_controller.posgrid, x div 26, y div 26, id);
                else if (object_index == o_ball_lightning)
                    scr_collision_add(o_controller.newgrid, x div 26, y div 26);
            }
        }
        
        if (_is_owner_exists && typeID == "human" && _skill_id.is_crit && _skill_id.owner.id != _skill_id.target.id)
        {
            if (scr_chance_value(_nause_chance - Vitality))
                scr_effect_create(5915, 1, id, id);
        }
        
        with (scr_instance_exists_in_list(1426))
        {
            if (scr_pat_prototype(_x, _y))
            {
                var _array = scr_free_tile_array(_x, _y, 1);
                
                if (array_length(_array))
                {
                    _x += _array[0];
                    _y += _array[1];
                }
            }
            
            coord_array = [_x, _y];
            event_user(4);
        }
        
        if (!other.force)
            buffs_is_change = false;
        
        with (o_enemy_pass_flesh_explosion)
        {
            if (owner == other.id && save_counter == 3)
                save_counter--;
        }
    }
}

instance_destroy();
