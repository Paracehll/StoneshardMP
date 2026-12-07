function scr_enemy_noise_hearing_check()
{
    var _hearing = is_noise_hearing;
    
    if (is_noise_hearing)
        is_noise_hearing = false;
    
    return _hearing;
}
