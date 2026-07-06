import("format").
import("hold").
import("page").
import("plan").
import("state").
import("time").
set go to {
plan_hold_brakes("Release Brakes to Launch").
plan_mission_state("Countdown").
plan_once({ time_zero_in(5). }).
plan_add({ if met():seconds>=0 return -1.
put_mission_state("Countdown: T"+format(met(),0,0)).
return 1. }).
plan_mission_state("Launch").
plan_once({ lock steering to heading(90,90-1,0). lock throttle to 1.
if not stage:ready return tick. stage. time_zero_in(0). return -1. }).
plan_add({ if alt:radar>50 return -1. return 1. }).
plan_mission_state("Ascent").
plan_add({ lock steering to srfprograde. lock throttle to 1.
if verticalspeed<=0 return -1. return 1. }).
plan_mission_state("Descent").
plan_add({ if stage:number<1 return -1.
if stage:ready stage. return 1. }).
plan_add({ if altitude<500 return -1. lock steering to srfretrograde. return 1. }).
plan_mission_state("Landing").
plan_add({ if verticalspeed>=0 return -1.
lock steering to heading(90,90,0). return 1. }).
plan_mission_state("Mission Complete").
plan_add({ lock steering to heading(90,-20,0). return 1. }).
plan_run(). }.
