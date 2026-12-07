event_inherited();
scr_unit_wound_names_init("animal", "animal", "bird", "animal");
scr_unit_wound_sprites_init("animal", "animal", "bird", "animal");
playing_sound = -4;
loot_corpse = 2696;
sprite_index = s_chicken03;

with (npc_target)
{
    npc_sprite = 8307;
    ds_list_add(work_sound_list, 752, 755, 756);
    alarm_3_count = room_speed;
    set_sound_distance = 30;
    owner = other.id;
}

sound_kd = 2;
