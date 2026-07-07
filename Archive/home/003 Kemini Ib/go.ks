import("ascent").
import("hold").
import("page").
import("plan").
import("simple").
import("stager").
set go to {
stager().
plan_hold_brakes("Release Brakes to Launch").
plan_once({ time_zero_in(2). }).
plan_launch().
plan_mission_state("Powered Ascent").
plan_ascent(355,80000).
plan_mission_state("Unpowered Ascent").
plan_coast().
plan_mission_state("Circularizing").
plan_apocirc().
plan_mission_state("Science Orbit").
plan_pdas().
plan_hold_brakes().
plan_aero(1000).
plan_run(). print "program terminated".}.
