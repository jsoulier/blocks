#pragma once

#include <SDL3/SDL.h>

typedef enum Sound
{
    SOUND_BREAK,
    SOUND_PLACE,
    SOUND_BUTTON,
    SOUND_FOOTSTEP,
    SOUND_LAND,
    SOUND_COUNT,
} Sound;

void Sound_Init();
void Sound_Free();
void Sound_Update();
void Sound_Play(Sound sound);
