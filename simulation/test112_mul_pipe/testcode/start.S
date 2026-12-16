/*
 * test112_mul_pipe: CPU7B pipelined multiplier (mul, c7bexu).
 *
 * The multiplier has a 2-cycle stall: the operands are captured at the end
 * of E, the partial products are registered one cycle later, and the result
 * is valid in rd_data_m two cycles after E. These checks cover:
 *   - mul.w / mulh.w / mulh.wu with signed, unsigned and corner operands
 *   - a result consumed immediately by ALU, branch, store and load-address
 *   - dependent mul chains (mul -> mul forwarding)
 *   - independent back-to-back multiplies
 *   - load -> mul, mul followed by load
 *   - instructions after a mul execute exactly once, and mul followed by a
 *     taken branch
 *
 * On success r5 = 0x5a; on failure r5 is the number of the failing check.
 * The marker store to 0x1c007ff0 ends the testbench.
 */
    .text
    .globl _start
_start:
    li.w    $sp, 0x1c002000

    li.w    $r3, 0x00000003
    li.w    $r4, 0x00000005
    mul.w   $r7, $r3, $r4
    li.w    $r22, 0x0000000f
    bne     $r7, $r22, fail1
    li.w    $r3, 0xfffffff9
    li.w    $r4, 0x00000009
    mul.w   $r7, $r3, $r4
    li.w    $r22, 0xffffffc1
    bne     $r7, $r22, fail2
    li.w    $r3, 0x12345678
    li.w    $r4, 0x9abcdef0
    mul.w   $r7, $r3, $r4
    li.w    $r22, 0x242d2080
    bne     $r7, $r22, fail3
    li.w    $r3, 0xffffffff
    li.w    $r4, 0xffffffff
    mulh.w  $r7, $r3, $r4
    li.w    $r22, 0x00000000
    bne     $r7, $r22, fail4
    li.w    $r3, 0x80000000
    li.w    $r4, 0x7fffffff
    mulh.w  $r7, $r3, $r4
    li.w    $r22, 0xc0000000
    bne     $r7, $r22, fail5
    li.w    $r3, 0x12345678
    li.w    $r4, 0x9abcdef0
    mulh.w  $r7, $r3, $r4
    li.w    $r22, 0xf8cc93d6
    bne     $r7, $r22, fail6
    li.w    $r3, 0xffffffff
    li.w    $r4, 0xffffffff
    mulh.wu $r7, $r3, $r4
    li.w    $r22, 0xfffffffe
    bne     $r7, $r22, fail7
    li.w    $r3, 0x12345678
    li.w    $r4, 0x9abcdef0
    mulh.wu $r7, $r3, $r4
    li.w    $r22, 0x0b00ea4e
    bne     $r7, $r22, fail8
    li.w    $r3, 0x80000000
    li.w    $r4, 0x80000000
    mulh.w  $r7, $r3, $r4
    li.w    $r22, 0x40000000
    bne     $r7, $r22, fail9
    li.w    $r3, 0x80000000
    li.w    $r4, 0xffffffff
    mul.w   $r7, $r3, $r4
    li.w    $r22, 0x80000000
    bne     $r7, $r22, fail10
    li.w    $r3, 0x0000000d
    li.w    $r4, 0x00000011
    mul.w   $r7, $r3, $r4
    addi.w  $r7, $r7, 5
    li.w    $r22, 0x000000e2
    bne     $r7, $r22, fail11
    li.w    $r3, 0x0000000b
    li.w    $r4, 0x0000000d
    mul.w   $r7, $r3, $r4
    add.w   $r8, $r7, $r7
    li.w    $r22, 0x0000011e
    bne     $r8, $r22, fail12
    li.w    $r3, 0x00000002
    li.w    $r4, 0x00000003
    li.w    $r6, 0x00000004
    li.w    $r9, 0x00000005
    mul.w   $r7, $r3, $r4
    mul.w   $r8, $r7, $r6
    mul.w   $r10, $r8, $r9
    li.w    $r22, 0x00000078
    bne     $r10, $r22, fail13
    li.w    $r3, 0x00000006
    li.w    $r4, 0x00000007
    li.w    $r11, 0xffffffff
    li.w    $r12, 0x80000000
    li.w    $r13, 0x7fffffff
    mul.w   $r7, $r3, $r4
    mulh.wu $r8, $r11, $r11
    mulh.w  $r9, $r12, $r13
    add.w   $r10, $r7, $r8
    add.w   $r10, $r10, $r9
    li.w    $r22, 0xc0000028
    bne     $r10, $r22, fail14
    li.w    $r11, 0x1c001000
    li.w    $r7, 0x0badf00d
    st.w    $r7, $r11, 0
    li.w    $r9, 0x00000011
    ld.w    $r7, $r11, 0
    mul.w   $r8, $r7, $r9
    li.w    $r22, 0xc68cf0dd
    bne     $r8, $r22, fail15
    ld.w    $r7, $r11, 0
    mulh.wu $r8, $r7, $r9
    li.w    $r22, 0x00000000
    bne     $r8, $r22, fail16
    li.w    $r3, 0x00010001
    li.w    $r4, 0x00010001
    li.w    $r9, 0x00020001
    mul.w   $r7, $r3, $r4
    st.w    $r7, $r11, 4
    ld.w    $r8, $r11, 4
    li.w    $r22, 0x00020001
    bne     $r8, $r22, fail17
    li.w    $r3, 0xfffffffd
    li.w    $r4, 0x00000007
    mul.w   $r7, $r3, $r4
    blt     $r7, $r0, t18_taken
    b       fail18
