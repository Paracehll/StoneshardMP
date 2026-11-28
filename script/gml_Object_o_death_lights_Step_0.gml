if (!is_execute)
{
    if (image_index > 3)
    {
        with (o_church_cage)
        {
            with (scr_guiAnimation(s_vampirerune_impact, 1, 0.3, 0))
            {
                y += 35;
                depth = other.depth - 10;
            }
        }
        
        is_execute = true;
    }
}
