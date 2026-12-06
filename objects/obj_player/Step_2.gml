var _camw = camera_get_view_width(view_camera[0]);
var _camh = camera_get_view_height(view_camera[0]);

var cam_x = x - (_camw/2);
var cam_y = y - (_camh/2);

cam_x = clamp(cam_x, 0, room_width - _camw);
cam_y = clamp(cam_y, 0, room_height - _camh);

camera_set_view_pos(view_camera[0], round(cam_x), round(cam_y));