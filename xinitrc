xrandr --output HDMI-1 --mode 1920x1080 --rate 143.98
setxkbmap -layout "us,ru,ua" -option "grp:alt_shift_toggle"
export _JAVA_OPTIONS="-Dawt.useSystemAAFontSettings=on -Dswing.aatext=true -Dsun.java2d.xrender=t2d"
exec spectrwm
