event_inherited();
scr_damage_init();
isGround = true;
draw_x = 0;
draw_y = 0;
alpha = 0;
depth = -y + 18;
image_speed = 0;
is_execute = false;
turn = o_controller.turns;
Fire_Damage = 40 + irandom(60);
inside_particles = 5765;
scr_create_aoe(id, 11, 11, false, -4);

with (o_skill_aoe_zone)
{
    if (main_owner == other.id)
    {
        spell = other.object_index;
        Fire_Damage = other.Fire_Damage;
        
        if (place_meeting(x, y, o_wall))
            instance_destroy();
    }
}

is_play = false;
white_col = shader_get_uniform(sh_whiteblend, "u_alpha");
diss = 200;
ediss = 0;
is_life = false;
drawdir = 0;
