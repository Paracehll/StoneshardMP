event_inherited();
scr_unit_wound_names_init("animal", "animal", "ungulate", "ungulate");
scr_unit_wound_sprites_init("animal", "animal", "ungulate", "ungulate");
shadow_spr = 1982;
shadow_spr_shift = [0, 2];
depth_add = 20;
ai_script = scr_blank;

with (npc_target)
    npc_sprite = other.sprite_index;
