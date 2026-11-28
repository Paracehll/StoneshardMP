event_inherited();

if (!instance_exists(owner) && instance_exists(o_player))
    owner = o_player.id;

is_neutral = is_player(owner);
is_player_enemy = !is_neutral;
