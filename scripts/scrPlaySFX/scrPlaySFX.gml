/// @function scrPlaySFX(sound)
/// @description Reproduz um efeito sonoro respeitando o volume configurado

function scrPlaySFX(_sound)
{
    // Obtém o volume configurado para os efeitos sonoros
    var _volume = global.configuracoes.audio.volume_sfx;

    // Não reproduz o som caso o volume esteja zerado
    if (_volume <= 0)
    {
        return -1;
    }

    // Reproduz o efeito sonoro
    var _sfx_id = audio_play_sound(_sound, 0, false);

    // Aplica o volume configurado
    audio_sound_gain(_sfx_id, _volume, 0);

    // Retorna o identificador da reprodução
    return _sfx_id;
}