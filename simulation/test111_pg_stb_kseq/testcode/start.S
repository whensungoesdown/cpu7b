/*
 * test111_pg_stb_kseq: store buffer in PG mode, Linux early-boot sequence.
 *
 * The kernel runs from the DMW0 window with MAT=CC (buffered stores) after
 * it enables PG.  This test mirrors that setup:
 *   - DMW0: VA 0x0000_0000-0x1fff_ffff -> PA same, MAT=CC, PLV0 (code/data)
 *   - DMW1: VA 0x8000_0000-0x9fff_ffff -> PA same, MAT=SUC, PLV0 (device)
 *   - PG on, PLV0, IE=0
 *
 * Checks:
 *   1. SUC device stores with DBAR after each, then a device load
 *   2. 64 CC word stores, stack spills, 64 loads summed
 *   3. byte load forwarded from a word store
 *   4. word store + byte store to the same word, word load
 *   5. younger byte store does not cover the loaded byte, older word does
 *   6. interleaved CC stores with SUC device stores/loads
 *   7. the last CC store is visible
 *
 * On success r5 = 0x5a; on failure r5 = 1..5 identifies the check.
 * The marker store to 0x1c007ff0 ends the testbench.
 */
    .text
    .globl _start
_start:
    li.w    $sp, 0x1c002000

    /* DMW0: VSEG 0, PSEG 0, MAT=CC, PLV0 */
    li.w    $r6, 0x00000011
    csrwr   $r6, 0x180
    /* DMW1: VSEG 4 (0x8000_0000), PSEG 0, MAT=SUC, PLV0 */
    li.w    $r6, 0x80000001
    csrwr   $r6, 0x181
    /* no interrupts */
    ori     $r6, $r0, 0
    csrwr   $r6, 0x4
    /* enable PG, DA=0, PLV0, IE=0 */
    li.w    $r6, 0x00000010
    csrwr   $r6, 0x0

    /* ---- strongly-ordered device stores, DBAR after each, then a load ---- */
    li.w    $r10, 0x80020000
    ori     $r8,  $r10, 4

    ori     $r7, $r0, 0x41
    st.w    $r7, $r10, 0
    dbar    0
    ori     $r7, $r0, 0x42
    st.w    $r7, $r10, 0
    dbar    0
    ori     $r7, $r0, 0x43
    st.w    $r7, $r10, 0
    dbar    0

    ld.w    $r9, $r8, 0
    ori     $r7, $r0, 0x4c
    st.w    $r7, $r10, 0
    dbar    0
    ori     $r7, $r0, 0x5a
    st.w    $r7, $r10, 0
    dbar    0

    /* ---- 64 CC word stores, stack spills, 64 loads summed ---- */
    li.w    $r11, 0x1c001000
    ori     $r12, $r0, 0
    ori     $r13, $r0, 0x40
1:
    st.w    $r12, $r11, 0
    addi.w  $r11, $r11, 4
    addi.w  $r12, $r12, 1
    bne     $r12, $r13, 1b

    bl      myfunc

    li.w    $r11, 0x1c001000
    ori     $r12, $r0, 0
    ori     $r14, $r0, 0
2:
    ld.w    $r15, $r11, 0
    add.w   $r14, $r14, $r15
    addi.w  $r11, $r11, 4
    addi.w  $r12, $r12, 1
    bne     $r12, $r13, 2b
    li.w    $r16, 0x7e0
    bne     $r14, $r16, fail1

    /* ---- byte load forwarded from a word store ---- */
    li.w    $r11, 0x1c001200
    li.w    $r17, 0x11223344
    st.w    $r17, $r11, 0
    ld.bu   $r18, $r11, 2
    ori     $r19, $r0, 0x22
    bne     $r18, $r19, fail2

    /* ---- word store + byte store to the same word, word load ---- */
    li.w    $r11, 0x1c001300
    li.w    $r17, 0x11223344
    st.w    $r17, $r11, 0
    ori     $r17, $r0, 0xaa
    st.b    $r17, $r11, 0
    ld.w    $r18, $r11, 0
    li.w    $r19, 0x112233aa
    bne     $r18, $r19, fail3

    /* ---- younger byte store does not cover byte 2; older word does ---- */
    li.w    $r11, 0x1c001400
    li.w    $r17, 0x11223344
    st.w    $r17, $r11, 0
    ori     $r17, $r0, 0xaa
    st.b    $r17, $r11, 0
    ld.bu   $r18, $r11, 2
    ori     $r19, $r0, 0x22
    bne     $r18, $r19, fail4

    /* ---- interleaved CC stores, SUC device stores and device loads ---- */
    li.w    $r11, 0x1c001500
    ori     $r12, $r0, 0
    ori     $r13, $r0, 0x40
3:
    st.w    $r12, $r11, 0
    st.w    $r12, $r10, 0
    ld.w    $r17, $r8, 0
    addi.w  $r11, $r11, 4
    addi.w  $r12, $r12, 1
    bne     $r12, $r13, 3b
    dbar    0

    /* ---- last CC store must be visible ---- */
    li.w    $r11, 0x1c0015fc
    ld.w    $r18, $r11, 0
    ori     $r19, $r0, 0x3f
    bne     $r18, $r19, fail5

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

done:
    /* marker store, watched by the testbench */
    li.w    $r11, 0x1c007ff0
    st.w    $r5, $r11, 0
4:
    addi.w  $r20, $r20, 1
    b       4b

myfunc:
    addi.w  $sp, $sp, -16
    st.w    $ra, $sp, 12
    st.w    $s0, $sp, 8
    st.w    $s1, $sp, 4
    ld.w    $s0, $sp, 8
    ld.w    $s1, $sp, 4
    ld.w    $ra, $sp, 12
    addi.w  $sp, $sp, 16
    jirl    $zero, $ra, 0
