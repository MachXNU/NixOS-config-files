hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("GBM_BACKEND", "nvidia-drm")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("WLR_NO_HARDWARE_CURSORS", "1")

hl.monitor({ output = "desc:ASUSTek COMPUTER INC XG32UQWMS W7LMQS005297", mode = "3840x2160@120", scale = 1.25, bitdepth = 10 })
