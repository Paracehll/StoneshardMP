with (o_checkbox)
    is_activate = false;

with (o_combobox)
{
    if (id != other.id)
    {
        with (headerButton)
            is_activate = false;
        
        event_user(13);
    }
}
