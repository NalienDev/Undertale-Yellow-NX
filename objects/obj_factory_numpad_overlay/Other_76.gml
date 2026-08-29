if (event_data[? "event_type"] == "sequence event")
{
    switch (event_data[? "message"])
    {
        case "sequence_pause":
            layer_sequence_pause(overlay_sequence);
    }
}
