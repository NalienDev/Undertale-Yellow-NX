if (live_call())
    return global.live_result;

object[0] = 2865;
object[1] = 2861;
object[2] = 2862;
object[3] = 2871;
object[4] = 2878;
object[5] = 2879;
object[6] = 3075;
object[7] = 773;
object[8] = 16;
object[9] = 2881;
object[10] = 309;
object[11] = 145;
object[12] = 1145;
object[13] = 361;
object[14] = 566;
object[15] = 193;
object[16] = 328;
object[17] = 635;
object[18] = 459;
var alpha_new = starlo_take_aim_overlay_alpha;
var alpha_id = shader_alpha;

for (var i = 0; i < array_length_1d(object); i++)
{
    if (instance_exists(object[i]))
    {
        with (object[i])
        {
            shader_set(sh_grayscale);
            shader_set_uniform_f(alpha_id, alpha_new);
            draw_self();
            shader_reset();
        }
    }
}
