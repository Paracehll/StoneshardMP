wall = 0;

if (!scr_pat_prototype(x, y, -1, 0))
    wall = 1;
else if (!scr_pat_prototype(x, y, 1, 0))
    wall = 2;

if (wall == 0)
    wall = choose(0, 3, 4, 5, 6, 7, 8);

event_inherited();

if (image_index == 15)
{
    sprite_index = s_bastion_up_front;
    image_index = irandom(7);
}
