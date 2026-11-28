event_inherited();

if (!is_load && instance_exists(target))
{
    with (o_pass_skill_never_again)
    {
        if (owner == other.target.id)
        {
            buff_id = other.id;
            event_user(3);
        }
    }
    
    scr_characterBuffReceived("stagger");
}
