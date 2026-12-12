//live_auto_call;

if (isSelected) {
	draw_set_color(c_green)
	draw_circle(x, y, 30, false);
}


draw_self();

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_black);

draw_text(x+letterOffsetXY[0], y+letterOffsetXY[1], letter);






var debug_drawXY = true;
if (debug_drawXY) {
	draw_set_halign(fa_center);
	draw_set_valign(fa_bottom);
	draw_set_color(c_white);
	draw_text((bbox_left+bbox_right)/2, bbox_bottom, cellXY);
	
}