object "Account" {
  code {
    function root(p) -> r {
        for { let i := 0 } lt(i, 16) { i := add(i, 1) } {
          let e := add(p, mul(i, 96))
          let l := 0
          if mload(e) {
            mstore8(0, 0x00) mstore(1, i) mstore(0x21, mload(e)) mstore(0x41, mload(add(e, 32))) mstore(0x61, mload(add(e, 64)))
            l := keccak256(0, 129)
          }
          mstore(add(0x1000, mul(i, 32)), l)
        }
        for { let n := 16 } gt(n, 1) { n := div(n, 2) } {
          for { let i := 0 } lt(i, n) { i := add(i, 2) } {
            mstore8(0, 0x01)
            mstore(1, mload(add(0x1000, mul(i, 32))))
            mstore(0x21, mload(add(0x1000, mul(add(i, 1), 32))))
            mstore(add(0x1000, mul(div(i, 2), 32)), keccak256(0, 65))
          }
        }
        r := mload(0x1000)
      }
    codecopy(0x200, sub(codesize(), 64), 64)
    mstore(0x240, 0)
    if shr(160, mload(0x200)) { revert(0, 0) }
    if iszero(mload(0x200)) { revert(0, 0) }
    if iszero(mload(0x220)) { revert(0, 0) }
    sstore(0x5ab3c277557d7353ae8557d3c633a0502b299ef17e1339036ea491cbf586c900, root(0x200))
    datacopy(0, dataoffset("runtime"), datasize("runtime"))
    return(0, datasize("runtime"))
  }
  object "runtime" {
    code {
      function root(p) -> r {
        for { let i := 0 } lt(i, 16) { i := add(i, 1) } {
          let e := add(p, mul(i, 96))
          let l := 0
          if mload(e) {
            mstore8(0, 0x00) mstore(1, i) mstore(0x21, mload(e)) mstore(0x41, mload(add(e, 32))) mstore(0x61, mload(add(e, 64)))
            l := keccak256(0, 129)
          }
          mstore(add(0x1000, mul(i, 32)), l)
        }
        for { let n := 16 } gt(n, 1) { n := div(n, 2) } {
          for { let i := 0 } lt(i, n) { i := add(i, 2) } {
            mstore8(0, 0x01)
            mstore(1, mload(add(0x1000, mul(i, 32))))
            mstore(0x21, mload(add(0x1000, mul(add(i, 1), 32))))
            mstore(add(0x1000, mul(div(i, 2), 32)), keccak256(0, 65))
          }
        }
        r := mload(0x1000)
      }
      if iszero(calldatasize()) { stop() }
      switch shr(224, calldataload(0))
      case 0x82df4962 {
        let id := calldataload(4)
        let verifier := calldataload(36)
        let key := calldataload(68)
        let flags := calldataload(100)
        if iszero(verifier) { revert(0, 0) }
        mstore8(0, 0x00) mstore(1, id) mstore(0x21, verifier) mstore(0x41, key) mstore(0x61, flags)
        let node := keccak256(0, 129)
        for { let k := 0 } lt(k, 4) { k := add(k, 1) } {
          let sib := calldataload(add(132, mul(k, 32)))
          mstore8(0, 0x01)
          switch and(shr(k, id), 1)
          case 0 { mstore(1, node) mstore(0x21, sib) }
          default { mstore(1, sib) mstore(0x21, node) }
          node := keccak256(0, 65)
        }
        if iszero(eq(node, sload(0x5ab3c277557d7353ae8557d3c633a0502b299ef17e1339036ea491cbf586c900))) { revert(0, 0) }
        if iszero(verbatim_3i_1o(hex"b4", verifier, key, verbatim_1i_1o(hex"b0", 0x08))) { revert(0, 0) }
        if and(flags, 1) {
          let sender := verbatim_1i_1o(hex"b0", 0x02)
          let frames := verbatim_1i_1o(hex"b0", 0x09)
          for { let i := 0 } lt(i, frames) { i := add(i, 1) } {
            if and(eq(verbatim_2i_1o(hex"b3", i, 0x02), 2), eq(verbatim_2i_1o(hex"b3", i, 0x00), sender)) { revert(0, 0) }
          }
        }
        verbatim_3i_0o(hex"aa", 0, 0, verbatim_2i_1o(hex"b3", verbatim_1i_1o(hex"b0", 0x0a), 0x06))
      }
      case 0x52ecebbb {
        if iszero(eq(caller(), address())) { revert(0, 0) }
        if lt(calldatasize(), 1540) { revert(0, 0) }
        calldatacopy(0x200, 4, 1536)
        let manager := 0
        for { let i := 0 } lt(i, 16) { i := add(i, 1) } {
          let e := add(0x200, mul(i, 96))
          let v := mload(e)
          let k := mload(add(e, 32))
          let f := mload(add(e, 64))
          if shr(160, v) { revert(0, 0) }
          switch v
          case 0 { if or(k, f) { revert(0, 0) } }
          default {
            if iszero(k) { revert(0, 0) }
            if gt(f, 1) { revert(0, 0) }
            if iszero(f) { manager := 1 }
          }
        }
        if iszero(manager) { revert(0, 0) }
        let next := root(0x200)
        let changed := iszero(eq(next, sload(0x5ab3c277557d7353ae8557d3c633a0502b299ef17e1339036ea491cbf586c900)))
        sstore(0x5ab3c277557d7353ae8557d3c633a0502b299ef17e1339036ea491cbf586c900, next)
        log1(0x200, 1536, 0xf93c705544e8fa3d94261a1517ac57bd03e921836fe665f74e5263cd487b9a62)
        if changed { log2(0, 0, 0xb06c6c6d281c73dffabcd158f5eb66251a3124ac551dd9efe8897d6b24f76aae, next) }
        stop()
      }
      case 0xce74c10b {
        mstore(0, sload(0x5ab3c277557d7353ae8557d3c633a0502b299ef17e1339036ea491cbf586c900))
        mstore(32, 0xd57d8ea8a9c7e0985d8cc400e0b7162f086f57e9b994099a71b0844e7b682b62)
        return(0, 64)
      }
      default { revert(0, 0) }
    }
  }
}
