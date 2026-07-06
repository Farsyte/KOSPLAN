set persist_encode to lex().
set persist_encode:Scalar to { parameter f,u. f:writeln(u:tostring). }.
set persist_encode:String to { parameter f,u. f:writeln(u). }.
set persist_decode to lex().
set persist_decode:Scalar to { parameter it.
return choose it:value:tonumber(0) if it:next else 0. }.
set persist_decode:String to { parameter it.
return choose it:value if it:next else "". }.
set persist_root to list(home, path("1:")).
set persist_filename to { parameter d, n.
return persist_root[d]:combine("persist.d", n). }.
set persist_cache to lex().
set persist_wrfile to { parameter f,n,u.
set persist_cache[n] to u.
if not exists(f) create(f).
set f to open(f). f:clear.
f:writeln(u:typename).
persist_encode[u:typename](f, u).
return u. }.
set persist_has to { parameter d,n.
return persist_cache:haskey(n) or exists(persist_filename(d,n)). }.
set persist_forget to { parameter d,n.
if persist_cache:haskey(n) persist_cache:remove(n).
local f is persist_filename(d,n).
if exists(f) deletepath(f). }.
set persist_put to { parameter d,n,u.
if persist_cache:haskey(n) and persist_cache[n] = u return u.
return persist_wrfile(persist_filename(d,n),n,u). }.
set persist_get to { parameter d,n,u.
if persist_cache:haskey(n) return persist_cache[n].
set f to persist_filename(d,n).
if not exists(f) return persist_wrfile(f,n,u).
set it to open(f):readall():iterator.
if not it:next return persist_wrfile(f,n,u).
return persist_decode[it:value](it). }.
