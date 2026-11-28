with (o_checkbox)
{
    is_activate = true;
    alarm[1] = 1;
}

with (o_combobox)
{
    if (id != other.id)
    {
        with (headerButton)
        {
            is_activate = true;
            alarm[1] = 1;
        }
    }
}