t18_taken:
    mul.w   $r7, $r0, $r4
    beq     $r7, $r0, t18_zero
    b       fail18
t18_zero:
    li.w    $r11, 0x1c001010
    li.w    $r7, 0x0000000a
    st.w    $r7, $r11, 0
    li.w    $r7, 0x00000014
    st.w    $r7, $r11, 4
    li.w    $r7, 0x0000001e
    st.w    $r7, $r11, 8
    li.w    $r7, 0x00000028
    st.w    $r7, $r11, 12
    li.w    $r3, 0x00000002
    li.w    $r4, 0x00000004
    mul.w   $r7, $r3, $r4
    add.w   $r7, $r11, $r7
    ld.w    $r8, $r7, 0
    li.w    $r22, 0x0000001e
    bne     $r8, $r22, fail19
    li.w    $r3, 0xffffffff
    mul.w   $r7, $r0, $r3
    mulh.w  $r8, $r0, $r3
    or      $r9, $r7, $r8
    li.w    $r22, 0x00000000
    bne     $r9, $r22, fail20
    li.w    $r15, 0x00000000
    li.w    $r3, 0x00001234
    li.w    $r4, 0x00005678
    mul.w   $r7, $r3, $r4
    addi.w  $r15, $r15, 1
    addi.w  $r15, $r15, 1
    addi.w  $r15, $r15, 1
    li.w    $r22, 0x06260060
    bne     $r7, $r22, fail21
    li.w    $r22, 0x00000003
    bne     $r15, $r22, fail22
    li.w    $r3, 0x00000007
    li.w    $r4, 0x00000009
    mul.w   $r7, $r3, $r4
    b       t23_after
    b       fail23
t23_after:
    addi.w  $r8, $r7, 0
    li.w    $r22, 0x0000003f
    bne     $r8, $r22, fail24
    li.w    $r3, 0x0000000c
    li.w    $r4, 0x0000000c
    mul.w   $r7, $r3, $r4
    addi.w  $r8, $r0, 1
    add.w   $r9, $r7, $r8
    li.w    $r22, 0x00000091
    bne     $r9, $r22, fail25
    li.w    $r3, 0x7fffffff
    li.w    $r4, 0x7fffffff
    mul.w   $r7, $r3, $r4
    mulh.w  $r8, $r3, $r4
    li.w    $r22, 0x00000001
    bne     $r7, $r22, fail26
    li.w    $r22, 0x3fffffff
    bne     $r8, $r22, fail27
    li.w    $r11, 0x1c001000
    li.w    $r9, 0x00000055
    st.w    $r9, $r11, 8
    li.w    $r3, 0x00000005
    li.w    $r4, 0x00000006
    mul.w   $r7, $r3, $r4
    ld.w    $r8, $r11, 8
    add.w   $r10, $r7, $r8
    li.w    $r22, 0x00000073
    bne     $r10, $r22, fail28
    li.w    $r3, 0xffffffff
    li.w    $r4, 0x12345678
    mul.w   $r7, $r3, $r4
    st.w    $r7, $r11, 12
    ld.w    $r8, $r11, 12
    li.w    $r22, 0xedcba988
    bne     $r8, $r22, fail29
    li.w    $r3, 0x00000007
    li.w    $r4, 0x00000007
    mul.w   $r7, $r3, $r4
    mul.w   $r8, $r7, $r7
    li.w    $r22, 0x00000961
    bne     $r8, $r22, fail30

    ori     $r5, $r0, 0x5a
    b       done

fail1:
    ori     $r5, $r0, 1
    b       done
fail2:
    ori     $r5, $r0, 2
    b       done
fail3:
    ori     $r5, $r0, 3
    b       done
fail4:
    ori     $r5, $r0, 4
    b       done
fail5:
    ori     $r5, $r0, 5
    b       done
fail6:
    ori     $r5, $r0, 6
    b       done
fail7:
    ori     $r5, $r0, 7
    b       done
fail8:
    ori     $r5, $r0, 8
    b       done
fail9:
    ori     $r5, $r0, 9
    b       done
fail10:
    ori     $r5, $r0, 10
    b       done
fail11:
    ori     $r5, $r0, 11
    b       done
fail12:
    ori     $r5, $r0, 12
    b       done
fail13:
    ori     $r5, $r0, 13
    b       done
fail14:
    ori     $r5, $r0, 14
    b       done
fail15:
    ori     $r5, $r0, 15
    b       done
fail16:
    ori     $r5, $r0, 16
    b       done
fail17:
    ori     $r5, $r0, 17
    b       done
fail18:
    ori     $r5, $r0, 18
    b       done
fail19:
    ori     $r5, $r0, 19
    b       done
fail20:
    ori     $r5, $r0, 20
    b       done
fail21:
    ori     $r5, $r0, 21
    b       done
fail22:
    ori     $r5, $r0, 22
    b       done
fail23:
    ori     $r5, $r0, 23
    b       done
fail24:
    ori     $r5, $r0, 24
    b       done
fail25:
    ori     $r5, $r0, 25
    b       done
fail26:
    ori     $r5, $r0, 26
    b       done
fail27:
    ori     $r5, $r0, 27
    b       done
fail28:
    ori     $r5, $r0, 28
    b       done
fail29:
    ori     $r5, $r0, 29
    b       done
fail30:
    ori     $r5, $r0, 30
    b       done

done:
    /* marker store, watched by the testbench */
    li.w    $r11, 0x1c007ff0
    st.w    $r5, $r11, 0
4:
    addi.w  $r20, $r20, 1
    b       4b
