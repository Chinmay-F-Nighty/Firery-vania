shader_type canvas_item;
uniform vec4 target_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform vec4 replace : source_color = vec4(1.1 , 0.0 , 0.0 , 0.5);
uniform float tolerance : hint_range(0.0, 1.0) = 0.05;


void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec4 tex_color = texture(TEXTURE, UV);
	
	if (tex_color.a > 0.0 && distance(tex_color.rgb, target_color.rgb) < tolerance){
		COLOR = vec4(replace.rgb, tex_color.a);
	} else {
		COLOR = tex_color;
	}
}
