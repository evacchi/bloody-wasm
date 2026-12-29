;; wazero internal/integration_test/engine/adhoc_test.go testManyParamsResults*: 100-param/result functions mixing i32 i64 f32 f64 v128 (manyParamsResultsMod).
(module $M
  (type (;0;) (func (param i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128) (result v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32)))
  (type (;1;) (func (param i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128) (result v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32)))
  (type (;2;) (func (param v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32) (result v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32)))
  (type (;3;) (func (result i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128)))
  (type (;4;) (func (result v128)))
  (type (;5;) (func (result i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128)))
  (type (;6;) (func (param i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128) (result v128)))
  (func (;0;) (type 0) (param i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128) (result v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 12
    local.get 13
    local.get 14
    local.get 15
    local.get 16
    local.get 17
    local.get 18
    local.get 19
    local.get 20
    local.get 21
    local.get 22
    local.get 23
    local.get 24
    local.get 25
    local.get 26
    local.get 27
    local.get 28
    local.get 29
    local.get 30
    local.get 31
    local.get 32
    local.get 33
    local.get 34
    local.get 35
    local.get 36
    local.get 37
    local.get 38
    local.get 39
    local.get 40
    local.get 41
    local.get 42
    local.get 43
    local.get 44
    local.get 45
    local.get 46
    local.get 47
    local.get 48
    local.get 49
    local.get 50
    local.get 51
    local.get 52
    local.get 53
    local.get 54
    local.get 55
    local.get 56
    local.get 57
    local.get 58
    local.get 59
    local.get 60
    local.get 61
    local.get 62
    local.get 63
    local.get 64
    local.get 65
    local.get 66
    local.get 67
    local.get 68
    local.get 69
    local.get 70
    local.get 71
    local.get 72
    local.get 73
    local.get 74
    local.get 75
    local.get 76
    local.get 77
    local.get 78
    local.get 79
    local.get 80
    local.get 81
    local.get 82
    local.get 83
    local.get 84
    local.get 85
    local.get 86
    local.get 87
    local.get 88
    local.get 89
    local.get 90
    local.get 91
    local.get 92
    local.get 93
    local.get 94
    local.get 95
    local.get 96
    local.get 97
    local.get 98
    local.get 99
    call 1
    call 2)
  (func (;1;) (type 1) (param i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128) (result v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32)
    local.get 99
    local.get 98
    local.get 97
    local.get 96
    local.get 95
    local.get 94
    local.get 93
    local.get 92
    local.get 91
    local.get 90
    local.get 89
    local.get 88
    local.get 87
    local.get 86
    local.get 85
    local.get 84
    local.get 83
    local.get 82
    local.get 81
    local.get 80
    local.get 79
    local.get 78
    local.get 77
    local.get 76
    local.get 75
    local.get 74
    local.get 73
    local.get 72
    local.get 71
    local.get 70
    local.get 69
    local.get 68
    local.get 67
    local.get 66
    local.get 65
    local.get 64
    local.get 63
    local.get 62
    local.get 61
    local.get 60
    local.get 59
    local.get 58
    local.get 57
    local.get 56
    local.get 55
    local.get 54
    local.get 53
    local.get 52
    local.get 51
    local.get 50
    local.get 49
    local.get 48
    local.get 47
    local.get 46
    local.get 45
    local.get 44
    local.get 43
    local.get 42
    local.get 41
    local.get 40
    local.get 39
    local.get 38
    local.get 37
    local.get 36
    local.get 35
    local.get 34
    local.get 33
    local.get 32
    local.get 31
    local.get 30
    local.get 29
    local.get 28
    local.get 27
    local.get 26
    local.get 25
    local.get 24
    local.get 23
    local.get 22
    local.get 21
    local.get 20
    local.get 19
    local.get 18
    local.get 17
    local.get 16
    local.get 15
    local.get 14
    local.get 13
    local.get 12
    local.get 11
    local.get 10
    local.get 9
    local.get 8
    local.get 7
    local.get 6
    local.get 5
    local.get 4
    local.get 3
    local.get 2
    local.get 1
    local.get 0)
  (func (;2;) (type 2) (param v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32) (result v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32 v128 f64 f32 i64 i32)
    local.get 0
    local.get 1
    local.get 1
    f64.add
    local.get 2
    local.get 2
    f32.add
    local.get 3
    local.get 3
    i64.add
    local.get 4
    local.get 4
    i32.add
    local.get 5
    local.get 6
    local.get 6
    f64.add
    local.get 7
    local.get 7
    f32.add
    local.get 8
    local.get 8
    i64.add
    local.get 9
    local.get 9
    i32.add
    local.get 10
    local.get 11
    local.get 11
    f64.add
    local.get 12
    local.get 12
    f32.add
    local.get 13
    local.get 13
    i64.add
    local.get 14
    local.get 14
    i32.add
    local.get 15
    local.get 16
    local.get 16
    f64.add
    local.get 17
    local.get 17
    f32.add
    local.get 18
    local.get 18
    i64.add
    local.get 19
    local.get 19
    i32.add
    local.get 20
    local.get 21
    local.get 21
    f64.add
    local.get 22
    local.get 22
    f32.add
    local.get 23
    local.get 23
    i64.add
    local.get 24
    local.get 24
    i32.add
    local.get 25
    local.get 26
    local.get 26
    f64.add
    local.get 27
    local.get 27
    f32.add
    local.get 28
    local.get 28
    i64.add
    local.get 29
    local.get 29
    i32.add
    local.get 30
    local.get 31
    local.get 31
    f64.add
    local.get 32
    local.get 32
    f32.add
    local.get 33
    local.get 33
    i64.add
    local.get 34
    local.get 34
    i32.add
    local.get 35
    local.get 36
    local.get 36
    f64.add
    local.get 37
    local.get 37
    f32.add
    local.get 38
    local.get 38
    i64.add
    local.get 39
    local.get 39
    i32.add
    local.get 40
    local.get 41
    local.get 41
    f64.add
    local.get 42
    local.get 42
    f32.add
    local.get 43
    local.get 43
    i64.add
    local.get 44
    local.get 44
    i32.add
    local.get 45
    local.get 46
    local.get 46
    f64.add
    local.get 47
    local.get 47
    f32.add
    local.get 48
    local.get 48
    i64.add
    local.get 49
    local.get 49
    i32.add
    local.get 50
    local.get 51
    local.get 51
    f64.add
    local.get 52
    local.get 52
    f32.add
    local.get 53
    local.get 53
    i64.add
    local.get 54
    local.get 54
    i32.add
    local.get 55
    local.get 56
    local.get 56
    f64.add
    local.get 57
    local.get 57
    f32.add
    local.get 58
    local.get 58
    i64.add
    local.get 59
    local.get 59
    i32.add
    local.get 60
    local.get 61
    local.get 61
    f64.add
    local.get 62
    local.get 62
    f32.add
    local.get 63
    local.get 63
    i64.add
    local.get 64
    local.get 64
    i32.add
    local.get 65
    local.get 66
    local.get 66
    f64.add
    local.get 67
    local.get 67
    f32.add
    local.get 68
    local.get 68
    i64.add
    local.get 69
    local.get 69
    i32.add
    local.get 70
    local.get 71
    local.get 71
    f64.add
    local.get 72
    local.get 72
    f32.add
    local.get 73
    local.get 73
    i64.add
    local.get 74
    local.get 74
    i32.add
    local.get 75
    local.get 76
    local.get 76
    f64.add
    local.get 77
    local.get 77
    f32.add
    local.get 78
    local.get 78
    i64.add
    local.get 79
    local.get 79
    i32.add
    local.get 80
    local.get 81
    local.get 81
    f64.add
    local.get 82
    local.get 82
    f32.add
    local.get 83
    local.get 83
    i64.add
    local.get 84
    local.get 84
    i32.add
    local.get 85
    local.get 86
    local.get 86
    f64.add
    local.get 87
    local.get 87
    f32.add
    local.get 88
    local.get 88
    i64.add
    local.get 89
    local.get 89
    i32.add
    local.get 90
    local.get 91
    local.get 91
    f64.add
    local.get 92
    local.get 92
    f32.add
    local.get 93
    local.get 93
    i64.add
    local.get 94
    local.get 94
    i32.add
    local.get 95
    local.get 96
    local.get 96
    f64.add
    local.get 97
    local.get 97
    f32.add
    local.get 98
    local.get 98
    i64.add
    local.get 99
    local.get 99
    i32.add)
  (func (;3;) (type 3) (result i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128)
    call 5)
  (func (;4;) (type 4) (result v128)
    call 5
    call 6)
  (func (;5;) (type 5) (result i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128)
    i32.const 0
    i64.const 0
    f32.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;)
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32.const 5
    i64.const 5
    f32.const 0x1.0a0a0ap-117 (;=6.25455e-36;)
    f64.const 0x1.5050505050505p-943 (;=1.76693e-284;)
    v128.const i32x4 0x05050505 0x05050505 0x05050505 0x05050505
    i32.const 10
    i64.const 10
    f32.const 0x1.141414p-107 (;=6.64635e-33;)
    f64.const 0x1.a0a0a0a0a0a0ap-863 (;=2.64619e-260;)
    v128.const i32x4 0x0a0a0a0a 0x0a0a0a0a 0x0a0a0a0a 0x0a0a0a0a
    i32.const 15
    i64.const 15
    f32.const 0x1.1e1e1ep-97 (;=7.05334e-30;)
    f64.const 0x1.f0f0f0f0f0f0fp-783 (;=3.81574e-236;)
    v128.const i32x4 0x0f0f0f0f 0x0f0f0f0f 0x0f0f0f0f 0x0f0f0f0f
    i32.const 20
    i64.const 20
    f32.const 0x1.282828p-87 (;=7.47605e-27;)
    f64.const 0x1.4141414141414p-702 (;=5.96421e-212;)
    v128.const i32x4 0x14141414 0x14141414 0x14141414 0x14141414
    i32.const 25
    i64.const 25
    f32.const 0x1.323232p-77 (;=7.91498e-24;)
    f64.const 0x1.9191919191919p-622 (;=9.01286e-188;)
    v128.const i32x4 0x19191919 0x19191919 0x19191919 0x19191919
    i32.const 30
    i64.const 30
    f32.const 0x1.3c3c3cp-67 (;=8.37068e-21;)
    f64.const 0x1.e1e1e1e1e1e1ep-542 (;=1.30751e-163;)
    v128.const i32x4 0x1e1e1e1e 0x1e1e1e1e 0x1e1e1e1e 0x1e1e1e1e
    i32.const 35
    i64.const 35
    f32.const 0x1.464646p-57 (;=8.84369e-18;)
    f64.const 0x1.3232323232323p-461 (;=2.00878e-139;)
    v128.const i32x4 0x23232323 0x23232323 0x23232323 0x23232323
    i32.const 40
    i64.const 40
    f32.const 0x1.50505p-47 (;=9.33458e-15;)
    f64.const 0x1.8282828282828p-381 (;=3.06544e-115;)
    v128.const i32x4 0x28282828 0x28282828 0x28282828 0x28282828
    i32.const 45
    i64.const 45
    f32.const 0x1.5a5a5ap-37 (;=9.84394e-12;)
    f64.const 0x1.d2d2d2d2d2d2dp-301 (;=4.47594e-91;)
    v128.const i32x4 0x2d2d2d2d 0x2d2d2d2d 0x2d2d2d2d 0x2d2d2d2d
    i32.const 50
    i64.const 50
    f32.const 0x1.646464p-27 (;=1.03724e-08;)
    f64.const 0x1.2323232323232p-220 (;=6.7493e-67;)
    v128.const i32x4 0x32323232 0x32323232 0x32323232 0x32323232
    i32.const 55
    i64.const 55
    f32.const 0x1.6e6e6ep-17 (;=1.09205e-05;)
    f64.const 0x1.7373737373737p-140 (;=1.04103e-42;)
    v128.const i32x4 0x37373737 0x37373737 0x37373737 0x37373737
    i32.const 60
    i64.const 60
    f32.const 0x1.787878p-7 (;=0.011489;)
    f64.const 0x1.c3c3c3c3c3c3cp-60 (;=1.53064e-18;)
    v128.const i32x4 0x3c3c3c3c 0x3c3c3c3c 0x3c3c3c3c 0x3c3c3c3c
    i32.const 65
    i64.const 65
    f32.const 0x1.828282p+3 (;=12.0784;)
    f64.const 0x1.1414141414141p+21 (;=2.26163e+06;)
    v128.const i32x4 0x41414141 0x41414141 0x41414141 0x41414141
    i32.const 70
    i64.const 70
    f32.const 0x1.8c8c8cp+13 (;=12689.6;)
    f64.const 0x1.6464646464646p+101 (;=3.52954e+30;)
    v128.const i32x4 0x46464646 0x46464646 0x46464646 0x46464646
    i32.const 75
    i64.const 75
    f32.const 0x1.969696p+23 (;=1.33231e+07;)
    f64.const 0x1.b4b4b4b4b4b4bp+181 (;=5.22851e+54;)
    v128.const i32x4 0x4b4b4b4b 0x4b4b4b4b 0x4b4b4b4b 0x4b4b4b4b
    i32.const 80
    i64.const 80
    f32.const 0x1.a0a0ap+33 (;=1.39797e+10;)
    f64.const 0x1.050505050505p+262 (;=7.556e+78;)
    v128.const i32x4 0x50505050 0x50505050 0x50505050 0x50505050
    i32.const 85
    i64.const 85
    f32.const 0x1.aaaaaap+43 (;=1.46602e+13;)
    f64.const 0x1.5555555555555p+342 (;=1.19453e+103;)
    v128.const i32x4 0x55555555 0x55555555 0x55555555 0x55555555
    i32.const 90
    i64.const 90
    f32.const 0x1.b4b4b4p+53 (;=1.53652e+16;)
    f64.const 0x1.a5a5a5a5a5a5ap+422 (;=1.78389e+127;)
    v128.const i32x4 0x5a5a5a5a 0x5a5a5a5a 0x5a5a5a5a 0x5a5a5a5a
    i32.const 95
    i64.const 95
    f32.const 0x1.bebebep+63 (;=1.60957e+19;)
    f64.const 0x1.f5f5f5f5f5f5fp+502 (;=2.56737e+151;)
    v128.const i32x4 0x5f5f5f5f 0x5f5f5f5f 0x5f5f5f5f 0x5f5f5f5f)
  (func (;6;) (type 6) (param i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128 i32 i64 f32 f64 v128) (result v128)
    local.get 99)
  (export "main" (func 0))
  (export "swapper" (func 1))
  (export "doubler" (func 2))
  (export "call_many_consts" (func 3))
  (export "call_many_consts_and_pick_last_vector" (func 4)))
