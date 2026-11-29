-----------------------------------------------------
-- ----------------------------------------------- --
--   ▄        ▄     ▄  ▄▄▄▄▄▄▄  ▄▄▄▄▄▄▄  ▄     ▄   --
--  ▐░▌      ▐░▌   ▐░▌▐░█▀▀▀▀▀  ▀▀█░█▀▀ ▐░▌   ▐░▌  --
--  ▐░▌      ▐░▌   ▐░▌▐░▌         ▐░▌   ▐░█   █░▌  --
--  ▐░▌      ▐░▌   ▐░▌▐░▌         ▐░▌   ▐░░░░░░░▌  --
--  ▐░▌      ▐░▌   ▐░▌▐░▌         ▐░▌    ▀▀▀▀▀█░▌  --
--  ▐░█▄▄▄▄▄ ▐░█▄▄▄█░▌▐░█▄▄▄▄▄  ▄▄█░█▄▄       ▐░▌  --
--   ▀▀▀▀▀▀▀  ▀▀▀▀▀▀▀  ▀▀▀▀▀▀▀  ▀▀▀▀▀▀▀        ▀   --
-- ----------------------------------------------- --
-- -------- Luci4 config for Awesome WM  --------- --
-- -------- https://github.com/icefields --------- --
-----------------------------------------------------
-- applications, a table that holds all the application properties in a
-- centralized objeect, to be used anywhere needed.
--
-- ModKey:
-- Usually, Mod4 is the key with a logo between Control and Alt.
-- If you do not like this or do not have such a key,
-- I suggest you to remap Mod4 to another key using xmodmap or other tools.
-- However, you can use another modifier like Mod1, but it may interact with others.

local icons = require("themes.luci4.application_icons")
local groupLuci4 = "luci4"
local groupLauncher = "launcher"

local browserCmd = "librewolf"
local terminalCmd = HomeEnv.TERMINAL_CMD -- or "st" --"kitty --single-instance"
local editorCmd = terminalCmd .. " -e " .. (os.getenv("EDITOR") or "nvim")
local modkey = "Mod4"

local homeDir = os.getenv("HOME")
local appImageDir = homeDir .. "/apps/"
local komai = require("applications.komai")
local scratchpad = require("applications.scratchpad")

