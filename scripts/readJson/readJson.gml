function readJson(file){
	var _file = working_directory + file;
	if (file_exists(_file)) {
		var buffer = buffer_load(_file)
		var dataStr = buffer_read(buffer, buffer_string);
		buffer_delete(buffer);
		return json_parse(dataStr);
	} else {
		show_error($"!!!O arquivo {file} não existe!!!",true)
	}
}