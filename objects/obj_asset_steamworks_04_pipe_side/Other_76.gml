if (layer_instance_get_instance(event_data[? "element_id"]) == id && event_data[? "event_type"] == "sprite event")
{
    switch (event_data[? "message"])
    {
        case "steam_sound":
            var steam_sound = audio_play_sound(snd_pinkgoo_steam, 1, 0);
            audio_sound_pitch(steam_sound, random_range(0.8, 1));
            audio_sound_gain(steam_sound, 0.5, 0);
            break;
    }
}
