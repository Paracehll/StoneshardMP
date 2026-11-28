event_inherited();
scr_unit_wound_names_init("humanoid", "humanoid", "humanoid", "humanoid");
scr_unit_wound_sprites_init("humanoid", "humanoid", "humanoid", "humanoid");
scr_unit_interactive_init(-1, 6163);
isBoss = true;
placelist = [0, 0, -1, 0, 1, 0];
poly_cell_weight = 999;
isIdleAnimation = true;
animation_state = "sitting";
alarm[7] = 1;
scr_param("Ancient Troll");
havePenaltyAttack = false;
is_vision_raycast_force = false;
is_unit_in_attack_AOE_ignore = true;
is_unit_runic_boulder_crash = true;
shadow_spr = 1982;
__dsDebuggerListClear(weapon_impact);
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 2104, 2106, 2107);
snd_step = __dsDebuggerListCreate();
ds_list_add(snd_step, 2120, 2121, 2122, 2123, 2124);
default_sprite = 8328;
is_can_patrol = false;
ai_is_on = false;
is_life = false;
animation_state = "idleLoop";
scr_create_skill_map("Troll_Clout");
scr_create_skill_map("Shockwave");
scr_create_skill_map("Rock_Toss");
scr_create_skill_map("Deafening_Roar");
scr_create_skill_map("Troll_Regeneration");
scr_create_skill_passive(268);
is_turn_sound = true;
alert_snd = 2099;
burning_size = 2;
resonanceSprite = 15020;
image_speed = 1;
scr_set_kd("Deafening_Roar", "KD", 4, true);
corpse_type = 3803;
ds_list_add(sound_animation_list, 2110, 2112, 2114);
DamageType = "Blank";
hide_type = "o_loot_hide_troll";
ds_list_add(loot_list_add, "o_loot_tusks_troll", 100);
footsteps_sprite = 17009;

if (scr_dialogue_complete("troll_check"))
{
    ai_is_on = true;
    animation_state = "aIdle";
    alert_snd = -4;
}

is_poly_cell = true;
scr_enemy_poly_cell_fill();

postTakeDamage = function()
{
    with (o_cutscene_start_trigger)
        instance_destroy();
    
    with (o_trollAgroStart)
    {
        throllAltStart = true;
        event_perform(ev_alarm, 1);
    }
};
