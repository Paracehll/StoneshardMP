event_inherited();
scr_unit_wound_names_init("animal", "animal", "bird", "animal");
scr_unit_wound_sprites_init("animal", "animal", "bird", "animal");
sprite_index = s_chicken0102;

with (npc_target)
{
    npc_sprite = [8305, 8306];
    is_random_index = true;
    set_image_xscale = choose(1, -1);
}

loot_corpse = 2543;
