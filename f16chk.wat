(module

  (func $is_infinity (export "is_infinity") (param $half i32) (result i32)
    ;; ignore the sign bit
    local.get $half
    i32.const 0x7fff
    i32.and

    i32.const 0x7C00
    i32.eq
  )

  (func $is_positive_infinity (export "is_positive_infinity") (param $half i32) (result i32)
    local.get $half
    i32.const 0x7C00
    i32.eq
  )

  (func $is_negative_infinity (export "is_negative_infinity") (param $half i32) (result i32)
    local.get $half
    i32.const 0xFC00
    i32.eq
  )

  (func $is_nan (export "is_nan") (param $half i32) (result i32)
    ;; ignore the sign bit
    local.get $half
    i32.const 0x7FFF
    i32.and

    i32.const 0x7C00
    i32.gt_u
  )

  (func $is_non_finite (export "is_non_finite") (param $half i32) (result i32)
    ;; ignore the sign bit
    local.get $half
    i32.const 0x7FFF
    i32.and

    i32.const 0x7C00
    i32.ge_u
  )

  (func $contains_non_finite4x (export "contains_non_finite4x") (param $half4x i64) (result i32)
    ;; abs
    local.get $half4x
    i64.const 0x7fff_7fff_7fff_7fff
    i64.and

    i64.const 0x0400_0400_0400_0400
    i64.add

    ;; extract the sign bit
    i64.const 0x8000_8000_8000_8000
    i64.and

    i64.const 0
    i64.ne
  )

)
