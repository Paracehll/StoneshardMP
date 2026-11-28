image_xscale = lerp(image_xscale, 1, 0.6);
image_yscale = image_xscale;
scale = lerp(scale, 1, 0.4);

if (crit_effect)
{
    speed = 0;
    gravity = 0;
}

if ((!crit_effect || alarm[0] <= 0) && alarm[1] < 0)
    image_alpha /= (1.25 - (0.1 * crit_effect));

speed -= 0.04;

if (image_alpha <= 0.01)
    instance_destroy();

if (crit_effect)
    x = xstart + (image_alpha * 3 * sin(current_time / 30));

var _otherDamageCollision = instance_place(x, y, o_damage);

if (_otherDamageCollision)
{
    if (alarm[0] <= 0 && _otherDamageCollision.alarm[0] <= 0)
    {
        if (col_dmg == _otherDamageCollision.col_dmg && col_dmg != 16777215)
        {
            if (damage >= _otherDamageCollision.damage)
            {
                if (!is_string(damage) && !is_string(_otherDamageCollision.damage))
                {
                    damage += _otherDamageCollision.damage;
                    image_alpha += _otherDamageCollision.image_alpha;
                    scale = 1.5;
                    _otherDamageCollision.damage = 0;
                    instance_destroy(_otherDamageCollision);
                }
            }
        }
        else
        {
            var _dir = point_direction(_otherDamageCollision.x, _otherDamageCollision.y, x, y);
            var _len = 1.5;
            x += lengthdir_x(_len, _dir);
            y += lengthdir_y(_len, _dir);
        }
    }
}
