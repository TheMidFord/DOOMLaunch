#!/bin/bash
get_term_info(){
screenwidth=$(tput cols)

}
pollmanifests(){
if [ -d ~/.DOOMlaunch ]; then
	MANIFESTDIR=~/.DOOMLaunch
else
	mkdir ~/.DOOMLaunch
	MANIFESTDIR=~/.DOOMLaunch
fi

if [ -f $MANIFESTDIR/ports ]; then
	PORTSFILE=$MANIFESTDIR/ports
else
	touch $MANIFESTDIR/ports
	PORTSFILE=$MANIFESTDIR/ports
fi

if [ -f $MANIFESTDIR/iwads ]; then
	IWADSFILE=$MANIFESTDIR/iwads
else
	touch $MANIFESTDIR/iwads
	IWADSFILE=$MANIFESTDIR/iwads
fi

if [ -f $MANIFESTDIR/pwads ]; then
	PWADSFILE=$MANIFESTDIR/pwads
else
	touch $MANIFESTDIR/pwads
	PAWDSFILE=$MANIFESTDIR/pwads
fi
}
getports(){
portcount=$(wc -l < $PORTSFILE)
}
init(){
pollmanifests
getports
get_term_info
}
init
stringcentered(){
local ROW=$1
local STRING=$2

 printf "\33[%d;%dH%s" "$ROW" "$(($screenwidth/2-${#STRING}/2))" "$STRING"
}
render_screen_port_select(){
HEADER="DOOMLaunch"
clear
stringcentered 1 $HEADER
stringcentered 2 "Welcome to DOOMLaunch! Select your sourceport"
echo
echo
echo
echo
    
if [ $portcount != 0 ]; then
	for i in $(seq 1 $portcount); do
        local port=$(sed $i!d $PORTSFILE)
		echo "[$i] $port"
	done
fi
echo "[N] Register A New Port"
echo "[D] Remove A Port From The List"
echo "[Q] Quit"
local action
read  -rsn1 action
echo "Action:$action"
if [ "$action" = Q ] || [ "$action" = q ]; then
	exit
fi

if [ "$action" -ne 0 ]; then
	echo $(sed 's/[;].*//' <<< $(sed 2!d $PORTSFILE) )
    echo $(sed 's/^[^;]*;//' <<< $(sed 2!d $PORTSFILE))
fi
}
render_screen_port_select
exit
