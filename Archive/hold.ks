import("math").
import("plan").
local voice is getvoice(0).
local note_c4 is note("C4",0.2,0.25,1).
local note_g4 is note("G4",0.2,0.25,1).
local slide_u is list(note_c4, note_g4).
local slide_d is list(note_g4, note_c4).
local plan_chime is { parameter n. return plan_once({getvoice(0):play(n).}).}.
set plan_hold_thrust to { parameter s is "Activate Engines to Continue".
plan_chime(slide_u).
plan_mission_state(s).
plan_add({ if availablethrust<=0 return tick. return -1.}).
plan_chime(slide_d).
plan_mission_state("Resuming Mission").}.
set plan_hold_brakes to { parameter s is "Release Brakes to Continue".
plan_chime(slide_u).
plan_once({brakes on.}).
plan_mission_state(s).
plan_add({ if brakes return tick. return -1. }).
plan_chime(slide_d).
plan_mission_state("Resuming Mission").}.
set plan_hold_sas to { parameter s is "Activate SAS to Continue".
plan_chime(slide_u).
plan_once({sas off.}).
plan_mission_state(s).
plan_add({ if not sas return tick. sas off. return -1.}).
plan_chime(slide_d).
plan_mission_state("Resuming Mission").}.
set plan_hold_rcs to { parameter s is "Activate RCS to Continue".
plan_chime(slide_u).
plan_once({rcs off.}).
plan_mission_state(s).
plan_add({ if not rcs return tick. rcs off. return -1.}).
plan_chime(slide_d).
plan_mission_state("Resuming Mission").}.
set plan_hold_bay to { parameter s is "Close Bays to Continue".
plan_chime(slide_u).
plan_once({bays on.}).
plan_mission_state(s).
plan_add({if bays return tick. return -1.}).
plan_chime(slide_d).
plan_mission_state("Resuming Mission").}.
