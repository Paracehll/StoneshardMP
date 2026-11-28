duration--;

if (duration <= 0)
{
    is_broken = true;
    scr_simple_particles_create(27, 6);
    scr_dust_emition(10, 4, 90, 20, x, y);
    instance_destroy();
}
