;; The collector: garbage past the heap's 4 GiB, and every kind of root.
;; `spectest --gc-stress` collects at nearly every allocation here.

(module
  (type $node (struct (field $v (mut i32)) (field $l (mut (ref null $node))) (field $r (mut (ref null $node)))))
  (type $bytes (array (mut i8)))
  (type $nodes (array (mut (ref null $node))))
  (type $mixed (struct (field i8) (field (ref null $node)) (field i64) (field funcref) (field (ref null $nodes))))
  (type $f (func (param (ref null $node)) (result i32)))
  (tag $e (param i32 (ref $node)))
  (global $g (mut (ref null $node)) (ref.null $node))
  (global $x (mut externref) (ref.null extern))
  (table $t 4 (ref null $node))
  (elem $seg (ref null $node)
    (item (struct.new $node (i32.const 71) (ref.null $node) (ref.null $node)))
    (item (struct.new $node (i32.const 72) (ref.null $node) (ref.null $node))))

  (func $leaf (param i32) (result (ref $node))
    (struct.new $node (local.get 0) (ref.null $node) (ref.null $node)))

  ;; Garbage of several sizes, over whatever was freed.
  (func $litter
    (local $i i32)
    (loop $next
      (drop (call $leaf (i32.const -1)))
      (drop (array.new $bytes (i32.const 0xee) (local.get $i)))
      (br_if $next (i32.lt_u
        (local.tee $i (i32.add (local.get $i) (i32.const 1))) (i32.const 40)))))

  ;; A full tree of 2^(depth+1)-1 ones.
  (func $tree (param $d i32) (result (ref $node))
    (if (result (ref $node)) (local.get $d)
      (then (struct.new $node (i32.const 1)
        (call $tree (i32.sub (local.get $d) (i32.const 1)))
        (call $tree (i32.sub (local.get $d) (i32.const 1)))))
      (else (call $leaf (i32.const 1)))))
  (func $sum (type $f)
    (if (result i32) (ref.is_null (local.get 0))
      (then (i32.const 0))
      (else (i32.add (struct.get $node $v (local.get 0))
        (i32.add (call $sum (struct.get $node $l (local.get 0)))
                 (call $sum (struct.get $node $r (local.get 0))))))))

  ;; n MiB, all garbage but the last.
  (func (export "garbage") (param $n i32) (result i32)
    (local $a (ref null $bytes)) (local $keep (ref $node))
    (local.set $keep (call $tree (i32.const 5)))
    (loop $next
      (local.set $a (array.new_default $bytes (i32.const 1048576)))
      ;; A reused hole must read as zero.
      (if (array.get_u $bytes (local.get $a) (i32.const 1048575)) (then (unreachable)))
      (array.set $bytes (local.get $a) (i32.const 1048575) (i32.const 1))
      (br_if $next (local.tee $n (i32.sub (local.get $n) (i32.const 1)))))
    (call $sum (local.get $keep)))

  ;; Small garbage around a tree that stays.
  (func (export "trees") (param $n i32) (result i32 i32)
    (local $keep (ref $node)) (local $bad i32)
    (local.set $keep (call $tree (i32.const 8)))
    (loop $next
      (local.set $bad (i32.or (local.get $bad)
        (i32.ne (call $sum (call $tree (i32.const 6))) (i32.const 127))))
      (br_if $next (local.tee $n (i32.sub (local.get $n) (i32.const 1)))))
    (local.get $bad)
    (call $sum (local.get $keep)))

  ;; Reachable from one root each.
  (func (export "set_roots")
    (global.set $g (call $leaf (i32.const 1)))
    (global.set $x (extern.convert_any (call $leaf (i32.const 2))))
    (table.set $t (i32.const 3) (call $leaf (i32.const 3)))
    (call $litter))
  (func (export "roots") (result i32 i32 i32 i32)
    (call $litter)
    (struct.get $node $v (global.get $g))
    (struct.get $node $v (ref.cast (ref $node) (any.convert_extern (global.get $x))))
    (struct.get $node $v (table.get $t (i32.const 3)))
    (table.init $t $seg (i32.const 0) (i32.const 0) (i32.const 2))
    (struct.get $node $v (table.get $t (i32.const 0))))

  ;; On the operand stack only, across a call and as half-built operands.
  (func (export "stack") (result i32)
    (call $leaf (i32.const 5))
    (call $litter)
    (call $leaf (i32.const 6))
    (call $litter)
    (struct.set $node $l (call $leaf (i32.const 7)))
    (struct.get $node $v))

  ;; Through fields between others, and an array.
  (func (export "fields") (result i32 i32 i64)
    (local $m (ref $mixed))
    (local.set $m (struct.new $mixed (i32.const 1) (call $leaf (i32.const 8)) (i64.const -8)
      (ref.func $sum) (array.new_default $nodes (i32.const 9))))
    (array.set $nodes (struct.get $mixed 4 (local.get $m)) (i32.const 8) (call $leaf (i32.const 9)))
    (call $litter)
    (struct.get $node $v (struct.get $mixed 1 (local.get $m)))
    (struct.get $node $v (array.get $nodes (struct.get $mixed 4 (local.get $m)) (i32.const 8)))
    (struct.get $mixed 2 (local.get $m)))

  ;; In an exception, in flight and by reference.
  (func $thrower (param i32)
    (throw $e (local.get 0) (call $leaf (i32.shl (local.get 0) (i32.const 1)))))
  (func $caught (export "caught") (param $n i32) (result i32)
    (local $x exnref)
    (block $h (result i32 (ref $node) exnref)
      (try_table (catch_ref $e $h) (call $thrower (local.get $n)))
      (unreachable))
    (local.set $x)
    (drop) (drop)
    (call $litter)
    (block $again (result i32 (ref $node))
      (try_table (catch $e $again) (throw_ref (local.get $x)))
      (unreachable))
    (struct.get $node $v)
    (i32.add))
  (func (export "caught_often") (param $n i32) (result i32)
    (local $acc i32)
    (loop $next
      (local.set $acc (i32.add (local.get $acc) (call $caught (local.get $n))))
      (br_if $next (local.tee $n (i32.sub (local.get $n) (i32.const 1)))))
    (local.get $acc))

  ;; As `caught`, but only the exception has the payload.
  (func (export "caught_all") (param $n i32) (result i32)
    (local $x exnref)
    (block $h (result exnref)
      (try_table (catch_all_ref $h) (call $thrower (local.get $n)))
      (unreachable))
    (local.set $x)
    (call $litter)
    (block $again (result i32 (ref $node))
      (try_table (catch $e $again) (throw_ref (local.get $x)))
      (unreachable))
    (struct.get $node $v)
    (i32.add))

  ;; A cycle, and garbage that points at what stays.
  (func (export "cycle") (result i32)
    (local $a (ref $node)) (local $b (ref $node))
    (local.set $a (call $leaf (i32.const 10)))
    (local.set $b (struct.new $node (i32.const 11) (local.get $a) (ref.null $node)))
    (struct.set $node $l (local.get $a) (local.get $b))
    (drop (struct.new $node (i32.const 0) (local.get $a) (local.get $b)))
    (local.set $b (call $leaf (i32.const 0)))
    (call $litter)
    (struct.get $node $v (struct.get $node $l (local.get $a))))

  (elem declare func $sum)
)
(assert_return (invoke "set_roots"))
(assert_return (invoke "roots") (i32.const 1) (i32.const 2) (i32.const 3) (i32.const 71))
(assert_return (invoke "stack") (i32.const 5))
(assert_return (invoke "fields") (i32.const 8) (i32.const 9) (i64.const -8))
(assert_return (invoke "caught" (i32.const 21)) (i32.const 63))
(assert_return (invoke "caught_often" (i32.const 100)) (i32.const 15150))
(assert_return (invoke "caught_all" (i32.const 22)) (i32.const 66))
(assert_return (invoke "cycle") (i32.const 11))
(assert_return (invoke "trees" (i32.const 200)) (i32.const 0) (i32.const 511))
(assert_return (invoke "garbage" (i32.const 5000)) (i32.const 63))
