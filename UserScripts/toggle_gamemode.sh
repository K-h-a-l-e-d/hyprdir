#!/bin/bash

# Define command paths
HYPRCTL=$(which hyprctl)
JQ=$(which jq)
NOTIFY_SEND=$(which notify-send)

# --- CONFIGURATION ---
# Optional: Define your Waybar (or other bar) command if you want to toggle it
# WAYBAR_CMD="waybar" 
# WAYBAR_TOGGLE_ACTION="killall ${WAYBAR_CMD}" # killall will stop it
# WAYBAR_RESTART_ACTION="${WAYBAR_CMD} &"      # & runs it in the background

# Check if animations are currently enabled (1) or disabled (0)
# This checks the main animations:enabled keyword
IS_ANIM_ENABLED=$($HYPRCTL -j getoption animations:enabled | $JQ -r '.int')

if [ "$IS_ANIM_ENABLED" -eq 1 ]; then
    # === GAME MODE ON: Disable Effects ===
    
    swww kill    

    $HYPRCTL keyword animations:enabled 0
    
    # Disable other visual effects for maximum performance
    #$HYPRCTL keyword decoration:drop_shadow false
    $HYPRCTL keyword decoration:blur:enabled false
    #$HYPRCTL keyword decoration:shadow:enabled false
    #$HYPRCTL keyword decoration:shadow:color 0080ffaa
    $HYPRCTL keyword decoration:shadow:range 4
    $HYPRCTL keyword decoration:shadow:render_power 3
    
    # Optional: Toggle off your Waybar
    # ${WAYBAR_TOGGLE_ACTION}

    $HYPRCTL keyword general:col.active_border 00000000
    $HYPRCTL keyword general:col.inactive_border 00000000
    $HYPRCTL keyword decoration:rounding 0
    
    # Send a notification using notify-send (swaync will display this)
    # The 'Game Mode' part is the app name, followed by the message
    $NOTIFY_SEND -u normal "Gaming Mode ON" "🔴 Animations and Visuals DISABLED"

else
    # === GAME MODE OFF: Restore Effects ===
    
    swww-daemon &
    $HYPRCTL keyword animations:enabled 1

    # Restore effects with your preferred settings
    #$HYPRCTL keyword decoration:drop_shadow true
    $HYPRCTL keyword decoration:blur:enabled true 
    #$HYPRCTL keyword decoration:shadow:enabled true
    $HYPRCTL keyword decoration:shadow:range 7
    $HYPRCTL keyword decoration:shadow:render_power 1
    #$HYPRCTL keyword decoration:shadow:color rgb(0080ffaa)
    # (Note: If you have a complex blur config, you might need to reload your entire hyprland config 
    # with `hyprctl reload` or use specific `hyprctl keyword` commands for passes/size/etc.)

    #$HYPRCTL keyword general:col.active_border "rgb(8f3f71) rgb(31748f) 45deg" 
    $HYPRCTL keyword general:col.active_border "rgb(0080ffaa)" 
    $HYPRCTL keyword general:col.inactive_border "rgb(282c34)"
    $HYPRCTL keyword decoration:rounding 10

    hyprctl reload

    # Optional: Restart your Waybar
    # ${WAYBAR_RESTART_ACTION}

    # Send a notification using notify-send (swaync will display this)
    $NOTIFY_SEND -u normal "Gaming Mode OFF" "🟢 Animations and Visuals ENABLED"
fi