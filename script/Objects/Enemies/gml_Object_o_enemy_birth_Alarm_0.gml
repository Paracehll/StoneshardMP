if (create_snd == -4)
{
    switch (creating_unit)
    {
        case 3995:
            create_snd = choose(1927, 71, 72);
            break;
        
        case 7416:
            create_snd = 2324;
            break;
        
        case 6411:
            create_snd = 151;
            break;
        
        case 3222:
            create_snd = 2568;
            break;
        
        case 3684:
            create_snd = 1446;
            break;
        
        case 5492:
            create_snd = 343;
            break;
        
        case 3377:
            create_snd = 2363;
            break;
        
        case 2699:
            create_snd = 125;
            break;
        
        case 9346:
            create_snd = 2413;
            break;
        
        case 65:
            create_snd = 369;
            break;
        
        case 8917:
            create_snd = 2282;
            break;
        
        case 1084:
            create_snd = 133;
            break;
        
        case 2451:
            create_snd = 2447;
            break;
        
        case 2431:
            create_snd = 2256;
            break;
        
        case 1578:
            create_snd = choose(644, 414, 706);
            break;
        
        default:
            if (creating_unit != 3593)
                create_snd = choose(1771, 1772);
            
            break;
    }
}

if (!audio_is_playing(create_snd))
    scr_audio_play_at(create_snd);