local browser = {
    command = browserCmd,
    description = "Open browser",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 = { modkey },
        key2 = "b"
    }
}
local fileBrowser = {
    command = homeDir .. "/scripts/wm_common/start_filemanager.sh",
    description = "Open file browser",
    group = groupLuci4,
    shell = true,
    keyBinding = {
        key1 = { modkey },
        key2 = "e"
    }
}
local kittyArchDistrobox =  {
    command = homeDir .. "/scripts/wm_common/start_kitty_distrobox.sh",
    description = "Open Kitty Terminal in Arch Distrobox container",
    group = groupLuci4,
    shell = true,
    keyBinding = {
        key1 =  { modkey, },
        key2 = "c"
    }
}
local kittyArchDistroboxIsolated =  {
    command = homeDir .. "/scripts/wm_common/start_kitty_distrobox-isolated.sh",
    description = "Open Kitty Terminal in an isolated Arch Distrobox container",
    group = groupLuci4,
    shell = true
}
local androidStudio = {
    command = "android-studio",
    description = "Open Android Studio",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 =  { modkey },
        key2 = "a"
    }
}
local terminal = {
    command = terminalCmd,
    description = "Open a terminal",
    group = groupLauncher,
    shell = false,
    keyBinding = {
        key1 = { modkey, },
        key2 = "Return"
    }
}
local editor = {
    command = editorCmd,
    description = "Open editor",
    group = groupLauncher,
    shell = true
}
local screenshotArea = {
    command = homeDir .. "/scripts/wm_common/screenshot_extra_features.sh",
    description = "Print area of the screen",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 = { "Control" },
        key2 = "Print"
    }
}
local screenshotFull = {
    command = homeDir .. "/scripts/wm_common/screenshot.sh",
    description = "Print entire screen",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 = { },
        key2 = "Print"
    }
}
local screenshotUpload = {
    command = homeDir .. "/scripts/wm_common/screenshot_extra_features.sh upload",
    description = "Print entire screen",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 = { "Shift" },
        key2 = "Print"
    }
}
local playPauseMedia = {
    command = "playerctl play-pause",
    description = "Play/Pause media playback",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 = { },
        key2 = "XF86AudioPlay"
    }
}
local stopMedia = {
    command = "playerctl stop",
    description = "Stop media playback",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 = { },
        key2 = "XF86AudioStop"
    }
}
local nextMedia = {
    command = "playerctl position 5+", --"playerctl next",
    description = "FastForward Media playback", --"Media playback. Next",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 = { },
        key2 = "XF86AudioNext"
    }
}
local prevMedia = {
    command = "playerctl position 5-", --"playerctl previous",
    description = "Rewind Media playback", --"Media playback. Previous track",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 = { },
        key2 = "XF86AudioPrev"
    }
}
local toggleMic = {
    command = homeDir .. "/scripts/wm_common/volume.sh --toggle-mic",
    description = "Toggle microphone on and off",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 = { },
        key2 = "XF86AudioMicMute"
    }
}
local raiseVolume = {
    command = homeDir .. "/scripts/wm_common/volume.sh --inc",
    description = "Raise audio volume",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 = { },
        key2 = "XF86AudioRaiseVolume"
    }
}
local lowerVolume = {
    command = homeDir .. "/scripts/wm_common/volume.sh --dec",
    description = "Lower audio volume",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 =  { },
        key2 = "XF86AudioLowerVolume"
    }
}
local muteVolume = {
    command = homeDir .. "/scripts/wm_common/volume.sh --toggle",
    description = "Mute/Unmute audio volume",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 =  { },
        key2 = "XF86AudioMute"
    }
}
local brightnessUp = {
    command = homeDir .. "/scripts/wm_common/brightnessctl.sh --inc",
    description = "Increase screen brightness",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 =  { },
        key2 = "XF86MonBrightnessUp"
    }
}
local brightnessDown = {
    command = homeDir .. "/scripts/wm_common/brightnessctl.sh --dec",
    description = "Decrease screen brightness",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 =  { },
        key2 = "XF86MonBrightnessDown"
    }
}
local kbBrightnessUp = {
    command = homeDir .. "/scripts/wm_common/kb-brightness.sh --inc",
    description = "Increase keyboard brightness",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 =  { modkey },
        key2 = "F4" -- "XF86KbdBrightnessUp"
    }
}
local kbBrightnessDown = {
    command = homeDir .. "/scripts/wm_common/kb-brightness.sh --dec",
    description = "Decrease keyboard brightness",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 =  { modkey },
        key2 = "F3" -- "XF86KbdBrightnessDown"
    }
}
local lockScreen = {
    command = homeDir .. "/scripts/wm_common/lockscreen.sh",
    description = "Lock Screen",
    group = groupLuci4,
    shell = true,
    keyBinding = {
        key1 = { modkey, "Mod1" },
        key2 = "l"
    }
}
local dmenu = {
    command = homeDir .. "/scripts/wm_common/dmenu_run.sh",
    description = "run prompt",
    group = groupLuci4,
    shell = false,
    keyBinding = {
        key1 = { modkey },
        key2 = "space",
    }
}
local shareMenu = {
    command = "fish -c " .. homeDir .. "/scripts/wm_common/launch_share.sh",
    description = "Get a share-link, copy to clipboard",
    group = groupLuci4,
    shell = true,
    keyBinding = {
        key1 =  { modkey, "Mod1" },
        key2 = "space"
    }
}
local shareMenuEncrypted = {
    -- launching with terminalCmd is not a good idea, switch to something more compatible like bash
    command = terminalCmd .. " " .. homeDir .. "/scripts/wm_common/launch_share_encrypted.sh",
    description = "Zip, encrypt, get a share link and copy to clipboard",
    group = groupLuci4,
    shell = true,
    keyBinding = {
        key1 = { modkey, "Mod1" },
        key2 = "s"
    }
}
local ampachePlaySong = {
    command = homeDir .. "/Code/Lua/ampache/play.sh",
    description = "Play song from Ampache server",
    group = groupLuci4,
    shell = true,
    keyBinding = {
        key1 =  { modkey, "Control" },
        key2 = "p"
    }
}
local askOllama = {
    command = homeDir .. "/Code/Lua/ollama/askollama.sh",
    description = "Ask Ollama a question",
    group = groupLuci4,
    shell = true,
    keyBinding = {
        key1 =  { modkey, "Control" },
        key2 = "o"
    }
}
local resetTor = {
    -- '$HOME/scripts/tor_relay_reset.sh'
    command = "fish -c '" .. homeDir .. "/scripts/tor_relay_reset.sh'",
    description = "Reset tor relay, change ip address",
    group = groupLuci4,
    shell = true,
    keyBinding = {
        key1 =  { modkey, "Mod1" },
        key2 = "i"
    }
}
local resetPicom = {
    command = homeDir .. "/scripts/reset-picom.sh",
    description = "Reset picom",
    group = groupLuci4,
    shell = true,
    keyBinding = {
        key1 =  { modkey, "Mod1" },
        key2 = "p"
    }
}
local placement = {
    centered = "centered",
    bottom_right = "bottom_right",
    top_left = "top_left",
    top_right = "top_right",
    bottom_left = "bottom_left",
    top = "top",
    bottom = "bottom",
    left = "left",
    right = "right",
    under_mouse = "under_mouse",
    next_to_mouse = "next_to_mouse",
}