(assert_return (invoke "call_many_consts") (i32.const 0) (i64.const 0) (f32.const 0x0.0p+0) (f64.const 0x0.0p+0) (v128.const i64x2 0 0) (i32.const 5) (i64.const 5) (f32.const 0x1.0a0a0a0000000p-117) (f64.const 0x1.5050505050505p-943) (v128.const i64x2 361700864190383365 361700864190383365) (i32.const 10) (i64.const 10) (f32.const 0x1.1414140000000p-107) (f64.const 0x1.a0a0a0a0a0a0ap-863) (v128.const i64x2 723401728380766730 723401728380766730) (i32.const 15) (i64.const 15) (f32.const 0x1.1e1e1e0000000p-97) (f64.const 0x1.f0f0f0f0f0f0fp-783) (v128.const i64x2 1085102592571150095 1085102592571150095) (i32.const 20) (i64.const 20) (f32.const 0x1.2828280000000p-87) (f64.const 0x1.4141414141414p-702) (v128.const i64x2 1446803456761533460 1446803456761533460) (i32.const 25) (i64.const 25) (f32.const 0x1.3232320000000p-77) (f64.const 0x1.9191919191919p-622) (v128.const i64x2 1808504320951916825 1808504320951916825) (i32.const 30) (i64.const 30) (f32.const 0x1.3c3c3c0000000p-67) (f64.const 0x1.e1e1e1e1e1e1ep-542) (v128.const i64x2 2170205185142300190 2170205185142300190) (i32.const 35) (i64.const 35) (f32.const 0x1.4646460000000p-57) (f64.const 0x1.3232323232323p-461) (v128.const i64x2 2531906049332683555 2531906049332683555) (i32.const 40) (i64.const 40) (f32.const 0x1.5050500000000p-47) (f64.const 0x1.8282828282828p-381) (v128.const i64x2 2893606913523066920 2893606913523066920) (i32.const 45) (i64.const 45) (f32.const 0x1.5a5a5a0000000p-37) (f64.const 0x1.d2d2d2d2d2d2dp-301) (v128.const i64x2 3255307777713450285 3255307777713450285) (i32.const 50) (i64.const 50) (f32.const 0x1.6464640000000p-27) (f64.const 0x1.2323232323232p-220) (v128.const i64x2 3617008641903833650 3617008641903833650) (i32.const 55) (i64.const 55) (f32.const 0x1.6e6e6e0000000p-17) (f64.const 0x1.7373737373737p-140) (v128.const i64x2 3978709506094217015 3978709506094217015) (i32.const 60) (i64.const 60) (f32.const 0x1.7878780000000p-7) (f64.const 0x1.c3c3c3c3c3c3cp-60) (v128.const i64x2 4340410370284600380 4340410370284600380) (i32.const 65) (i64.const 65) (f32.const 0x1.8282820000000p+3) (f64.const 0x1.1414141414141p+21) (v128.const i64x2 4702111234474983745 4702111234474983745) (i32.const 70) (i64.const 70) (f32.const 0x1.8c8c8c0000000p+13) (f64.const 0x1.6464646464646p+101) (v128.const i64x2 5063812098665367110 5063812098665367110) (i32.const 75) (i64.const 75) (f32.const 0x1.9696960000000p+23) (f64.const 0x1.b4b4b4b4b4b4bp+181) (v128.const i64x2 5425512962855750475 5425512962855750475) (i32.const 80) (i64.const 80) (f32.const 0x1.a0a0a00000000p+33) (f64.const 0x1.0505050505050p+262) (v128.const i64x2 5787213827046133840 5787213827046133840) (i32.const 85) (i64.const 85) (f32.const 0x1.aaaaaa0000000p+43) (f64.const 0x1.5555555555555p+342) (v128.const i64x2 6148914691236517205 6148914691236517205) (i32.const 90) (i64.const 90) (f32.const 0x1.b4b4b40000000p+53) (f64.const 0x1.a5a5a5a5a5a5ap+422) (v128.const i64x2 6510615555426900570 6510615555426900570) (i32.const 95) (i64.const 95) (f32.const 0x1.bebebe0000000p+63) (f64.const 0x1.f5f5f5f5f5f5fp+502) (v128.const i64x2 6872316419617283935 6872316419617283935))
(assert_return (invoke "doubler" (v128.const i64x2 0 1) (f64.const 0x0.0000000000002p-1022) (f32.const 0x1.8000000000000p-148) (i64.const 3) (i32.const 3) (v128.const i64x2 5 6) (f64.const 0x0.0000000000007p-1022) (f32.const 0x1.0000000000000p-146) (i64.const 8) (i32.const 8) (v128.const i64x2 10 11) (f64.const 0x0.000000000000cp-1022) (f32.const 0x1.a000000000000p-146) (i64.const 13) (i32.const 13) (v128.const i64x2 15 16) (f64.const 0x0.0000000000011p-1022) (f32.const 0x1.2000000000000p-145) (i64.const 18) (i32.const 18) (v128.const i64x2 20 21) (f64.const 0x0.0000000000016p-1022) (f32.const 0x1.7000000000000p-145) (i64.const 23) (i32.const 23) (v128.const i64x2 25 26) (f64.const 0x0.000000000001bp-1022) (f32.const 0x1.c000000000000p-145) (i64.const 28) (i32.const 28) (v128.const i64x2 30 31) (f64.const 0x0.0000000000020p-1022) (f32.const 0x1.0800000000000p-144) (i64.const 33) (i32.const 33) (v128.const i64x2 35 36) (f64.const 0x0.0000000000025p-1022) (f32.const 0x1.3000000000000p-144) (i64.const 38) (i32.const 38) (v128.const i64x2 40 41) (f64.const 0x0.000000000002ap-1022) (f32.const 0x1.5800000000000p-144) (i64.const 43) (i32.const 43) (v128.const i64x2 45 46) (f64.const 0x0.000000000002fp-1022) (f32.const 0x1.8000000000000p-144) (i64.const 48) (i32.const 48) (v128.const i64x2 50 51) (f64.const 0x0.0000000000034p-1022) (f32.const 0x1.a800000000000p-144) (i64.const 53) (i32.const 53) (v128.const i64x2 55 56) (f64.const 0x0.0000000000039p-1022) (f32.const 0x1.d000000000000p-144) (i64.const 58) (i32.const 58) (v128.const i64x2 60 61) (f64.const 0x0.000000000003ep-1022) (f32.const 0x1.f800000000000p-144) (i64.const 63) (i32.const 63) (v128.const i64x2 65 66) (f64.const 0x0.0000000000043p-1022) (f32.const 0x1.1000000000000p-143) (i64.const 68) (i32.const 68) (v128.const i64x2 70 71) (f64.const 0x0.0000000000048p-1022) (f32.const 0x1.2400000000000p-143) (i64.const 73) (i32.const 73) (v128.const i64x2 75 76) (f64.const 0x0.000000000004dp-1022) (f32.const 0x1.3800000000000p-143) (i64.const 78) (i32.const 78) (v128.const i64x2 80 81) (f64.const 0x0.0000000000052p-1022) (f32.const 0x1.4c00000000000p-143) (i64.const 83) (i32.const 83) (v128.const i64x2 85 86) (f64.const 0x0.0000000000057p-1022) (f32.const 0x1.6000000000000p-143) (i64.const 88) (i32.const 88) (v128.const i64x2 90 91) (f64.const 0x0.000000000005cp-1022) (f32.const 0x1.7400000000000p-143) (i64.const 93) (i32.const 93) (v128.const i64x2 95 96) (f64.const 0x0.0000000000061p-1022) (f32.const 0x1.8800000000000p-143) (i64.const 98) (i32.const 98)) (v128.const i64x2 0 1) (f64.const 0x0.0000000000004p-1022) (f32.const 0x1.8000000000000p-147) (i64.const 6) (i32.const 6) (v128.const i64x2 5 6) (f64.const 0x0.000000000000ep-1022) (f32.const 0x1.0000000000000p-145) (i64.const 16) (i32.const 16) (v128.const i64x2 10 11) (f64.const 0x0.0000000000018p-1022) (f32.const 0x1.a000000000000p-145) (i64.const 26) (i32.const 26) (v128.const i64x2 15 16) (f64.const 0x0.0000000000022p-1022) (f32.const 0x1.2000000000000p-144) (i64.const 36) (i32.const 36) (v128.const i64x2 20 21) (f64.const 0x0.000000000002cp-1022) (f32.const 0x1.7000000000000p-144) (i64.const 46) (i32.const 46) (v128.const i64x2 25 26) (f64.const 0x0.0000000000036p-1022) (f32.const 0x1.c000000000000p-144) (i64.const 56) (i32.const 56) (v128.const i64x2 30 31) (f64.const 0x0.0000000000040p-1022) (f32.const 0x1.0800000000000p-143) (i64.const 66) (i32.const 66) (v128.const i64x2 35 36) (f64.const 0x0.000000000004ap-1022) (f32.const 0x1.3000000000000p-143) (i64.const 76) (i32.const 76) (v128.const i64x2 40 41) (f64.const 0x0.0000000000054p-1022) (f32.const 0x1.5800000000000p-143) (i64.const 86) (i32.const 86) (v128.const i64x2 45 46) (f64.const 0x0.000000000005ep-1022) (f32.const 0x1.8000000000000p-143) (i64.const 96) (i32.const 96) (v128.const i64x2 50 51) (f64.const 0x0.0000000000068p-1022) (f32.const 0x1.a800000000000p-143) (i64.const 106) (i32.const 106) (v128.const i64x2 55 56) (f64.const 0x0.0000000000072p-1022) (f32.const 0x1.d000000000000p-143) (i64.const 116) (i32.const 116) (v128.const i64x2 60 61) (f64.const 0x0.000000000007cp-1022) (f32.const 0x1.f800000000000p-143) (i64.const 126) (i32.const 126) (v128.const i64x2 65 66) (f64.const 0x0.0000000000086p-1022) (f32.const 0x1.1000000000000p-142) (i64.const 136) (i32.const 136) (v128.const i64x2 70 71) (f64.const 0x0.0000000000090p-1022) (f32.const 0x1.2400000000000p-142) (i64.const 146) (i32.const 146) (v128.const i64x2 75 76) (f64.const 0x0.000000000009ap-1022) (f32.const 0x1.3800000000000p-142) (i64.const 156) (i32.const 156) (v128.const i64x2 80 81) (f64.const 0x0.00000000000a4p-1022) (f32.const 0x1.4c00000000000p-142) (i64.const 166) (i32.const 166) (v128.const i64x2 85 86) (f64.const 0x0.00000000000aep-1022) (f32.const 0x1.6000000000000p-142) (i64.const 176) (i32.const 176) (v128.const i64x2 90 91) (f64.const 0x0.00000000000b8p-1022) (f32.const 0x1.7400000000000p-142) (i64.const 186) (i32.const 186) (v128.const i64x2 95 96) (f64.const 0x0.00000000000c2p-1022) (f32.const 0x1.8800000000000p-142) (i64.const 196) (i32.const 196))
(assert_return (invoke "swapper" (i32.const 0) (i64.const 1) (f32.const 0x1.0000000000000p-148) (f64.const 0x0.0000000000003p-1022) (v128.const i64x2 3 3) (i32.const 5) (i64.const 6) (f32.const 0x1.c000000000000p-147) (f64.const 0x0.0000000000008p-1022) (v128.const i64x2 8 8) (i32.const 10) (i64.const 11) (f32.const 0x1.8000000000000p-146) (f64.const 0x0.000000000000dp-1022) (v128.const i64x2 13 13) (i32.const 15) (i64.const 16) (f32.const 0x1.1000000000000p-145) (f64.const 0x0.0000000000012p-1022) (v128.const i64x2 18 18) (i32.const 20) (i64.const 21) (f32.const 0x1.6000000000000p-145) (f64.const 0x0.0000000000017p-1022) (v128.const i64x2 23 23) (i32.const 25) (i64.const 26) (f32.const 0x1.b000000000000p-145) (f64.const 0x0.000000000001cp-1022) (v128.const i64x2 28 28) (i32.const 30) (i64.const 31) (f32.const 0x1.0000000000000p-144) (f64.const 0x0.0000000000021p-1022) (v128.const i64x2 33 33) (i32.const 35) (i64.const 36) (f32.const 0x1.2800000000000p-144) (f64.const 0x0.0000000000026p-1022) (v128.const i64x2 38 38) (i32.const 40) (i64.const 41) (f32.const 0x1.5000000000000p-144) (f64.const 0x0.000000000002bp-1022) (v128.const i64x2 43 43) (i32.const 45) (i64.const 46) (f32.const 0x1.7800000000000p-144) (f64.const 0x0.0000000000030p-1022) (v128.const i64x2 48 48) (i32.const 50) (i64.const 51) (f32.const 0x1.a000000000000p-144) (f64.const 0x0.0000000000035p-1022) (v128.const i64x2 53 53) (i32.const 55) (i64.const 56) (f32.const 0x1.c800000000000p-144) (f64.const 0x0.000000000003ap-1022) (v128.const i64x2 58 58) (i32.const 60) (i64.const 61) (f32.const 0x1.f000000000000p-144) (f64.const 0x0.000000000003fp-1022) (v128.const i64x2 63 63) (i32.const 65) (i64.const 66) (f32.const 0x1.0c00000000000p-143) (f64.const 0x0.0000000000044p-1022) (v128.const i64x2 68 68) (i32.const 70) (i64.const 71) (f32.const 0x1.2000000000000p-143) (f64.const 0x0.0000000000049p-1022) (v128.const i64x2 73 73) (i32.const 75) (i64.const 76) (f32.const 0x1.3400000000000p-143) (f64.const 0x0.000000000004ep-1022) (v128.const i64x2 78 78) (i32.const 80) (i64.const 81) (f32.const 0x1.4800000000000p-143) (f64.const 0x0.0000000000053p-1022) (v128.const i64x2 83 83) (i32.const 85) (i64.const 86) (f32.const 0x1.5c00000000000p-143) (f64.const 0x0.0000000000058p-1022) (v128.const i64x2 88 88) (i32.const 90) (i64.const 91) (f32.const 0x1.7000000000000p-143) (f64.const 0x0.000000000005dp-1022) (v128.const i64x2 93 93) (i32.const 95) (i64.const 96) (f32.const 0x1.8400000000000p-143) (f64.const 0x0.0000000000062p-1022) (v128.const i64x2 98 98)) (v128.const i64x2 98 98) (f64.const 0x0.0000000000062p-1022) (f32.const 0x1.8400000000000p-143) (i64.const 96) (i32.const 95) (v128.const i64x2 93 93) (f64.const 0x0.000000000005dp-1022) (f32.const 0x1.7000000000000p-143) (i64.const 91) (i32.const 90) (v128.const i64x2 88 88) (f64.const 0x0.0000000000058p-1022) (f32.const 0x1.5c00000000000p-143) (i64.const 86) (i32.const 85) (v128.const i64x2 83 83) (f64.const 0x0.0000000000053p-1022) (f32.const 0x1.4800000000000p-143) (i64.const 81) (i32.const 80) (v128.const i64x2 78 78) (f64.const 0x0.000000000004ep-1022) (f32.const 0x1.3400000000000p-143) (i64.const 76) (i32.const 75) (v128.const i64x2 73 73) (f64.const 0x0.0000000000049p-1022) (f32.const 0x1.2000000000000p-143) (i64.const 71) (i32.const 70) (v128.const i64x2 68 68) (f64.const 0x0.0000000000044p-1022) (f32.const 0x1.0c00000000000p-143) (i64.const 66) (i32.const 65) (v128.const i64x2 63 63) (f64.const 0x0.000000000003fp-1022) (f32.const 0x1.f000000000000p-144) (i64.const 61) (i32.const 60) (v128.const i64x2 58 58) (f64.const 0x0.000000000003ap-1022) (f32.const 0x1.c800000000000p-144) (i64.const 56) (i32.const 55) (v128.const i64x2 53 53) (f64.const 0x0.0000000000035p-1022) (f32.const 0x1.a000000000000p-144) (i64.const 51) (i32.const 50) (v128.const i64x2 48 48) (f64.const 0x0.0000000000030p-1022) (f32.const 0x1.7800000000000p-144) (i64.const 46) (i32.const 45) (v128.const i64x2 43 43) (f64.const 0x0.000000000002bp-1022) (f32.const 0x1.5000000000000p-144) (i64.const 41) (i32.const 40) (v128.const i64x2 38 38) (f64.const 0x0.0000000000026p-1022) (f32.const 0x1.2800000000000p-144) (i64.const 36) (i32.const 35) (v128.const i64x2 33 33) (f64.const 0x0.0000000000021p-1022) (f32.const 0x1.0000000000000p-144) (i64.const 31) (i32.const 30) (v128.const i64x2 28 28) (f64.const 0x0.000000000001cp-1022) (f32.const 0x1.b000000000000p-145) (i64.const 26) (i32.const 25) (v128.const i64x2 23 23) (f64.const 0x0.0000000000017p-1022) (f32.const 0x1.6000000000000p-145) (i64.const 21) (i32.const 20) (v128.const i64x2 18 18) (f64.const 0x0.0000000000012p-1022) (f32.const 0x1.1000000000000p-145) (i64.const 16) (i32.const 15) (v128.const i64x2 13 13) (f64.const 0x0.000000000000dp-1022) (f32.const 0x1.8000000000000p-146) (i64.const 11) (i32.const 10) (v128.const i64x2 8 8) (f64.const 0x0.0000000000008p-1022) (f32.const 0x1.c000000000000p-147) (i64.const 6) (i32.const 5) (v128.const i64x2 3 3) (f64.const 0x0.0000000000003p-1022) (f32.const 0x1.0000000000000p-148) (i64.const 1) (i32.const 0))
(assert_return (invoke "main" (i32.const 0) (i64.const 1) (f32.const 0x1.0000000000000p-148) (f64.const 0x0.0000000000003p-1022) (v128.const i64x2 3 3) (i32.const 5) (i64.const 6) (f32.const 0x1.c000000000000p-147) (f64.const 0x0.0000000000008p-1022) (v128.const i64x2 8 8) (i32.const 10) (i64.const 11) (f32.const 0x1.8000000000000p-146) (f64.const 0x0.000000000000dp-1022) (v128.const i64x2 13 13) (i32.const 15) (i64.const 16) (f32.const 0x1.1000000000000p-145) (f64.const 0x0.0000000000012p-1022) (v128.const i64x2 18 18) (i32.const 20) (i64.const 21) (f32.const 0x1.6000000000000p-145) (f64.const 0x0.0000000000017p-1022) (v128.const i64x2 23 23) (i32.const 25) (i64.const 26) (f32.const 0x1.b000000000000p-145) (f64.const 0x0.000000000001cp-1022) (v128.const i64x2 28 28) (i32.const 30) (i64.const 31) (f32.const 0x1.0000000000000p-144) (f64.const 0x0.0000000000021p-1022) (v128.const i64x2 33 33) (i32.const 35) (i64.const 36) (f32.const 0x1.2800000000000p-144) (f64.const 0x0.0000000000026p-1022) (v128.const i64x2 38 38) (i32.const 40) (i64.const 41) (f32.const 0x1.5000000000000p-144) (f64.const 0x0.000000000002bp-1022) (v128.const i64x2 43 43) (i32.const 45) (i64.const 46) (f32.const 0x1.7800000000000p-144) (f64.const 0x0.0000000000030p-1022) (v128.const i64x2 48 48) (i32.const 50) (i64.const 51) (f32.const 0x1.a000000000000p-144) (f64.const 0x0.0000000000035p-1022) (v128.const i64x2 53 53) (i32.const 55) (i64.const 56) (f32.const 0x1.c800000000000p-144) (f64.const 0x0.000000000003ap-1022) (v128.const i64x2 58 58) (i32.const 60) (i64.const 61) (f32.const 0x1.f000000000000p-144) (f64.const 0x0.000000000003fp-1022) (v128.const i64x2 63 63) (i32.const 65) (i64.const 66) (f32.const 0x1.0c00000000000p-143) (f64.const 0x0.0000000000044p-1022) (v128.const i64x2 68 68) (i32.const 70) (i64.const 71) (f32.const 0x1.2000000000000p-143) (f64.const 0x0.0000000000049p-1022) (v128.const i64x2 73 73) (i32.const 75) (i64.const 76) (f32.const 0x1.3400000000000p-143) (f64.const 0x0.000000000004ep-1022) (v128.const i64x2 78 78) (i32.const 80) (i64.const 81) (f32.const 0x1.4800000000000p-143) (f64.const 0x0.0000000000053p-1022) (v128.const i64x2 83 83) (i32.const 85) (i64.const 86) (f32.const 0x1.5c00000000000p-143) (f64.const 0x0.0000000000058p-1022) (v128.const i64x2 88 88) (i32.const 90) (i64.const 91) (f32.const 0x1.7000000000000p-143) (f64.const 0x0.000000000005dp-1022) (v128.const i64x2 93 93) (i32.const 95) (i64.const 96) (f32.const 0x1.8400000000000p-143) (f64.const 0x0.0000000000062p-1022) (v128.const i64x2 98 98)) (v128.const i64x2 98 98) (f64.const 0x0.00000000000c4p-1022) (f32.const 0x1.8400000000000p-142) (i64.const 192) (i32.const 190) (v128.const i64x2 93 93) (f64.const 0x0.00000000000bap-1022) (f32.const 0x1.7000000000000p-142) (i64.const 182) (i32.const 180) (v128.const i64x2 88 88) (f64.const 0x0.00000000000b0p-1022) (f32.const 0x1.5c00000000000p-142) (i64.const 172) (i32.const 170) (v128.const i64x2 83 83) (f64.const 0x0.00000000000a6p-1022) (f32.const 0x1.4800000000000p-142) (i64.const 162) (i32.const 160) (v128.const i64x2 78 78) (f64.const 0x0.000000000009cp-1022) (f32.const 0x1.3400000000000p-142) (i64.const 152) (i32.const 150) (v128.const i64x2 73 73) (f64.const 0x0.0000000000092p-1022) (f32.const 0x1.2000000000000p-142) (i64.const 142) (i32.const 140) (v128.const i64x2 68 68) (f64.const 0x0.0000000000088p-1022) (f32.const 0x1.0c00000000000p-142) (i64.const 132) (i32.const 130) (v128.const i64x2 63 63) (f64.const 0x0.000000000007ep-1022) (f32.const 0x1.f000000000000p-143) (i64.const 122) (i32.const 120) (v128.const i64x2 58 58) (f64.const 0x0.0000000000074p-1022) (f32.const 0x1.c800000000000p-143) (i64.const 112) (i32.const 110) (v128.const i64x2 53 53) (f64.const 0x0.000000000006ap-1022) (f32.const 0x1.a000000000000p-143) (i64.const 102) (i32.const 100) (v128.const i64x2 48 48) (f64.const 0x0.0000000000060p-1022) (f32.const 0x1.7800000000000p-143) (i64.const 92) (i32.const 90) (v128.const i64x2 43 43) (f64.const 0x0.0000000000056p-1022) (f32.const 0x1.5000000000000p-143) (i64.const 82) (i32.const 80) (v128.const i64x2 38 38) (f64.const 0x0.000000000004cp-1022) (f32.const 0x1.2800000000000p-143) (i64.const 72) (i32.const 70) (v128.const i64x2 33 33) (f64.const 0x0.0000000000042p-1022) (f32.const 0x1.0000000000000p-143) (i64.const 62) (i32.const 60) (v128.const i64x2 28 28) (f64.const 0x0.0000000000038p-1022) (f32.const 0x1.b000000000000p-144) (i64.const 52) (i32.const 50) (v128.const i64x2 23 23) (f64.const 0x0.000000000002ep-1022) (f32.const 0x1.6000000000000p-144) (i64.const 42) (i32.const 40) (v128.const i64x2 18 18) (f64.const 0x0.0000000000024p-1022) (f32.const 0x1.1000000000000p-144) (i64.const 32) (i32.const 30) (v128.const i64x2 13 13) (f64.const 0x0.000000000001ap-1022) (f32.const 0x1.8000000000000p-145) (i64.const 22) (i32.const 20) (v128.const i64x2 8 8) (f64.const 0x0.0000000000010p-1022) (f32.const 0x1.c000000000000p-146) (i64.const 12) (i32.const 10) (v128.const i64x2 3 3) (f64.const 0x0.0000000000006p-1022) (f32.const 0x1.0000000000000p-147) (i64.const 2) (i32.const 0))
(assert_return (invoke "call_many_consts_and_pick_last_vector") (v128.const i64x2 6872316419617283935 6872316419617283935))
