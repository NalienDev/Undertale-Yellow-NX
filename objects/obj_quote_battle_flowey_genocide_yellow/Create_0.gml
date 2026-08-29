var current_world_value = script_execute(scr_determine_world_value_yellow);

if (current_world_value == 1)
{
    message[0] = "Well... That was#something.";
    message[1] = "You're a lot stronger#than I gave you#credit for!";
    message[2] = "Those monsters never#stood a chance#against your skill.";
    message[3] = "...";
    message[4] = "What's with that#face?";
    message[5] = "Don't even think#about killing me too.";
    message[6] = "Remember, I'm the#one keeping you#alive.";
    message[7] = "Your life is in my#hands.";
    message[8] = "Don't worry, I won't#judge you for your#actions.";
    message[9] = "Friends don't judge#each other, right?";
    message[10] = "I have your back and#you've got mine.";
    message[11] = "So let's get out of#here, okay pal?";
    portrait[0] = 1937;
    portrait[1] = 1935;
    portrait[2] = 1935;
    portrait[3] = 1939;
    portrait[4] = 1939;
    portrait[5] = 1944;
    portrait[6] = 1935;
    portrait[7] = 1935;
    portrait[8] = 1935;
    portrait[9] = 1937;
    portrait[10] = 1935;
    portrait[11] = 1935;
}

message_end = 11;
message_current = 0;
message_draw = "";
increase = global.text_speed;
characters = 0;
hold = 0;
message_length = string_length(message[message_current]);
script_execute(scr_generate_text_counters);
