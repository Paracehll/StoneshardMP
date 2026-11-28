event_inherited();

if (isSummoning)
{
    with (o_sign_of_darkness_summoning)
    {
        if (other.callerId == callerId)
            AddGolem(id);
    }
}
