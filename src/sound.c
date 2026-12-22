#include <SDL3/SDL.h>

#include "sound.h"

static const float MUSIC_VOLUME = 0.25f;
static const float MUSIC_FADE = 5.0f;
static const int MUSIC_MIN_GAP = 10;
static const int MUSIC_MAX_GAP = 15;
static const char* SOUNDS[SOUND_COUNT] =
{
    [SOUND_BREAK] = "footstep01.wav",
    [SOUND_PLACE] = "footstep08.wav",
    [SOUND_BUTTON] = "select_006.wav",
    [SOUND_FOOTSTEP] = "footstep05.wav",
    [SOUND_LAND] = "footstep07.wav",
};
static const char* MUSIC[] =
{
    "peaceful_days.wav",
    "sand_castles.wav",
    "summer_memories.wav",
};

static SDL_AudioDeviceID device;
static SDL_AudioStream* streams[SOUND_COUNT];
static Uint8* buffers[SOUND_COUNT];
static Uint32 sizes[SOUND_COUNT];
static SDL_AudioStream* music_stream;
static Uint8* music_buffers[SDL_arraysize(MUSIC)];
static Uint32 music_sizes[SDL_arraysize(MUSIC)];
static SDL_AudioSpec music_spec;
static int music_index;
static Uint64 music_ticks;

void Sound_Init()
{
    if (!SDL_InitSubSystem(SDL_INIT_AUDIO))
    {
        SDL_Log("Failed to initialize audio: %s", SDL_GetError());
        return;
    }
    device = SDL_OpenAudioDevice(SDL_AUDIO_DEVICE_DEFAULT_PLAYBACK, NULL);
    if (!device)
    {
        SDL_Log("Failed to open audio device: %s", SDL_GetError());
        return;
    }
    for (int i = 0; i < SOUND_COUNT; i++)
    {
        char path[1024] = {0};
        SDL_snprintf(path, sizeof(path), "%s%s", SDL_GetBasePath(), SOUNDS[i]);
        SDL_AudioSpec spec;
        if (!SDL_LoadWAV(path, &spec, &buffers[i], &sizes[i]))
        {
            SDL_Log("Failed to load sound: %s", SDL_GetError());
            return;
        }
        streams[i] = SDL_CreateAudioStream(&spec, NULL);
        if (!streams[i])
        {
            SDL_Log("Failed to create audio stream: %s", SDL_GetError());
            return;
        }
        if (!SDL_BindAudioStream(device, streams[i]))
        {
            SDL_Log("Failed to bind audio stream: %s", SDL_GetError());
            return;
        }
    }
    for (int i = 0; i < SDL_arraysize(MUSIC); i++)
    {
        char path[1024] = {0};
        SDL_snprintf(path, sizeof(path), "%s%s", SDL_GetBasePath(), MUSIC[i]);
        if (!SDL_LoadWAV(path, &music_spec, &music_buffers[i], &music_sizes[i]))
        {
            SDL_Log("Failed to load music: %s", SDL_GetError());
            return;
        }
    }
    music_stream = SDL_CreateAudioStream(&music_spec, NULL);
    if (!music_stream)
    {
        SDL_Log("Failed to create music stream: %s", SDL_GetError());
        return;
    }
    SDL_SetAudioStreamGain(music_stream, 0.0f);
    if (!SDL_BindAudioStream(device, music_stream))
    {
        SDL_Log("Failed to bind music stream: %s", SDL_GetError());
        return;
    }
    music_index = SDL_rand(SDL_arraysize(MUSIC));
    music_ticks = SDL_GetTicks() + 10000;
}

void Sound_Free()
{
    SDL_DestroyAudioStream(music_stream);
    music_stream = NULL;
    for (int i = 0; i < SDL_arraysize(MUSIC); i++)
    {
        SDL_free(music_buffers[i]);
        music_buffers[i] = NULL;
    }
    for (int i = 0; i < SOUND_COUNT; i++)
    {
        SDL_DestroyAudioStream(streams[i]);
        SDL_free(buffers[i]);
        streams[i] = NULL;
        buffers[i] = NULL;
    }
    SDL_CloseAudioDevice(device);
    device = 0;
}

void Sound_Update()
{
    if (!music_stream)
    {
        return;
    }
    float rate = music_spec.freq * SDL_AUDIO_FRAMESIZE(music_spec);
    if (SDL_GetAudioStreamQueued(music_stream) <= 0)
    {
        if (SDL_GetTicks() < music_ticks)
        {
            return;
        }
        music_index = (music_index + 1) % SDL_arraysize(MUSIC);
        SDL_PutAudioStreamData(music_stream, music_buffers[music_index], music_sizes[music_index]);
        SDL_FlushAudioStream(music_stream);
    }
    float remaining = SDL_GetAudioStreamQueued(music_stream) / rate;
    float elapsed = music_sizes[music_index] / rate - remaining;
    float fade = SDL_clamp(SDL_min(elapsed, remaining) / MUSIC_FADE, 0.0f, 1.0f);
    SDL_SetAudioStreamGain(music_stream, fade * MUSIC_VOLUME);
    music_ticks = SDL_GetTicks() + (MUSIC_MIN_GAP + SDL_rand(MUSIC_MAX_GAP - MUSIC_MIN_GAP)) * 1000;
}

void Sound_Play(Sound sound)
{
    SDL_AudioStream* stream = streams[sound];
    if (!stream)
    {
        return;
    }
    SDL_ClearAudioStream(stream);
    SDL_SetAudioStreamFrequencyRatio(stream, 1.0f);
    SDL_PutAudioStreamData(stream, buffers[sound], sizes[sound]);
    SDL_FlushAudioStream(stream);
}
