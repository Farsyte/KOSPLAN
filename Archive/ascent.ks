import("math").
import("plan").
import("persist").
set plan_ascent to { parameter d, h. plan_add({
local az is persist_get(1,"launch_az",d).
local ap is persist_get(1,"launch_ap",h).
if verticalspeed<0 return -1.
if (apoapsis>=ap and altitude>=body:atm:height) return -1.
lock steering to heading(az,
limit(0,90,90-120*sqrt(
limit(0,1,altitude/ap))),0).
lock throttle to
limit(.01,1,(45-vang(FACING:VECTOR, STEERING:VECTOR))/30) *
sqrt(limit(0,1,(ap+1-apoapsis)/1000)) *
min(1,20*ship:availablethrust/mass).
return 1.}).
plan_once({ lock throttle to 0. lock steering to facing.}).}.
