#!/bin/bash

# ==============================================================================
#  VERSION POLICY
#  ----------------
#  This file defines the resolution strategy for each component version.
#  It is the single source of truth for HOW a component's version should be
#  determined when not explicitly pinned.
#
#  This file is shared across all branches and should rarely need manual edits.
#  Concrete pinned versions are stored separately in version_pins.sh (main branch only).
#
#  The Alchemist will combine policy + pins into the
#  final *_DESIRED_VERSION variables used in recipes.
#
# POLICY VALUES
#  ----------------
#  Each variable defines which upstream version the build system will resolve
#  for a given component when no pin override is present:
#
#    "latest"   -> Newest official stable release
#    "newest"   -> Newest available build, including beta or pre-release
#    "local"    -> Build from the local repository checkout
#    "<static>" -> A specific version string (tag, hash, etc.)
#
#  Static values are used for components where automatic resolution is not
#  available or where a specific version must always be used regardless of
#  branch or pinning.
# ==============================================================================


# ------------------------------------------------------------------
#  Default Global Runtime Versions
# ------------------------------------------------------------------

# ------------------------------------------------------------------------------
# Qt 5 Runtime - Legacy Qt Support
# ------------------------------------------------------------------------------
export QT5_RUNTIME_VERSION_POLICY="5.15-25.08"



# ==============================================================================
#  Component Desired Versions - Flathub
# ==============================================================================
#  Flathub requires the release hash for each component to lock down specific versions.
#  To find the correct release hash, check the output of the corresponding
#  component_version file. The current release hash can also be found by runinng the
#  following command:
#
#  flatpak remote-info flathub <flatpak ID>
# ==============================================================================

# ------------------------------------------------------------------------------
# Amiberry - Commodore Amiga Emulator
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/com.blitterstudio.amiberry
# ------------------------------------------------------------------------------
export AMIBERRY_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Azahar - Nintendo 3DS Emulator
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/org.azahar_emu.Azahar
# ------------------------------------------------------------------------------
export AZAHAR_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Cemu - Wii U Emulator
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/info.cemu.Cemu
# ------------------------------------------------------------------------------
export CEMU_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Delta-Patcher - .xdelta Patch Utility
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/io.github.marco_calautti.DeltaPatcher
# ------------------------------------------------------------------------------
export DELTA_PATCHER_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Dolphin - GameCube / Wii Emulator
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/org.DolphinEmu.dolphin-emu
# ------------------------------------------------------------------------------
export DOLPHIN_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Flycast - Dreamcast Emulator
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/org.flycast.Flycast
# ------------------------------------------------------------------------------
export FLYCAST_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Gargoyle - Interactive Fiction Player
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/io.github.garglk.Gargoyle
# ------------------------------------------------------------------------------
export GARGOYLE_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# UZDoom - Modern Doom Engine
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/org.zdoom.UZDoom
# ------------------------------------------------------------------------------
export UZDOOM_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# MAME - Multiple Arcade Machine Emulator
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/org.mamedev.MAME
# ------------------------------------------------------------------------------
export MAME_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# MelonDS - Nintendo DS Emulator
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/net.kuribo64.melonDS
# ------------------------------------------------------------------------------
export MELONDS_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Open Surge - 2D Sonic Platformer Retro Game Engine 
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/org.opensurge2d.OpenSurge
# ------------------------------------------------------------------------------
export OPENSURGE_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# PPSSPP - PlayStation Portable Emulator
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/org.ppsspp.PPSSPP
# ------------------------------------------------------------------------------
export PPSSPP_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Ruffle - Flash Player Emulator
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/rs.ruffle.Ruffle
# ------------------------------------------------------------------------------
export RUFFLE_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# ScummVM - Point-and-Click Adventure Engine
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/org.scummvm.ScummVM
# ------------------------------------------------------------------------------
export SCUMMVM_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# shadPS4 - Playstation 4 Emulator
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/net.shadps4.shadPS4
# ------------------------------------------------------------------------------
export SHADPS4_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Steam ROM Manager - Steam Artwork & ROM Importer
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/com.steamgriddb.steam-rom-manager
# ------------------------------------------------------------------------------
export STEAM_ROM_MANAGER_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# SuperModel - SEGA Model 3 Arcade Emulator
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/com.supermodel3.Supermodel
# ------------------------------------------------------------------------------
export SUPERMODEL_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Xemu - Original Xbox Emulator
# Source: Flatpak - Flathub
# Link: https://flathub.org/en/apps/app.xemu.xemu
# ------------------------------------------------------------------------------
export XEMU_VERSION_POLICY="latest"


# ==============================================================================
#  Component Policies - Web / GitHub / GitLab / AppImages
# ==============================================================================
#  Components sourced from GitHub, GitLab, or other web pages,
#  provided as loose binaries or AppImages.
#
#  Versions should be explicitly defined to ensure reproducible builds.
# ==============================================================================

# ==============================================================================
# APPIMAGE SOURCES
# ==============================================================================

