target = scr_skill_reflection(target);

with (target)
{
    scr_audio_play_at(1852);
    scr_guiAnimation_ext(x, y, 3060);
}

var _target_array = [target];
var _isPlayer = is_player(owner);
var _isCrime = true;

with (o_unit)
{
    if (scr_tile_distance(id, other.target) == 1)
        array_push(_target_array, id);
}

var _size = array_length(_target_array);
var _debuff_count = 0;
var _buff_count = 0;

for (var i = 0; i < _size; i++)
{
    var _target = _target_array[i];
    
    with (_target)
    {
        _debuff_count += scr_delete_buff_type(5904);
        _debuff_count += scr_delete_buff_type(5903);
        _buff_count += scr_delete_buff_type(6052);
        _buff_count += scr_delete_buff_type(6051);
        
        if (typeID == "undead" || typeID == "spectre")
            scr_temp_incr_atr("Damage_Received", 33, 10, id, id);
        
        if (_isCrime && _isPlayer && object_is_ancestor(object_index, o_NPC))
        {
            scr_npc_disorder();
            _isCrime = false;
        }
    }
}

var _obj_count = scr_skills_tiles_cleaner(true, target);

if (instance_exists(owner))
{
    var _mp = math_round(0.5 * owner.WIL);
    var _hp = math_round(-7 + owner.Vitality);
    
    if (instance_exists(target))
    {
        if (owner.id == target.id)
            _buff_count *= 2;
    }
    
    var _name = scr_actionsLogGetNameSkill(id);
    var _count = _obj_count + _debuff_count + _buff_count;
    
    with (owner)
    {
        scr_restore_mp(id, (_mp * _count * max_mp) / 100, _name);
        scr_restore_hp(id, (_hp * _count * max_hp) / 100, _name);
    }
}

event_inherited();
