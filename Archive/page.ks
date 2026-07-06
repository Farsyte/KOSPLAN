import("agl").
import("state").
import("format").
import("time").
set page_open to {
if career():candoactions
core:part:getmodule("kOSProcessor"):
doevent("Open Terminal").}.
set page_layout to list().
local page_draw_elt is { parameter elt.
local val is elt[0]().
local val is format(val, elt[3], elt[4]).
if elt[2] >= terminal:height return.
local mw is terminal:width-elt[1]-1.
if val:length > mw set val to val:substring(0, mw).
print val at (elt[1], elt[2]). }.
set page_add to {
parameter val.
parameter col, row.
parameter wid, dec.
local elt is list(val, col, row, wid, dec).
page_layout:add(elt).
page_draw_elt(elt). }.
set page_draw_all to {
local blank_row is 0.
for pl in page_layout {
if blank_row <= pl[1] set blank_row to pl[1] + 1.
page_draw_elt(pl).
}
if blank_row < terminal:height
print " ":padright(terminal:width-1) at (0,blank_row).
}.
set page_init to {
page_open().
clearscreen.
for i in range(terminal:height) print " ".
for i in range(terminal:height) print " ".
for i in range(terminal:height-2)
print " ":padright(terminal:width-1) at (0,i).
page_draw_all().}.
page_init().
set page_period to 1/10.
set page_time to round(time:seconds/page_period)*page_period.
when page_time <= time:seconds then {
if abort return false.
set page_time to round(time:seconds/page_period+1)*page_period.
page_draw_all().
return true. }
page_add({return time.},                      0, 0, -28, 0).
page_add(TEE,                                 0, 1, -15, 0).
page_add({return ship:name.},                16, 1, -63, 0).
page_add({return status.},                    0, 2, -15, 0).
page_add(mission_state,                      16, 2, -63, 0).
page_add({return body:name.},                16, 3,  -7, 0).
page_add({
local pv is round(periapsis/1000,1).
local ps is choose "****.*" if pv<0 or pv>9999.9 else format(pv,6,1).
local av is round(apoapsis/1000,1).
local as is choose "****.*" if av<0 or av>9999.9 else format(av,6,1).
return ps+" x "+as+" km".},                  24, 3, -19, 0).
page_add({return format(orbit:inclination,5,1)+"°".
},                                           44, 3,  7,  0).
page_add({
if status="SPLASHED" or status="LANDED" or status="PRELAUNCH" return " ".
local l4t is -1.
local l4s is "".
if orbit:eccentricity<1 {
local eee is round(orbit:period).
if (l4t<0 or l4t>eee) {
local l4t is eee.
local l4s is "Period".}}
if eta:periapsis>0 {
local eee is round(eta:periapsis).
if (l4t<0 or l4t>eee) {
set l4t to eee.
set l4s to "Periapsis".}}
if apoapsis>0 {
set eee to round(eta:apoapsis).
if (l4t<0 or l4t>eee) {
set l4t to eee.
set l4s to "Apoapsis".}}
if orbit:hasnextpatch {
set eee to round(eta:transition).
if (l4t<0 or l4t>eee) {
set l4t to eee.
set l4s to "Transition".}}
if hasnode {
set l4t to round(nextnode:eta).
set l4s to "Maneuver".}
set l4t to format(time(0)+l4t-time(0),14,0).
return l4t+"  "+l4s.
},                                              0, 4, -79, 0).
page_add({
local ns is choose "N" if latitude > 0 else "S".
local ew is choose "E" if longitude > 0 else "W".
return
format(abs(latitude),8,4)+"°"+ns+"  "+
format(abs(longitude),8,4)+"°"+ew+"  "+
format(agl()/1000,10,3)+" km (AGL)".
},                                             16, 5, -63, 0).
page_add({return "GROUND".},                     0, 6, 15, 0).
page_add({return "SPEED:".},                    16, 6, -8, 0).
page_add({return groundspeed.},                 24, 6,  6, 1).
page_add({return "VERTICAL".},                   0, 7, 15, 0).
page_add({return "SPEED:".},                    16, 7, -8, 0).
page_add({return verticalspeed.},               24, 7,  6, 1).