# ------------------------------------------------------------------------------
# ECWOLF - Wolfenstein 3D Engine
# Source: AppImage
# https://github.com/pkgforge-dev/ECWolf-AppImage/
# ------------------------------------------------------------------------------
export ECWOLF_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# OpenBOR - Open Beat 'em Up Engine
# Source: AppImage
# Link: https://github.com/DCurrent/openbor/releases/
# ------------------------------------------------------------------------------
export OPENBOR_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# PCSX2 - PlayStation 2 Emulator
# Source: AppImage
# Link: https://github.com/PCSX2/pcsx2/releases/
# ------------------------------------------------------------------------------
export PCSX2_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# RetroArch - Multi-System Front-End
# Source: AppImage
# Link: https://buildbot.libretro.com/stable/
# ------------------------------------------------------------------------------
export RETROARCH_VERSION_POLICY="1.22.2"

# ------------------------------------------------------------------------------
# RPCS3 - PlayStation 3 Emulator
# Source: AppImage
# Link: https://github.com/RPCS3/rpcs3-binaries-linux/
# ------------------------------------------------------------------------------
export RPCS3_DESIRED_VERSION="latest"

# ------------------------------------------------------------------------------
# Solarus - 16/32-bit Zelda-like Action RPG Engine
# Source: AppImage
# Link: https://gitlab.com/solarus-games/solarus/-/releases/
# ------------------------------------------------------------------------------
export SOLARUS_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Vita3K - PlayStation Vita Emulator
# Source: AppImage
# Link: https://github.com/Vita3K/Vita3K-builds/releases/
# ------------------------------------------------------------------------------
export VITA3K_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Xenia Edge - Xbox 360 Emulator
# Source: AppImage
# Link: https://github.com/has207/xenia-edge/releases
# ------------------------------------------------------------------------------
export XENIA_EDGE_VERSION_POLICY="latest"


# ==============================================================================
# BINARY SOURCES
# ==============================================================================

# ------------------------------------------------------------------------------
# Commander X16 8-bit Computer Emulator
# Source: Binary
# Link: https://github.com/x16community/x16-emulator
# ------------------------------------------------------------------------------
export COMMANDER_X16_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# dhewm 3 - DOOM 3 Engine
# Source: Binary
# Link: https://github.com/dhewm/dhewm3/releases
# ------------------------------------------------------------------------------
export DHEWM3_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# FS-UAE - Amiga Emulator
# Source: Binary
# Link: https://fs-uae.net/download/linux/
# ------------------------------------------------------------------------------
export FS_UAE_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Ironwail - Quake Engine
# Source: Binary
# Link: https://github.com/andrei-drexler/ironwail/releases/
# ------------------------------------------------------------------------------
export IRONWAIL_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# KEGS - Apple IIGS Emulator
# Source: Binary
# Link: https://kegs.sourceforge.net/
# ------------------------------------------------------------------------------
export KEGS_VERSION_POLICY="1.38"

# ------------------------------------------------------------------------------
# Keisho - Sega Model Arcade Emulator
# Source: Binary
# Link: https://github.com/Keisho-Emu/Keisho
# ------------------------------------------------------------------------------
export KEISHO_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# PortMaster - Multi-System Game Launcher
# Source: Binary
# Link: https://github.com/PortsMaster/PortMaster-GUI/releases/
# ------------------------------------------------------------------------------
export PORTMASTER_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Quake3e - Quake III Arena Engine
# Source: Binary
# Link: https://github.com/ec-/Quake3e/releases
# ------------------------------------------------------------------------------
export QUAKE3E_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# SimCoupé - MGT SAM Coupé Emulator
# Source: Binary
# Link: https://github.com/simonowen/simcoupe/releases/
# ------------------------------------------------------------------------------
export SIMCOUPE_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Tsugaru - FM TOWNS Emulator
# Source: Binary
# Link: https://github.com/captainys/TOWNSEMU/releases/
# ------------------------------------------------------------------------------
export TSUGARU_VERSION_POLICY="newest"

# ------------------------------------------------------------------------------
# Visual Pinball X - Pinball Simulation Engine
# Source: Binary
# Link: https://github.com/vpinball/vpinball/releases
# ------------------------------------------------------------------------------
export VPINBALL_VERSION_POLICY="newest"

# ------------------------------------------------------------------------------
# ZEsarUX - ZX Second-Emulator
# Source: Binary
# Link: https://github.com/chernandezba/zesarux/releases
# ------------------------------------------------------------------------------
export ZESARUX_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# ZQuest Classic - 8-bit Zelda-like Action RPG Engine
# Source: Binary
# Link: https://github.com/ZQuestClassic/ZQuestClassic/releases
# ------------------------------------------------------------------------------
export ZQUEST_VERSION_POLICY="latest"

# ==============================================================================
# Flatpak (Non-Flathub) SOURCES
# ==============================================================================


# ==============================================================================
#  Component Policies - Self-Built / Repo-Hosted Components
# ==============================================================================
#  Components that are self-built and hosted in the RetroDECK repository.
# ==============================================================================


# ==============================================================================
# APPIMAGE (RETRODECK-HOSTED) SOURCES
# ==============================================================================

