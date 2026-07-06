import("plan").
import("hold").
import("page").
import("state").
import("simple").
set po to 89.
set az to 270.
set h1 to body:atm:height + 1000.
set h2 to body:atm:height + 10000.
set go to {
plan_once({bays off.}).
plan_hold_brakes("Release Brakes to Launch.").
plan_once({ time_zero_in(2). }).
simple_launch().
plan_mission_state("Powered Ascent").
plan_add({ if verticalspeed<=0 or apoapsis>=h2 return -1.
lock steering to heading(az,po,0).
lock throttle to max(5/100,(h2-apoapsis)/1000).
return 1. }).
plan_mission_state("Unpowered Ascent").
plan_add({ if verticalspeed<=0 or altitude>=h1 return -1.
lock steering to heading(az,po,0).
lock throttle to 0.
return 1. }).
plan_mission_state("Hanging out in Space").
plan_add({ if altitude<h1 return -1.
lock steering to heading(az,po,0).
lock throttle to 0.
return 1. }).
plan_mission_state("Prepare for Descent").
plan_add({if not stage:ready return tick.
lock steering to heading(az,90,0). lock throttle to 0.
if vdot(steering:vector,facing:vector)<5 stage. return -1. }).
plan_mission_state("Descent").
plan_add({ if altitude <= 5000 { return -1. }
lock steering to heading(az,90,0).
lock throttle to 0.
return tick. }).
plan_mission_state("Deploy Chutes").
plan_add({ if not stage:ready return tick.
lock steering to heading(az,90,0).
lock throttle to 0.
stage. return -1. }).
plan_mission_state("Prepare for Landing").
plan_add({ if alt:radar <= 50 return -1.
lock steering to facing.
lock throttle to 0.
return tick. }).
plan_mission_state("Landing").
plan_add({
if verticalspeed >= 0 return -1.
lock steering to heading(90,90,0).
lock throttle to 0.
return 1. }).
plan_mission_state("Landed").
plan_add({
unlock steering.
unlock throttle.
return 1.}).
plan_run(). }.
