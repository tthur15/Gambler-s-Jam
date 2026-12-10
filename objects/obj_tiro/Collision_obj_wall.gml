if(bounces > 0){
	move_bounce_all(false);
	image_angle = direction;
	bounces -= 1;
	
	inimigos_atingidos = [];
}
else{
	instance_destroy();
}