import("time").
import("plan").
local logger_list is list().
on homeconnection:isconnected {
if homeconnection:isconnected
for logger in logger_list logger("").
return true.}
set logger_create to { parameter n. parameter dedup is true.
local log_path is home:combine(n+".log").
local log_messages is queue().
local log_prev is "".
if plan_index=0 and homeconnection:isconnected and exists(log_path)
open(log_path):clear().
local logger is { parameter message.
if message:length>0 and message<>log_prev {
log_messages:push(TEE()+" "+message).
if dedup set log_prev to message.
}
if homeconnection:isconnected
until log_messages:empty
log log_messages:pop to log_path.}.
logger_list:add(logger).
return logger.}.
