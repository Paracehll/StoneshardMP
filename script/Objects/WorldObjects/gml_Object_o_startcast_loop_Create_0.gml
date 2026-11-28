event_inherited();
state = "start";
depth = -y + 5;
state_previous = "";
y_shift = -52;
spriteBack = -4;
alpha_tg = 0.35;
lumalpha_tg = 0.35;

with (instance_create_depth(x, y, 0, o_startcast_loop_back))
{
    other.children = id;
    depth = other.depth + 50;
}

snd_loop = -4;
