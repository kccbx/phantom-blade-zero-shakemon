/* Read the game's existing Steam Input action on the game thread. */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdint.h>

typedef struct { uint8_t pressed, active; } DigitalAction;
typedef void *(*GetInput)(void);
typedef int (*GetControllers)(void *, uint64_t *);
typedef uint64_t (*GetAction)(void *, const char *);
typedef DigitalAction (*ReadAction)(void *, uint64_t, uint64_t);

/* The module has no C runtime or initialization work. */
BOOL WINAPI _DllMainCRTStartup(HINSTANCE instance, DWORD reason, LPVOID reserved)
{
    (void)instance;
    (void)reason;
    (void)reserved;
    return TRUE;
}

/* Lua calls read_confirm(false, true). A C function can return arguments
 * already on its stack. One result gives true, two give false first, and
 * zero gives nil (inactive). No dependence on the host's Lua DLL/allocator. */
static int read_action_state(const char *name, uint64_t *handle)
{
    DWORD process = 0;
    GetWindowThreadProcessId(GetForegroundWindow(), &process);
    if (process != GetCurrentProcessId()) return 0;

    static GetInput get_input;
    static GetControllers get_controllers;
    static GetAction get_action;
    static ReadAction read_action;
    if (!get_input) {
        HMODULE steam = GetModuleHandleW(L"steam_api64.dll");
        if (!steam) return 0;
        get_controllers = (GetControllers)GetProcAddress(steam, "SteamAPI_ISteamInput_GetConnectedControllers");
        get_action = (GetAction)GetProcAddress(steam, "SteamAPI_ISteamInput_GetDigitalActionHandle");
        read_action = (ReadAction)GetProcAddress(steam, "SteamAPI_ISteamInput_GetDigitalActionData");
        if (!get_controllers || !get_action || !read_action) return 0;
        get_input = (GetInput)GetProcAddress(steam, "SteamAPI_SteamInput_v007");
        if (!get_input) return 0;
    }
    void *input = get_input();
    if (!input) return 0;
    if (!*handle) *handle = get_action(input, name);
    if (!*handle) return 0;
    uint64_t controllers[16]; /* STEAM_INPUT_MAX_COUNT */
    int count = get_controllers(input, controllers);
    int active = 0;
    for (int i = 0; i < count && i < 16; ++i) {
        DigitalAction action = read_action(input, controllers[i], *handle);
        if (action.active) {
            if (action.pressed) return 1;
            active = 1;
        }
    }
    return active ? 2 : 0;
}

__declspec(dllexport) int read_confirm(void *lua_state)
{
    static uint64_t handle;
    (void)lua_state;
    return read_action_state("FaceButtonBottom", &handle);
}

__declspec(dllexport) int read_back(void *lua_state)
{
    static uint64_t handle;
    (void)lua_state;
    return read_action_state("FaceButtonRight", &handle);
}

/* Slate can consume the button before PlayerController sees it once the cursor is visible. */
static int read_mouse_button(int button)
{
    DWORD process = 0;
    GetWindowThreadProcessId(GetForegroundWindow(), &process);
    if (process != GetCurrentProcessId()) return 0;
    return (GetAsyncKeyState(button) & 0x8000) ? 1 : 2;
}

__declspec(dllexport) int read_left_mouse(void *lua_state)
{
    (void)lua_state;
    return read_mouse_button(VK_LBUTTON);
}

__declspec(dllexport) int read_right_mouse(void *lua_state)
{
    (void)lua_state;
    return read_mouse_button(VK_RBUTTON);
}

__declspec(dllexport) int read_challenge(void *lua_state)
{
    static uint64_t handle;
    (void)lua_state;
    return read_action_state("LeftThumb", &handle);
}
