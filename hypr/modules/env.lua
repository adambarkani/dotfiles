-- =========================================================================
-- Hyprland Lua Environment Variables (Intel Iris Xe - 11th Gen i5)
-- =========================================================================

-- Hardware Acceleration & Video Decoding (Intel Xe)
hl.env("LIBVA_DRIVER_NAME", "iHD")        -- Force Intel Media Driver (VA-API)
hl.env("VDPAU_DRIVER", "va_gl")           -- Fallback VDPAU driver via OpenGL
hl.env("MESA_LOADER_DRIVER_NAME", "iris") -- Ensure Iris driver is loaded for Intel iGPU

-- Wayland Protocol Defaults for Toolkits
hl.env("GDK_BACKEND", "wayland,x11,*")             -- Force GTK to prefer Wayland
hl.env("QT_QPA_PLATFORM", "wayland;xcb")           -- Force Qt apps to prefer Wayland
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")            -- Unified Qt theme management
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")         -- Enable automatic DPI scaling
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1") -- Disable duplicate Qt window borders
hl.env("SDL_VIDEODRIVER", "wayland")               -- Run SDL2 games/apps natively on Wayland
hl.env("CLUTTER_BACKEND", "wayland")               -- Force Clutter apps to Wayland

-- Firefox & Electron Optimization
hl.env("MOZ_ENABLE_WAYLAND", "1")              -- Native Wayland rendering in Firefox
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto") -- Automatic Wayland backend for VSCode, Discord, etc.

-- XDG Desktop Specification
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Cursor Settings
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