local subGroup = {
    internet = "Internet",
    messaging = "Messaging",
    multimedia = "Multimedia",
    music = "Music",
    utils = "Utils",
    terminals = "Terminals",
    documents = "Documents",
    graphics = "Graphics",
    games = "Games",
    development = "Development"
}

-- Default property for floating window.
local propertiesFloatingCentered = {
    floating = true,
    windowPlacement = placement.centered
}

-- centralized object to use for all apps.
-- omit label to not show the app in the menu.
-- add keyBinding to open the app with shortcut.
-- add properties to make the application follow defined window rules.
-- set favourite to true to add the application to the favourite menu.
local applications = {
    luci4gtkwindow = {
        command = { },
        class = "luci-sixsixsix-wm-gtkwindow", --"Luci4GTKviewer",
        properties = propertiesFloatingCentered
    },
    playPauseMedia = {
        command = playPauseMedia
    },
    stopMedia = {
        command = stopMedia
    },
    nextMedia = {
        command = nextMedia
    },
    prevMedia = {
        command = prevMedia
    },
    toggleMic = {
        command = toggleMic
    },
    raiseVolume = {
        command = raiseVolume
    },
    lowerVolume = {
        command = lowerVolume
    },
    muteVolume = {
        command = muteVolume
    },
    brightnessUp = {
        command = brightnessUp
    },
    brightnessDown = {
        command = brightnessDown
    },
    kbBrightnessUp = {
        command = kbBrightnessUp
    },
    kbBrightnessDown = {
        command = kbBrightnessDown
    },
    lockScreen = {
        command = lockScreen
    },
    screenshotFull = {
        command =  screenshotFull
    },
    screenshotArea = {
        command = screenshotArea
    },
    screenshotUpload = {
        command = screenshotUpload
    },
    dmenu = {
        command = dmenu
    },
    shareMenu = {
        command = shareMenu
    },
    shareMenuEncrypted = {
        command = shareMenuEncrypted
    },
    ampachePlaySong = {
        command = ampachePlaySong
    },
    askOllama =  {
        command = askOllama
    },
    resetPicom = {
        command = resetPicom
    },
    resetTor = {
        command = resetTor
    },
    terminal = {
        label = "Default Terminal",
        class = "xterm-256color",
        command = terminal,
        subGroup = subGroup.terminals,
        -- icon = icons.kitty,
        favourite = true
    },
    kitty = {
        label = "Kitty Terminal",
        class = "kitty",
        command = {
            command = "kitty --single-instance",
            description = "Open Kitty terminal",
            group = groupLauncher,
            shell = false,
        },
        subGroup = subGroup.terminals,
        icon = icons.kitty,
        favourite = true
    },
    terminalQuake = {
        label = "Quake Terminal",
        class = "stscratch",
        command = {
            command = function ()
                scratchpad.toggleScratch()
            end,
            -- command = "kitten quick-access-terminal",
            description = "Open a Quake-style terminal",
            group = groupLauncher,
            shell = false,
            keyBinding = {
                key1 = { modkey, "Shift" },
                key2 = "Return"
            }
        },
        subGroup = subGroup.terminals,
        properties = {
            floating = true,
            --width = 800,
            --height = 600,
            maximized_vertical = false,
            maximized_horizontal = false,
            maximized = false,
            windowPlacement = placement.top_left
        },
        icon = icons.quake,
        favourite = false
    },
    editor = {
        label = "NeoVim",
        class = "",
        command = editor,
        subGroup = { subGroup.terminals, subGroup.documents },
        icon = icons.neoVim,
        favourite = true
    },
    kittyArchDistrobox = {
        label = "Kitty Arch",
        class = "kitty",
        command = kittyArchDistrobox,
        subGroup = subGroup.terminals,
        icon = icons.kittyArch,
        favourite = false
    },
    kittyArchDistroboxIsolated = {
        label = "Kitty Isolated",
        class = "kitty",
        command = kittyArchDistroboxIsolated,
        subGroup = subGroup.terminals,
        icon = icons.arcoLinux,
        favourite = false
    },
    browser = {
        label = "LibreWolf",
        class = "",
        favourite = true,
        command = browser,
        subGroup = subGroup.internet,
        -- icon = icons.,
    },
    fileBrowser = {
        label = "Nemo File Manager",
        class = "nemo",
        favourite = false,
        command = fileBrowser,
        subGroup = subGroup.utils,
        icon = icons.fileManager,
        properties = {
            opacity = 1,
            tag = 1,
            maximized = false,
            floating = false
        }
    },
    timeshift = {
        label = "Timeshift",
        class = "Timeshift-gtk",
        favourite = false,
        command = {
            command = "timeshift-launcher",
            description = "Timeshift Backup",
            group = "",
            shell = false
        },
        subGroup = subGroup.utils,
        -- icon = icons.fileManager,
        properties = {
            floating = true,
            width = 800,
            height = 600,
            maximized_vertical = false,
            maximized_horizontal = false,
            maximized = false,
            windowPlacement = placement.centered
        }
    },
    gparted = {
        label = "GParted",
        class = "GParted",
        favourite = false,
        command = {
            command = "gparted",
            description = "GParted partitioning util",
            group = "",
            shell = false
        },
        subGroup = subGroup.utils,
        -- icon = icons.fileManager,
        properties = {
            floating = true,
            width = 800,
            height = 600,
            maximized_vertical = false,
            maximized_horizontal = false,
            maximized = false,
            windowPlacement = placement.centered
        }
    },
    powerAmpache = {
        label = "Power Ampache",
        class = "powerampache.icefields",
        favourite = true,
        command = {
            command = appImageDir .. "PowerAmpache-x86_64.AppImage",
            description = "Ampache Media Player",
            group = "",
            shell = false
        },
        subGroup = { subGroup.music, subGroup.multimedia },
        icon = icons.powerAmpache,
        properties = {
            floating = true,
            width = 1000,
            height = 800,
            maximized_vertical = false,
            maximized_horizontal = false,
            maximized = false,
            windowPlacement = placement.centered
        }
    },
    vlc = {
        label = "Vlc",
        class = "vlc",
        favourite = false,
        command = {
            command = "vlc",
            description = "Vlc Media Player",
            group = "",
            shell = false
        },
        subGroup = { subGroup.music, subGroup.multimedia },
        icon = icons.vlc,
        properties = {
            floating = true,
            width = 800,
            height = 600,
            maximized_vertical = false,
            maximized_horizontal = false,
            maximized = false,
            windowPlacement = placement.centered
        }
    },
    archiveManager =  {
        label = "Archive Manager",
        class = "File-roller",
        favourite = false,
        command = {
            command = "file-roller",
            description = "File Roller",
            group = "",
            shell = false
        },
        subGroup = subGroup.utils,
        icon = icons.archiveManager,
        properties = {
            floating = true,
            maximized_vertical = false,
            maximized_horizontal = false,
            maximized = false,
            windowPlacement = placement.centered
        }
    },
    keepassxc = {
        label = "KeePass XC",
        class = "KeePassXC",
        favourite = false,
        command = {
            command = "keepassxc",
            description = "Password manager",
            group = groupLuci4,
            shell = false,
            keyBinding = {
                key1 =  { modkey, "Shift" },
                key2 = "x"
            }
        },
        subGroup = subGroup.utils,
       -- icon = icons.keePass,
        properties = {
            floating = true,
            maximized_vertical = false,
            maximized_horizontal = false,
            maximized = false,
            windowPlacement = placement.centered
        }
    },
    androidStudio = {
        label = "Android Studio",
        class = "jetbrains-studio",
        favourite = false,
        command = androidStudio,
        subGroup = subGroup.development,
        icon = icons.androidStudio,
        properties = {
            tag = "4",
            size_hints_honor = false, -- no gaps on full screen
            titlebars_enabled = false,
            --fullscreen = true,
            floating = false,
            border_width = 0,
            --border_color = 0,
            maximized = true,
            --maximized_vertical = true,
            --maximized_horizontal = true
        }
    },
    tutanota = {
        label = "Tutanota",
        class = "tutanota-desktop",
        favourite = false,
        command = {
            command = homeDir .. "/apps/tutanota-desktop-linux.AppImage -a",
            description = "Tutanota email client",
            group = "",
            shell = false
        },
        subGroup = subGroup.internet,
        icon = icons.tutanota,
        properties = {
            -- tag = "2",
            -- screen = screen.count(), -- open on secondary screen if present
            -- minimized = true,
            -- floating = true,
            -- maximized_vertical = false,
            -- maximized_horizontal = false,
            maximized = true,
        }
    },
    lxAppearance = {
        label = "LxAppearance",
        class = "Lxappearance",
        favourite = false,
        command = {
            command = "lxappearance",
            description = "Appearance Settings",
            group = "",
            shell = false
        },
        subGroup = subGroup.utils,
        -- icon = icons.
        properties = {
            floating = true,
            maximized = false,
            windowPlacement = placement.centered
        }
    },
    thorium = {
        label = "Thorium Browser",
        class = "",
        favourite = true,
        command = {
            command = appImageDir .. "Thorium_Browser.AppImage",
            description = "Thorium (Chromium based) web browser",
            group = "",
            shell = false
        },
        subGroup = subGroup.internet,
        icon = icons.thoriumBrowser,
        properties = {
            -- tag = "2",
            opacity = 1,
            maximized = false,
            floating = false
        }
    },
    signal = {
        label = "Signal",
        class = "Signal",
        favourite = false,
        command = {
            command = homeDir .. "/apps/Signal",
            description = "Signal messenger",
            group = "",
            shell = true
        },
        subGroup = subGroup.messaging,
        icon = icons.signal,
        properties = {
            tag = "8",
            floating = true,
            width = 900,
            height = 800,
            windowPlacement = placement.bottom_right
        }
    },
    telegram = {
        label = "Telegram",
        class = "ForkgramDesktop",
        favourite = false,
        command = {
            command = homeDir .. "/apps/Telegram",
            description = "Telegram messenger",
            group = "",
            shell = true
        },
        subGroup = subGroup.messaging,
        icon = icons.telegram,
        properties = {
            tag = "8",
            floating = true,
            width = 900,
            height = 800,
            windowPlacement = placement.bottom_left
        }
    },
    element = {
        class = "Element",
        label = "Element",
        favourite = false,
        command = {
            command = "flatpak run im.riot.Riot",
            description = "Element messenger",
            group = "",
            shell = false
        },
        subGroup = subGroup.messaging,
        -- icon = icons.telegram,
        properties = {
            tag = "8",
            floating = true,
            width = 1200,
            height = 900,
            windowPlacement = placement.centered
        }
    },
    nheko = {
        class = "nheko",
        label = "Nheko",
        favourite = false,
        command = {
            command = "nheko",
            description = "Nheko Matrix messenger",
            group = groupLuci4,
            shell = false,
            --keyBinding = {
            --    key1 =  { modkey },
            --    key2 = "z"
            --}
        },
        subGroup = subGroup.messaging,
        -- icon = icons.telegram,
        properties = {
            -- tag = "8",
            floating = false,
            width = 1100,
            height = 800,
            windowPlacement = placement.centered
        }
    },
    komai = {
        class = "komai",
        label = "Komai",
        favourite = true,
        command = {
            command = function ()
                komai.summon()
            end, --appImageDir .. "Komai.AppImage",
            description = "Komai Matrix messenger",
            group = groupLuci4,
            shell = false,
            keyBinding = {
                key1 =  { modkey },
                key2 = "z"
            }
        },
        subGroup = subGroup.messaging,
        icon = icons.komai,
        properties = {
            -- tag = "8",
            floating = true,
            width = 1100,
            height = 800,
            windowPlacement = placement.centered
        }
    },
    discord = {
        label = "Discord",
        class = "vesktop",
        favourite = false,
        command = {
            command = homeDir .. "/apps/Discord",
            description = "Discord messenger",
            group = "",
            shell = true
        },
        subGroup = subGroup.messaging,
        -- icon = icons.telegram,
        properties = {
            tag = "8",
            floating = true,
            width = 900,
            height = 800,
            windowPlacement = placement.top_left
        }
    },
    ampLocker = {
        label = "Audio Assault Amp Locker",
        class = "Amp Locker",
        favourite = true,
        command = {
            command = homeDir .. "/apps/'Amp Locker Standalone'",
            description = "Audio Assault Amp Locker standalone amp sim",
            group = "",
            shell = false
        },
        icon = icons.audioAssault,
        subGroup = "Music",
        properties = propertiesFloatingCentered
    },
    berryAmp = {
        label = "Berry Amp",
        class = "Berry Amp - Charles Caswell",
        favourite = true,
        command = {
            command = homeDir .."/apps/'BerryAmpCharlesCaswell Standalone'",
            description = "Audio Assault Berry Amp standalone amp sim",
            group = "",
            shell = false
        },
        icon = icons.berryAmp,
        subGroup = "Music",
        properties = propertiesFloatingCentered
    },
    sonobus = {
        label = "SonoBus",
        class = "SonoBus",
        favourite = false,
        command = {
            command = "sonobus",
            description = "SonoBus music collab",
            group = "",
            shell = false
        },
        icon = icons.sonobus,
        subGroup = "Music"
    },
    reaper = {
        label = "Reaper",
        class = "",
        favourite = true,
        command = {
            command = homeDir .. "/scripts/wm_common/start_reaper.sh",
            description = "Reaper",
            group = "",
            shell = false
        },
        icon = icons.reaper,
        subGroup = "Music"
    },
    qJackCtl = {
        label = "QjackCtl",
        class = "QjackCtl",
        favourite = true,
        command = {
            command = "qjackctl",
            description = "jack audio controller",
            group = "",
            shell = false
        },
        icon = icons.jack,
        subGroup = { subGroup.music, subGroup.utils },
        properties = propertiesFloatingCentered
    },
    guitarPro = {
        label = "Guitar Pro",
        class = "guitarpro.exe",
        favourite = false,
        command = {
            command = homeDir .. "/scripts/wm_common/start_guitarpro8.sh ",
            description = "Arobas Guitar Pro, guitar tabs editor",
            group = "",
            shell = false
        },
        icon = icons.guitarPro,
        subGroup = subGroup.music
    },
    freetube = {
        label = "FreeTube",
        class = "",
        favourite = true,
        command = {
            command = "freetube",
            description = "Freetube YouTube Invidious client",
            group = "",
            shell = false
        },
        icon = icons.freeTube,
        subGroup = { subGroup.multimedia, subGroup.internet }
    },
    soulseek = {
        label = "Soulseek",
        class = "",
        favourite = false,
        command = {
            command = homeDir .. "/apps/Soulseek",
            description = "Soulseek share music",
            group = "",
            shell = true
        },
        --icon = icons.transmission,
        subGroup = { subGroup.internet, subGroup.music }
    },
    transmission = {
        label = "Transmission",
        class = "",
        favourite = false,
        command = {
            command = homeDir .. "/apps/Transmission",
            description = "Torrent client",
            group = "",
            shell = true
        },
        icon = icons.transmission,
        subGroup = subGroup.internet
    },
    calibre = {
        label = "Calibre",
        class = "",
        favourite = false,
        command = {
            command = homeDir .. "/apps/Calibre",
            description = "Calibre books",
            group = "",
            shell = true
        },
        icon = icons.calibre,
        subGroup = subGroup.documents
    },
    inkscape = {
        label = "Inkscape",
        class = "",
        favourite = false,
        command = {
            command = appImageDir .. "Inkscape.AppImage",
            description = "Inkscape vector image editor",
            group = "",
            shell = false
        },
        -- icon = icons.,
        subGroup = subGroup.graphics
    },
    upscayl = {
        label= "UpScayl",
        class = "",
        favourite = false,
        command = {
            command = homeDir .. "/apps/Upscayl",
            description = "Use AI to upscale images",
            group = "",
            shell = true
        },
        icon = icons.superTux,
        subGroup = subGroup.graphics
    },
    gimp = {
        label = "Gimp",
        class = "",
        favourite = true,
        command = {
            command = appImageDir .. "Gimp.AppImage",
            description = "Gimp image editor",
            group = "",
            shell = false
        },
        icon = icons.gimp,
        subGroup = subGroup.graphics
    },
    gimpDev = {
        label = "Gimp dev",
        class = "",
        favourite = false,
        command = {
            command = homeDir .. "/apps/Gimp3",
            description = "Gimp image editor",
            group = "",
            shell = true
        },
        icon = icons.gimp,
        subGroup = subGroup.graphics
    },
    torBrowser = {
        label = "Tor Browser",
        class = "Tor Browser",
        favourite = false,
        command = {
            command = homeDir .. "/apps/tor-browser/Tor Browser",
            description = "Tor web browser",
            group = "",
            shell = false
        },
        icon = icons.tor,
        subGroup = subGroup.internet,
        properties = propertiesFloatingCentered
    },
    luakit = {
        label = "Luakit",
        class = "Luakit",
        favourite = true,
        command = {
            command = homeDir .. "/apps/Luakit",
            description = "Luakit browser",
            group = groupLuci4,
            shell = false,
            keyBinding = {
                key1 = { modkey, "Shift" },
                key2 = "b"
            }
        },
        icon = icons.luakit,
        subGroup = subGroup.internet
    },
    steam = {
        label = "Steam",
        class = "",
        favourite = false,
        command = {
            command = "steam",
            description = "Steam gaming",
            group = "",
            shell = false
        },
        icon = icons.steam,
        subGroup = subGroup.games
    },
    mumble = {
        label = "Mumble",
        class = "Mumble",
        favourite = false,
        command = {
            command = "mumble",
            description = "Mumble messenger",
            group = "",
            shell = false
        },
        icon = icons.mumble,
        subGroup = subGroup.messaging,
        properties = propertiesFloatingCentered
    },
    deltachat = {
        label= "Delta",
        class = "DeltaChat",
        favourite = false,
        command = {
            command = homeDir .. "/apps/DeltaChat",
            description = "Delta Chat",
            group = "",
            shell = true
        },
        icon = icons.deltaChat,
        subGroup = subGroup.messaging,
        properties = propertiesFloatingCentered
    },
    mpv = {
        -- omit from menu. label = "Mpv",
        class = "mpv",
        favourite = false,
        command = {
            command = "mpv",
            description = "Mpv video player",
            group = "",
            shell = false
        },
        -- icon = icons.,
        subGroup = subGroup.multimedia,
        properties = {
            floating = true,
            -- windowPlacement = placement.centered,
            width = 800,
            height = 800
        }
    },
    videoDownloader = {
        label = "Video Downloader",
        class = "video-downloader",
        favourite = false,
        command = {
            command = "flatpak run com.github.unrud.VideoDownloader",
            description = "Video Downloader",
            group = "",
            shell = false
        },
        -- icon = icons.,
        subGroup = { subGroup.multimedia, subGroup.internet },
        properties = propertiesFloatingCentered
    },
    tigerVnc = {
        label = "TigerVNC",
        class = "Vncviewer",
        favourite = true,
        command = {
            command = "vncviewer",
            description = "VNC viewer",
            group = "",
            shell = false
        },
        -- icon = ,
        subGroup = subGroup.internet,
        properties = propertiesFloatingCentered
    },
    gnumeric = {
        label = "Gnumeric",
        class = "",
        favourite = false,
        command = {
            command = "gnumeric",
            description = "Gnumeric spreadsheet (excel, calc)",
            group = "",
            shell = false
        },
        icon = icons.sheets,
        subGroup = subGroup.documents,
    },
    nextcloud = {
        label = "Nextcloud",
        class = "Nextcloud",
        favourite = false,
        command = {
            command = appImageDir .. "Nextcloud.AppImage",
            description = "Nextcloud cloud",
            group = "",
            shell = false
        },
        -- icon = ,
        subGroup = subGroup.internet,
    },
    joplin = {
        label = "Joplin",
        class = "Joplin",
        favourite = false,
        command = {
            command = homeDir .. "/apps/Joplin/Joplin.AppImage",
            description = "Joplin markdown editor",
            group = "",
            shell = false
        },
        -- icon = ,
        subGroup = subGroup.documents,
    },
    redshift = {
        label = "Redshift",
        class = "",
        favourite = false,
        command = {
            command = "redshift-gtk",
            description = "Redshift blue light filter",
            group = "",
            shell = false
        },
        -- icon = ,
        subGroup = subGroup.utils,
    },
    qt6ct = {
        label = "qt6ct",
        class = "qt6ct",
        favourite = false,
        command = {
            command = "qt6ct",
            description = "Qt6 Configuration Utility",
            group = "",
            shell = false
        },
        -- icon = ,
        subGroup = subGroup.utils,
    },
    qt5ct = {
        label = "qt5ct",
        class = "qt5ct",
        favourite = false,
        command = {
            command = "qt5ct",
            description = "Qt5 Configuration Utility",
            group = "",
            shell = false
        },
        -- icon = ,
        subGroup = subGroup.utils,
    },
    geforcenow = {
        label = "GeForce Now",
        class = "",
        favourite = false,
        command = {
            command = homeDir .. "/apps/geforcenow-electron.AppImage",
            description = "GeForce Now (Electron application)",
            group = "",
            shell = false
        },
        subGroup = subGroup.games
    },
    soundsettings = {
        label = "Sound Settings",
        class = "", -- "cinnamon-settings sound"
        favourite = false,
        command = {
            command = homeDir .. "/scripts/wm_common/sound-settings.sh",
            description = "Linux audio settings",
            group = "",
            shell = true
        },
        icon = icons.sound,
        subGroup = { subGroup.utils, subGroup.music }
    },
    powerSettings = {
        label = "Power Settings",
        class = "Xfce4-power-manager-settings",
        favourite = false,
        command = {
            command = "xfce4-power-manager-settings",
            description = "Linux power settings",
            group = "",
            shell = false
        },
        icon = icons.powerSettings,
        subGroup = { subGroup.utils },
        properties = propertiesFloatingCentered
    },
    picard = {
        label = "Picard",
        class = "",
        favourite = true,
        command = {
            command = "picard",
            description = "MusicBrainz Picard, music tagging and organization",
            group = "",
            shell = false
        },
        subGroup = { subGroup.multimedia, subGroup.music }
    },
    qtcreator = {
        label = "QtCreator",
        class = "",
        favourite = false,
        command = {
            command = homeDir .. "/apps/QtCreator",
            description = "QT Creator IDE",
            group = "",
            shell = false
        },
        subGroup = subGroup.development
    },
    cakewallet = {
        class = "Cake_wallet",
        label = "Cake Wallet",
        favourite = false,
        command = {
            command = "flatpak run com.cakewallet.CakeWallet",
            description = "Crypto (Bitcoin, Monero, etc) Wallet",
            group = "",
            shell = false
        },
        subGroup = { subGroup.internet, subGroup.utils },
        icon = icons.cakeWallet,
        properties = {
            floating = true,
            width = 1200,
            height = 900,
            windowPlacement = placement.centered
        }
    },
    kdenlive = {
        label = "Kdenlive",
        class = "",
        favourite = false,
        command = {
            command = homeDir .. "/apps/kdenlive.AppImage",
            description = "Kdenlive video editing",
            group = "",
            shell = false
        },
        -- icon = ,
        subGroup = subGroup.multimedia,
    },
    tenacity = {
        label = "Tenacity",
        class = "",
        favourite = false,
        command = {
            command = homeDir .. "/apps/Tenacity.AppImage",
            description = "Tenacity audio editor",
            group = "",
            shell = false
        },
        icon = icons.tenacity,
        subGroup = { subGroup.music, subGroup.multimedia }
    },
    digikam = {
        label = "DigiKam",
        class = "",
        favourite = false,
        command = {
            command = homeDir .. "/apps/digiKam-8.7.0-Qt6-x86-64.appimage",
            description = "DigiKam Photo Collections util",
            group = "",
            shell = false
        },
        subGroup = { subGroup.graphics }
    },
    ahm5050 = {
        label = "AHM 5050",
        class = "",
        favourite = false,
        command = {
            command = homeDir .. "/apps/AHM 5050 v3 Standalone",
            description = "Audio Assault AHM 5050 amp",
            group = "",
            shell = false
        },
        subGroup = { subGroup.music }
    },
    hellbeast = {
        label = "Hellbeast",
        class = "",
        favourite = false,
        command = {
            command = homeDir .. "/apps/Hellbeast v2 Standalone",
            description = "Audio Assault Hellbeast amp",
            group = "",
            shell = false
        },
        subGroup = { subGroup.music }
    },
    flatseal = {
        label = "Flatseal",
        class = "",
        favourite = false,
        command = {
            command = "flatpak run com.github.tchx84.Flatseal",
            description = "Flatpak util",
            group = "",
            shell = false
        },
        subGroup = { subGroup.utils }
    },
    sqlitebrowser = {
        label = "SQLite Browser",
        class = "",
        favourite = false,
        command = {
            command = homeDir .. "/apps/SQLite-Browser.AppImage",
            description = "SQLite Browser",
            group = "",
            shell = false
        },
        subGroup = { subGroup.utils, subGroup.development }
    },
    turtl = {
        label = "Turtl notes",
        class = "",
        favourite = false,
        command = {
            command = "/opt/turtl/turtl",
            description = "Turtle secret notes",
            group = "",
            shell = false
        },
        subGroup = { subGroup.utils, subGroup.documents }
    },
    koreader = {
        label = "KOReader",
        class = "KOReader",
        favourite = false,
        command = {
            command = homeDir .. "/apps/koreader.AppImage",
            description = "e-book reader",
            group = "",
            shell = false
        },
        icon = icons.koreader,
        properties = {
            floating = true,
            -- width = 1200,
            -- height = 900,
            windowPlacement = placement.centered
        },
        subGroup = { subGroup.utils, subGroup.documents }
    }
}