# ------------------------------------------------------------------------------
# DuckStation (Legacy) - PlayStation 1 Emulator
# Source: AppImage (RetroDECK-hosted legacy archive - GPL3 version)
# Link: https://github.com/RetroDECK/Duckstation/releases
# ------------------------------------------------------------------------------
export DUCKSTATION_VERSION_POLICY="preview"

# ------------------------------------------------------------------------------
# ES-DE - EmulationStation Desktop Edition
# Source: AppImage (RetroDECK-built)
# Link: https://github.com/RetroDECK/ES-DE/releases
# ------------------------------------------------------------------------------
export ES_DE_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Mudlet - MUD Client
# Source: AppImage
# Link: https://github.com/RetroDECK/components/tree/cooker/mudlet/tmp_assets
# ------------------------------------------------------------------------------
export MUDLET_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# PrimeHack - Metroid Prime Fork of Dolphin
# Source: AppImage (RetroDECK-hosted)
# Link: https://github.com/RetroDECK/io.github.shiiion.primehack/releases
# NOTE: Static version - no automatic resolution available
# ------------------------------------------------------------------------------
export PRIMEHACK_VERSION_POLICY="master-230724.27"

# ==============================================================================
# BINARY (RETRODECK-BUILT) SOURCES
# ==============================================================================

# ------------------------------------------------------------------------------
# Flips - IPS Patch Utility
# Source: Binary (RetroDECK-built)
# Link: https://github.com/RetroDECK/components/tree/cooker/flips/assets
# ------------------------------------------------------------------------------
export FLIPS_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# GameTankEmulator - GameTank 8-bit game console Emulator
# Source: Binary (RetroDECK-built)
# Link: https://github.com/clydeshaffer/GameTankEmulator
# ------------------------------------------------------------------------------
export GAMETANK_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Orictron - Oric-1/Atmos/Telestrat/Pravetz 8D Emulator
# Source: Binary (RetroDECK-built)
# Link: https://github.com/pete-gordon/oricutron
# ------------------------------------------------------------------------------
export ORICUTRON_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# SDL2TRS - TRS-80 Model I/III/4/4P Emulator
# Source: Binary (RetroDECK-built)
# Link: https://gitlab.com/jengun/sdltrs/-/blob/master/BUILDING.md
# ------------------------------------------------------------------------------
export SDL2TRS_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# XRoar - Tano Dragon Emulator
# Source: Binary (RetroDECK-built)
# Link: https://github.com/RetroDECK/XRoar/releases
# ------------------------------------------------------------------------------
export XROAR_VERSION_POLICY="latest"


# ==============================================================================
#  Component Policies - In Development
# ==============================================================================
#  Components being developed in the cooker branch for an upcoming release.
#  These components are planned for future inclusion and are not yet part of
#  the current stable version.
# ==============================================================================


# ------------------------------------------------------------------------------
# Adventure Game Studio
# ------------------------------------------------------------------------------
export AGS_VERSION_POLICY="newest"

# ------------------------------------------------------------------------------
# DOSBox-X - Enhanced DOSBox Engine
# ------------------------------------------------------------------------------
export DOSBOX_X_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# EKA2L1 - Symbian OS Emulator
# ------------------------------------------------------------------------------
export EKA2L1_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Hypseus - Laser Disc Arcade Emulator
# ------------------------------------------------------------------------------
export HYPSEUS_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Ikeman Go - Fighting Engine
# ------------------------------------------------------------------------------
export IKEMANGO_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Lindbergh - SEGA Lindbergh Emulator
# ------------------------------------------------------------------------------
export LINDBERGH_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Mednafen - Multi Emulator
# ------------------------------------------------------------------------------
export MEDNAFEN_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Raze - Duke Nukem Engine
# ------------------------------------------------------------------------------
export RAZE_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# ShadPS4 - PlayStation 4 Emulator
# ------------------------------------------------------------------------------
export SHADPS4_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Satellaview - Super Famicom Add-on
# ------------------------------------------------------------------------------
export SATELLAVIEW_PLUS_VERSION_POLICY="V5"
export SATELLAVIEW_PLUS_SNES9X_VERSION_POLICY="latest"



# ==============================================================================
#  Framework Component Desired Version
# ==============================================================================
#  Determines which framework branch to pull based on the Git ref.
# ==============================================================================


export FRAMEWORK_DESIRED_VERSION="$(git rev-parse --abbrev-ref HEAD) branch on $(date +%Y-%m-%d)"



# ==============================================================================
#  Component Policies - Removed / On Hold
# ==============================================================================
#  Components that have been removed or were never included into RetroDECK
#  due to some factor.
# ==============================================================================


# ------------------------------------------------------------------------------
# Eden - Nintendo Switch Emulator
# ------------------------------------------------------------------------------
export EDEN_VERSION_POLICY="latest"

# ------------------------------------------------------------------------------
# Ryubing - Nintendo Switch Emulator
# Source: AppImage
# Link: https://git.ryujinx.app/ryubing/ryujinx/-/releases/
# ------------------------------------------------------------------------------
export RYUBING_VERSION_POLICY="latest"
