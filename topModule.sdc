# Timing constraints for topModule (DE0-Nano, Cyclone IV E)
# Name this file after your top-level entity, or keep the SDC_FILE line in the .qsf.

# ---------------- input clocks ----------------
create_clock -name clk_50MHz -period 20.000  [get_ports clk_50MHz]

# Camera pixel clock. 24 MHz is the fastest it can run with XCLK = 24 MHz.
create_clock -name pclk      -period 41.667  [get_ports pclk]

# PLL outputs (cam_pll 24 MHz for XCLK, pix_pll 25 MHz for VGA).
derive_pll_clocks
derive_clock_uncertainty

# ---------------- clock domains ----------------
# The three domains only meet at synchronizers and the buffer's dual-clock RAM,
# so they are declared asynchronous to each other.
# If TimeQuest reports that the pattern below matches no clocks, open
# Reports > Clocks in the Timing Analyzer, find the PLL output clock names,
# and use those names instead of the wildcard.
set_clock_groups -asynchronous \
    -group [get_clocks clk_50MHz] \
    -group [get_clocks pclk] \
    -group [get_clocks {*pll1|clk[*]}]

# ---------------- I/O ----------------
# Reset button: asynchronous, goes through resetSynchronizer.
set_false_path -from [get_ports reset_async_n]

# Camera data is source-synchronous with PCLK.
# PLACEHOLDER VALUES: replace with the OV7670 datasheet PCLK-to-data timing.
set_input_delay -clock pclk -max 5.0 [get_ports {d[*] href vsync}]
set_input_delay -clock pclk -min 0.0 [get_ports {d[*] href vsync}]

# SCCB bus is slow (about 100 kHz) and bidirectional.
set_false_path -from [get_ports siod]

# Slow or non-timed outputs (camera control, VGA syncs and colour).
set_false_path -to [get_ports {siod sioc xclk cam_reset_n pwdn hsync_n vsync_n colour[*]}]
