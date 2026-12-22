#pragma once

#include <SDL3/SDL.h>

typedef struct Light
{
    Sint32 x;
    Sint32 y;
    Sint32 z;
    Uint8 red;
    Uint8 green;
    Uint8 blue;
    Uint8 radius;
} Light;
