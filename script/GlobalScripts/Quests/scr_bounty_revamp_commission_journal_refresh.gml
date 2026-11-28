function scr_bounty_revamp_commission_journal_refresh()
{
    with (o_journal)
    {
        if (variable_instance_get_ext(id, "active", false))
            event_user(3);
    }
}
