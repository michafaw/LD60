//live_auto_call;

draw_self();

var debug_drawLetters = true;
if (debug_drawLetters) {
	draw_set_halign(fa_center);
	draw_set_valign(fa_bottom);
	draw_set_color(c_white);
	draw_text((bbox_left+bbox_right)/2, bbox_top, letterBuffer);
}