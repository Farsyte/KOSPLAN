import("persist").
import("plan").
local mission_state_string is persist_get(1, "mission_state", "rollout").
set mission_state to { return mission_state_string. }.
set put_mission_state to { parameter s.
set mission_state_string to persist_put(1, "mission_state", s). }.
set plan_mission_state to { parameter s.
plan_once({ put_mission_state(s). }). }.
