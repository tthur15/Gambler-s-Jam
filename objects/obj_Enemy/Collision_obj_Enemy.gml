///@desc Collision
#macro PUSH 1
var _dir = point_direction(other.x,other.y,x,y)
x += lengthdir_x(PUSH,_dir)
y += lengthdir_y(PUSH,_dir)