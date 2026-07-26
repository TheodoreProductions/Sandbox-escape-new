function align(h, v) {
	if h == 0 {
		draw_set_halign(fa_left);
	} else if h == 1 {
		draw_set_halign(fa_middle);
	} else if h == 2 {
		draw_set_halign(fa_right);
	}
	
	if v == 0 {
		draw_set_valign(fa_top);
	} else if v == 1 {
		draw_set_valign(fa_center);
	} else if v == 2 {
		draw_set_valign(fa_bottom);
	}
}

depth = -10000000000000000;

if global.appearance_settings.draw_title_screen_text {
	align(1, 0);
	draw_set_font(global.fonts.font_1);
	draw_set_colour(c_black);
	draw_text_transformed(room_width / 2, room_height / 4, "Sandbox-escape", 2, 2, 0);
	draw_text_transformed(room_width / 2, obj_start_button.y + 8, "Start", 1, 1, 0);
}

if global.appearance_settings.draw_loading {
	align(1, 1);
	draw_set_font(global.fonts.font_1);
	draw_set_colour(c_black);
	draw_text(room_width / 2, room_height / 2, "Loading...");
}

if global.appearance_settings.draw_area_label {
	align(2, 0);
	draw_set_font(global.fonts.font_1);
	draw_set_colour(c_black);
	draw_text(room_width, room_height, room);
}