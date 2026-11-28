event_inherited();

with (target)
    ds_list_add(lock_turn, true);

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
}
