shader_type canvas_item;

// Controlos ajustáveis no Inspetor da Godot
uniform float scanline_count : hint_range(100.0, 800.0) = 400.0;
uniform float speed : hint_range(0.1, 5.0) = 1.0;
uniform vec4 background_color : source_color = vec4(0.07, 0.07, 0.12, 1.0); // Azul escuro arcade
uniform vec4 line_color : source_color = vec4(0.1, 0.8, 0.5, 0.15); // Brilho verde subtil

void fragment() {
    // Cor de fundo base
    vec4 color = background_color;
    
    // Efeito de linhas de varredura (Scanlines) horizontais
    float sin_line = sin(UV.y * scanline_count + TIME * speed);
    
    // Mistura a cor da linha com o fundo
    color += line_color * sin_line;
    
    // Vinheta suave nas bordas para dar um aspeto de arcade antigo
    float vignette = UV.x * UV.y * (1.0 - UV.x) * (1.0 - UV.y);
    vignette = clamp(pow(16.0 * vignette, 0.25), 0.0, 1.0);
    
    COLOR = color * vignette;
}