// Inherit the parent event
event_inherited();

var _dir = point_direction(x,y,obj_player.x,obj_player.y)
x += lengthdir_x(vel,_dir)
y += lengthdir_y(vel,_dir)