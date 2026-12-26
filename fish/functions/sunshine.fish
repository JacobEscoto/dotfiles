function sunshine
    set -l output "HDMI-2"
    set -l mode_name "1280x720_60.00"
    set -l modeline 74.50 1280 1344 1472 1664 720 723 728 748 -hsync +vsync

    pkill -9 sunshine 2>/dev/null

    if not xrandr | grep -q "$mode_name"
        xrandr --newmode "$mode_name" $modeline
    end
    xrandr --addmode $output "$mode_name" 2>/dev/null

    xrandr --output $output --mode "$mode_name" --right-of eDP-1
    sleep 1

    if test -x ~/.config/polybar/launch.sh
        ~/.config/polybar/launch.sh &
    end

    echo "Monitor $output activo (1280x720_60.00). Iniciando Sunshine... (Ctrl+C para salir y restaurar)"

    # 5. Ejecutar Sunshine en primer plano
    sunshine

    # Automatic cleanup when closing Sunshine (Ctrl+C)
    echo "Cerrando monitor virtual $output y restaurando eDP-1..."
    xrandr --output $output --off --output eDP-1 --auto --primary
    if test -x ~/.config/polybar/launch.sh
        ~/.config/polybar/launch.sh &
    end
end
