head_sprite = 8881;
event_inherited();

if (is_full_destroy && can_drop_loot)
{
    if (object_index != o_skeleton_manticore)
    {
        scr_loot(4513, x, y, 30);
        scr_loot(4512, x, y, 30);
        scr_loot(4511, x, y, 30);
        scr_loot(4515, x, y, 30);
    }
}

with (o_dead_head)
    needBlood = false;
