/*
 * test110_stb_ld_fwd: load forwarding from the store buffer (STB)
 *
 * PG mode with two direct map windows, both MAT=CC (buffered stores):
 *   DMW0  VA 0x0000_0000-0x1fff_ffff -> PA same   (code, SRAM at 0x10000)
 *   DMW1  VA 0x6000_0000-0x7fff_ffff -> PA same   (not used)
 *
 * One store, then an immediate load of the same address:
 *
 *   ST 0x10004 <- 0xDEADBEEF     (enters the STB, B response still pending)
 *   LD 0x10004                   (must hit the STB and be forwarded)
 *
 * The STB entry is still resident when the load issues (its B response has
 * not come back), so the load has to be served by
 *   stb_lsu_ld_hit_ls2 / stb_lsu_ld_fwd_ls2 / stb_lsu_ld_data_ls2.
 * If forwarding is broken, the load reaches the BIU before the store has
 * been written and reads the untouched SRAM value (0x00000000) -> fail.
 *
 * The test bench stops at "done" and checks
 *   r5  = 0x5a (pass) or 0 (fail)
 *   r9  = 1 (forwarding sub-test ran)
 *   r11 = 0xDEADBEEF (forwarded load result)
 */
    .text
    .globl _start
_start:
    /* DMW0 = VSEG 0, PSEG 0, MAT=CC, PLV0 */
    ori     $r6, $r0, 0x11
    csrwr   $r6, 0x180
    /* DMW1 = VSEG 3, PSEG 3, MAT=CC, PLV0 */
    lu12i.w $r6, 0x66000
    ori     $r6, $r6, 0x11
    csrwr   $r6, 0x181

    /* ECFG.LIE = 0, no interrupts needed for this test */
    ori     $r6, $r0, 0
    csrwr   $r6, 0x4

    addi.w  $r5,  $r0, 0        /* result */
    addi.w  $r9,  $r0, 0        /* sub-test pass count */
    addi.w  $r11, $r0, 0        /* load value */

    /* CRMD = PG | IE, PLV0 */
    ori     $r6, $r0, 0x14
    csrwr   $r6, 0x0

    /* ============================================================
     * STB hit: ST a new value, LD from the same address right away.
     * Must forward 0xDEADBEEF from the STB, not read SRAM (still 0).
     * ============================================================ */
    lu12i.w $r10, 0x10
    ori     $r10, $r10, 4       /* r10 = 0x0001_0004 */
    lu12i.w $r7,  -0x21525      /* r7  = 0xDEADB000 (si20 = 0xDEADB) */
    ori     $r7,  $r7, 0xEEF    /* r7  = 0xDEADBEEF */

    st.w    $r7, $r10, 0        /* buffered store, enters the STB */
    ld.w    $r11, $r10, 0       /* immediate load, must hit the STB */
    bne     $r11, $r7, fail
    addi.w  $r9, $r9, 1

    /* ---- pass ---- */
    addi.w  $r5, $r0, 0x5a
    b       done

fail:
    addi.w  $r5, $r0, 0
done:
    b       done
