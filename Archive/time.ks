import("math").
import("format").
import("persist").
set format_type:TimeStamp to {
parameter val.
parameter wid is 0.
parameter dec is 0.
set val to time(round(val:seconds)).
return format(
"Year "+format(10000+val:year,4,0)+", "+
"Day "+format(10000+val:day,3,0)+", "+
val:clock, wid, dec).
}.
set format_type:TimeSpan to {
parameter val.
parameter wid is 0.
parameter dec is 0.
local result is "+".
set val to timespan(round(val:seconds)).
if val:seconds < 0 {
set result to "-".
set val to timespan(-val:seconds).
}
if val:year>0
set result to result+format(val:year+10000,3,0)+"y,".
if val:year>0 or val:day>0
set result to result+format(val:day+10000,3,0)+"d,".
set result to result+(time(0)+val:seconds):clock.
return format(result, wid, dec).
}.
set t0 to time(persist_get(1, "t0", inf)).
local met_h is { return time(0) - time(3600). }.
local met_f is { return time - t0. }.
set met to choose met_f if t0:seconds < inf else met_h.
set time_zero_in to { parameter dt is 0.
set t0 to time(persist_put(1, "t0", TIME:SECONDS+dt)).
set met to choose met_f if t0:seconds < inf else met_h.
return t0. }.
set TEE to { return "T"+format(met()). }.
