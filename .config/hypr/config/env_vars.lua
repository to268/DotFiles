hl.env("XCURSOR_SIZE", "14")
-- hl.env("HYPRCURSOR_SIZE", "14")
-- hl.env("HYPRCURSOR_THEME","Bibata-Modern-Ice")

-- hl.env("AQ_DRM_DEVICES", "/dev/dri/card2:/dev/dri/card1")
hl.env("AQ_FORCE_LINEAR_BLIT", "0")

-- hl.env("GBM_BACKEND", "nvidia-drm")
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("NVD_BACKEND","direct")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("__NV_PRIME_RENDER_OFFLOAD","1")

hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("CLUTTER_BACKEND", "wayland")

hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_QPA_PLATFORMTHEME", "gtk2")
hl.env("QT_QUICK_CONTROLS_STYLE","org.hyprland.style")

hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")

hl.env("LANG", "en_US.UTF-8")
hl.env("GTK_THEME", "Arc-Dark")

hl.env("MOZ_ENABLE_WAYLAND","1")
hl.env("ELECTRON_OZONE_PLATFORM_HINT","auto")
hl.env("WEBKIT_DISABLE_COMPOSITING_MODE","1")
hl.env("_JAVA_AWT_WM_NONREPARENTING","1")

-- hl.env("GTK_IM_MODULE","fcitx")
hl.env("QT_IM_MODULE","fcitx")
hl.env("SDL_IM_MODULE","fcitx")
hl.env("XMODIFIERS","@im=fcitx")
