if (force || ds_map_find_value(global.smokeDataMap, "active"))
{
    var _effectsQuality = 3 - global.effectsQuality;
    borderLeft = clamp(global.cameraX - offsetX, 0, room_width - global.cameraWidth - (offsetX * 2));
    borderRight = clamp(global.cameraX + global.cameraWidth + offsetX, global.cameraWidth + (offsetX * 2), room_width);
    borderTop = clamp(global.cameraY - offsetY, 0, room_height - global.cameraHeight - (offsetY * 2));
    borderBottom = clamp(global.cameraY + global.cameraHeight + offsetY, global.cameraHeight + (offsetY * 2), room_height);
    var _particles = max(0, ceil(((maxParticles * maxParticlesMultiplier) / _effectsQuality) - part_particles_count(global.smokeParticleSystem)));
    
    if (_particles > 0)
    {
        var _particleTypesArrayLength = array_length(particleTypesArray);
        
        repeat (_particles)
        {
            var _x = irandom_range(borderLeft, borderRight);
            var _y = irandom_range(borderTop, borderBottom);
            var _particleType = (particleTypesArrayLength == 1) ? 0 : irandom(particleTypesArrayLength - 1);
            part_particles_create(global.smokeParticleSystem, _x, _y, particleTypesArray[_particleType], 1);
        }
    }
    
    if (scr_array_get_index(particleTypesArray, global.miasmaParticle) != -1)
    {
        _particles = max(0, ceil(((maxParticlesMiasma * maxParticlesMiasmaMultiplier) / _effectsQuality) - part_particles_count(global.miasmaParticleSystem)));
        
        repeat (_particles)
        {
            var _x = irandom_range(borderLeft, borderRight);
            var _y = irandom_range(borderTop, borderBottom);
            var _partType = scr_chance_value(10) ? global.dustpartMiasm2 : global.dustpartMiasm;
            part_particles_create(global.miasmaParticleSystem, _x, _y, _partType, 1);
        }
    }
}
