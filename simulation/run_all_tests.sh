#!/bin/bash
echo run tests
echo

cd test0
echo "test0"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test1_ld.w
echo "test1_ld.w"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test1_1_ld.w
echo "test1_1_ld.w"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test1_2_add_ld.w
echo "test1_2_add_ld.w"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test3_st.w
echo "test3_st.w"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..



cd test3_1_st.w
echo "test3_1_st.w"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..



cd test4_beq
echo "test4_beq"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test5_jirl
echo "test5_jirl"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test6_beq_testbyp
echo "test6_beq_testbyp"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..






cd test8_mulw
echo "test8_mulw"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test9_mulhwu
echo "test9_mulhwu"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test10_mulhw
echo "test10_mulhw"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test11_csrrd
echo "test11_csrrd"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test12_csrwr
echo "test12_csrwr"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test13_csrxchg
echo "test13_csrxchg"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test14_csr_crmd
echo "test14_csr_crmd"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test15_csr_prmd
echo "test15_csr_prmd"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test16_ale_exception
echo "test16_ale_exception"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test17_exception_crmd_prmd
echo "test17_exception_crmd_prmd"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test18_csr_badv
echo "test18_csr_badv"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test19_csr_tcfg
echo "test19_csr_tcfg"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test20_csr_tcfg_periodic
echo "test20_csr_tcfg_periodic"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test21_timer_intr_right_after_branch
echo "test21_timer_intr_right_after_branch"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test22_timer_intr_on_pipeline_bubble
echo "test22_timer_intr_on_pipeline_bubble"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test23_lsu_stall_ifu_at_e
echo "test23_lsu_stall_ifu_at_e"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test24_beq_ld.w
echo "test24_beq_ld.w"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test25_lsu_stall
echo "test25_lsu_stall"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test26_illinstr_exception
echo "test26_illinstr_exception"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test27_estat
echo "test27_estat"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test28_ld.b.bu.h.hu
echo "test28_ld.b.bu.h.hu"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test29_st.b.h
echo "test29_st.b.h"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test30_ext_intr
echo "test30_ext_intr"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test31_andi
echo "test31_andi"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test32_ext_intr_during_ld
echo "test32_ext_intr_during_ld"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test33_icache_smoke
echo "test33_icache_smoke"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test34_ext_intr_on_branch
echo "test34_ext_intr_on_branch"
if ./simulate.sh | grep PASS; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test35_ext_intr_random
echo "test35_ext_intr_random"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test36_ext_intr_on_alu_inst_random
echo "test36_ext_intr_on_alu_inst_random"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test37_ext_intr_on_lsu_inst_random
echo "test37_ext_intr_on_lsu_inst_random"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test38_ext_intr_on_2lsu_inst_random
echo "test38_ext_intr_on_2lsu_inst_random"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test39_ic_en
echo "test39_ic_en"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test40_alsl.w
echo "test40_alsl.w"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test41_div.w
echo "test41_div.w"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test42_mod.w
echo "test42_mod.w"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test43_div.wu
echo "test43_div.wu"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test44_mod.wu
echo "test44_mod.wu"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test45_break_exception
echo "test45_break_exception"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test46_syscall_exception
echo "test46_syscall_exception"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


