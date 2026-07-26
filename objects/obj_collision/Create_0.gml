if sprite_index == spr_temp_1 {
	sprite_index = spr_coll_left;
	x -= 1;
} else if sprite_index == spr_temp_2 {
	sprite_index = spr_coll_right;
	x += 1;
} else if sprite_index == spr_temp_3 {
	sprite_index = spr_coll_upper;
	y -= 1;
} else if sprite_index == spr_temp_4 {
	sprite_index = spr_coll_bottom;
	y += 1;
}