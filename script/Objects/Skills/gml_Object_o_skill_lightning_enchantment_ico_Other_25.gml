var isok = false;

with (o_inv_right_hand)
{
    if (children > 0)
        isok = true;
}

with (o_inv_left_hand)
{
    if (children > 0)
        isok = true;
}

if (isok)
    event_inherited();
