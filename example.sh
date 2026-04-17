#!/bin/zsh

wpath=./opt.wasm
wpath=./findzkana.wasm

ibench="./sample.d/heavy.txt"
ichunk="./sample.d/chunk.txt"

bin="./cmd/grep-zenkaku-katakana/grep-zenkaku-katakana"

test -x "${bin}" || exec env bname="${bin}" sh -c '
  echo native binary "${bname}" missing.
  exit 1
'

grep64zkana(){
  "${bin}" \
    -wasm-page-max 2 \
    -wasm-path "${wpath}" \
    -wasm-size-max 1024
}

input1(){
  seq 0xa1 0xbf |
    xargs printf 'e382%02x\n' |
    while read line; do
      echo $line | xxd -r -ps
      echo
    done
}

input2(){
  seq 0x80 0xbc |
    xargs printf 'e383%02x\n' |
    while read line; do
      echo $line | xxd -r -ps
      echo
    done
}

check(){
  input1 | grep64zkana | wc -l
  input2 | grep64zkana | wc -l
  
  input1 | LC_ALL=C grep -E $'\xE3\x82[\xA1-\xBF]|\xE3\x83[\x80-\xBC]' | wc -l
  input2 | LC_ALL=C grep -E $'\xE3\x82[\xA1-\xBF]|\xE3\x83[\x80-\xBC]' | wc -l
}

geninput(){
  echo generating input files...
  mkdir -p ./sample.d

  seq 1 127 |
    xargs printf '%02x' |
    xxd -r -ps |
    cat - <(echo) |
    dd of="${ichunk}" status=none

  cat "${ichunk}" "${ichunk}" > ./sample.d/t256

  cat ./sample.d/t256 ./sample.d/t256 > ./sample.d/t512
  cat ./sample.d/t512 ./sample.d/t512 > ./sample.d/t1k

  cat ./sample.d/t1k ./sample.d/t1k > ./sample.d/t2k
  cat ./sample.d/t2k ./sample.d/t2k > ./sample.d/t4k
  cat ./sample.d/t4k ./sample.d/t4k > ./sample.d/t8k
  cat ./sample.d/t8k ./sample.d/t8k > ./sample.d/t16k
  cat ./sample.d/t16k ./sample.d/t16k > ./sample.d/t32k
  cat ./sample.d/t32k ./sample.d/t32k > ./sample.d/t64k
  cat ./sample.d/t64k ./sample.d/t64k > ./sample.d/t128k
  cat ./sample.d/t128k ./sample.d/t128k > ./sample.d/t256k
  cat ./sample.d/t256k ./sample.d/t256k > ./sample.d/t512k
  cat ./sample.d/t512k ./sample.d/t512k > ./sample.d/1m

  cat ./sample.d/1m ./sample.d/1m ./sample.d/1m ./sample.d/1m > ./sample.d/4m
  cat ./sample.d/4m ./sample.d/4m ./sample.d/4m ./sample.d/4m > ./sample.d/16m

  cat ./sample.d/16m ./sample.d/16m > ./sample.d/32m
  cat ./sample.d/32m ./sample.d/32m > ./sample.d/64m
  cat ./sample.d/64m ./sample.d/64m > ./sample.d/128m
  cat ./sample.d/128m ./sample.d/128m > ./sample.d/256m
  cat ./sample.d/256m ./sample.d/256m > ./sample.d/512m
  cat ./sample.d/512m ./sample.d/512m > ./sample.d/1g

  cat ./sample.d/1g <(printf 'e382a1x\n' | xxd -r -ps) > "${ibench}"
}

bench_wasm(){
  time dd \
    if="${ibench}" \
    bs=1048576 \
    status=progress |
    grep64zkana |
    wc -l
}

bench_grep(){
  time dd \
    if="${ibench}" \
    bs=1048576 \
    status=progress |
    LC_ALL=C grep -E $'\xE3\x82[\xA1-\xBF]|\xE3\x83[\x80-\xBC]' |
    wc -l
}

test -f "${ibench}" || geninput

test -f "${ibench}" || exec sh -c '
  echo input txt missing.
  exit 1
'

#bench_grep
bench_wasm
