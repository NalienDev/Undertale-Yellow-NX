if (event_data[? "event_type"] == "sprite event")
{
    switch (event_data[? "message"])
    {
        case "martlet_takeoff_sound":
            audio_play_sound(snd_martlet_takeoff, 1, 0);
            break;
    }
}
