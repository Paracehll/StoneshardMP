if (is_activate && !alarm[10])
{
    with (main_target)
        event_user(4);
    
    main_target = -4;
    use_count = max_use;
    alarm[10] = 2;
    event_inherited();
}
