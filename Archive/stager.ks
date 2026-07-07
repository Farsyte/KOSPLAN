import("logger").
import("persist").
import("plan").
local log_stager is logger_create("stager").
local sized_list is { parameter n. local res is list().
until res:length >= n res:add(list()). return res. }.
local stage_engines is sized_list(stage:number+1).
for en in ship:engines
if en:decoupledin>=0
stage_engines[en:decoupledin]:add(en).
log_stager("engines:").
for enl in stage_engines
for en in enl
log_stager("dis "+en:decoupledin+": "+en:title).
set stager to {
local t is time:seconds.
when t <= time:seconds then {
if abort or stage:number<1 return false.
set t to time:seconds+1/10.
if not stage:ready or met():seconds<=0 return true.
for en in stage_engines[stage:number-1] {
if not en:flameout {
log_stager("running: "+en:title).
return true.}}
if warp>0 set warp to 0.
if not kuniverse:timewarp:issettled {
wait until kuniverse:timewarp:issettled.
wait until vang(steering:vector,facing:vector)<5.
wait 1.}
log_stager("staging from stage "+stage:number).
stage. return true. }}.
