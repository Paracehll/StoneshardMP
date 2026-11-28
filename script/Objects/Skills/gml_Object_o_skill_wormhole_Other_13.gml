if (!instance_is(target, 5797))
{
    cd_delay = true;
    save_counter = 3;
    
    with (owner_skill)
        save_counter = other.save_counter;
}

event_inherited();
