if (live_call())
    return global.live_result;

if (puzzle_is_paused == true)
{
    if (keyboard_multicheck_pressed(2))
    {
        puzzle_alpha = 0;
        puzzle_is_paused = false;
        audio_resume_sound(puzzle_music);
        obj_chem_05_maze_puzzle_player.can_move = true;
    }
    
    exit;
}

if (fade_out == true)
{
    if (draw_alpha > 0.01)
        draw_alpha = lerp(draw_alpha, 0, 0.1);
    else
        instance_destroy();
    
    exit;
}

if (draw_alpha < 0.99)
{
    draw_alpha = lerp(draw_alpha, 1, 0.1);
}
else if (puzzle_draw_guide == true)
{
    if (keyboard_multicheck_pressed(0) || keyboard_multicheck_pressed(1))
        puzzle_draw_guide = false;
    
    exit;
}
else if (puzzle_start_noloop == false)
{
    alarm[0] = 15;
    draw_alpha = 1;
    puzzle_start_noloop = true;
}

if (puzzle_game_victory == true)
{
    if (!alarm[2])
        alarm[2] = 45;
    
    puzzle_alpha = 0.5;
    exit;
}

if (puzzle_game_over == true)
{
    event_user(0);
    offset_max = 3;
    puzzle_alpha = 0.5;
    puzzle_game_over = false;
    puzzle_times_died += 1;
    screenshake_enabled = true;
}

if (keyboard_multicheck_pressed(2) && obj_chem_05_maze_puzzle_player.can_move == true)
{
    puzzle_alpha = 0.75;
    puzzle_is_paused = true;
    obj_chem_05_maze_puzzle_player.can_move = false;
    obj_chem_05_maze_puzzle_player.speed = 0;
    audio_pause_sound(puzzle_music);
    exit;
}

if (global.route == 3)
{
    if (instance_exists(obj_chem_05_maze_puzzle_player) && obj_chem_05_maze_puzzle_player.can_move)
    {
        if (puzzle_speed_last == 0)
            puzzle_speed_last = obj_chem_05_maze_puzzle_player.max_speed;
        
        if (!alarm[5])
        {
            if (irandom(pseudo_random_number) == 1)
            {
                pseudo_random_number = pseudo_random_number_max;
                puzzle_alpha = random_range(0.25, 0.5);
                alarm[5] = irandom_range(15, 25);
            }
            else if (pseudo_random_number > 20)
            {
                pseudo_random_number--;
            }
        }
    }
}

if (screenshake_enabled == true)
{
    x_offset = random_range(-offset_max, offset_max);
    y_offset = random_range(-offset_max, offset_max);
    
    if (offset_max > 0)
        offset_max -= 0.2;
    else
        screenshake_enabled = 0;
}
