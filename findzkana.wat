(module

  (memory (export "memory") 1)

  (func $find_zkana_16 (param $ile v128) (result i32)
    (local $iv v128)

    ;; be -> le
    local.get $ile
    v128.const i64x2 0 0
    i8x16.shuffle 2 1 0 16  6 5 4 16  10 9 8 16  14 13 12 16
    local.set $iv

    ;; check 0xE382A1 ... 0xE382BF
    local.get $iv
    v128.const i32x4 0x00e382a1 0x00e382a1 0x00e382a1 0x00e382a1
    i32x4.ge_u

    local.get $iv
    v128.const i32x4 0x00e382bf 0x00e382bf 0x00e382bf 0x00e382bf
    i32x4.le_u
    v128.and

    ;; check 0xE38380 ... 0xE383BC
    local.get $iv
    v128.const i32x4 0xe38380 0xe38380 0xe38380 0xe38380
    i32x4.ge_u

    local.get $iv
    v128.const i32x4 0xe383bc 0xe383bc 0xe383bc 0xe383bc
    i32x4.le_u
    v128.and

    v128.or

    v128.any_true
  )

  (func $find_zkana_64 (export "find_zkana_64") (result i32)

    ;; check 0-15, 1-16, 2-17, 3-18
    i32.const 0
    v128.load offset=0
    call $find_zkana_16

    i32.const 0
    v128.load offset=1
    call $find_zkana_16
    i32.or

    i32.const 0
    v128.load offset=2
    call $find_zkana_16
    i32.or

    i32.const 0
    v128.load offset=3
    call $find_zkana_16
    i32.or

    ;; check 16-31, 17-32, 18-33, 19-34
    i32.const 16
    v128.load offset=0
    call $find_zkana_16
    i32.or

    i32.const 16
    v128.load offset=1
    call $find_zkana_16
    i32.or

    i32.const 16
    v128.load offset=2
    call $find_zkana_16
    i32.or

    i32.const 16
    v128.load offset=3
    call $find_zkana_16
    i32.or

    ;; check 32-47, 33-48, 34-49, 35-50
    i32.const 32
    v128.load offset=0
    call $find_zkana_16
    i32.or

    i32.const 32
    v128.load offset=1
    call $find_zkana_16
    i32.or

    i32.const 32
    v128.load offset=2
    call $find_zkana_16
    i32.or

    i32.const 32
    v128.load offset=3
    call $find_zkana_16
    i32.or

    ;; check 48-63, 49-64, 50-65, 51-66
    i32.const 48
    v128.load offset=0
    call $find_zkana_16
    i32.or

    i32.const 48
    v128.load offset=1
    call $find_zkana_16
    i32.or

    i32.const 48
    v128.load offset=2
    call $find_zkana_16
    i32.or

    i32.const 48
    v128.load offset=3
    call $find_zkana_16
    i32.or

  )

)
