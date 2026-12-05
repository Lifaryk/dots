setxkbmap -layout us,ru -option "" -option grp:win_space_toggle &
~/.local/bin/wall-switch
sxhkd &

while true; do
    BAT=$(cat /sys/class/power_supply/BAT*/capacity 2>/dev/null | head -n 1)
    MEM=$(free -m | awk '/Mem:/ {print $3"M"}')
    TIME=$(date "+%H:%M")
    xsetroot -name " bat ${BAT}% | ${TIME} "
    sleep 10
done &

exec dwm
