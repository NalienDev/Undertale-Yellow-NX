object[0] = 2865;
object[1] = 2861;
object[2] = 2862;
object[3] = 2871;
object[4] = 2878;
object[5] = 2879;
object[6] = 2893;
object[7] = 2378;
object[8] = 2380;
var alpha_new = starlo_take_aim_overlay_alpha;
var alpha_id = shader_alpha;

for (var i = 0; i < array_length_1d(object); i++)
{
    with (object[i])
    {
        shader_set(sh_grayscale);
        shader_set_uniform_f(alpha_id, alpha_new);
        draw_self();
        shader_reset();
    }
}
