if (!instance_exists(owner))
    exit;

if (instance_is(owner, 5376))
    scr_npc_trigger_player_assault();

owner = owner.id;
var _count = 1;
var _max_count = 3 + (1 * scr_passive_skill_is_open(6540, owner));

with (object_index)
{
    if (id != other.id)
    {
        if (_count >= _max_count)
        {
            last_attacker = -4;
            event_user(3);
        }
        else
        {
            _count++;
        }
    }
}

with (owner)
{
    with (scr_instance_exists_in_list(6101))
        scr_modifer_duration_change(3);
}

var _crit = is_crit ? max(1, owner.Miracle_Power / 100) : 1;
var chance = ((75 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) * _crit;
HP = scr_runic_boulder_get_hp();
max_hp = HP;
Arcane_Damage = 6 * (1 + (owner.Geomantic_Power / 100));
scr_skill_destroy_carpet();
var _target_array = scr_get_target_array();
var _size = array_length(_target_array);

for (var i = 0; i < _size; i++)
{
    var _enemy = _target_array[i];
    
    if (object_is_ancestor(_enemy.object_index, o_unit))
    {
        if (owner != _enemy)
        {
            scr_skill_damage(_enemy);
            
            if (scr_chance_value(chance - _enemy.Knockback_Resistance))
            {
                var _side_array = scr_side_point_target(x div 26, y div 26, _enemy.x div 26, _enemy.y div 26);
                scr_cast_knockback(owner, _enemy, 1, false, _side_array);
            }
        }
    }
}

scr_skill_call_passive(6533, owner, owner);

if (scr_passive_skill_is_open(6541, owner))
    Damage_Received -= 25;

if (is_player(owner))
    scr_allturn();
else
    event_user(2);
