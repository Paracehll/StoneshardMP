event_inherited();
save_counter++;

if (save_counter >= 60)
{
    save_counter = 0;
    stage--;
    event_user(5);
}

with (target)
{
    if (HP < (max_hp * 0.3))
        instance_destroy(other.id);
}