function applications:bySubGroup()
    local grouped = {}

    local function insertItemToGroup(group, app)
        -- Only create the group if we need to insert an app
        if not grouped[group] then
            grouped[group] = { }
        end
        table.insert(grouped[group], app)
    end

    for _, app in pairs(self) do
        if type(app) == "table" and app.label then
            local group = app.subGroup or "Ungrouped"
            if type(group) == "table" then
                for _, groupNameItem in ipairs(group) do
                    insertItemToGroup(groupNameItem, app)
                end
            else
                insertItemToGroup(group, app)
            end
        end
    end

    -- Remove empty groups (mostly for "Ungrouped")
    for group, apps in pairs(grouped) do
        if #apps == 0 then
            grouped[group] = nil
        end
    end

    -- Sort each subgroup alphabetically by label
    for _, apps in pairs(grouped) do
        table.sort(apps, function(a, b)
            return a.label:lower() < b.label:lower()
        end)
    end

    return grouped
end

function applications:getFavourites()
    local favourites = {}

    for _, app in pairs(self) do
        if type(app) == "table" and app.favourite then
            table.insert(favourites, app)
        end
    end

    table.sort(favourites, function(a, b)
        return a.label:lower() < b.label:lower()
    end)

    return favourites
end

return {
    modkey = modkey,
    groupLuci4 = groupLuci4,
    groupLauncher = groupLauncher,
    applications = applications,
    icons = icons
}

