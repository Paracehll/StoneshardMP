instance_destroy(o_book_mark);

if (((2 * page_number) + 1) < (array_length(text) - 1))
{
    with (scr_guiCreateInteractive(id, 4820, depth - 1, 177, 105))
        k = 1;
}

if (pages > 2 && page_number > 0)
{
    with (scr_guiCreateInteractive(id, 4820, depth - 1, -204, 105))
    {
        k = -1;
        image_xscale = k;
    }
}
