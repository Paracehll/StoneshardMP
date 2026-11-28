function scr_particle_init()
{
    particles[array_length(particles)] = argument[0];
    particles[array_length(particles)] = argument[1];
    
    if (argument_count < 4)
        particles[array_length(particles)] = 2939;
    else
        particles[array_length(particles)] = argument[3];
    
    corpse_type = argument[2];
}
