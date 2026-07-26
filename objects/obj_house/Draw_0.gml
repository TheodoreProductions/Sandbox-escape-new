depth = 1;

draw_self();

depth = -11111111111111111111111111111111111111111;

draw_set_valign(fa_top)
draw_set_halign(fa_left);
draw_set_font(global.fonts.font_1);
draw_set_colour(c_blue);
draw_text_transformed(x + 8, y + 8, "1", 1, 1, 0);