/*
 * test109: asynchronous write error of a buffered store (STB_BUFFER=1)
 *
 * PG mode with two direct map windows, both MAT=CC (buffered stores):
 *   DMW0  VA 0x0000_0000-0x1fff_ffff -> PA same   (code, SRAM at 0x10000)
 *   DMW1  VA 0x6000_0000-0x7fff_ffff -> PA same   (0x7000_0000 is unmapped)
 *
 * The store to 0x7000_0000 finishes at once (it is buffered); its AXI
 * write gets a decode error later. That must not raise a synchronous
 * exception. It raises the STB error interrupt (ESTAT.IS bit 5, ECFG.LIE
 * bit 5) instead, while the following load and store run normally.
 *
 * The handler checks:
 *   ESTAT.Ecode = 0 (interrupt), ESTAT.IS bit 5 = 1
 *   STBERR (0x102) = 1 (error, no overflow)
 *   STBEVA (0x103) = 0x7000_0000
 *   writing STBERR bit 0 clears it, and ESTAT.IS bit 5 drops
 * and sets r5 = 0x5a. The main path checks the load after the failed
 * store (r11 = 0x77) and that the handler ran exactly once (r9 = 1).
 *
 * The test bench stops at "done" and checks r5 = 0x5a, r9 = 1, r11 = 0x77.
 */
    .text
    .globl _start
_start:
    /* EENTRY = handler (0x1c000100) */
    lu12i.w $r6, 0x1c000
    ori     $r6, $r6, 0x100
    csrwr   $r6, 0xc

    /* DMW0 = VSEG 0, PSEG 0, MAT=CC, PLV0 */
    ori     $r6, $r0, 0x11
    csrwr   $r6, 0x180
    /* DMW1 = VSEG 3, PSEG 3, MAT=CC, PLV0 */
    lu12i.w $r6, 0x66000
    ori     $r6, $r6, 0x11
    csrwr   $r6, 0x181

    /* ECFG.LIE: only the STB error (bit 5) */
    ori     $r6, $r0, 0x20
    csrwr   $r6, 0x4

    addi.w  $r5, $r0, 0         /* result */
    addi.w  $r9, $r0, 0         /* handler count */
    addi.w  $r11, $r0, 0        /* load result */

    /* CRMD = PG | IE, PLV0 */
    ori     $r6, $r0, 0x14
    csrwr   $r6, 0x0

    /* the failing store, buffered */
    lu12i.w $r8, 0x70000        /* 0x7000_0000, unmapped */
    ori     $r7, $r0, 0x77
    st.w    $r7, $r8, 0

    /* the pipeline goes on: store and load to SRAM (PA 0x10000) */
    lu12i.w $r10, 0x10
    st.w    $r7, $r10, 0
    ld.w    $r11, $r10, 0

    /* wait for the interrupt */
    ori     $r12, $r0, 200
wait:
    addi.w  $r12, $r12, -1
    bne     $r12, $r0, wait

    /* main path checks: load value, handler ran exactly once */
    ori     $r13, $r0, 0x77
    bne     $r11, $r13, fail
    ori     $r13, $r0, 1
    bne     $r9, $r13, fail
    b       done
fail:
    addi.w  $r5, $r0, 0
done:
    b       done

/* -------------------------------------------------------------------- */
    .org    0x100
handler:
    addi.w  $r9, $r9, 1

    /* ESTAT: Ecode = 0, IS bit 5 */
    csrrd   $r12, 0x5
    srli.w  $r13, $r12, 16
    andi    $r13, $r13, 0x3f
    bne     $r13, $r0, h_fail
    srli.w  $r13, $r12, 5
    andi    $r13, $r13, 1
    beq     $r13, $r0, h_fail

    /* STBERR = 1 (E, no overflow) */
    csrrd   $r12, 0x102
    ori     $r13, $r0, 1
    bne     $r12, $r13, h_fail

    /* STBEVA = 0x7000_0000 */
    csrrd   $r12, 0x103
    lu12i.w $r13, 0x70000
    bne     $r12, $r13, h_fail

    /* clear, then STBERR and ESTAT.IS bit 5 are 0 */
    ori     $r12, $r0, 1
    csrwr   $r12, 0x102
    csrrd   $r12, 0x102
    bne     $r12, $r0, h_fail
    csrrd   $r12, 0x5
    srli.w  $r13, $r12, 5
    andi    $r13, $r13, 1
    bne     $r13, $r0, h_fail

    addi.w  $r5, $r0, 0x5a
    ertn
h_fail:
    addi.w  $r5, $r0, 0
    ertn
