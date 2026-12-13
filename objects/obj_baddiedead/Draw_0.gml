draw_self()
if spr_palette >= 0 && paletteIndex > 0
{
    pal_swap_set(spr_palette, paletteIndex, false)
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha)
    shader_reset()
}