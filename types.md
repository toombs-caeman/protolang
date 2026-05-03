builtin types form a connected lattice between nil and any.
I want to shoot for a pleasing multiple of two for types,
with the caveat that for container types need specializations.
It may also be more important to count the number of operators and their specializations.

types have both a wrapped and unwrapped representation
| name | unwrapped size | wrapped size

# scalar types
u8
nil (u8 \xFF)
bool (u8 \x80 | \x81)
ascii (u8 \x00-\x7F)
i32
i64
f32
f64
utf8 (codepoint)
semaphore
clock (timer)
function
coroutine

# vector types
struct
list[T]
str (list[rune]|list[ascii]|list[utf8])
map[K,V]
set (map[K,nil])
any (tagged union / unknown)
chan
file descriptor
