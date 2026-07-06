import("agl").
import("plan").
import("state").
set simple_launch to {
plan_once({
lock steering to facing.
lock throttle to 0. }).
plan_add({ if met():seconds<0 return tick.
lock steering to facing.
lock throttle to 1.
time_zero_in(0).
put_mission_state("Ignition").
return -1. }).
plan_add({
if agl()>50 return -1.
lock steering to facing.
lock throttle to 1.
if availablethrust>0 return tick.
if stage:ready stage.
return tick.}).}.
