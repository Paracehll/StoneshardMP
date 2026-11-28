event_inherited();
scr_unit_wound_names_init("animal", "animal", "bird", "animal");
scr_unit_wound_sprites_init("animal", "animal", "bird", "animal");
shadow_spr = 9502;
is_can_patrol = false;
is_neutral = true;
depth = -y + 18;
spriteIdle = sprite_index;
spriteFly = __asset_get_index(sprite_get_name(sprite_index) + "_fly");
spriteShadow = __asset_get_index(sprite_get_name(sprite_index) + "_shadow");
shadowScale = 1;
shadowHeight = irandom_range(100, 200);
idle_spr = sprite_index;

if (image_number > 1)
{
    animation = true;
    image_index = irandom(image_number - 1);
    image_speed = 1 + random_range(-0.1, 0.1);
}
else
{
    animation = false;
}

image_xscale = choose(-1, 1);
minDistanceCellsUnit = 3;
minDistanceCellsOtherBirds = 2;
is_flying = false;
outsideRoom = false;
grid_x = x div 26;
grid_y = y div 26;
snd_voice = -4;
snd_flew = -4;
event_user(2);
voiceSoundsArrayLength = array_length(voiceSoundsArray);
flewSoundsArrayLength = array_length(flewSoundsArray);
isIdleAnimation = true;
ai_script = scr_enemy_choose_state_animals_prey;
