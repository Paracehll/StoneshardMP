with (other.id)
{
    event_inherited();
    depth = -y + 18;
    image_speed = 0;
    image_xscale = choose(1, -1);
    image_index = random(image_number);
    particles[0] = choose(21, 21, 21, 22);
    blood_part_spr = particles[0];
    inside_particles = 5743;
    HP = 400;
    max_hp = HP;
    DEF = 20;
    name = "rubble";
    part_obj = 5754;
    __dsDebuggerListClear(impact_sound);
    death_sound = -4;
    wallgrid_add(x / 26, y / 26, 1);
}
