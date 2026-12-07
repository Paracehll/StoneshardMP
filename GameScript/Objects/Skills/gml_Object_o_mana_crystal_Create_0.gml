event_inherited();
scr_param("Mana Crystal");
Body_Parts_Exist = false;
is_life = false;
is_life_anim = false;
is_flying = true;
is_flying_anim = false;
scr_arcane_particles_spawn(8);
corpse_type = -4;
isIdleAnimation = true;
image_speed = 1;
scr_create_skill_map("Mana_Crystal_Bolt");
max_target_count = 1;
ds_list_add(lock_turn, true);
death_sound = -4;
scr_set_lt();
corpse_sprite = 1540;
havePenaltyAttack = false;
hasCTA = false;
emo_death_sound = -4;

mana_crystal_call_cast = function(arg0)
{
    is_cast_spell = false;
    scr_skill_call_passive(6865, arg0.owner, id);
    max_target_count = 3;
    event_user(0);
    is_cast_spell = true;
};

scr_light_grid_set(grid_x, grid_y, 0);
