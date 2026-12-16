var _frame = floor(image_index);
if (state == "idle") {
    _frame += facing * frames_idle;
} else if (state == "chase") {
    _frame += facing * frames_walk;
} else if (state == "attack") {
    _frame += facing * frames_attack;
}
draw_sprite_part_ext(
    current_sprite, 0, _frame * 48, 0, 48, 48,
    x - 24 * image_xscale, y - 47 * image_yscale,
    image_xscale, image_yscale, image_blend, image_alpha
);
