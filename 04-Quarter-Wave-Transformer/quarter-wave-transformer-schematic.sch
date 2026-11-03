<Qucs Schematic 26.1.99>
<Properties>
  <View=-23,-306,1337,725,1,23,117>
  <Grid=10,10,1>
  <DataSet=quarter-wave-transformer-schematic.dat>
  <DataDisplay=quarter-wave-transformer-schematic.dpl>
  <OpenDisplay=0>
  <Script=quarter-wave-transformer-schematic.m>
  <RunScript=0>
  <showFrame=0>
  <FrameText0=Title>
  <FrameText1=Drawn By:>
  <FrameText2=Date:>
  <FrameText3=Revision:>
</Properties>
<Symbol>
</Symbol>
<Components>
  <Pac P1 1 360 400 18 -26 0 1 "1" 1 "50 Ohm" 1 "0 dBm" 0 "1 MHz" 0 "26.85" 0 "true" 0 "false" 0>
  <GND * 1 360 430 0 0 0 0>
  <GND * 1 660 430 0 0 0 0>
  <Eqn Eqn1 1 610 550 -23 14 0 0 "S11dB=dB(S[1,1])" 1 "S11VSWR=rtoswr(S[1,1])" 1 "yes" 0>
  <TLIN QuarterWaveTransformer 1 520 340 -26 20 0 0 "70.7107 Ohm" 1 "31.228 mm" 1 "0 dB" 0 "26.85" 0>
  <R ZL 1 660 400 15 -26 0 1 "100 Ohm" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <.SP SP1 1 350 540 0 50 0 0 "lin" 1 "1.2 GHz" 1 "3.6 GHz" 1 "2401" 1 "no" 0 "1" 0 "2" 0 "no" 0 "no" 0>
</Components>
<Wires>
  <360 340 490 340 "" 0 0 0 "">
  <360 340 360 370 "" 0 0 0 "">
  <550 340 660 340 "" 0 0 0 "">
  <660 340 660 370 "" 0 0 0 "">
</Wires>
<Diagrams>
  <Rect 430 200 528 334 3 #c0c0c0 1 00 0 5e+08 5e+08 4.3e+09 1 -112.478 20 0 1 -1 0.5 1 315 0 225 1 0 0 "Frequency (Hz)" "|S11| (dB)" "">
	<"S11dB@frequency" #0000ff 3 3 0 0 0>
	  <Mkr 2.4e+09 303 -49 3 0 0>
	  <Mkr 1.2e+09 27 -274 3 0 0>
	  <Mkr 1.96e+09 116 -217 3 0 0>
	  <Mkr 2.84e+09 313 -244 3 0 0>
	  <Mkr 3.6e+09 392 -283 3 0 0>
  </Rect>
  <Rect 800 450 303 187 3 #c0c0c0 1 00 1 1.2e+09 5e+08 3.6e+09 1 0.935975 0.5 1.70443 1 -1 1 1 315 0 225 1 0 0 "Frequency (Hz)" "VSWR" "">
	<"S11VSWR" #0000ff 3 3 0 0 0>
	  <Mkr 2.4e+09 110 -133 3 0 0>
  </Rect>
  <Smith 100 360 200 200 3 #c0c0c0 1 00 1 0 1 1 1 0 4 1 1 0 1 1 315 0 225 1 0 0 "" "" "">
	<"S[1,1]" #0000ff 1 3 0 0 0>
  </Smith>
</Diagrams>
<Paintings>
  <Text 810 230 12 #000000 0 "70.71 Ω / 31.23 mm Quarter-Wave Transformer VSWR Plot">
</Paintings>