# related code is deleted from c7bexu.v
# but the test case can stay
cd test47_timer_intr_pending
echo "test47_timer_intr_pending"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test48_csr_save0_3
echo "test48_csr_save0_3"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test49_rdtime
echo "test49_rdtime"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test50_fetch_address_violation
echo "test50_fetch_address_violation"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test51_fetch_address_violation_icu
echo "test51_fetch_address_violation_icu"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test52_ld_access_violation
echo "test52_ld_access_violation"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test53_st_access_violation
echo "test53_st_access_violation"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test54_dbar
echo "test54_dbar"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test55_ibar
echo "test55_ibar"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test56_ll_sc
echo "test56_ll_sc"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test57_sc
echo "test57_sc"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test58_ll_sc_ertn
echo "test58_ll_sc_ertn"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test59_ll_sc_ertn_klo
echo "test59_ll_sc_ertn_klo"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test60_ll_sc_ertn_klo2
echo "test60_ll_sc_ertn_klo2"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test61_ll_sc_rollb_wcllb
echo "test61_ll_sc_rollb_wcllb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test62_crmd_da_pg
echo "test62_crmd_da_pg"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test63_csr_dmw
echo "test63_csr_dmw"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test64_pg_mode_dmw
echo "test64_pg_mode_dmw"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test65_csr_tlbidx
echo "test65_csr_tlbidx"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test66_csr_tlbehi
echo "test66_csr_tlbehi"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test67_csr_tlbelo
echo "test67_csr_tlbelo"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test68_csr_pgdhl
echo "test68_csr_pgdhl"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test69_csr_pgd
echo "test69_csr_pgd"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test70_pg_mode_tlbfill
echo "test70_pg_mode_tlbfill"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test71_tlbwr_tlbrd_itlb
echo "test71_tlbwr_tlbrd_itlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test72_tlbwr_tlbrd_dtlb
echo "test72_tlbwr_tlbrd_dtlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test73_csr_asid
echo "test72_csr_asid"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test74_tlbsrch_itlb
echo "test74_tlbsrch_itlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test75_tlbsrch_dtlb
echo "test75_tlbsrch_dtlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test76_pg_mode_tlbfill_dtlb
echo "test76_pg_mode_tlbfill_dtlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test77_sltui
echo "test77_sltui"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test78_invtlb_op0_itlb
echo "test78_invtlb_op0_itlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd..


cd test79_invtlb_op0_dtlb
echo "test79_invtlb_op0_dtlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test80_invtlb_op1_itlb
echo "test80_invtlb_op1_itlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test81_invtlb_op1_dtlb
echo "test81_invtlb_op1_dtlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test82_invtlb_op2_itlb
echo "test82_invtlb_op2_itlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test83_invtlb_op2_dtlb
echo "test83_invtlb_op2_dtlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test84_invtlb_op3_itlb
echo "test84_invtlb_op3_itlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test85_invtlb_op3_dtlb
echo "test85_invtlb_op3_dtlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test86_invtlb_op4_itlb
echo "test86_invtlb_op4_itlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test87_invtlb_op4_dtlb
echo "test87_invtlb_op4_dtlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test88_invtlb_op5_itlb
echo "test88_invtlb_op5_itlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test89_invtlb_op5_dtlb
echo "test89_invtlb_op5_dtlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test90_invtlb_op6_itlb
echo "test90_invtlb_op6_itlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test91_invtlb_op6_dtlb
echo "test91_invtlb_op6_dtlb"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test92_pif_exception
echo "test92_pif_exception"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test93_pil_exception
echo "test93_pil_exception"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test94_pis_exception
echo "test94_pis_exception"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test95_pme_exception
echo "test95_pme_exception"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test96_ppi_exception_fetch
echo "test96_ppi_exception_fetch"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test97_ppi_exception_store
echo "test97_ppi_exception_store"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test98_preld
echo "test98_preld"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test99_csrxchg_tlbidx_i_d
echo "test99_csrxchg_tlbidx_i_d"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test100_pif_excep_first_v0
echo "test100_pif_excep_first_v0"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test101_pis_badv_tlbehi
echo "test101_pis_badv_tlbehi"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test102_linux_tlbrefill_valid_ptes
echo "test102_linux_tlbrefill_valid_ptes"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test103_simu_linux_tlbrefill_pif
echo "test103_simu_linux_tlbrefill_pif"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test104_simu_linux_tlbrefill_pis
echo "test104_simu_linux_tlbrefill_pis"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test105_simu_linux_tlbrefill_pis_secondpage
echo "test105_simu_linux_tlbrefill_pis_secondpage"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test106_simu_linux_tlbrefill_pif_pis_secondpage
echo "test106_simu_linux_tlbrefill_pif_pis_secondpage"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test107_simu_linux_add_ld.w
echo "test107_simu_linux_add_ld.w"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test108_simu_linux_ld.w_tlbr
echo "test108_simu_linux_ld.w_tlbr"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..

cd test109_stb_write_error
echo "test109_stb_write_error"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test110_stb_ld_fwd
echo "test110_stb_ld_fwd"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..


cd test111_pg_stb_kseq
echo "test111_pg_stb_kseq"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..



cd test112_mul_pipe
echo "test112_mul_pipe"
if ./simulate.sh | grep "PASS\|RANDOM"; then
	printf ""
else
	printf "Fail!\n"
	exit
fi
echo ""
cd ..

