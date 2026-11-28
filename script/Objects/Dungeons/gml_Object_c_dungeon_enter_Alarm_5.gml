position_tag = "dungeonEnter";
global.position_tag = "dungeonEnter";
global.floor_counter += dungeon_level_incr;

if (array_length(transition_sound_array) > 1)
    transition_sound_array = array_shuffle(transition_sound_array);

audio_play_sound(transition_sound_array[0], 4, false);
