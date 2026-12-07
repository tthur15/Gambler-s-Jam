var _dir = point_direction(x,y,obj_player.x,obj_player.y)
x += lengthdir_x(vel,_dir)
y += lengthdir_y(vel,_dir)

if(hp<=0){
	instance_destroy();
}
if(flash > 0){
	flash -=1;
}