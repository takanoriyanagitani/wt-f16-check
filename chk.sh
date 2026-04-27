#!/bin/zsh

wsm="./f16chk.wasm"

wrun(){
  local fname
  local input
  fname=$1
  input=$2
  readonly fname
  readonly input

  wasmer \
    run \
    --invoke "${fname}" \
    "${wsm}" \
    "${input}"
}

echo check infinity
wrun is_infinity $(( 0x7c00 ))
wrun is_infinity $(( 0xfc00 ))
wrun is_infinity $(( 0x0000 ))
wrun is_infinity $(( 0x3555 ))
echo

echo check positive infinity
wrun is_positive_infinity $(( 0x7c00 ))
wrun is_positive_infinity $(( 0xfc00 ))
wrun is_positive_infinity $(( 0x0000 ))
wrun is_positive_infinity $(( 0x3555 ))
echo

echo check negative infinity
wrun is_negative_infinity $(( 0x7c00 ))
wrun is_negative_infinity $(( 0xfc00 ))
wrun is_negative_infinity $(( 0x0000 ))
wrun is_negative_infinity $(( 0x3555 ))
echo

echo check nan
wrun is_nan $(( 0x0000 ))
wrun is_nan $(( 0x0400 ))
wrun is_nan $(( 0x3555 ))
wrun is_nan $(( 0x3bff ))
wrun is_nan $(( 0x3c00 ))
wrun is_nan $(( 0x3c01 ))
wrun is_nan $(( 0x67ff ))
wrun is_nan $(( 0x7bff ))
wrun is_nan $(( 0x8000 ))
wrun is_nan $(( 0xc000 ))
wrun is_nan $(( 0b0111_1111_1000_0000 ))
wrun is_nan $(( 0b0111_1100_0000_0000 ))
echo

echo check non-finite
wrun is_non_finite $(( 0x0000 ))
wrun is_non_finite $(( 0xfc00 ))
wrun is_non_finite $(( 0x7c00 ))
wrun is_non_finite $(( 0b0111_1111_1000_0000 ))
wrun is_non_finite $(( 0b0111_1100_0000_0000 ))
echo

echo check non-finite swar
wrun contains_non_finite4x $(( 0x0000_0000_0000_0000 ))
wrun contains_non_finite4x $(( 0x7c00_0000_0000_0000 ))
wrun contains_non_finite4x $(( 0x0000_7c00_0000_0000 ))
wrun contains_non_finite4x $(( 0x0000_0000_7c00_0000 ))
wrun contains_non_finite4x $(( 0x0000_0000_0000_7c00 ))
wrun contains_non_finite4x $(( 0x7c00_7c00_7c00_7c00 ))
echo
