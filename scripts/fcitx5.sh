#!/bin/bash

# 全局输入法切换 C-M-SPC
TRIGGERKEYS_ZERO=Control+Alt+space 

sed -i "/^\[Hotkey\/TriggerKeys\]$/{n;s/^0=.*/0=${TRIGGERKEYS_ZERO}/}" ~/.config/fcitx5/config 
