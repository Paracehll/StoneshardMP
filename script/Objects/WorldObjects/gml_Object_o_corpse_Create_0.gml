event_inherited();
minibossTrophy = -4;
white_col = shader_get_uniform(sh_whiteblend, "u_alpha");
diss = 350;
is_rotten = false;
rotten_sprite = 9502;
can_resurrect = true;
faction_key = "";
blood_emit = true;
last_attacker = -4;
typeID = "";
timestamp = scr_timeGetTimestamp();
enemy_object_index = -4;
enemy_default_sprite = -4;
Rotten_Meat_Scale = 0;
Fried_Meat_Scale = 0;
Pelt_Durability = 0;
hide_type = "";
unitParamName = "";
isAnimationLoop = false;
isAnimationDisableLt = false;
is_busy = false;
delete_collision = true;
bloodRender = -4;
alarm[1] = 10;
enemy_image_index = 0;
minibossTrophy = -4;
Tier = 0;

with (instance_create_depth(x, y, -2, o_corpseBloodRender))
{
    other.bloodRender = id;
    owner = other.id;
}

if (instance_position(x, y, o_corpse) != id && object_index != o_corpse_blood)
{
    repeat (15)
    {
        if (instance_position(x, y, o_corpse) != id || scr_pat_prototype(x, y, 0, 0))
        {
            if (!scr_pat_prototype(x, y, 1, 0) && !place_meeting(x + 26, y, o_corpse))
            {
                x += 26;
            }
            else if (!scr_pat_prototype(x, y, -1, 0) && !place_meeting(x - 26, y, o_corpse))
            {
                x -= 26;
            }
            else if (!scr_pat_prototype(x, y, 0, 1) && !place_meeting(x, y + 26, o_corpse))
            {
                y += 26;
            }
            else if (!scr_pat_prototype(x, y, 0, -1) && !place_meeting(x, y - 26, o_corpse))
            {
                y -= 26;
            }
            else if (!scr_pat_prototype(x, y, 1, 1) && !place_meeting(x + 26, y + 26, o_corpse))
            {
                y += 26;
                x += 26;
            }
            else if (!scr_pat_prototype(x, y, -1, 1) && !place_meeting(x - 26, y + 26, o_corpse))
            {
                y += 26;
                x -= 26;
            }
            else if (!scr_pat_prototype(x, y, 1, -1) && !place_meeting(x + 26, y - 26, o_corpse))
            {
                y -= 26;
                x += 26;
            }
            else if (!scr_pat_prototype(x, y, -1, -1) && !place_meeting(x - 26, y - 26, o_corpse))
            {
                y -= 26;
                x -= 26;
            }
            else
            {
                var _yy = choose(26, 0, -26);
                var _xx = choose(26, 0, -26);
                
                if (!scr_pat_prototype(x + _xx, y + _yy, 0, 0))
                {
                    x += _xx;
                    y += _yy;
                }
            }
        }
        else
        {
            break;
        }
    }
}

xx = xstart + irandom_range(-9, 9);
yy = ystart + irandom_range(-9, 9);
inside_particles = 5765;
bsx = choose(1, -1);
blooddiss = 1;
image_speed = 0;
visible = false;
depth = -y + 27;
blood_ext = true;
blood_spr = 2058;
index = 0;
blood_part_ext = true;
blood_part_spr = 2068;
is_quest_corpse = false;
grid_x = x div 26;
grid_y = y div 26;
