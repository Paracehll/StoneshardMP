event_inherited();
is_enemy = false;
default_sprite = choose(8190, 8176, 8170);
idle_spr = __asset_get_index(sprite_get_name(default_sprite) + "_idle");
stables_spr = __asset_get_index(sprite_get_name(default_sprite) + "_stables");
sprite_index = stables_spr;
image_index = random(image_number);
