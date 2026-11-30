#!/bin/env bash
# QSG_RHI_BACKEND=vulkan $HOME/apps/Komai.AppImage > /tmp/komai.log 2>&1

exec env QSG_RHI_BACKEND=opengl $HOME/apps/Komai.AppImage > /tmp/komai.log 2>&1

