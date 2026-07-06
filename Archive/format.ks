set format_type to lex().
set format_type:String to {
parameter val.
parameter wid is 0.
parameter dec is 0.
set val to val:trim.
if wid>0 {
until val:length>=wid set val to "_"+val.
set val to val:substring(val:length-wid,wid).}
if wid<0 {
until val:length>=-wid set val to val+"_".
set val to val:substring(0,-wid).}
return val.
}.
set format_type:Scalar to {
parameter val.
parameter wid is 0.
parameter dec is 0.
set val to round(val, dec).
set val to (val:tostring+".0"):split(".").
if dec<1 return format(val[0], wid, dec).
until val[1]:length>=dec set val[1] to val[1]+"0".
set val[1] to val[1]:substring(0,dec).
return format(val[0]+"."+val[1], wid, dec).
}.
set format to {
parameter val.
parameter wid is 0.
parameter dec is 0.
local valtype is val:typename.
if format_type:haskey(valtype)
return format_type[valtype](val, wid, dec).
print "format: val is ("+valtype+") "+val.
return format(val:tostring, wid, dec).}.
