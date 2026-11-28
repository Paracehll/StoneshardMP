if (ds_map_find_value(global.weatherDataMap, "active"))
{
    var _phase = ds_map_find_value(global.weatherDataMap, "phase");
    var _phaseProgress = ds_map_find_value(global.weatherDataMap, "phaseProgress");
    var _maxParticles = 0;
    var _effectsQuality = 3 - global.effectsQuality;
    
    if (_phase == 1)
    {
        gain = _phaseProgress;
        _maxParticles = ceil((particlesPhase * gain) / _effectsQuality);
        event_user(1);
    }
    else if (_phase == 2)
    {
        gain = 1;
        _maxParticles = ceil(particlesPeak / _effectsQuality);
        event_user(2);
    }
    else if (_phase == 3)
    {
        gain = 1 - _phaseProgress;
        _maxParticles = ceil((particlesPhase * gain) / _effectsQuality);
        event_user(3);
    }
    
    if (_phase)
    {
        var _particles = max(0, _maxParticles - instance_number(particlesObject));
        windSign = lengthdir_x(1, o_controller.wind_direction);
        windSpeed = windSign * windMultiplier;
        
        if (_particles)
        {
            if (_particles == _maxParticles)
            {
                repeat (_particles)
                {
                    var _x = irandom_range(global.cameraX + 10, (global.cameraX + global.cameraWidth) - 10);
                    var _y = irandom_range(global.cameraY + 10, (global.cameraY + global.cameraHeight) - 10);
                    instance_create_depth(_x, _y, depth, particlesObject);
                }
            }
            else
            {
                repeat (_particles)
                {
                    var _x = irandom_range(global.cameraX - 10, global.cameraX + global.cameraWidth + 10);
                    var _y = global.cameraY - 10;
                    
                    if (_x < global.cameraX || _x > (global.cameraX + global.cameraWidth))
                        _y = irandom_range(global.cameraY, global.cameraY + global.cameraHeight);
                    
                    instance_create_depth(_x, _y, depth, particlesObject);
                }
            }
        }
    }
}
else
{
    event_user(0);
}
