event_inherited();

if (!instance_exists(owner))
    exit;

var _crit = is_crit ? max(1, owner.Miracle_Power / 100) : 1;
Fire_Damage = 7 * (1 + (owner.Pyromantic_Power / 100));
scr_skill_damage();

repeat (3)
{
    with (instance_create_depth(x + irandom_range(-3, 3), y, 0, o_firemagick_paricle))
    {
        speed = 4 + random(5);
        direction = random_range(45, 145);
    }
}

var dur = ((3 * (owner.Magic_Power + owner.Pyromantic_Power)) / 100) * _crit;
dur = scr_skill_get_duration(dur, owner);
var _x = scr_round_cell(x) + 13;
var _y = scr_round_cell(y) + 13;

if (scr_water_filter(_x, _y, _x, _y))
{
    with (instance_create_depth(_x, _y, 0, o_lava_tile))
    {
        duration = dur + 1;
        owner = other.owner;
        damage = 4 * (1 + (owner.Pyromantic_Power / 100));
    }
}

with (o_pass_skill_excess_heat)
{
    target = other.target;
    event_user(3);
}
