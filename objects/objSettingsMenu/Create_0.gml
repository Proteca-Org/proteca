// Tamanho da interface
margin = 32;

// Categorias
cat_x = 40;			// Posição horizontal das categorias
cat_y = 100;		// Posição vertical da primeira categoria
cat_w = 160;		// Largura dos botões das categorias
cat_h = 40;         // Altura dos botões das categorias
cat_spacing = 8;    // Espaço entre os botões das categorias

// Painel principal
panel_x = 240;
panel_y = 100;
panel_w = 560;
panel_h = 300;

//Botao voltar
voltar_x = 720;
voltar_y = 70;

// Categoria atualmente selecionada
categoria_selecionada = 0;
categoria_mouse = -1;

// Define de onde o menu de configurações foi aberto
origem = "pausa";


// Configurações dos sliders de áudio
slider_x = panel_x + 50;
slider_y = panel_y + 105;
slider_sfx_y = panel_y + 185;

slider_w = 200;
slider_raio = 8;

slider_arrastando = false;
slider_tipo = "";

// Controle do som de teste SFX
sfx_teste_id = -1;


// Dropdown do idioma

// Posição e tamanho
dropdown_x = panel_x + 140;
dropdown_y = panel_y + 110;
// Tamanho do dropdown
dropdown_w = 200;
dropdown_h = 50;

// Estado do dropdown
dropdown_aberto = false;

// Idiomas disponiveis
idiomas = [
    "Português Brasileiro",
    "Inglês",
    "Espanhol"
];

// Idioma atualmente selecionado
idioma_selecionado = 0;

idioma_mouse = -1;

// Carrega o idioma salvo nas configurações globais
switch (global.configuracoes.idioma)
{
    case "pt-BR":
        idioma_selecionado = 0;
        break;

    case "en":
        idioma_selecionado = 1;
        break;

    case "es":
        idioma_selecionado = 2;
        break;
}
