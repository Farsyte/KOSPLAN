set pi to constant:pi.
set g0 to constant:g0.
set e to constant:e.
set inf to 10^30.
set eps to 1/inf.
set tick to 1/50.
set limit to { parameter l,h,u. return max(l,min(h,u)). }.
set burn_time to { parameter dv.
local dt is 0.
local s is stage:number.
local m is ship:mass.
local f is availablethrust.
local d is stage:deltav:vacuum.
until false {
set d to min(d, dv).
if d>0 and f>0 {
set dv to dv-d.
local gi is sisp[s].
local t is m * gi * (1 - e^(-d/gi)) / f.
set dt to dt + t.
if dv<=0 return dt.
} else set dt to dt+1.
if s<1 return dt.
set s to s - 1.
set m to swet[s].
set f to sthr[s].
set d to ship:stagedeltav(s):vacuum.}}.
