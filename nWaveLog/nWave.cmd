wvConvertFile -win $_nWave1 -o "/home/st61/hw4/hw4_wave.vcd.fsdb" "hw4_wave.vcd"
wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 {/home/st61/hw4/hw4_wave.vcd.fsdb}
wvSetPosition -win $_nWave1 {("G1" 0)}
nMemSetPreference
verdiSetActWin -win $_nWave1
wvResizeWindow -win $_nWave1 0 23 1536 889
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/top"
wvGetSignalSetScope -win $_nWave1 "/top/dut"
wvGetSignalSetScope -win $_nWave1 "/top/dut/unnamed\$\$_vcs_0"
wvGetSignalSetScope -win $_nWave1 "/top/mem_bus"
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/top/mem_bus/address\[15:0\]} \
{/top/mem_bus/clk} \
{/top/mem_bus/data_in\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 )} 
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/top/mem_bus/address\[15:0\]} \
{/top/mem_bus/clk} \
{/top/mem_bus/data_in\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 )} 
wvSetPosition -win $_nWave1 {("G1" 3)}
wvExit
