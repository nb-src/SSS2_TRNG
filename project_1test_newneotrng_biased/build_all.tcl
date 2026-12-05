set cells_list   {1 3 8 20}
set inv_list     {3 11 33}
set raw_bit_list {8 16 64 128}

open_project project_1test.xpr
set out ./bitsteams
file mkdir $out
open_bd_design {/home/nick/uni/SSS/SSS2_TRNG/project_1test_newneotrng_biased/project_1test.srcs/sources_1/bd/design_1/design_1.bd}

foreach c $cells_list {
  foreach i $inv_list {
    foreach r $raw_bit_list {
      set_property CONFIG.NUM_CELLS $c [get_bd_cells top_0]
      set_property CONFIG.NUM_INV_START $i [get_bd_cells top_0]
      set_property CONFIG.NUM_RAW_BITS $r [get_bd_cells top_0]
      save_bd_design

      reset_run synth_1
      launch_runs impl_1 -to_step write_bitstream -jobs 12
      wait_on_run impl_1

      set name biased_cells${c}_inv${i}_raw_bits${r}

      if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} {
        close [open $out/failed_$name w]
        continue
      }

      file copy ./project_1test.gen/sources_1/bd/design_1/hw_handoff/design_1.hwh $out/$name.hwh
      file copy ./project_1test.runs/impl_1/design_1_wrapper.bit $out/$name.bit
    }
  }
}
