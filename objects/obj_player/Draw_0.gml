if(invencivel > 0){
	image_alpha = (invencivel % 8 < 4) ? 0.3 : 1;
}
else{
	image_alpha = 1;
}

draw_self();