import("persist").
set plan_steps to list().
set plan_index to persist_get(1,"plan_index",0).
set plan_add to { parameter d. plan_steps:add(d). }.
set plan_once to { parameter d. plan_add({ d(). return -1. }). }.
set plan_jump to { parameter i.
set plan_index to persist_put(1, "plan_index", i). return 0.}.
set plan_rewind to { return plan_jump(0). }.
set plan_run to {until abort or plan_index>=plan_steps:length {
local dt is plan_steps[plan_index]().
if dt<0 plan_jump(plan_index+1).
if dt>0 wait dt.}}.
