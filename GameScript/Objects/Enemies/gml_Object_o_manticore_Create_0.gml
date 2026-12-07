event_inherited();
isBoss = true;
textCount = 0;
placelist = [0, 0, -1, 0, 1, 0];
poly_cell_weight = 999;
isIdleAnimation = true;
show_faction = false;
scr_param("Manticore");
is_unit_in_attack_AOE_ignore = true;
havePenaltyAttack = false;
combat_array = ["Player", "Neutral"];
shadow_spr = 1982;
__dsDebuggerListClear(weapon_impact);
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 2289, 500, 2433);
snd_step = __dsDebuggerListCreate();
alert_snd = 515;
ds_list_add(snd_step, 363, 640, 2188, 563);
ds_list_add(sound_animation_list, 17, 1470, 39);
default_sprite = 8944;
spr = default_sprite;
animation_state = "idleLoop";
scr_create_skill_map("Lion_Charge");
scr_create_skill_map("Primal_Aether");
scr_create_skill_map("Vengeance_of_the_Dead");
scr_create_skill_map("Animated_Servant");
scr_create_skill_map("Bone_Fires");
scr_create_skill_map("Deadly_Tail");
scr_create_skill_passive(268);
is_turn_sound = true;
burning_size = 2;
resonanceSprite = 15020;
image_speed = 1;
is_life = false;
avatar = 4281;
idle_state = true;
dialog_id = "boss_manticore";
questions_map = global.npc_lines_map;
scr_skill_set_animation(8944, "aIdle", 0);
is_poly_cell = true;
corpse_type = 3781;
manticoreDeathType = 2911;

destroy_instances = function()
{
    with (o_skeleton_manticore)
        HP = 0;
    
    with (o_duration_skill)
    {
        event_user(2);
        instance_destroy();
    }
    
    with (o_aoe_spell_multiturn)
    {
        event_user(2);
        instance_destroy();
    }
    
    with (o_mark_spell_damage)
    {
        duration = 0;
        event_user(0);
    }
    
    with (o_stone_spikes_vengeance)
    {
        duration = 0;
        event_user(2);
    }
    
    with (o_stone_spikes_instance)
    {
        duration = 0;
        event_user(2);
    }
};

scr_enemy_poly_cell_fill();
