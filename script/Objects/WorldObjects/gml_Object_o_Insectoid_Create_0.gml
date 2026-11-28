event_inherited();
scr_unit_wound_names_init("insectoid", "insectoid", "insectoid", "insectoid");
scr_unit_wound_sprites_init("insectoid", "insectoid", "insectoid", "insectoid");
ai_script = scr_enemy_choose_state;

if (global.floor_counter == 0)
    interruption_voice_tag = "interruptionBeasts";

blood_spr = 9502;
inside_particles = 4843;
