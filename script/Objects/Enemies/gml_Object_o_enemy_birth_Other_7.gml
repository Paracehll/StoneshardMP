var _unit = scr_enemy_create(spawn_x, spawn_y, creating_unit, is_check);
var _is_unit_owner = instance_is(owner, 3804);

with (_unit)
{
    owner = other.owner;
    
    if (other.new_sprite != -1)
    {
        sprite_index = other.new_sprite;
        spr = sprite_index;
        default_sprite = sprite_index;
    }
    
    image_xscale = other.image_xscale;
    
    if (instance_exists(owner))
    {
        scr_locationRoomEntityGenerateTag(id, owner.roomEntityTag);
        scr_locationRoomEntityGeneratePresetTag(id, owner.roomEntityPresetTag);
    }
    
    if (instance_exists(o_controller))
    {
        ds_grid_set(o_controller.posgrid, grid_x, grid_y, id);
        scr_collision_add_enemy(o_controller.newgrid, grid_x, grid_y);
    }
    
    event_user(5);
    scr_enemy_fog_visible_update(id);
    gain_xp *= other.gain_xp_k;
    
    if (other.post_create != -4)
        other.post_create(id, other.max_hp);
    
    if (object_index == o_astral_phantasm)
    {
        scr_effect_create(5149, -1, id, owner);
        scr_arcane_particles_spawn(13);
    }
    else if (object_index == o_proselyte_bloodgorger_worm)
    {
        scr_effect_create(1383, -1, id, owner);
    }
    else if (object_index == o_proselyte_unholy_bell)
    {
        scr_effect_create(5235, 13, id, owner);
    }
    
    if (object_is_ancestor(object_index, o_summoned_entity))
    {
        scr_effect_create(3362, scr_skill_get_duration(8 + (8 * other.is_crit), owner), id, owner);
    }
    else if (other.isSummoning)
    {
        if (_is_unit_owner)
            scr_effect_create(3003, -1, id, owner);
    }
    
    is_cast_spell = other.skip_turn;
    
    if (visible || object_index == o_skeleton_manticore)
    {
        state = "attack";
        scr_stateAttackAbs(true);
        scr_setside(5376);
    }
}

if (isSummoning && !_is_unit_owner)
{
    with (ownerId)
        AddGolem(_unit);
    
    with (_unit)
    {
        callerId = other.callerId;
        isSummoning = true;
    }
}

instance_destroy();
