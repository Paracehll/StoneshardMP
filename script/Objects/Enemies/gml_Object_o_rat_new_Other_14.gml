inside_particles = 5765;

repeat (5)
    scr_blood_emit(1 + irandom(2), 3 + irandom(16), irandom(360), 0);

repeat (2 + irandom_range(0, 2))
{
    with (instance_create_depth(x, y, 0, o_animalcorpsepiece))
    {
        direction = irandom(360);
        speed = irandom_range(2, 4);
    }
}

scr_audio_play_at(choose(1379, 1380, 1381), 260);
instance_destroy();
