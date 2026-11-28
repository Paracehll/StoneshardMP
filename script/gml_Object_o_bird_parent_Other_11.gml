if (last_attacker)
    exit;

is_flying = true;
depth = -room_height;
sprite_index = spriteFly;
image_index = 0;
image_speed = 0;
image_xscale = 1;
speed = 4 + irandom(3);
alarm[1] = 1;
var _flewSound = scr_audio_find_free_array(irandom(flewSoundsArrayLength - 1), flewSoundsArray);

if (_flewSound != -4)
{
    var _flewSoundPitch = random_range(0.9, 1.1);
    snd_flew = scr_audio_play_at(_flewSound, 260);
    audio_sound_pitch(snd_flew, _flewSoundPitch);
}

with (instance_create_depth(x, y, 0, o_bird_fake))
{
    sprite_index = other.sprite_index;
    spriteShadow = other.spriteShadow;
    direction = other.direction;
}

instance_destroy_enemy_not_execute();
