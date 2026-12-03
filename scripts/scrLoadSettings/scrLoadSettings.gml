function scrLoadSettings() {
    // Valores padrão para quando o jogo iniciar
    global.configuracoes = {
        audio: {
            volume_musica: 0,
            volume_sfx: 0
        },
        texto: {},
        idioma: "pt-BR",
        video: {}
    };

    // Se ainda não houver arquivo, mantemos os valores padrão
    if (!file_exists("configuracoes.json")) {
        return;
    }

    var buffer;
    var jsonStr;
    var dados;

    try {
        buffer = buffer_load("configuracoes.json");
        jsonStr = buffer_read(buffer, buffer_text);
        buffer_delete(buffer);

        dados = json_parse(jsonStr);

        if (is_struct(dados)) {

            // Carrega o idioma salvo
            if (variable_struct_exists(dados, "idioma")) {
                global.configuracoes.idioma = dados.idioma;
            }

            // Carrega os valores de áudio
            if (variable_struct_exists(dados, "audio")
            && is_struct(dados.audio)) {

                if (variable_struct_exists(dados.audio, "volume_musica")) {
                    global.configuracoes.audio.volume_musica =
                        dados.audio.volume_musica;
                }

                if (variable_struct_exists(dados.audio, "volume_sfx")) {
                    global.configuracoes.audio.volume_sfx =
                        dados.audio.volume_sfx;
                }
            }

            // Carrega as configurações de texto, caso existam
            if (variable_struct_exists(dados, "texto")) {
                global.configuracoes.texto = dados.texto;
            }

            // Carrega as configurações de vídeo, caso existam
            if (variable_struct_exists(dados, "video")) {
                global.configuracoes.video = dados.video;
            }
        }
    }
    catch (_err) {
        // Se houver erro, mantemos os valores padrão
    }
}