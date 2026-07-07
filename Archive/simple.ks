import("agl").
import("burntime").
import("plan").
import("state").
set plan_launch to {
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
set plan_coast to {plan_add({
if altitude>=body:atm:height or verticalspeed<0 return -1.
lock throttle to 0. lock steering to prograde. return 1.}).}.
set plan_apocirc to {
plan_add({
if (apoapsis-periapsis)*100<apoapsis or verticalspeed<=0 return -1.
local vc is sqrt(body:mu/body:position:mag).
local dv is vxcl(body:position,velocity:orbit):normalized * vc - velocity:orbit.
if dv:mag < 1 return -1.
local hbt is burn_time(dv:mag/2).
if hbt < 1/10 return -1.
local ttb is eta:apoapsis - hbt.
if ttb < 1/10 return -1.
return limit(0,5,ttb). }).
plan_add({
if apoapsis-periapsis<100 return -1.
lock plan_ch_vc to
vxcl(body:position,velocity:orbit):normalized *
sqrt(body:mu/body:position:mag).
lock plan_ch_dv to plan_ch_vc - velocity:orbit.
if plan_ch_dv:mag < 1 return -1.
lock steering to lookdirup(plan_ch_dv, facing:topvector).
if ship:availablethrust<=0 return 1/10.
lock throttle to
limit(0,1,sqrt(5*plan_ch_dv:mag*mass/ship:availablethrust)) *
limit(0,1,2-vang(steering:vector,facing:vector)/5).
return 1.}).
plan_once({
lock throttle to 0. lock steering to facing.}).}.
set plan_pdab to { plan_add({ lock throttle to 0. bays on. lights on.
lock steering to lookdirup(vcrs(body:position,ship:velocity:orbit),-body:position).
if 5<vang(facing:forevector,steering:forevector) return tick.
if 5<vang(facing:upvector,steering:upvector) return tick.
return -1. }).}.
set plan_pdas to { plan_add({ lock throttle to 0. bays on. lights on.
lock steering to lookdirup(vcrs(sun:velocity:orbit,sun:position),-sun:position).
if 5<vang(facing:forevector,steering:forevector) return tick.
if 5<vang(facing:upvector,steering:upvector) return tick.
return -1. }).}.
set plan_aero to { parameter target_peri is 45000.
plan_mission_state("Adjusting Periapsis for Aerocapture").
plan_add({if periapsis<target_peri or ship:liquidfuel<1 return -1.
lock steering to retrograde.
lock throttle to max(0,min(1,(periapsis+100-target_peri)/1000)) *
max(1/100,min(1,(10-vang(retrograde:vector,facing:vector))/5)).
return tick.}).
plan_mission_state("Approaching Aerocapture").
plan_add({if altitude<body:atm:height return -1.
lock steering to retrograde.
lock throttle to 0.
return tick.}).
plan_mission_state("Configure for Aerobraking").
plan_add({if stage:number=0 return -1.
lock steering to srfretrograde.
if not stage:ready return tick.
if warp>0 set warp to 0.
if not kuniverse:timewarp:issettled {
wait until kuniverse:timewarp:issettled.
wait until vang(steering:vector,facing:vector)<5.
wait 1.} stage. return tick.}).
plan_mission_state("Aerobraking").
plan_add({if alt:radar<5000 return -1.
lock steering to srfretrograde. return tick.}).
plan_mission_state("Prepare for Landing").
plan_add({if alt:radar<50 return -1.
lock steering to facing. return tick.}).
plan_mission_state("Landing").
plan_add({if verticalspeed>=0 return -1.
lock steering to heading(90,90,0). return tick.}).
plan_mission_state("Mission Complete").
plan_add({unlock steering. sas on. return -1.}).}.
