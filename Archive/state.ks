import("persist").
import("plan").
local mission_state_string is persist_get(1, "mission_state", "rollout").
set mission_state to { return mission_state_string. }.
local mission_state_callbacks is list().
set on_mission_state to { parameter cb.
mission_state_callbacks:add(cb).
cb(mission_state_string). }.
set put_mission_state to { parameter s.
if s = mission_state_string return.
set mission_state_string to persist_put(1, "mission_state", s).
for cb in mission_state_callbacks cb(s). }.
set plan_mission_state to { parameter s.
plan_once({ put_mission_state(s). }). }.
import("logger").
local state_logger is logger_create("state").
on_mission_state({ parameter s.
state_logger(s).}).
