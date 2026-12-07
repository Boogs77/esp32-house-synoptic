<?xml version="1.0" encoding="utf-8"?>
<!DOCTYPE eagle SYSTEM "eagle.dtd">
<eagle version="9.7.0">
<drawing>
<settings>
<setting alwaysvectorfont="no"/>
<setting verticaltext="up"/>
</settings>
<grid distance="0.1" unitdist="inch" unit="inch" style="lines" multiple="1" display="no" altdistance="0.01" altunitdist="inch" altunit="inch"/>
<layers>
<layer number="1" name="Top" color="4" fill="1" visible="no" active="no"/>
<layer number="16" name="Bottom" color="1" fill="1" visible="no" active="no"/>
<layer number="17" name="Pads" color="2" fill="1" visible="no" active="no"/>
<layer number="18" name="Vias" color="2" fill="1" visible="no" active="no"/>
<layer number="19" name="Unrouted" color="6" fill="1" visible="no" active="no"/>
<layer number="20" name="Dimension" color="24" fill="1" visible="no" active="no"/>
<layer number="21" name="tPlace" color="7" fill="1" visible="no" active="no"/>
<layer number="25" name="tNames" color="7" fill="1" visible="no" active="no"/>
<layer number="27" name="tValues" color="7" fill="1" visible="no" active="no"/>
<layer number="91" name="Nets" color="2" fill="1" visible="yes" active="yes"/>
<layer number="92" name="Busses" color="1" fill="1" visible="yes" active="yes"/>
<layer number="93" name="Pins" color="2" fill="1" visible="no" active="yes"/>
<layer number="94" name="Symbols" color="4" fill="1" visible="yes" active="yes"/>
<layer number="95" name="Names" color="7" fill="1" visible="yes" active="yes"/>
<layer number="96" name="Values" color="7" fill="1" visible="yes" active="yes"/>
<layer number="97" name="Info" color="7" fill="1" visible="yes" active="yes"/>
</layers>
<schematic xreflabel="%F%N/%S.%C%R" xrefpart="/%S.%C%R">
<libraries>
<library name="synoptic">
<packages>
<package name="DEVKIT38">
<pad name="1" x="-12.7" y="22.86" drill="1" diameter="1.8" shape="square"/>
<pad name="2" x="-12.7" y="20.32" drill="1" diameter="1.8"/>
<pad name="3" x="-12.7" y="17.78" drill="1" diameter="1.8"/>
<pad name="4" x="-12.7" y="15.24" drill="1" diameter="1.8"/>
<pad name="5" x="-12.7" y="12.7" drill="1" diameter="1.8"/>
<pad name="6" x="-12.7" y="10.16" drill="1" diameter="1.8"/>
<pad name="7" x="-12.7" y="7.62" drill="1" diameter="1.8"/>
<pad name="8" x="-12.7" y="5.08" drill="1" diameter="1.8"/>
<pad name="9" x="-12.7" y="2.54" drill="1" diameter="1.8"/>
<pad name="10" x="-12.7" y="0" drill="1" diameter="1.8"/>
<pad name="11" x="-12.7" y="-2.54" drill="1" diameter="1.8"/>
<pad name="12" x="-12.7" y="-5.08" drill="1" diameter="1.8"/>
<pad name="13" x="-12.7" y="-7.62" drill="1" diameter="1.8"/>
<pad name="14" x="-12.7" y="-10.16" drill="1" diameter="1.8"/>
<pad name="15" x="-12.7" y="-12.7" drill="1" diameter="1.8"/>
<pad name="16" x="-12.7" y="-15.24" drill="1" diameter="1.8"/>
<pad name="17" x="-12.7" y="-17.78" drill="1" diameter="1.8"/>
<pad name="18" x="-12.7" y="-20.32" drill="1" diameter="1.8"/>
<pad name="19" x="-12.7" y="-22.86" drill="1" diameter="1.8"/>
<pad name="20" x="12.7" y="22.86" drill="1" diameter="1.8"/>
<pad name="21" x="12.7" y="20.32" drill="1" diameter="1.8"/>
<pad name="22" x="12.7" y="17.78" drill="1" diameter="1.8"/>
<pad name="23" x="12.7" y="15.24" drill="1" diameter="1.8"/>
<pad name="24" x="12.7" y="12.7" drill="1" diameter="1.8"/>
<pad name="25" x="12.7" y="10.16" drill="1" diameter="1.8"/>
<pad name="26" x="12.7" y="7.62" drill="1" diameter="1.8"/>
<pad name="27" x="12.7" y="5.08" drill="1" diameter="1.8"/>
<pad name="28" x="12.7" y="2.54" drill="1" diameter="1.8"/>
<pad name="29" x="12.7" y="0" drill="1" diameter="1.8"/>
<pad name="30" x="12.7" y="-2.54" drill="1" diameter="1.8"/>
<pad name="31" x="12.7" y="-5.08" drill="1" diameter="1.8"/>
<pad name="32" x="12.7" y="-7.62" drill="1" diameter="1.8"/>
<pad name="33" x="12.7" y="-10.16" drill="1" diameter="1.8"/>
<pad name="34" x="12.7" y="-12.7" drill="1" diameter="1.8"/>
<pad name="35" x="12.7" y="-15.24" drill="1" diameter="1.8"/>
<pad name="36" x="12.7" y="-17.78" drill="1" diameter="1.8"/>
<pad name="37" x="12.7" y="-20.32" drill="1" diameter="1.8"/>
<pad name="38" x="12.7" y="-22.86" drill="1" diameter="1.8"/>
<wire x1="-14" y1="-29" x2="14" y2="-29" width="0.15" layer="21"/>
<wire x1="14" y1="-29" x2="14" y2="26" width="0.15" layer="21"/>
<wire x1="14" y1="26" x2="-14" y2="26" width="0.15" layer="21"/>
<wire x1="-14" y1="26" x2="-14" y2="-29" width="0.15" layer="21"/>
<text x="-14" y="26.5" size="1.27" layer="25">&gt;NAME</text>
</package>
<package name="HEADER_1X3">
<pad name="1" x="-2.54" y="0" drill="1" diameter="1.7" shape="square"/>
<pad name="2" x="0" y="0" drill="1" diameter="1.7"/>
<pad name="3" x="2.54" y="0" drill="1" diameter="1.7"/>
<wire x1="-3.9" y1="-1.4" x2="3.9" y2="-1.4" width="0.15" layer="21"/>
<wire x1="3.9" y1="-1.4" x2="3.9" y2="1.4" width="0.15" layer="21"/>
<wire x1="3.9" y1="1.4" x2="-3.9" y2="1.4" width="0.15" layer="21"/>
<wire x1="-3.9" y1="1.4" x2="-3.9" y2="-1.4" width="0.15" layer="21"/>
</package>
<package name="TERMINAL_2">
<pad name="1" x="-2.54" y="0" drill="1.3" diameter="2.5" shape="square"/>
<pad name="2" x="2.54" y="0" drill="1.3" diameter="2.5"/>
<wire x1="-5.2" y1="-4" x2="5.2" y2="-4" width="0.15" layer="21"/>
<wire x1="5.2" y1="-4" x2="5.2" y2="4" width="0.15" layer="21"/>
<wire x1="5.2" y1="4" x2="-5.2" y2="4" width="0.15" layer="21"/>
<wire x1="-5.2" y1="4" x2="-5.2" y2="-4" width="0.15" layer="21"/>
</package>
</packages>
<symbols>
<symbol name="ESP32">
<pin name="3V3" x="-15.24" y="22.86" length="short" direction="pas"/>
<pin name="EN" x="-15.24" y="20.32" length="short" direction="pas"/>
<pin name="VP" x="-15.24" y="17.78" length="short" direction="pas"/>
<pin name="VN" x="-15.24" y="15.24" length="short" direction="pas"/>
<pin name="IO34" x="-15.24" y="12.7" length="short" direction="pas"/>
<pin name="IO35" x="-15.24" y="10.16" length="short" direction="pas"/>
<pin name="IO32" x="-15.24" y="7.62" length="short" direction="pas"/>
<pin name="IO33" x="-15.24" y="5.08" length="short" direction="pas"/>
<pin name="IO25" x="-15.24" y="2.54" length="short" direction="pas"/>
<pin name="IO26" x="-15.24" y="0" length="short" direction="pas"/>
<pin name="IO27" x="-15.24" y="-2.54" length="short" direction="pas"/>
<pin name="IO14" x="-15.24" y="-5.08" length="short" direction="pas"/>
<pin name="IO12" x="-15.24" y="-7.62" length="short" direction="pas"/>
<pin name="GND@1" x="-15.24" y="-10.16" length="short" direction="pas"/>
<pin name="IO13" x="-15.24" y="-12.7" length="short" direction="pas"/>
<pin name="D2" x="-15.24" y="-15.24" length="short" direction="pas"/>
<pin name="D3" x="-15.24" y="-17.78" length="short" direction="pas"/>
<pin name="CMD" x="-15.24" y="-20.32" length="short" direction="pas"/>
<pin name="5V" x="-15.24" y="-22.86" length="short" direction="pas"/>
<pin name="GND@2" x="15.24" y="22.86" length="short" direction="pas" rot="R180"/>
<pin name="IO23" x="15.24" y="20.32" length="short" direction="pas" rot="R180"/>
<pin name="IO22" x="15.24" y="17.78" length="short" direction="pas" rot="R180"/>
<pin name="TXD0" x="15.24" y="15.24" length="short" direction="pas" rot="R180"/>
<pin name="RXD0" x="15.24" y="12.7" length="short" direction="pas" rot="R180"/>
<pin name="IO21" x="15.24" y="10.16" length="short" direction="pas" rot="R180"/>
<pin name="GND@3" x="15.24" y="7.62" length="short" direction="pas" rot="R180"/>
<pin name="IO19" x="15.24" y="5.08" length="short" direction="pas" rot="R180"/>
<pin name="IO18" x="15.24" y="2.54" length="short" direction="pas" rot="R180"/>
<pin name="IO5" x="15.24" y="0" length="short" direction="pas" rot="R180"/>
<pin name="IO17" x="15.24" y="-2.54" length="short" direction="pas" rot="R180"/>
<pin name="IO16" x="15.24" y="-5.08" length="short" direction="pas" rot="R180"/>
<pin name="IO4" x="15.24" y="-7.62" length="short" direction="pas" rot="R180"/>
<pin name="IO0" x="15.24" y="-10.16" length="short" direction="pas" rot="R180"/>
<pin name="IO2" x="15.24" y="-12.7" length="short" direction="pas" rot="R180"/>
<pin name="IO15" x="15.24" y="-15.24" length="short" direction="pas" rot="R180"/>
<pin name="D1" x="15.24" y="-17.78" length="short" direction="pas" rot="R180"/>
<pin name="D0" x="15.24" y="-20.32" length="short" direction="pas" rot="R180"/>
<pin name="CLK" x="15.24" y="-22.86" length="short" direction="pas" rot="R180"/>
<wire x1="-12.7" y1="-27.94" x2="12.7" y2="-27.94" width="0.4" layer="94"/>
<wire x1="12.7" y1="-27.94" x2="12.7" y2="27.94" width="0.4" layer="94"/>
<wire x1="12.7" y1="27.94" x2="-12.7" y2="27.94" width="0.4" layer="94"/>
<wire x1="-12.7" y1="27.94" x2="-12.7" y2="-27.94" width="0.4" layer="94"/>
<text x="-12.7" y="28.94" size="1.778" layer="95">&gt;NAME</text>
<text x="-12.7" y="-30.94" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="LED_CA">
<pin name="1" x="-12.7" y="7.62" visible="pad" length="short" direction="pas"/>
<pin name="3" x="-12.7" y="-7.62" visible="pad" length="short" direction="pas"/>
<pin name="2" x="15.24" y="0" visible="pad" length="short" direction="pas" rot="R180"/>
<wire x1="-10.16" y1="7.62" x2="-2.54" y2="7.62" width="0.254" layer="94"/>
<wire x1="-2.54" y1="5.588" x2="-2.54" y2="9.652" width="0.4" layer="94"/>
<wire x1="-2.54" y1="7.62" x2="1.778" y2="9.652" width="0.254" layer="94"/>
<wire x1="1.778" y1="9.652" x2="1.778" y2="5.588" width="0.254" layer="94"/>
<wire x1="1.778" y1="5.588" x2="-2.54" y2="7.62" width="0.254" layer="94"/>
<wire x1="1.778" y1="7.62" x2="10.16" y2="7.62" width="0.254" layer="94"/>
<wire x1="10.16" y1="7.62" x2="10.16" y2="0" width="0.254" layer="94"/>
<wire x1="-1.6" y1="9.82" x2="0" y2="11.42" width="0.15" layer="94"/>
<wire x1="0" y1="11.42" x2="-0.9" y2="11.22" width="0.15" layer="94"/>
<wire x1="0" y1="11.42" x2="-0.2" y2="10.52" width="0.15" layer="94"/>
<wire x1="0.4" y1="9.82" x2="2" y2="11.42" width="0.15" layer="94"/>
<wire x1="2" y1="11.42" x2="1.1" y2="11.22" width="0.15" layer="94"/>
<wire x1="2" y1="11.42" x2="1.8" y2="10.52" width="0.15" layer="94"/>
<text x="-8.9" y="4.82" size="1.27" layer="94">RED</text>
<wire x1="-10.16" y1="-7.62" x2="-2.54" y2="-7.62" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-9.652" x2="-2.54" y2="-5.588" width="0.4" layer="94"/>
<wire x1="-2.54" y1="-7.62" x2="1.778" y2="-5.588" width="0.254" layer="94"/>
<wire x1="1.778" y1="-5.588" x2="1.778" y2="-9.652" width="0.254" layer="94"/>
<wire x1="1.778" y1="-9.652" x2="-2.54" y2="-7.62" width="0.254" layer="94"/>
<wire x1="1.778" y1="-7.62" x2="10.16" y2="-7.62" width="0.254" layer="94"/>
<wire x1="10.16" y1="-7.62" x2="10.16" y2="0" width="0.254" layer="94"/>
<wire x1="-1.6" y1="-5.42" x2="0" y2="-3.82" width="0.15" layer="94"/>
<wire x1="0" y1="-3.82" x2="-0.9" y2="-4.02" width="0.15" layer="94"/>
<wire x1="0" y1="-3.82" x2="-0.2" y2="-4.72" width="0.15" layer="94"/>
<wire x1="0.4" y1="-5.42" x2="2" y2="-3.82" width="0.15" layer="94"/>
<wire x1="2" y1="-3.82" x2="1.1" y2="-4.02" width="0.15" layer="94"/>
<wire x1="2" y1="-3.82" x2="1.8" y2="-4.72" width="0.15" layer="94"/>
<text x="-8.9" y="-10.42" size="1.27" layer="94">GREEN</text>
<wire x1="10.16" y1="0" x2="12.7" y2="0" width="0.254" layer="94"/>
<text x="11.4" y="-3" size="1.27" layer="94">common +</text>
<text x="-10.16" y="13.8" size="1.778" layer="95">&gt;NAME</text>
<text x="-2" y="13.8" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="INPUT_5V">
<pin name="1" x="5.08" y="2.54" visible="pad" length="short" direction="pas" rot="R180"/>
<pin name="2" x="5.08" y="-2.54" visible="pad" length="short" direction="pas" rot="R180"/>
<wire x1="-5.08" y1="-5.08" x2="2.54" y2="-5.08" width="0.4" layer="94"/>
<wire x1="2.54" y1="-5.08" x2="2.54" y2="5.08" width="0.4" layer="94"/>
<wire x1="2.54" y1="5.08" x2="-5.08" y2="5.08" width="0.4" layer="94"/>
<wire x1="-5.08" y1="5.08" x2="-5.08" y2="-5.08" width="0.4" layer="94"/>
<text x="-3.8" y="1.6" size="2.5" layer="94">+</text>
<text x="-3.8" y="-3.6" size="2.5" layer="94">-</text>
<text x="-5.08" y="5.9" size="1.778" layer="95">&gt;NAME</text>
<text x="-5.08" y="-7.9" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="ESP32_DEVKIT38" prefix="M" uservalue="yes">
<gates>
<gate name="G$1" symbol="ESP32" x="0" y="0"/>
</gates>
<devices>
<device name="" package="DEVKIT38">
<connects>
<connect gate="G$1" pin="3V3" pad="1"/>
<connect gate="G$1" pin="5V" pad="19"/>
<connect gate="G$1" pin="CLK" pad="38"/>
<connect gate="G$1" pin="CMD" pad="18"/>
<connect gate="G$1" pin="D0" pad="37"/>
<connect gate="G$1" pin="D1" pad="36"/>
<connect gate="G$1" pin="D2" pad="16"/>
<connect gate="G$1" pin="D3" pad="17"/>
<connect gate="G$1" pin="EN" pad="2"/>
<connect gate="G$1" pin="GND@1" pad="14"/>
<connect gate="G$1" pin="GND@2" pad="20"/>
<connect gate="G$1" pin="GND@3" pad="26"/>
<connect gate="G$1" pin="IO0" pad="33"/>
<connect gate="G$1" pin="IO12" pad="13"/>
<connect gate="G$1" pin="IO13" pad="15"/>
<connect gate="G$1" pin="IO14" pad="12"/>
<connect gate="G$1" pin="IO15" pad="35"/>
<connect gate="G$1" pin="IO16" pad="31"/>
<connect gate="G$1" pin="IO17" pad="30"/>
<connect gate="G$1" pin="IO18" pad="28"/>
<connect gate="G$1" pin="IO19" pad="27"/>
<connect gate="G$1" pin="IO2" pad="34"/>
<connect gate="G$1" pin="IO21" pad="25"/>
<connect gate="G$1" pin="IO22" pad="22"/>
<connect gate="G$1" pin="IO23" pad="21"/>
<connect gate="G$1" pin="IO25" pad="9"/>
<connect gate="G$1" pin="IO26" pad="10"/>
<connect gate="G$1" pin="IO27" pad="11"/>
<connect gate="G$1" pin="IO32" pad="7"/>
<connect gate="G$1" pin="IO33" pad="8"/>
<connect gate="G$1" pin="IO34" pad="5"/>
<connect gate="G$1" pin="IO35" pad="6"/>
<connect gate="G$1" pin="IO4" pad="32"/>
<connect gate="G$1" pin="IO5" pad="29"/>
<connect gate="G$1" pin="RXD0" pad="24"/>
<connect gate="G$1" pin="TXD0" pad="23"/>
<connect gate="G$1" pin="VN" pad="4"/>
<connect gate="G$1" pin="VP" pad="3"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="LED_RG_CONNECTOR" prefix="J" uservalue="yes">
<gates>
<gate name="G$1" symbol="LED_CA" x="0" y="0"/>
</gates>
<devices>
<device name="" package="HEADER_1X3">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
<connect gate="G$1" pin="3" pad="3"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="INPUT_5V" prefix="J" uservalue="yes">
<gates>
<gate name="G$1" symbol="INPUT_5V" x="0" y="0"/>
</gates>
<devices>
<device name="" package="TERMINAL_2">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="rcl" urn="urn:adsk.eagle:library:334">
<packages>
<package name="0207/10" urn="urn:adsk.eagle:footprint:22992/1" library_version="11">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0207, grid 10 mm</description>
<wire x1="5.08" y1="0" x2="4.064" y2="0" width="0.6096" layer="51"/>
<wire x1="-5.08" y1="0" x2="-4.064" y2="0" width="0.6096" layer="51"/>
<wire x1="-3.175" y1="0.889" x2="-2.921" y2="1.143" width="0.1524" layer="21" curve="-90"/>
<wire x1="-3.175" y1="-0.889" x2="-2.921" y2="-1.143" width="0.1524" layer="21" curve="90"/>
<wire x1="2.921" y1="-1.143" x2="3.175" y2="-0.889" width="0.1524" layer="21" curve="90"/>
<wire x1="2.921" y1="1.143" x2="3.175" y2="0.889" width="0.1524" layer="21" curve="-90"/>
<wire x1="-3.175" y1="-0.889" x2="-3.175" y2="0.889" width="0.1524" layer="21"/>
<wire x1="-2.921" y1="1.143" x2="-2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="1.016" x2="-2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="-2.921" y1="-1.143" x2="-2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="-1.016" x2="-2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.016" x2="2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.016" x2="-2.413" y2="1.016" width="0.1524" layer="21"/>
<wire x1="2.413" y1="-1.016" x2="2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="2.413" y1="-1.016" x2="-2.413" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="2.921" y1="1.143" x2="2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="2.921" y1="-1.143" x2="2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="3.175" y1="-0.889" x2="3.175" y2="0.889" width="0.1524" layer="21"/>
<pad name="1" x="-5.08" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="5.08" y="0" drill="0.8128" shape="octagon"/>
<text x="-3.048" y="1.524" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.2606" y="-0.635" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="3.175" y1="-0.3048" x2="4.0386" y2="0.3048" layer="21"/>
<rectangle x1="-4.0386" y1="-0.3048" x2="-3.175" y2="0.3048" layer="21"/>
</package>
<package name="C025-025X050" urn="urn:adsk.eagle:footprint:23137/1" library_version="11">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 2.5 mm, outline 2.5 x 5 mm</description>
<wire x1="-2.159" y1="1.27" x2="2.159" y2="1.27" width="0.1524" layer="21"/>
<wire x1="2.159" y1="-1.27" x2="-2.159" y2="-1.27" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.016" x2="2.413" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="1.016" x2="-2.413" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="2.159" y1="1.27" x2="2.413" y2="1.016" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.413" y1="1.016" x2="-2.159" y2="1.27" width="0.1524" layer="21" curve="-90"/>
<wire x1="2.159" y1="-1.27" x2="2.413" y2="-1.016" width="0.1524" layer="21" curve="90"/>
<wire x1="-2.413" y1="-1.016" x2="-2.159" y2="-1.27" width="0.1524" layer="21" curve="90"/>
<wire x1="0.762" y1="0" x2="0.381" y2="0" width="0.1524" layer="51"/>
<wire x1="0.381" y1="0" x2="0.254" y2="0" width="0.1524" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="0.762" width="0.254" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0.762" x2="-0.254" y2="0" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.381" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.381" y1="0" x2="-0.762" y2="0" width="0.1524" layer="51"/>
<pad name="1" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.286" y="1.524" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.286" y="-2.794" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="B45181A" urn="urn:adsk.eagle:footprint:22805/1" library_version="11">
<description>&lt;b&gt;ELECTROLYTIC CAPACITOR&lt;/b&gt;&lt;p&gt;
body 5 x 5 mm, rectangle, grid 2.54 mm</description>
<wire x1="2.032" y1="2.286" x2="-1.651" y2="2.286" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.905" x2="2.413" y2="-1.905" width="0.1524" layer="21"/>
<wire x1="-1.651" y1="-2.286" x2="2.032" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="1.524" x2="-1.651" y2="2.286" width="0.1524" layer="21"/>
<wire x1="-1.778" y1="1.6764" x2="-1.778" y2="1.0414" width="0.1524" layer="21"/>
<wire x1="-1.4478" y1="1.3716" x2="-2.1082" y2="1.3716" width="0.1524" layer="21"/>
<wire x1="-1.651" y1="0" x2="-0.635" y2="0" width="0.1524" layer="51"/>
<wire x1="-0.635" y1="0" x2="-0.635" y2="-1.2192" width="0.1524" layer="51"/>
<wire x1="-0.635" y1="-1.2192" x2="-0.127" y2="-1.2192" width="0.1524" layer="51"/>
<wire x1="-0.127" y1="-1.2192" x2="-0.127" y2="1.2192" width="0.1524" layer="51"/>
<wire x1="-0.127" y1="1.2192" x2="-0.635" y2="1.2192" width="0.1524" layer="51"/>
<wire x1="-0.635" y1="1.2192" x2="-0.635" y2="0" width="0.1524" layer="51"/>
<wire x1="0.635" y1="0" x2="1.651" y2="0" width="0.1524" layer="51"/>
<wire x1="-1.651" y1="-2.286" x2="-2.413" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="1.524" x2="-2.413" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="2.032" y1="2.286" x2="2.413" y2="1.905" width="0.1524" layer="21" curve="-90"/>
<wire x1="2.032" y1="-2.286" x2="2.413" y2="-1.905" width="0.1524" layer="21" curve="90"/>
<pad name="+" x="-1.27" y="0" drill="0.8128" diameter="1.6002"/>
<pad name="-" x="1.27" y="0" drill="0.8128" diameter="1.6002" shape="octagon"/>
<text x="-1.905" y="2.54" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="3.048" y="-1.651" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="0.254" y1="-1.27" x2="0.762" y2="1.27" layer="51"/>
</package>
</packages>
<packages3d>
<package3d name="0207/10" urn="urn:adsk.eagle:package:23491/2" type="model">
<description>RESISTOR
type 0207, grid 10 mm</description>
<packageinstances>
<packageinstance name="0207/10"/>
</packageinstances>
</package3d>
<package3d name="C025-025X050" urn="urn:adsk.eagle:package:23629/2" type="model">
<description>CAPACITOR
grid 2.5 mm, outline 2.5 x 5 mm</description>
<packageinstances>
<packageinstance name="C025-025X050"/>
</packageinstances>
</package3d>
<package3d name="B45181A" urn="urn:adsk.eagle:package:23316/1" type="box">
<description>ELECTROLYTIC CAPACITOR
body 5 x 5 mm, rectangle, grid 2.54 mm</description>
<packageinstances>
<packageinstance name="B45181A"/>
</packageinstances>
</package3d>
</packages3d>
<symbols>
<symbol name="RESISTOR">
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
<wire x1="-2.54" y1="-1.016" x2="2.54" y2="-1.016" width="0.254" layer="94"/>
<wire x1="2.54" y1="-1.016" x2="2.54" y2="1.016" width="0.254" layer="94"/>
<wire x1="2.54" y1="1.016" x2="-2.54" y2="1.016" width="0.254" layer="94"/>
<wire x1="-2.54" y1="1.016" x2="-2.54" y2="-1.016" width="0.254" layer="94"/>
<text x="-2.54" y="1.6" size="1.778" layer="95">&gt;NAME</text>
<text x="-2.54" y="-3.4" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="CAP">
<pin name="1" x="0" y="5.08" visible="off" length="short" direction="pas" rot="R270"/>
<pin name="2" x="0" y="-5.08" visible="off" length="short" direction="pas" rot="R90"/>
<wire x1="-2.032" y1="0.762" x2="2.032" y2="0.762" width="0.6" layer="94"/>
<wire x1="-2.032" y1="-0.762" x2="2.032" y2="-0.762" width="0.6" layer="94"/>
<wire x1="0" y1="2.54" x2="0" y2="0.762" width="0.15" layer="94"/>
<wire x1="0" y1="-2.54" x2="0" y2="-0.762" width="0.15" layer="94"/>
<text x="2.8" y="0.6" size="1.778" layer="95">&gt;NAME</text>
<text x="2.8" y="-2.4" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="CAP_POL">
<pin name="1" x="0" y="5.08" visible="off" length="short" direction="pas" rot="R270"/>
<pin name="2" x="0" y="-5.08" visible="off" length="short" direction="pas" rot="R90"/>
<wire x1="-2.032" y1="0.762" x2="2.032" y2="0.762" width="0.6" layer="94"/>
<wire x1="-2.032" y1="-0.762" x2="2.032" y2="-0.762" width="0.6" layer="94"/>
<wire x1="0" y1="2.54" x2="0" y2="0.762" width="0.15" layer="94"/>
<wire x1="0" y1="-2.54" x2="0" y2="-0.762" width="0.15" layer="94"/>
<text x="-3.6" y="1.2" size="2" layer="94">+</text>
<text x="2.8" y="0.6" size="1.778" layer="95">&gt;NAME</text>
<text x="2.8" y="-2.4" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="RESISTOR" prefix="R" uservalue="yes">
<gates>
<gate name="G$1" symbol="RESISTOR" x="0" y="0"/>
</gates>
<devices>
<device name="" package="0207/10">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:23491/2"/>
</package3dinstances>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="CAPACITOR" prefix="C" uservalue="yes">
<gates>
<gate name="G$1" symbol="CAP" x="0" y="0"/>
</gates>
<devices>
<device name="" package="C025-025X050">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:23629/2"/>
</package3dinstances>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="CAP_ELECTROLYTIC" prefix="C" uservalue="yes">
<gates>
<gate name="G$1" symbol="CAP_POL" x="0" y="0"/>
</gates>
<devices>
<device name="" package="B45181A">
<connects>
<connect gate="G$1" pin="1" pad="+"/>
<connect gate="G$1" pin="2" pad="-"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:23316/1"/>
</package3dinstances>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="74xx-eu" urn="urn:adsk.eagle:library:85">
<packages>
<package name="DIL16" urn="urn:adsk.eagle:footprint:917/1" library_version="5">
<description>&lt;b&gt;Dual In Line Package&lt;/b&gt;</description>
<wire x1="10.16" y1="2.921" x2="-10.16" y2="2.921" width="0.1524" layer="21"/>
<wire x1="-10.16" y1="-2.921" x2="10.16" y2="-2.921" width="0.1524" layer="21"/>
<wire x1="10.16" y1="2.921" x2="10.16" y2="-2.921" width="0.1524" layer="21"/>
<wire x1="-10.16" y1="2.921" x2="-10.16" y2="1.016" width="0.1524" layer="21"/>
<wire x1="-10.16" y1="-2.921" x2="-10.16" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="-10.16" y1="1.016" x2="-10.16" y2="-1.016" width="0.1524" layer="21" curve="-180"/>
<pad name="1" x="-8.89" y="-3.81" drill="0.8128" shape="long" rot="R90"/>
<pad name="2" x="-6.35" y="-3.81" drill="0.8128" shape="long" rot="R90"/>
<pad name="7" x="6.35" y="-3.81" drill="0.8128" shape="long" rot="R90"/>
<pad name="8" x="8.89" y="-3.81" drill="0.8128" shape="long" rot="R90"/>
<pad name="3" x="-3.81" y="-3.81" drill="0.8128" shape="long" rot="R90"/>
<pad name="4" x="-1.27" y="-3.81" drill="0.8128" shape="long" rot="R90"/>
<pad name="6" x="3.81" y="-3.81" drill="0.8128" shape="long" rot="R90"/>
<pad name="5" x="1.27" y="-3.81" drill="0.8128" shape="long" rot="R90"/>
<pad name="9" x="8.89" y="3.81" drill="0.8128" shape="long" rot="R90"/>
<pad name="10" x="6.35" y="3.81" drill="0.8128" shape="long" rot="R90"/>
<pad name="11" x="3.81" y="3.81" drill="0.8128" shape="long" rot="R90"/>
<pad name="12" x="1.27" y="3.81" drill="0.8128" shape="long" rot="R90"/>
<pad name="13" x="-1.27" y="3.81" drill="0.8128" shape="long" rot="R90"/>
<pad name="14" x="-3.81" y="3.81" drill="0.8128" shape="long" rot="R90"/>
<pad name="15" x="-6.35" y="3.81" drill="0.8128" shape="long" rot="R90"/>
<pad name="16" x="-8.89" y="3.81" drill="0.8128" shape="long" rot="R90"/>
<text x="-10.541" y="-2.921" size="1.27" layer="25" ratio="10" rot="R90">&gt;NAME</text>
<text x="-7.493" y="-0.635" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
</packages>
<packages3d>
<package3d name="DIL16" urn="urn:adsk.eagle:package:922/2" type="model">
<description>Dual In Line Package</description>
<packageinstances>
<packageinstance name="DIL16"/>
</packageinstances>
</package3d>
</packages3d>
<symbols>
<symbol name="HC595">
<pin name="SER" x="-15.24" y="0" length="short" direction="pas"/>
<pin name="SRCLK" x="-15.24" y="-7.62" length="short" direction="pas"/>
<pin name="RCLK" x="-15.24" y="-15.24" length="short" direction="pas"/>
<pin name="OE" x="-15.24" y="-22.86" length="short" direction="pas"/>
<pin name="SRCLR" x="-15.24" y="-30.48" length="short" direction="pas"/>
<pin name="VCC" x="-15.24" y="-38.1" length="short" direction="pas"/>
<pin name="GND" x="-15.24" y="-45.72" length="short" direction="pas"/>
<pin name="QA" x="15.24" y="0" length="short" direction="pas" rot="R180"/>
<pin name="QB" x="15.24" y="-15.24" length="short" direction="pas" rot="R180"/>
<pin name="QC" x="15.24" y="-38.1" length="short" direction="pas" rot="R180"/>
<pin name="QD" x="15.24" y="-53.34" length="short" direction="pas" rot="R180"/>
<pin name="QE" x="15.24" y="-76.2" length="short" direction="pas" rot="R180"/>
<pin name="QF" x="15.24" y="-91.44" length="short" direction="pas" rot="R180"/>
<pin name="QG" x="15.24" y="-114.3" length="short" direction="pas" rot="R180"/>
<pin name="QH" x="15.24" y="-129.54" length="short" direction="pas" rot="R180"/>
<pin name="QH'" x="15.24" y="-139.7" length="short" direction="pas" rot="R180"/>
<wire x1="-12.7" y1="-144.78" x2="12.7" y2="-144.78" width="0.4" layer="94"/>
<wire x1="12.7" y1="-144.78" x2="12.7" y2="5.08" width="0.4" layer="94"/>
<wire x1="12.7" y1="5.08" x2="-12.7" y2="5.08" width="0.4" layer="94"/>
<wire x1="-12.7" y1="5.08" x2="-12.7" y2="-144.78" width="0.4" layer="94"/>
<text x="-12.7" y="6.08" size="1.778" layer="95">&gt;NAME</text>
<text x="-12.7" y="-147.78" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="74HCT595" prefix="U" uservalue="yes">
<gates>
<gate name="G$1" symbol="HC595" x="0" y="0"/>
</gates>
<devices>
<device name="" package="DIL16">
<connects>
<connect gate="G$1" pin="GND" pad="8"/>
<connect gate="G$1" pin="OE" pad="13"/>
<connect gate="G$1" pin="QA" pad="15"/>
<connect gate="G$1" pin="QB" pad="1"/>
<connect gate="G$1" pin="QC" pad="2"/>
<connect gate="G$1" pin="QD" pad="3"/>
<connect gate="G$1" pin="QE" pad="4"/>
<connect gate="G$1" pin="QF" pad="5"/>
<connect gate="G$1" pin="QG" pad="6"/>
<connect gate="G$1" pin="QH" pad="7"/>
<connect gate="G$1" pin="QH'" pad="9"/>
<connect gate="G$1" pin="RCLK" pad="12"/>
<connect gate="G$1" pin="SER" pad="14"/>
<connect gate="G$1" pin="SRCLK" pad="11"/>
<connect gate="G$1" pin="SRCLR" pad="10"/>
<connect gate="G$1" pin="VCC" pad="16"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:922/2"/>
</package3dinstances>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
</libraries>
<attributes>
</attributes>
<variantdefs>
</variantdefs>
<classes>
<class number="0" name="default" width="0.3" drill="0.6">
<clearance class="0" value="0.2"/>
</class>
<class number="1" name="power" width="0.5" drill="0.6">
<clearance class="0" value="0.2"/>
<clearance class="1" value="0.2"/>
</class>
</classes>
<parts>
<part name="J22" library="synoptic" deviceset="INPUT_5V" device="" value="USB-C 5 V"/>
<part name="C7" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="CAP_ELECTROLYTIC" device="" package3d_urn="urn:adsk.eagle:package:23316/1" value="470uF 10V"/>
<part name="M1" library="synoptic" deviceset="ESP32_DEVKIT38" device="" value="ESP32 DevKit 38 pin"/>
<part name="R43" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="10k"/>
<part name="U1" library="74xx-eu" library_urn="urn:adsk.eagle:library:85" deviceset="74HCT595" device="" package3d_urn="urn:adsk.eagle:package:922/2" value="74HCT595"/>
<part name="C1" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="CAPACITOR" device="" package3d_urn="urn:adsk.eagle:package:23629/2" value="100nF"/>
<part name="R1" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R2" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J1" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L1 Gate"/>
<part name="R3" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R4" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J2" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L2 Front camera motion"/>
<part name="R5" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R6" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J3" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L3 Door 1"/>
<part name="R7" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R8" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J4" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L4 Door 2"/>
<part name="U2" library="74xx-eu" library_urn="urn:adsk.eagle:library:85" deviceset="74HCT595" device="" package3d_urn="urn:adsk.eagle:package:922/2" value="74HCT595"/>
<part name="C2" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="CAPACITOR" device="" package3d_urn="urn:adsk.eagle:package:23629/2" value="100nF"/>
<part name="R9" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R10" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J5" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L5 Motion 1"/>
<part name="R11" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R12" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J6" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L6 Motion 2"/>
<part name="R13" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R14" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J7" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L7 Door 3"/>
<part name="R15" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R16" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J8" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L8 Motion 3"/>
<part name="U3" library="74xx-eu" library_urn="urn:adsk.eagle:library:85" deviceset="74HCT595" device="" package3d_urn="urn:adsk.eagle:package:922/2" value="74HCT595"/>
<part name="C3" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="CAPACITOR" device="" package3d_urn="urn:adsk.eagle:package:23629/2" value="100nF"/>
<part name="R17" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R18" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J9" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L9 Door 4"/>
<part name="R19" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R20" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J10" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L10 Window 1"/>
<part name="R21" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R22" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J11" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L11 Garage door"/>
<part name="R23" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R24" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J12" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L12 Back camera motion"/>
<part name="U4" library="74xx-eu" library_urn="urn:adsk.eagle:library:85" deviceset="74HCT595" device="" package3d_urn="urn:adsk.eagle:package:922/2" value="74HCT595"/>
<part name="C4" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="CAPACITOR" device="" package3d_urn="urn:adsk.eagle:package:23629/2" value="100nF"/>
<part name="R25" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R26" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J13" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L13 Motion 4"/>
<part name="R27" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R28" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J14" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L14 Door 5"/>
<part name="R29" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R30" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J15" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L15 Door 6"/>
<part name="R31" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R32" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J16" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L16 Motion 5"/>
<part name="U5" library="74xx-eu" library_urn="urn:adsk.eagle:library:85" deviceset="74HCT595" device="" package3d_urn="urn:adsk.eagle:package:922/2" value="74HCT595"/>
<part name="C5" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="CAPACITOR" device="" package3d_urn="urn:adsk.eagle:package:23629/2" value="100nF"/>
<part name="R33" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R34" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J17" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L17 Door 7"/>
<part name="R35" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R36" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J18" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L18 Window 2"/>
<part name="R37" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R38" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J19" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L19 Window 3"/>
<part name="R39" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R40" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J20" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L20 Door 8"/>
<part name="U6" library="74xx-eu" library_urn="urn:adsk.eagle:library:85" deviceset="74HCT595" device="" package3d_urn="urn:adsk.eagle:package:922/2" value="74HCT595"/>
<part name="C6" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="CAPACITOR" device="" package3d_urn="urn:adsk.eagle:package:23629/2" value="100nF"/>
<part name="R41" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="680"/>
<part name="R42" library="rcl" library_urn="urn:adsk.eagle:library:334" deviceset="RESISTOR" device="" package3d_urn="urn:adsk.eagle:package:23491/2" value="470"/>
<part name="J21" library="synoptic" deviceset="LED_RG_CONNECTOR" device="" value="L21 Motion 6"/>
</parts>
<sheets>
<sheet>
<description>ESP32 and power</description>
<plain>
<wire x1="0" y1="0" x2="277" y2="0" width="0.4" layer="97"/>
<wire x1="277" y1="0" x2="277" y2="190" width="0.4" layer="97"/>
<wire x1="277" y1="190" x2="0" y2="190" width="0.4" layer="97"/>
<wire x1="0" y1="190" x2="0" y2="0" width="0.4" layer="97"/>
<wire x1="5" y1="5" x2="272" y2="5" width="0.2" layer="97"/>
<wire x1="272" y1="5" x2="272" y2="185" width="0.2" layer="97"/>
<wire x1="272" y1="185" x2="5" y2="185" width="0.2" layer="97"/>
<wire x1="5" y1="185" x2="5" y2="5" width="0.2" layer="97"/>
<wire x1="49.5" y1="0" x2="49.5" y2="5" width="0.2" layer="97"/>
<wire x1="49.5" y1="185" x2="49.5" y2="190" width="0.2" layer="97"/>
<wire x1="94" y1="0" x2="94" y2="5" width="0.2" layer="97"/>
<wire x1="94" y1="185" x2="94" y2="190" width="0.2" layer="97"/>
<wire x1="138.5" y1="0" x2="138.5" y2="5" width="0.2" layer="97"/>
<wire x1="138.5" y1="185" x2="138.5" y2="190" width="0.2" layer="97"/>
<wire x1="183" y1="0" x2="183" y2="5" width="0.2" layer="97"/>
<wire x1="183" y1="185" x2="183" y2="190" width="0.2" layer="97"/>
<wire x1="227.5" y1="0" x2="227.5" y2="5" width="0.2" layer="97"/>
<wire x1="227.5" y1="185" x2="227.5" y2="190" width="0.2" layer="97"/>
<text x="27.25" y="2.5" size="2.5" layer="97" align="center">1</text>
<text x="27.25" y="187.5" size="2.5" layer="97" align="center">1</text>
<text x="71.75" y="2.5" size="2.5" layer="97" align="center">2</text>
<text x="71.75" y="187.5" size="2.5" layer="97" align="center">2</text>
<text x="116.25" y="2.5" size="2.5" layer="97" align="center">3</text>
<text x="116.25" y="187.5" size="2.5" layer="97" align="center">3</text>
<text x="160.75" y="2.5" size="2.5" layer="97" align="center">4</text>
<text x="160.75" y="187.5" size="2.5" layer="97" align="center">4</text>
<text x="205.25" y="2.5" size="2.5" layer="97" align="center">5</text>
<text x="205.25" y="187.5" size="2.5" layer="97" align="center">5</text>
<text x="249.75" y="2.5" size="2.5" layer="97" align="center">6</text>
<text x="249.75" y="187.5" size="2.5" layer="97" align="center">6</text>
<text x="2.5" y="27.5" size="2.5" layer="97" align="center">D</text>
<text x="274.5" y="27.5" size="2.5" layer="97" align="center">D</text>
<text x="2.5" y="72.5" size="2.5" layer="97" align="center">C</text>
<text x="274.5" y="72.5" size="2.5" layer="97" align="center">C</text>
<wire x1="0" y1="50" x2="5" y2="50" width="0.2" layer="97"/>
<wire x1="272" y1="50" x2="277" y2="50" width="0.2" layer="97"/>
<text x="2.5" y="117.5" size="2.5" layer="97" align="center">B</text>
<text x="274.5" y="117.5" size="2.5" layer="97" align="center">B</text>
<wire x1="0" y1="95" x2="5" y2="95" width="0.2" layer="97"/>
<wire x1="272" y1="95" x2="277" y2="95" width="0.2" layer="97"/>
<text x="2.5" y="162.5" size="2.5" layer="97" align="center">A</text>
<text x="274.5" y="162.5" size="2.5" layer="97" align="center">A</text>
<wire x1="0" y1="140" x2="5" y2="140" width="0.2" layer="97"/>
<wire x1="272" y1="140" x2="277" y2="140" width="0.2" layer="97"/>
<text x="267" y="174" size="6.5" layer="94" align="bottom-right">ESP32 and power</text>
<wire x1="197" y1="5" x2="272" y2="5" width="0.3" layer="97"/>
<wire x1="272" y1="5" x2="272" y2="29" width="0.3" layer="97"/>
<wire x1="272" y1="29" x2="197" y2="29" width="0.3" layer="97"/>
<wire x1="197" y1="29" x2="197" y2="5" width="0.3" layer="97"/>
<wire x1="197" y1="21" x2="272" y2="21" width="0.2" layer="97"/>
<wire x1="197" y1="13" x2="272" y2="13" width="0.2" layer="97"/>
<text x="200" y="23" size="4" layer="97">Home Sentinel</text>
<text x="200" y="15" size="2.5" layer="97">07/12/2026</text>
<text x="200" y="7" size="1.9" layer="97">Sheet 1/7: ESP32 and power</text>
<text x="18" y="152" size="4" layer="94">Power</text>
<text x="136" y="152" size="4" layer="94">ESP32</text>
<text x="214" y="144" size="4" layer="94">OE pull-up</text>
<text x="12" y="48" size="2.5" layer="94">Wires with the same name are connected, also across sheets.</text>
<text x="12" y="42" size="2.5" layer="94">DATA = IO23   CLOCK = IO18   LATCH = IO19   OE = IO21 (brightness)</text>
<text x="12" y="36" size="2.5" layer="94">J22: terminals of the USB-C adapter. Do not power the DevKit USB port at the same time.</text>
</plain>
<instances>
<instance part="J22" gate="G$1" x="35.56" y="127" smashed="yes">
<attribute name="NAME" x="30.48" y="132.9" size="1.778" layer="95"/>
<attribute name="VALUE" x="30.48" y="119.1" size="1.778" layer="96"/>
</instance>
<instance part="C7" gate="G$1" x="76.2" y="121.92" smashed="yes">
<attribute name="NAME" x="79" y="122.52" size="1.778" layer="95"/>
<attribute name="VALUE" x="79" y="119.52" size="1.778" layer="96"/>
</instance>
<instance part="M1" gate="G$1" x="152.4" y="96.52" smashed="yes">
<attribute name="NAME" x="139.7" y="125.46" size="1.778" layer="95"/>
<attribute name="VALUE" x="139.7" y="65.58" size="1.778" layer="96"/>
</instance>
<instance part="R43" gate="G$1" x="231.14" y="127" smashed="yes">
<attribute name="NAME" x="228.6" y="128.6" size="1.778" layer="95"/>
<attribute name="VALUE" x="228.6" y="123.6" size="1.778" layer="96"/>
</instance>
</instances>
<busses>
</busses>
<nets>
<net name="+5V" class="1">
<segment>
<pinref part="J22" gate="G$1" pin="1"/>
<wire x1="40.64" y1="129.54" x2="48.26" y2="129.54" width="0.1524" layer="91"/>
<label x="48.26" y="129.54" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="C7" gate="G$1" pin="1"/>
<wire x1="76.2" y1="127" x2="76.2" y2="132.08" width="0.1524" layer="91"/>
<label x="76.2" y="132.08" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="M1" gate="G$1" pin="5V"/>
<wire x1="137.16" y1="73.66" x2="129.54" y2="73.66" width="0.1524" layer="91"/>
<label x="129.54" y="73.66" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="GND" class="1">
<segment>
<pinref part="J22" gate="G$1" pin="2"/>
<wire x1="40.64" y1="124.46" x2="48.26" y2="124.46" width="0.1524" layer="91"/>
<label x="48.26" y="124.46" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="C7" gate="G$1" pin="2"/>
<wire x1="76.2" y1="116.84" x2="76.2" y2="111.76" width="0.1524" layer="91"/>
<label x="76.2" y="111.76" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="M1" gate="G$1" pin="GND@1"/>
<wire x1="137.16" y1="86.36" x2="129.54" y2="86.36" width="0.1524" layer="91"/>
<label x="129.54" y="86.36" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="M1" gate="G$1" pin="GND@2"/>
<wire x1="167.64" y1="119.38" x2="175.26" y2="119.38" width="0.1524" layer="91"/>
<label x="175.26" y="119.38" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="M1" gate="G$1" pin="GND@3"/>
<wire x1="167.64" y1="104.14" x2="175.26" y2="104.14" width="0.1524" layer="91"/>
<label x="175.26" y="104.14" size="1.778" layer="95"/>
</segment>
</net>
<net name="+3V3" class="0">
<segment>
<pinref part="M1" gate="G$1" pin="3V3"/>
<wire x1="137.16" y1="119.38" x2="129.54" y2="119.38" width="0.1524" layer="91"/>
<label x="129.54" y="119.38" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="R43" gate="G$1" pin="1"/>
<wire x1="226.06" y1="127" x2="218.44" y2="127" width="0.1524" layer="91"/>
<label x="218.44" y="127" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="DATA" class="0">
<segment>
<pinref part="M1" gate="G$1" pin="IO23"/>
<wire x1="167.64" y1="116.84" x2="175.26" y2="116.84" width="0.1524" layer="91"/>
<label x="175.26" y="116.84" size="1.778" layer="95"/>
</segment>
</net>
<net name="CLOCK" class="0">
<segment>
<pinref part="M1" gate="G$1" pin="IO18"/>
<wire x1="167.64" y1="99.06" x2="175.26" y2="99.06" width="0.1524" layer="91"/>
<label x="175.26" y="99.06" size="1.778" layer="95"/>
</segment>
</net>
<net name="LATCH" class="0">
<segment>
<pinref part="M1" gate="G$1" pin="IO19"/>
<wire x1="167.64" y1="101.6" x2="175.26" y2="101.6" width="0.1524" layer="91"/>
<label x="175.26" y="101.6" size="1.778" layer="95"/>
</segment>
</net>
<net name="OE" class="0">
<segment>
<pinref part="M1" gate="G$1" pin="IO21"/>
<wire x1="167.64" y1="106.68" x2="175.26" y2="106.68" width="0.1524" layer="91"/>
<label x="175.26" y="106.68" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="R43" gate="G$1" pin="2"/>
<wire x1="236.22" y1="127" x2="243.84" y2="127" width="0.1524" layer="91"/>
<label x="243.84" y="127" size="1.778" layer="95"/>
</segment>
</net>
</nets>
</sheet>
<sheet>
<description>U1: LED 1-4, ground floor</description>
<plain>
<wire x1="0" y1="0" x2="277" y2="0" width="0.4" layer="97"/>
<wire x1="277" y1="0" x2="277" y2="190" width="0.4" layer="97"/>
<wire x1="277" y1="190" x2="0" y2="190" width="0.4" layer="97"/>
<wire x1="0" y1="190" x2="0" y2="0" width="0.4" layer="97"/>
<wire x1="5" y1="5" x2="272" y2="5" width="0.2" layer="97"/>
<wire x1="272" y1="5" x2="272" y2="185" width="0.2" layer="97"/>
<wire x1="272" y1="185" x2="5" y2="185" width="0.2" layer="97"/>
<wire x1="5" y1="185" x2="5" y2="5" width="0.2" layer="97"/>
<wire x1="49.5" y1="0" x2="49.5" y2="5" width="0.2" layer="97"/>
<wire x1="49.5" y1="185" x2="49.5" y2="190" width="0.2" layer="97"/>
<wire x1="94" y1="0" x2="94" y2="5" width="0.2" layer="97"/>
<wire x1="94" y1="185" x2="94" y2="190" width="0.2" layer="97"/>
<wire x1="138.5" y1="0" x2="138.5" y2="5" width="0.2" layer="97"/>
<wire x1="138.5" y1="185" x2="138.5" y2="190" width="0.2" layer="97"/>
<wire x1="183" y1="0" x2="183" y2="5" width="0.2" layer="97"/>
<wire x1="183" y1="185" x2="183" y2="190" width="0.2" layer="97"/>
<wire x1="227.5" y1="0" x2="227.5" y2="5" width="0.2" layer="97"/>
<wire x1="227.5" y1="185" x2="227.5" y2="190" width="0.2" layer="97"/>
<text x="27.25" y="2.5" size="2.5" layer="97" align="center">1</text>
<text x="27.25" y="187.5" size="2.5" layer="97" align="center">1</text>
<text x="71.75" y="2.5" size="2.5" layer="97" align="center">2</text>
<text x="71.75" y="187.5" size="2.5" layer="97" align="center">2</text>
<text x="116.25" y="2.5" size="2.5" layer="97" align="center">3</text>
<text x="116.25" y="187.5" size="2.5" layer="97" align="center">3</text>
<text x="160.75" y="2.5" size="2.5" layer="97" align="center">4</text>
<text x="160.75" y="187.5" size="2.5" layer="97" align="center">4</text>
<text x="205.25" y="2.5" size="2.5" layer="97" align="center">5</text>
<text x="205.25" y="187.5" size="2.5" layer="97" align="center">5</text>
<text x="249.75" y="2.5" size="2.5" layer="97" align="center">6</text>
<text x="249.75" y="187.5" size="2.5" layer="97" align="center">6</text>
<text x="2.5" y="27.5" size="2.5" layer="97" align="center">D</text>
<text x="274.5" y="27.5" size="2.5" layer="97" align="center">D</text>
<text x="2.5" y="72.5" size="2.5" layer="97" align="center">C</text>
<text x="274.5" y="72.5" size="2.5" layer="97" align="center">C</text>
<wire x1="0" y1="50" x2="5" y2="50" width="0.2" layer="97"/>
<wire x1="272" y1="50" x2="277" y2="50" width="0.2" layer="97"/>
<text x="2.5" y="117.5" size="2.5" layer="97" align="center">B</text>
<text x="274.5" y="117.5" size="2.5" layer="97" align="center">B</text>
<wire x1="0" y1="95" x2="5" y2="95" width="0.2" layer="97"/>
<wire x1="272" y1="95" x2="277" y2="95" width="0.2" layer="97"/>
<text x="2.5" y="162.5" size="2.5" layer="97" align="center">A</text>
<text x="274.5" y="162.5" size="2.5" layer="97" align="center">A</text>
<wire x1="0" y1="140" x2="5" y2="140" width="0.2" layer="97"/>
<wire x1="272" y1="140" x2="277" y2="140" width="0.2" layer="97"/>
<text x="267" y="174" size="6.5" layer="94" align="bottom-right">U1: LED 1-4</text>
<wire x1="197" y1="5" x2="272" y2="5" width="0.3" layer="97"/>
<wire x1="272" y1="5" x2="272" y2="29" width="0.3" layer="97"/>
<wire x1="272" y1="29" x2="197" y2="29" width="0.3" layer="97"/>
<wire x1="197" y1="29" x2="197" y2="5" width="0.3" layer="97"/>
<wire x1="197" y1="21" x2="272" y2="21" width="0.2" layer="97"/>
<wire x1="197" y1="13" x2="272" y2="13" width="0.2" layer="97"/>
<text x="200" y="23" size="4" layer="97">Home Sentinel</text>
<text x="200" y="15" size="2.5" layer="97">07/12/2026</text>
<text x="200" y="7" size="1.9" layer="97">Sheet 2/7: U1: LED 1-4, ground floor</text>
</plain>
<instances>
<instance part="U1" gate="G$1" x="60.96" y="157.48" smashed="yes">
<attribute name="NAME" x="48.26" y="163.56" size="1.778" layer="95"/>
<attribute name="VALUE" x="48.26" y="9.7" size="1.778" layer="96"/>
</instance>
<instance part="C1" gate="G$1" x="30.48" y="55.88" smashed="yes">
<attribute name="NAME" x="33.28" y="56.48" size="1.778" layer="95"/>
<attribute name="VALUE" x="33.28" y="53.48" size="1.778" layer="96"/>
</instance>
<instance part="R1" gate="G$1" x="111.76" y="157.48" smashed="yes">
<attribute name="NAME" x="109.22" y="159.08" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="154.08" size="1.778" layer="96"/>
</instance>
<instance part="R2" gate="G$1" x="111.76" y="142.24" smashed="yes">
<attribute name="NAME" x="109.22" y="143.84" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="138.84" size="1.778" layer="96"/>
</instance>
<instance part="J1" gate="G$1" x="167.64" y="149.86" smashed="yes">
<attribute name="NAME" x="157.48" y="163.66" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="163.66" size="1.778" layer="96"/>
</instance>
<instance part="R3" gate="G$1" x="111.76" y="119.38" smashed="yes">
<attribute name="NAME" x="109.22" y="120.98" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="115.98" size="1.778" layer="96"/>
</instance>
<instance part="R4" gate="G$1" x="111.76" y="104.14" smashed="yes">
<attribute name="NAME" x="109.22" y="105.74" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="100.74" size="1.778" layer="96"/>
</instance>
<instance part="J2" gate="G$1" x="167.64" y="111.76" smashed="yes">
<attribute name="NAME" x="157.48" y="125.56" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="125.56" size="1.778" layer="96"/>
</instance>
<instance part="R5" gate="G$1" x="111.76" y="81.28" smashed="yes">
<attribute name="NAME" x="109.22" y="82.88" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="77.88" size="1.778" layer="96"/>
</instance>
<instance part="R6" gate="G$1" x="111.76" y="66.04" smashed="yes">
<attribute name="NAME" x="109.22" y="67.64" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="62.64" size="1.778" layer="96"/>
</instance>
<instance part="J3" gate="G$1" x="167.64" y="73.66" smashed="yes">
<attribute name="NAME" x="157.48" y="87.46" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="87.46" size="1.778" layer="96"/>
</instance>
<instance part="R7" gate="G$1" x="111.76" y="43.18" smashed="yes">
<attribute name="NAME" x="109.22" y="44.78" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="39.78" size="1.778" layer="96"/>
</instance>
<instance part="R8" gate="G$1" x="111.76" y="27.94" smashed="yes">
<attribute name="NAME" x="109.22" y="29.54" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="24.54" size="1.778" layer="96"/>
</instance>
<instance part="J4" gate="G$1" x="167.64" y="35.56" smashed="yes">
<attribute name="NAME" x="157.48" y="49.36" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="49.36" size="1.778" layer="96"/>
</instance>
</instances>
<busses>
</busses>
<nets>
<net name="U1_QA" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="QA"/>
<pinref part="R1" gate="G$1" pin="1"/>
<wire x1="76.2" y1="157.48" x2="106.68" y2="157.48" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L1_R" class="0">
<segment>
<pinref part="R1" gate="G$1" pin="2"/>
<pinref part="J1" gate="G$1" pin="1"/>
<wire x1="116.84" y1="157.48" x2="154.94" y2="157.48" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U1_QB" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="QB"/>
<pinref part="R2" gate="G$1" pin="1"/>
<wire x1="76.2" y1="142.24" x2="106.68" y2="142.24" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L1_G" class="0">
<segment>
<pinref part="R2" gate="G$1" pin="2"/>
<pinref part="J1" gate="G$1" pin="3"/>
<wire x1="116.84" y1="142.24" x2="154.94" y2="142.24" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U1_QC" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="QC"/>
<pinref part="R3" gate="G$1" pin="1"/>
<wire x1="76.2" y1="119.38" x2="106.68" y2="119.38" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L2_R" class="0">
<segment>
<pinref part="R3" gate="G$1" pin="2"/>
<pinref part="J2" gate="G$1" pin="1"/>
<wire x1="116.84" y1="119.38" x2="154.94" y2="119.38" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U1_QD" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="QD"/>
<pinref part="R4" gate="G$1" pin="1"/>
<wire x1="76.2" y1="104.14" x2="106.68" y2="104.14" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L2_G" class="0">
<segment>
<pinref part="R4" gate="G$1" pin="2"/>
<pinref part="J2" gate="G$1" pin="3"/>
<wire x1="116.84" y1="104.14" x2="154.94" y2="104.14" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U1_QE" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="QE"/>
<pinref part="R5" gate="G$1" pin="1"/>
<wire x1="76.2" y1="81.28" x2="106.68" y2="81.28" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L3_R" class="0">
<segment>
<pinref part="R5" gate="G$1" pin="2"/>
<pinref part="J3" gate="G$1" pin="1"/>
<wire x1="116.84" y1="81.28" x2="154.94" y2="81.28" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U1_QF" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="QF"/>
<pinref part="R6" gate="G$1" pin="1"/>
<wire x1="76.2" y1="66.04" x2="106.68" y2="66.04" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L3_G" class="0">
<segment>
<pinref part="R6" gate="G$1" pin="2"/>
<pinref part="J3" gate="G$1" pin="3"/>
<wire x1="116.84" y1="66.04" x2="154.94" y2="66.04" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U1_QG" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="QG"/>
<pinref part="R7" gate="G$1" pin="1"/>
<wire x1="76.2" y1="43.18" x2="106.68" y2="43.18" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L4_R" class="0">
<segment>
<pinref part="R7" gate="G$1" pin="2"/>
<pinref part="J4" gate="G$1" pin="1"/>
<wire x1="116.84" y1="43.18" x2="154.94" y2="43.18" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U1_QH" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="QH"/>
<pinref part="R8" gate="G$1" pin="1"/>
<wire x1="76.2" y1="27.94" x2="106.68" y2="27.94" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L4_G" class="0">
<segment>
<pinref part="R8" gate="G$1" pin="2"/>
<pinref part="J4" gate="G$1" pin="3"/>
<wire x1="116.84" y1="27.94" x2="154.94" y2="27.94" width="0.1524" layer="91"/>
</segment>
</net>
<net name="DATA" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="SER"/>
<wire x1="45.72" y1="157.48" x2="38.1" y2="157.48" width="0.1524" layer="91"/>
<label x="38.1" y="157.48" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="CLOCK" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="SRCLK"/>
<wire x1="45.72" y1="149.86" x2="38.1" y2="149.86" width="0.1524" layer="91"/>
<label x="38.1" y="149.86" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="LATCH" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="RCLK"/>
<wire x1="45.72" y1="142.24" x2="38.1" y2="142.24" width="0.1524" layer="91"/>
<label x="38.1" y="142.24" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="OE" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="OE"/>
<wire x1="45.72" y1="134.62" x2="38.1" y2="134.62" width="0.1524" layer="91"/>
<label x="38.1" y="134.62" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="+5V" class="1">
<segment>
<pinref part="U1" gate="G$1" pin="SRCLR"/>
<wire x1="45.72" y1="127" x2="38.1" y2="127" width="0.1524" layer="91"/>
<label x="38.1" y="127" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="U1" gate="G$1" pin="VCC"/>
<wire x1="45.72" y1="119.38" x2="38.1" y2="119.38" width="0.1524" layer="91"/>
<label x="38.1" y="119.38" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="C1" gate="G$1" pin="1"/>
<wire x1="30.48" y1="60.96" x2="30.48" y2="66.04" width="0.1524" layer="91"/>
<label x="30.48" y="66.04" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J1" gate="G$1" pin="2"/>
<wire x1="182.88" y1="149.86" x2="190.5" y2="149.86" width="0.1524" layer="91"/>
<label x="190.5" y="149.86" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="2"/>
<wire x1="182.88" y1="111.76" x2="190.5" y2="111.76" width="0.1524" layer="91"/>
<label x="190.5" y="111.76" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J3" gate="G$1" pin="2"/>
<wire x1="182.88" y1="73.66" x2="190.5" y2="73.66" width="0.1524" layer="91"/>
<label x="190.5" y="73.66" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J4" gate="G$1" pin="2"/>
<wire x1="182.88" y1="35.56" x2="190.5" y2="35.56" width="0.1524" layer="91"/>
<label x="190.5" y="35.56" size="1.778" layer="95"/>
</segment>
</net>
<net name="GND" class="1">
<segment>
<pinref part="U1" gate="G$1" pin="GND"/>
<wire x1="45.72" y1="111.76" x2="38.1" y2="111.76" width="0.1524" layer="91"/>
<label x="38.1" y="111.76" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="C1" gate="G$1" pin="2"/>
<wire x1="30.48" y1="50.8" x2="30.48" y2="45.72" width="0.1524" layer="91"/>
<label x="30.48" y="45.72" size="1.778" layer="95"/>
</segment>
</net>
<net name="CHAIN1" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="QH'"/>
<wire x1="76.2" y1="17.78" x2="83.82" y2="17.78" width="0.1524" layer="91"/>
<label x="83.82" y="17.78" size="1.778" layer="95"/>
</segment>
</net>
</nets>
</sheet>
<sheet>
<description>U2: LED 5-8, ground floor</description>
<plain>
<wire x1="0" y1="0" x2="277" y2="0" width="0.4" layer="97"/>
<wire x1="277" y1="0" x2="277" y2="190" width="0.4" layer="97"/>
<wire x1="277" y1="190" x2="0" y2="190" width="0.4" layer="97"/>
<wire x1="0" y1="190" x2="0" y2="0" width="0.4" layer="97"/>
<wire x1="5" y1="5" x2="272" y2="5" width="0.2" layer="97"/>
<wire x1="272" y1="5" x2="272" y2="185" width="0.2" layer="97"/>
<wire x1="272" y1="185" x2="5" y2="185" width="0.2" layer="97"/>
<wire x1="5" y1="185" x2="5" y2="5" width="0.2" layer="97"/>
<wire x1="49.5" y1="0" x2="49.5" y2="5" width="0.2" layer="97"/>
<wire x1="49.5" y1="185" x2="49.5" y2="190" width="0.2" layer="97"/>
<wire x1="94" y1="0" x2="94" y2="5" width="0.2" layer="97"/>
<wire x1="94" y1="185" x2="94" y2="190" width="0.2" layer="97"/>
<wire x1="138.5" y1="0" x2="138.5" y2="5" width="0.2" layer="97"/>
<wire x1="138.5" y1="185" x2="138.5" y2="190" width="0.2" layer="97"/>
<wire x1="183" y1="0" x2="183" y2="5" width="0.2" layer="97"/>
<wire x1="183" y1="185" x2="183" y2="190" width="0.2" layer="97"/>
<wire x1="227.5" y1="0" x2="227.5" y2="5" width="0.2" layer="97"/>
<wire x1="227.5" y1="185" x2="227.5" y2="190" width="0.2" layer="97"/>
<text x="27.25" y="2.5" size="2.5" layer="97" align="center">1</text>
<text x="27.25" y="187.5" size="2.5" layer="97" align="center">1</text>
<text x="71.75" y="2.5" size="2.5" layer="97" align="center">2</text>
<text x="71.75" y="187.5" size="2.5" layer="97" align="center">2</text>
<text x="116.25" y="2.5" size="2.5" layer="97" align="center">3</text>
<text x="116.25" y="187.5" size="2.5" layer="97" align="center">3</text>
<text x="160.75" y="2.5" size="2.5" layer="97" align="center">4</text>
<text x="160.75" y="187.5" size="2.5" layer="97" align="center">4</text>
<text x="205.25" y="2.5" size="2.5" layer="97" align="center">5</text>
<text x="205.25" y="187.5" size="2.5" layer="97" align="center">5</text>
<text x="249.75" y="2.5" size="2.5" layer="97" align="center">6</text>
<text x="249.75" y="187.5" size="2.5" layer="97" align="center">6</text>
<text x="2.5" y="27.5" size="2.5" layer="97" align="center">D</text>
<text x="274.5" y="27.5" size="2.5" layer="97" align="center">D</text>
<text x="2.5" y="72.5" size="2.5" layer="97" align="center">C</text>
<text x="274.5" y="72.5" size="2.5" layer="97" align="center">C</text>
<wire x1="0" y1="50" x2="5" y2="50" width="0.2" layer="97"/>
<wire x1="272" y1="50" x2="277" y2="50" width="0.2" layer="97"/>
<text x="2.5" y="117.5" size="2.5" layer="97" align="center">B</text>
<text x="274.5" y="117.5" size="2.5" layer="97" align="center">B</text>
<wire x1="0" y1="95" x2="5" y2="95" width="0.2" layer="97"/>
<wire x1="272" y1="95" x2="277" y2="95" width="0.2" layer="97"/>
<text x="2.5" y="162.5" size="2.5" layer="97" align="center">A</text>
<text x="274.5" y="162.5" size="2.5" layer="97" align="center">A</text>
<wire x1="0" y1="140" x2="5" y2="140" width="0.2" layer="97"/>
<wire x1="272" y1="140" x2="277" y2="140" width="0.2" layer="97"/>
<text x="267" y="174" size="6.5" layer="94" align="bottom-right">U2: LED 5-8</text>
<wire x1="197" y1="5" x2="272" y2="5" width="0.3" layer="97"/>
<wire x1="272" y1="5" x2="272" y2="29" width="0.3" layer="97"/>
<wire x1="272" y1="29" x2="197" y2="29" width="0.3" layer="97"/>
<wire x1="197" y1="29" x2="197" y2="5" width="0.3" layer="97"/>
<wire x1="197" y1="21" x2="272" y2="21" width="0.2" layer="97"/>
<wire x1="197" y1="13" x2="272" y2="13" width="0.2" layer="97"/>
<text x="200" y="23" size="4" layer="97">Home Sentinel</text>
<text x="200" y="15" size="2.5" layer="97">07/12/2026</text>
<text x="200" y="7" size="1.9" layer="97">Sheet 3/7: U2: LED 5-8, ground floor</text>
</plain>
<instances>
<instance part="U2" gate="G$1" x="60.96" y="157.48" smashed="yes">
<attribute name="NAME" x="48.26" y="163.56" size="1.778" layer="95"/>
<attribute name="VALUE" x="48.26" y="9.7" size="1.778" layer="96"/>
</instance>
<instance part="C2" gate="G$1" x="30.48" y="55.88" smashed="yes">
<attribute name="NAME" x="33.28" y="56.48" size="1.778" layer="95"/>
<attribute name="VALUE" x="33.28" y="53.48" size="1.778" layer="96"/>
</instance>
<instance part="R9" gate="G$1" x="111.76" y="157.48" smashed="yes">
<attribute name="NAME" x="109.22" y="159.08" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="154.08" size="1.778" layer="96"/>
</instance>
<instance part="R10" gate="G$1" x="111.76" y="142.24" smashed="yes">
<attribute name="NAME" x="109.22" y="143.84" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="138.84" size="1.778" layer="96"/>
</instance>
<instance part="J5" gate="G$1" x="167.64" y="149.86" smashed="yes">
<attribute name="NAME" x="157.48" y="163.66" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="163.66" size="1.778" layer="96"/>
</instance>
<instance part="R11" gate="G$1" x="111.76" y="119.38" smashed="yes">
<attribute name="NAME" x="109.22" y="120.98" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="115.98" size="1.778" layer="96"/>
</instance>
<instance part="R12" gate="G$1" x="111.76" y="104.14" smashed="yes">
<attribute name="NAME" x="109.22" y="105.74" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="100.74" size="1.778" layer="96"/>
</instance>
<instance part="J6" gate="G$1" x="167.64" y="111.76" smashed="yes">
<attribute name="NAME" x="157.48" y="125.56" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="125.56" size="1.778" layer="96"/>
</instance>
<instance part="R13" gate="G$1" x="111.76" y="81.28" smashed="yes">
<attribute name="NAME" x="109.22" y="82.88" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="77.88" size="1.778" layer="96"/>
</instance>
<instance part="R14" gate="G$1" x="111.76" y="66.04" smashed="yes">
<attribute name="NAME" x="109.22" y="67.64" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="62.64" size="1.778" layer="96"/>
</instance>
<instance part="J7" gate="G$1" x="167.64" y="73.66" smashed="yes">
<attribute name="NAME" x="157.48" y="87.46" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="87.46" size="1.778" layer="96"/>
</instance>
<instance part="R15" gate="G$1" x="111.76" y="43.18" smashed="yes">
<attribute name="NAME" x="109.22" y="44.78" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="39.78" size="1.778" layer="96"/>
</instance>
<instance part="R16" gate="G$1" x="111.76" y="27.94" smashed="yes">
<attribute name="NAME" x="109.22" y="29.54" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="24.54" size="1.778" layer="96"/>
</instance>
<instance part="J8" gate="G$1" x="167.64" y="35.56" smashed="yes">
<attribute name="NAME" x="157.48" y="49.36" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="49.36" size="1.778" layer="96"/>
</instance>
</instances>
<busses>
</busses>
<nets>
<net name="U2_QA" class="0">
<segment>
<pinref part="U2" gate="G$1" pin="QA"/>
<pinref part="R9" gate="G$1" pin="1"/>
<wire x1="76.2" y1="157.48" x2="106.68" y2="157.48" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L5_R" class="0">
<segment>
<pinref part="R9" gate="G$1" pin="2"/>
<pinref part="J5" gate="G$1" pin="1"/>
<wire x1="116.84" y1="157.48" x2="154.94" y2="157.48" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U2_QB" class="0">
<segment>
<pinref part="U2" gate="G$1" pin="QB"/>
<pinref part="R10" gate="G$1" pin="1"/>
<wire x1="76.2" y1="142.24" x2="106.68" y2="142.24" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L5_G" class="0">
<segment>
<pinref part="R10" gate="G$1" pin="2"/>
<pinref part="J5" gate="G$1" pin="3"/>
<wire x1="116.84" y1="142.24" x2="154.94" y2="142.24" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U2_QC" class="0">
<segment>
<pinref part="U2" gate="G$1" pin="QC"/>
<pinref part="R11" gate="G$1" pin="1"/>
<wire x1="76.2" y1="119.38" x2="106.68" y2="119.38" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L6_R" class="0">
<segment>
<pinref part="R11" gate="G$1" pin="2"/>
<pinref part="J6" gate="G$1" pin="1"/>
<wire x1="116.84" y1="119.38" x2="154.94" y2="119.38" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U2_QD" class="0">
<segment>
<pinref part="U2" gate="G$1" pin="QD"/>
<pinref part="R12" gate="G$1" pin="1"/>
<wire x1="76.2" y1="104.14" x2="106.68" y2="104.14" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L6_G" class="0">
<segment>
<pinref part="R12" gate="G$1" pin="2"/>
<pinref part="J6" gate="G$1" pin="3"/>
<wire x1="116.84" y1="104.14" x2="154.94" y2="104.14" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U2_QE" class="0">
<segment>
<pinref part="U2" gate="G$1" pin="QE"/>
<pinref part="R13" gate="G$1" pin="1"/>
<wire x1="76.2" y1="81.28" x2="106.68" y2="81.28" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L7_R" class="0">
<segment>
<pinref part="R13" gate="G$1" pin="2"/>
<pinref part="J7" gate="G$1" pin="1"/>
<wire x1="116.84" y1="81.28" x2="154.94" y2="81.28" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U2_QF" class="0">
<segment>
<pinref part="U2" gate="G$1" pin="QF"/>
<pinref part="R14" gate="G$1" pin="1"/>
<wire x1="76.2" y1="66.04" x2="106.68" y2="66.04" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L7_G" class="0">
<segment>
<pinref part="R14" gate="G$1" pin="2"/>
<pinref part="J7" gate="G$1" pin="3"/>
<wire x1="116.84" y1="66.04" x2="154.94" y2="66.04" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U2_QG" class="0">
<segment>
<pinref part="U2" gate="G$1" pin="QG"/>
<pinref part="R15" gate="G$1" pin="1"/>
<wire x1="76.2" y1="43.18" x2="106.68" y2="43.18" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L8_R" class="0">
<segment>
<pinref part="R15" gate="G$1" pin="2"/>
<pinref part="J8" gate="G$1" pin="1"/>
<wire x1="116.84" y1="43.18" x2="154.94" y2="43.18" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U2_QH" class="0">
<segment>
<pinref part="U2" gate="G$1" pin="QH"/>
<pinref part="R16" gate="G$1" pin="1"/>
<wire x1="76.2" y1="27.94" x2="106.68" y2="27.94" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L8_G" class="0">
<segment>
<pinref part="R16" gate="G$1" pin="2"/>
<pinref part="J8" gate="G$1" pin="3"/>
<wire x1="116.84" y1="27.94" x2="154.94" y2="27.94" width="0.1524" layer="91"/>
</segment>
</net>
<net name="CHAIN1" class="0">
<segment>
<pinref part="U2" gate="G$1" pin="SER"/>
<wire x1="45.72" y1="157.48" x2="38.1" y2="157.48" width="0.1524" layer="91"/>
<label x="38.1" y="157.48" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="CLOCK" class="0">
<segment>
<pinref part="U2" gate="G$1" pin="SRCLK"/>
<wire x1="45.72" y1="149.86" x2="38.1" y2="149.86" width="0.1524" layer="91"/>
<label x="38.1" y="149.86" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="LATCH" class="0">
<segment>
<pinref part="U2" gate="G$1" pin="RCLK"/>
<wire x1="45.72" y1="142.24" x2="38.1" y2="142.24" width="0.1524" layer="91"/>
<label x="38.1" y="142.24" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="OE" class="0">
<segment>
<pinref part="U2" gate="G$1" pin="OE"/>
<wire x1="45.72" y1="134.62" x2="38.1" y2="134.62" width="0.1524" layer="91"/>
<label x="38.1" y="134.62" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="+5V" class="1">
<segment>
<pinref part="U2" gate="G$1" pin="SRCLR"/>
<wire x1="45.72" y1="127" x2="38.1" y2="127" width="0.1524" layer="91"/>
<label x="38.1" y="127" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="U2" gate="G$1" pin="VCC"/>
<wire x1="45.72" y1="119.38" x2="38.1" y2="119.38" width="0.1524" layer="91"/>
<label x="38.1" y="119.38" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="C2" gate="G$1" pin="1"/>
<wire x1="30.48" y1="60.96" x2="30.48" y2="66.04" width="0.1524" layer="91"/>
<label x="30.48" y="66.04" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J5" gate="G$1" pin="2"/>
<wire x1="182.88" y1="149.86" x2="190.5" y2="149.86" width="0.1524" layer="91"/>
<label x="190.5" y="149.86" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J6" gate="G$1" pin="2"/>
<wire x1="182.88" y1="111.76" x2="190.5" y2="111.76" width="0.1524" layer="91"/>
<label x="190.5" y="111.76" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J7" gate="G$1" pin="2"/>
<wire x1="182.88" y1="73.66" x2="190.5" y2="73.66" width="0.1524" layer="91"/>
<label x="190.5" y="73.66" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J8" gate="G$1" pin="2"/>
<wire x1="182.88" y1="35.56" x2="190.5" y2="35.56" width="0.1524" layer="91"/>
<label x="190.5" y="35.56" size="1.778" layer="95"/>
</segment>
</net>
<net name="GND" class="1">
<segment>
<pinref part="U2" gate="G$1" pin="GND"/>
<wire x1="45.72" y1="111.76" x2="38.1" y2="111.76" width="0.1524" layer="91"/>
<label x="38.1" y="111.76" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="C2" gate="G$1" pin="2"/>
<wire x1="30.48" y1="50.8" x2="30.48" y2="45.72" width="0.1524" layer="91"/>
<label x="30.48" y="45.72" size="1.778" layer="95"/>
</segment>
</net>
<net name="CHAIN2" class="0">
<segment>
<pinref part="U2" gate="G$1" pin="QH'"/>
<wire x1="76.2" y1="17.78" x2="83.82" y2="17.78" width="0.1524" layer="91"/>
<label x="83.82" y="17.78" size="1.778" layer="95"/>
</segment>
</net>
</nets>
</sheet>
<sheet>
<description>U3: LED 9-12, ground floor</description>
<plain>
<wire x1="0" y1="0" x2="277" y2="0" width="0.4" layer="97"/>
<wire x1="277" y1="0" x2="277" y2="190" width="0.4" layer="97"/>
<wire x1="277" y1="190" x2="0" y2="190" width="0.4" layer="97"/>
<wire x1="0" y1="190" x2="0" y2="0" width="0.4" layer="97"/>
<wire x1="5" y1="5" x2="272" y2="5" width="0.2" layer="97"/>
<wire x1="272" y1="5" x2="272" y2="185" width="0.2" layer="97"/>
<wire x1="272" y1="185" x2="5" y2="185" width="0.2" layer="97"/>
<wire x1="5" y1="185" x2="5" y2="5" width="0.2" layer="97"/>
<wire x1="49.5" y1="0" x2="49.5" y2="5" width="0.2" layer="97"/>
<wire x1="49.5" y1="185" x2="49.5" y2="190" width="0.2" layer="97"/>
<wire x1="94" y1="0" x2="94" y2="5" width="0.2" layer="97"/>
<wire x1="94" y1="185" x2="94" y2="190" width="0.2" layer="97"/>
<wire x1="138.5" y1="0" x2="138.5" y2="5" width="0.2" layer="97"/>
<wire x1="138.5" y1="185" x2="138.5" y2="190" width="0.2" layer="97"/>
<wire x1="183" y1="0" x2="183" y2="5" width="0.2" layer="97"/>
<wire x1="183" y1="185" x2="183" y2="190" width="0.2" layer="97"/>
<wire x1="227.5" y1="0" x2="227.5" y2="5" width="0.2" layer="97"/>
<wire x1="227.5" y1="185" x2="227.5" y2="190" width="0.2" layer="97"/>
<text x="27.25" y="2.5" size="2.5" layer="97" align="center">1</text>
<text x="27.25" y="187.5" size="2.5" layer="97" align="center">1</text>
<text x="71.75" y="2.5" size="2.5" layer="97" align="center">2</text>
<text x="71.75" y="187.5" size="2.5" layer="97" align="center">2</text>
<text x="116.25" y="2.5" size="2.5" layer="97" align="center">3</text>
<text x="116.25" y="187.5" size="2.5" layer="97" align="center">3</text>
<text x="160.75" y="2.5" size="2.5" layer="97" align="center">4</text>
<text x="160.75" y="187.5" size="2.5" layer="97" align="center">4</text>
<text x="205.25" y="2.5" size="2.5" layer="97" align="center">5</text>
<text x="205.25" y="187.5" size="2.5" layer="97" align="center">5</text>
<text x="249.75" y="2.5" size="2.5" layer="97" align="center">6</text>
<text x="249.75" y="187.5" size="2.5" layer="97" align="center">6</text>
<text x="2.5" y="27.5" size="2.5" layer="97" align="center">D</text>
<text x="274.5" y="27.5" size="2.5" layer="97" align="center">D</text>
<text x="2.5" y="72.5" size="2.5" layer="97" align="center">C</text>
<text x="274.5" y="72.5" size="2.5" layer="97" align="center">C</text>
<wire x1="0" y1="50" x2="5" y2="50" width="0.2" layer="97"/>
<wire x1="272" y1="50" x2="277" y2="50" width="0.2" layer="97"/>
<text x="2.5" y="117.5" size="2.5" layer="97" align="center">B</text>
<text x="274.5" y="117.5" size="2.5" layer="97" align="center">B</text>
<wire x1="0" y1="95" x2="5" y2="95" width="0.2" layer="97"/>
<wire x1="272" y1="95" x2="277" y2="95" width="0.2" layer="97"/>
<text x="2.5" y="162.5" size="2.5" layer="97" align="center">A</text>
<text x="274.5" y="162.5" size="2.5" layer="97" align="center">A</text>
<wire x1="0" y1="140" x2="5" y2="140" width="0.2" layer="97"/>
<wire x1="272" y1="140" x2="277" y2="140" width="0.2" layer="97"/>
<text x="267" y="174" size="6.5" layer="94" align="bottom-right">U3: LED 9-12</text>
<wire x1="197" y1="5" x2="272" y2="5" width="0.3" layer="97"/>
<wire x1="272" y1="5" x2="272" y2="29" width="0.3" layer="97"/>
<wire x1="272" y1="29" x2="197" y2="29" width="0.3" layer="97"/>
<wire x1="197" y1="29" x2="197" y2="5" width="0.3" layer="97"/>
<wire x1="197" y1="21" x2="272" y2="21" width="0.2" layer="97"/>
<wire x1="197" y1="13" x2="272" y2="13" width="0.2" layer="97"/>
<text x="200" y="23" size="4" layer="97">Home Sentinel</text>
<text x="200" y="15" size="2.5" layer="97">07/12/2026</text>
<text x="200" y="7" size="1.9" layer="97">Sheet 4/7: U3: LED 9-12, ground floor</text>
</plain>
<instances>
<instance part="U3" gate="G$1" x="60.96" y="157.48" smashed="yes">
<attribute name="NAME" x="48.26" y="163.56" size="1.778" layer="95"/>
<attribute name="VALUE" x="48.26" y="9.7" size="1.778" layer="96"/>
</instance>
<instance part="C3" gate="G$1" x="30.48" y="55.88" smashed="yes">
<attribute name="NAME" x="33.28" y="56.48" size="1.778" layer="95"/>
<attribute name="VALUE" x="33.28" y="53.48" size="1.778" layer="96"/>
</instance>
<instance part="R17" gate="G$1" x="111.76" y="157.48" smashed="yes">
<attribute name="NAME" x="109.22" y="159.08" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="154.08" size="1.778" layer="96"/>
</instance>
<instance part="R18" gate="G$1" x="111.76" y="142.24" smashed="yes">
<attribute name="NAME" x="109.22" y="143.84" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="138.84" size="1.778" layer="96"/>
</instance>
<instance part="J9" gate="G$1" x="167.64" y="149.86" smashed="yes">
<attribute name="NAME" x="157.48" y="163.66" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="163.66" size="1.778" layer="96"/>
</instance>
<instance part="R19" gate="G$1" x="111.76" y="119.38" smashed="yes">
<attribute name="NAME" x="109.22" y="120.98" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="115.98" size="1.778" layer="96"/>
</instance>
<instance part="R20" gate="G$1" x="111.76" y="104.14" smashed="yes">
<attribute name="NAME" x="109.22" y="105.74" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="100.74" size="1.778" layer="96"/>
</instance>
<instance part="J10" gate="G$1" x="167.64" y="111.76" smashed="yes">
<attribute name="NAME" x="157.48" y="125.56" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="125.56" size="1.778" layer="96"/>
</instance>
<instance part="R21" gate="G$1" x="111.76" y="81.28" smashed="yes">
<attribute name="NAME" x="109.22" y="82.88" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="77.88" size="1.778" layer="96"/>
</instance>
<instance part="R22" gate="G$1" x="111.76" y="66.04" smashed="yes">
<attribute name="NAME" x="109.22" y="67.64" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="62.64" size="1.778" layer="96"/>
</instance>
<instance part="J11" gate="G$1" x="167.64" y="73.66" smashed="yes">
<attribute name="NAME" x="157.48" y="87.46" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="87.46" size="1.778" layer="96"/>
</instance>
<instance part="R23" gate="G$1" x="111.76" y="43.18" smashed="yes">
<attribute name="NAME" x="109.22" y="44.78" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="39.78" size="1.778" layer="96"/>
</instance>
<instance part="R24" gate="G$1" x="111.76" y="27.94" smashed="yes">
<attribute name="NAME" x="109.22" y="29.54" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="24.54" size="1.778" layer="96"/>
</instance>
<instance part="J12" gate="G$1" x="167.64" y="35.56" smashed="yes">
<attribute name="NAME" x="157.48" y="49.36" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="49.36" size="1.778" layer="96"/>
</instance>
</instances>
<busses>
</busses>
<nets>
<net name="U3_QA" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="QA"/>
<pinref part="R17" gate="G$1" pin="1"/>
<wire x1="76.2" y1="157.48" x2="106.68" y2="157.48" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L9_R" class="0">
<segment>
<pinref part="R17" gate="G$1" pin="2"/>
<pinref part="J9" gate="G$1" pin="1"/>
<wire x1="116.84" y1="157.48" x2="154.94" y2="157.48" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U3_QB" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="QB"/>
<pinref part="R18" gate="G$1" pin="1"/>
<wire x1="76.2" y1="142.24" x2="106.68" y2="142.24" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L9_G" class="0">
<segment>
<pinref part="R18" gate="G$1" pin="2"/>
<pinref part="J9" gate="G$1" pin="3"/>
<wire x1="116.84" y1="142.24" x2="154.94" y2="142.24" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U3_QC" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="QC"/>
<pinref part="R19" gate="G$1" pin="1"/>
<wire x1="76.2" y1="119.38" x2="106.68" y2="119.38" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L10_R" class="0">
<segment>
<pinref part="R19" gate="G$1" pin="2"/>
<pinref part="J10" gate="G$1" pin="1"/>
<wire x1="116.84" y1="119.38" x2="154.94" y2="119.38" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U3_QD" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="QD"/>
<pinref part="R20" gate="G$1" pin="1"/>
<wire x1="76.2" y1="104.14" x2="106.68" y2="104.14" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L10_G" class="0">
<segment>
<pinref part="R20" gate="G$1" pin="2"/>
<pinref part="J10" gate="G$1" pin="3"/>
<wire x1="116.84" y1="104.14" x2="154.94" y2="104.14" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U3_QE" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="QE"/>
<pinref part="R21" gate="G$1" pin="1"/>
<wire x1="76.2" y1="81.28" x2="106.68" y2="81.28" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L11_R" class="0">
<segment>
<pinref part="R21" gate="G$1" pin="2"/>
<pinref part="J11" gate="G$1" pin="1"/>
<wire x1="116.84" y1="81.28" x2="154.94" y2="81.28" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U3_QF" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="QF"/>
<pinref part="R22" gate="G$1" pin="1"/>
<wire x1="76.2" y1="66.04" x2="106.68" y2="66.04" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L11_G" class="0">
<segment>
<pinref part="R22" gate="G$1" pin="2"/>
<pinref part="J11" gate="G$1" pin="3"/>
<wire x1="116.84" y1="66.04" x2="154.94" y2="66.04" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U3_QG" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="QG"/>
<pinref part="R23" gate="G$1" pin="1"/>
<wire x1="76.2" y1="43.18" x2="106.68" y2="43.18" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L12_R" class="0">
<segment>
<pinref part="R23" gate="G$1" pin="2"/>
<pinref part="J12" gate="G$1" pin="1"/>
<wire x1="116.84" y1="43.18" x2="154.94" y2="43.18" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U3_QH" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="QH"/>
<pinref part="R24" gate="G$1" pin="1"/>
<wire x1="76.2" y1="27.94" x2="106.68" y2="27.94" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L12_G" class="0">
<segment>
<pinref part="R24" gate="G$1" pin="2"/>
<pinref part="J12" gate="G$1" pin="3"/>
<wire x1="116.84" y1="27.94" x2="154.94" y2="27.94" width="0.1524" layer="91"/>
</segment>
</net>
<net name="CHAIN2" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="SER"/>
<wire x1="45.72" y1="157.48" x2="38.1" y2="157.48" width="0.1524" layer="91"/>
<label x="38.1" y="157.48" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="CLOCK" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="SRCLK"/>
<wire x1="45.72" y1="149.86" x2="38.1" y2="149.86" width="0.1524" layer="91"/>
<label x="38.1" y="149.86" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="LATCH" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="RCLK"/>
<wire x1="45.72" y1="142.24" x2="38.1" y2="142.24" width="0.1524" layer="91"/>
<label x="38.1" y="142.24" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="OE" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="OE"/>
<wire x1="45.72" y1="134.62" x2="38.1" y2="134.62" width="0.1524" layer="91"/>
<label x="38.1" y="134.62" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="+5V" class="1">
<segment>
<pinref part="U3" gate="G$1" pin="SRCLR"/>
<wire x1="45.72" y1="127" x2="38.1" y2="127" width="0.1524" layer="91"/>
<label x="38.1" y="127" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="U3" gate="G$1" pin="VCC"/>
<wire x1="45.72" y1="119.38" x2="38.1" y2="119.38" width="0.1524" layer="91"/>
<label x="38.1" y="119.38" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="C3" gate="G$1" pin="1"/>
<wire x1="30.48" y1="60.96" x2="30.48" y2="66.04" width="0.1524" layer="91"/>
<label x="30.48" y="66.04" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J9" gate="G$1" pin="2"/>
<wire x1="182.88" y1="149.86" x2="190.5" y2="149.86" width="0.1524" layer="91"/>
<label x="190.5" y="149.86" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J10" gate="G$1" pin="2"/>
<wire x1="182.88" y1="111.76" x2="190.5" y2="111.76" width="0.1524" layer="91"/>
<label x="190.5" y="111.76" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J11" gate="G$1" pin="2"/>
<wire x1="182.88" y1="73.66" x2="190.5" y2="73.66" width="0.1524" layer="91"/>
<label x="190.5" y="73.66" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J12" gate="G$1" pin="2"/>
<wire x1="182.88" y1="35.56" x2="190.5" y2="35.56" width="0.1524" layer="91"/>
<label x="190.5" y="35.56" size="1.778" layer="95"/>
</segment>
</net>
<net name="GND" class="1">
<segment>
<pinref part="U3" gate="G$1" pin="GND"/>
<wire x1="45.72" y1="111.76" x2="38.1" y2="111.76" width="0.1524" layer="91"/>
<label x="38.1" y="111.76" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="C3" gate="G$1" pin="2"/>
<wire x1="30.48" y1="50.8" x2="30.48" y2="45.72" width="0.1524" layer="91"/>
<label x="30.48" y="45.72" size="1.778" layer="95"/>
</segment>
</net>
<net name="CHAIN3" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="QH'"/>
<wire x1="76.2" y1="17.78" x2="83.82" y2="17.78" width="0.1524" layer="91"/>
<label x="83.82" y="17.78" size="1.778" layer="95"/>
</segment>
</net>
</nets>
</sheet>
<sheet>
<description>U4: LED 13-16, ground floor and first floor</description>
<plain>
<wire x1="0" y1="0" x2="277" y2="0" width="0.4" layer="97"/>
<wire x1="277" y1="0" x2="277" y2="190" width="0.4" layer="97"/>
<wire x1="277" y1="190" x2="0" y2="190" width="0.4" layer="97"/>
<wire x1="0" y1="190" x2="0" y2="0" width="0.4" layer="97"/>
<wire x1="5" y1="5" x2="272" y2="5" width="0.2" layer="97"/>
<wire x1="272" y1="5" x2="272" y2="185" width="0.2" layer="97"/>
<wire x1="272" y1="185" x2="5" y2="185" width="0.2" layer="97"/>
<wire x1="5" y1="185" x2="5" y2="5" width="0.2" layer="97"/>
<wire x1="49.5" y1="0" x2="49.5" y2="5" width="0.2" layer="97"/>
<wire x1="49.5" y1="185" x2="49.5" y2="190" width="0.2" layer="97"/>
<wire x1="94" y1="0" x2="94" y2="5" width="0.2" layer="97"/>
<wire x1="94" y1="185" x2="94" y2="190" width="0.2" layer="97"/>
<wire x1="138.5" y1="0" x2="138.5" y2="5" width="0.2" layer="97"/>
<wire x1="138.5" y1="185" x2="138.5" y2="190" width="0.2" layer="97"/>
<wire x1="183" y1="0" x2="183" y2="5" width="0.2" layer="97"/>
<wire x1="183" y1="185" x2="183" y2="190" width="0.2" layer="97"/>
<wire x1="227.5" y1="0" x2="227.5" y2="5" width="0.2" layer="97"/>
<wire x1="227.5" y1="185" x2="227.5" y2="190" width="0.2" layer="97"/>
<text x="27.25" y="2.5" size="2.5" layer="97" align="center">1</text>
<text x="27.25" y="187.5" size="2.5" layer="97" align="center">1</text>
<text x="71.75" y="2.5" size="2.5" layer="97" align="center">2</text>
<text x="71.75" y="187.5" size="2.5" layer="97" align="center">2</text>
<text x="116.25" y="2.5" size="2.5" layer="97" align="center">3</text>
<text x="116.25" y="187.5" size="2.5" layer="97" align="center">3</text>
<text x="160.75" y="2.5" size="2.5" layer="97" align="center">4</text>
<text x="160.75" y="187.5" size="2.5" layer="97" align="center">4</text>
<text x="205.25" y="2.5" size="2.5" layer="97" align="center">5</text>
<text x="205.25" y="187.5" size="2.5" layer="97" align="center">5</text>
<text x="249.75" y="2.5" size="2.5" layer="97" align="center">6</text>
<text x="249.75" y="187.5" size="2.5" layer="97" align="center">6</text>
<text x="2.5" y="27.5" size="2.5" layer="97" align="center">D</text>
<text x="274.5" y="27.5" size="2.5" layer="97" align="center">D</text>
<text x="2.5" y="72.5" size="2.5" layer="97" align="center">C</text>
<text x="274.5" y="72.5" size="2.5" layer="97" align="center">C</text>
<wire x1="0" y1="50" x2="5" y2="50" width="0.2" layer="97"/>
<wire x1="272" y1="50" x2="277" y2="50" width="0.2" layer="97"/>
<text x="2.5" y="117.5" size="2.5" layer="97" align="center">B</text>
<text x="274.5" y="117.5" size="2.5" layer="97" align="center">B</text>
<wire x1="0" y1="95" x2="5" y2="95" width="0.2" layer="97"/>
<wire x1="272" y1="95" x2="277" y2="95" width="0.2" layer="97"/>
<text x="2.5" y="162.5" size="2.5" layer="97" align="center">A</text>
<text x="274.5" y="162.5" size="2.5" layer="97" align="center">A</text>
<wire x1="0" y1="140" x2="5" y2="140" width="0.2" layer="97"/>
<wire x1="272" y1="140" x2="277" y2="140" width="0.2" layer="97"/>
<text x="267" y="174" size="6.5" layer="94" align="bottom-right">U4: LED 13-16</text>
<wire x1="197" y1="5" x2="272" y2="5" width="0.3" layer="97"/>
<wire x1="272" y1="5" x2="272" y2="29" width="0.3" layer="97"/>
<wire x1="272" y1="29" x2="197" y2="29" width="0.3" layer="97"/>
<wire x1="197" y1="29" x2="197" y2="5" width="0.3" layer="97"/>
<wire x1="197" y1="21" x2="272" y2="21" width="0.2" layer="97"/>
<wire x1="197" y1="13" x2="272" y2="13" width="0.2" layer="97"/>
<text x="200" y="23" size="4" layer="97">Home Sentinel</text>
<text x="200" y="15" size="2.5" layer="97">07/12/2026</text>
<text x="200" y="7" size="1.9" layer="97">Sheet 5/7: U4: LED 13-16, ground floor and first floor</text>
</plain>
<instances>
<instance part="U4" gate="G$1" x="60.96" y="157.48" smashed="yes">
<attribute name="NAME" x="48.26" y="163.56" size="1.778" layer="95"/>
<attribute name="VALUE" x="48.26" y="9.7" size="1.778" layer="96"/>
</instance>
<instance part="C4" gate="G$1" x="30.48" y="55.88" smashed="yes">
<attribute name="NAME" x="33.28" y="56.48" size="1.778" layer="95"/>
<attribute name="VALUE" x="33.28" y="53.48" size="1.778" layer="96"/>
</instance>
<instance part="R25" gate="G$1" x="111.76" y="157.48" smashed="yes">
<attribute name="NAME" x="109.22" y="159.08" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="154.08" size="1.778" layer="96"/>
</instance>
<instance part="R26" gate="G$1" x="111.76" y="142.24" smashed="yes">
<attribute name="NAME" x="109.22" y="143.84" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="138.84" size="1.778" layer="96"/>
</instance>
<instance part="J13" gate="G$1" x="167.64" y="149.86" smashed="yes">
<attribute name="NAME" x="157.48" y="163.66" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="163.66" size="1.778" layer="96"/>
</instance>
<instance part="R27" gate="G$1" x="111.76" y="119.38" smashed="yes">
<attribute name="NAME" x="109.22" y="120.98" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="115.98" size="1.778" layer="96"/>
</instance>
<instance part="R28" gate="G$1" x="111.76" y="104.14" smashed="yes">
<attribute name="NAME" x="109.22" y="105.74" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="100.74" size="1.778" layer="96"/>
</instance>
<instance part="J14" gate="G$1" x="167.64" y="111.76" smashed="yes">
<attribute name="NAME" x="157.48" y="125.56" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="125.56" size="1.778" layer="96"/>
</instance>
<instance part="R29" gate="G$1" x="111.76" y="81.28" smashed="yes">
<attribute name="NAME" x="109.22" y="82.88" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="77.88" size="1.778" layer="96"/>
</instance>
<instance part="R30" gate="G$1" x="111.76" y="66.04" smashed="yes">
<attribute name="NAME" x="109.22" y="67.64" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="62.64" size="1.778" layer="96"/>
</instance>
<instance part="J15" gate="G$1" x="167.64" y="73.66" smashed="yes">
<attribute name="NAME" x="157.48" y="87.46" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="87.46" size="1.778" layer="96"/>
</instance>
<instance part="R31" gate="G$1" x="111.76" y="43.18" smashed="yes">
<attribute name="NAME" x="109.22" y="44.78" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="39.78" size="1.778" layer="96"/>
</instance>
<instance part="R32" gate="G$1" x="111.76" y="27.94" smashed="yes">
<attribute name="NAME" x="109.22" y="29.54" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="24.54" size="1.778" layer="96"/>
</instance>
<instance part="J16" gate="G$1" x="167.64" y="35.56" smashed="yes">
<attribute name="NAME" x="157.48" y="49.36" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="49.36" size="1.778" layer="96"/>
</instance>
</instances>
<busses>
</busses>
<nets>
<net name="U4_QA" class="0">
<segment>
<pinref part="U4" gate="G$1" pin="QA"/>
<pinref part="R25" gate="G$1" pin="1"/>
<wire x1="76.2" y1="157.48" x2="106.68" y2="157.48" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L13_R" class="0">
<segment>
<pinref part="R25" gate="G$1" pin="2"/>
<pinref part="J13" gate="G$1" pin="1"/>
<wire x1="116.84" y1="157.48" x2="154.94" y2="157.48" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U4_QB" class="0">
<segment>
<pinref part="U4" gate="G$1" pin="QB"/>
<pinref part="R26" gate="G$1" pin="1"/>
<wire x1="76.2" y1="142.24" x2="106.68" y2="142.24" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L13_G" class="0">
<segment>
<pinref part="R26" gate="G$1" pin="2"/>
<pinref part="J13" gate="G$1" pin="3"/>
<wire x1="116.84" y1="142.24" x2="154.94" y2="142.24" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U4_QC" class="0">
<segment>
<pinref part="U4" gate="G$1" pin="QC"/>
<pinref part="R27" gate="G$1" pin="1"/>
<wire x1="76.2" y1="119.38" x2="106.68" y2="119.38" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L14_R" class="0">
<segment>
<pinref part="R27" gate="G$1" pin="2"/>
<pinref part="J14" gate="G$1" pin="1"/>
<wire x1="116.84" y1="119.38" x2="154.94" y2="119.38" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U4_QD" class="0">
<segment>
<pinref part="U4" gate="G$1" pin="QD"/>
<pinref part="R28" gate="G$1" pin="1"/>
<wire x1="76.2" y1="104.14" x2="106.68" y2="104.14" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L14_G" class="0">
<segment>
<pinref part="R28" gate="G$1" pin="2"/>
<pinref part="J14" gate="G$1" pin="3"/>
<wire x1="116.84" y1="104.14" x2="154.94" y2="104.14" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U4_QE" class="0">
<segment>
<pinref part="U4" gate="G$1" pin="QE"/>
<pinref part="R29" gate="G$1" pin="1"/>
<wire x1="76.2" y1="81.28" x2="106.68" y2="81.28" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L15_R" class="0">
<segment>
<pinref part="R29" gate="G$1" pin="2"/>
<pinref part="J15" gate="G$1" pin="1"/>
<wire x1="116.84" y1="81.28" x2="154.94" y2="81.28" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U4_QF" class="0">
<segment>
<pinref part="U4" gate="G$1" pin="QF"/>
<pinref part="R30" gate="G$1" pin="1"/>
<wire x1="76.2" y1="66.04" x2="106.68" y2="66.04" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L15_G" class="0">
<segment>
<pinref part="R30" gate="G$1" pin="2"/>
<pinref part="J15" gate="G$1" pin="3"/>
<wire x1="116.84" y1="66.04" x2="154.94" y2="66.04" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U4_QG" class="0">
<segment>
<pinref part="U4" gate="G$1" pin="QG"/>
<pinref part="R31" gate="G$1" pin="1"/>
<wire x1="76.2" y1="43.18" x2="106.68" y2="43.18" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L16_R" class="0">
<segment>
<pinref part="R31" gate="G$1" pin="2"/>
<pinref part="J16" gate="G$1" pin="1"/>
<wire x1="116.84" y1="43.18" x2="154.94" y2="43.18" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U4_QH" class="0">
<segment>
<pinref part="U4" gate="G$1" pin="QH"/>
<pinref part="R32" gate="G$1" pin="1"/>
<wire x1="76.2" y1="27.94" x2="106.68" y2="27.94" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L16_G" class="0">
<segment>
<pinref part="R32" gate="G$1" pin="2"/>
<pinref part="J16" gate="G$1" pin="3"/>
<wire x1="116.84" y1="27.94" x2="154.94" y2="27.94" width="0.1524" layer="91"/>
</segment>
</net>
<net name="CHAIN3" class="0">
<segment>
<pinref part="U4" gate="G$1" pin="SER"/>
<wire x1="45.72" y1="157.48" x2="38.1" y2="157.48" width="0.1524" layer="91"/>
<label x="38.1" y="157.48" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="CLOCK" class="0">
<segment>
<pinref part="U4" gate="G$1" pin="SRCLK"/>
<wire x1="45.72" y1="149.86" x2="38.1" y2="149.86" width="0.1524" layer="91"/>
<label x="38.1" y="149.86" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="LATCH" class="0">
<segment>
<pinref part="U4" gate="G$1" pin="RCLK"/>
<wire x1="45.72" y1="142.24" x2="38.1" y2="142.24" width="0.1524" layer="91"/>
<label x="38.1" y="142.24" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="OE" class="0">
<segment>
<pinref part="U4" gate="G$1" pin="OE"/>
<wire x1="45.72" y1="134.62" x2="38.1" y2="134.62" width="0.1524" layer="91"/>
<label x="38.1" y="134.62" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="+5V" class="1">
<segment>
<pinref part="U4" gate="G$1" pin="SRCLR"/>
<wire x1="45.72" y1="127" x2="38.1" y2="127" width="0.1524" layer="91"/>
<label x="38.1" y="127" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="U4" gate="G$1" pin="VCC"/>
<wire x1="45.72" y1="119.38" x2="38.1" y2="119.38" width="0.1524" layer="91"/>
<label x="38.1" y="119.38" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="C4" gate="G$1" pin="1"/>
<wire x1="30.48" y1="60.96" x2="30.48" y2="66.04" width="0.1524" layer="91"/>
<label x="30.48" y="66.04" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J13" gate="G$1" pin="2"/>
<wire x1="182.88" y1="149.86" x2="190.5" y2="149.86" width="0.1524" layer="91"/>
<label x="190.5" y="149.86" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J14" gate="G$1" pin="2"/>
<wire x1="182.88" y1="111.76" x2="190.5" y2="111.76" width="0.1524" layer="91"/>
<label x="190.5" y="111.76" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J15" gate="G$1" pin="2"/>
<wire x1="182.88" y1="73.66" x2="190.5" y2="73.66" width="0.1524" layer="91"/>
<label x="190.5" y="73.66" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J16" gate="G$1" pin="2"/>
<wire x1="182.88" y1="35.56" x2="190.5" y2="35.56" width="0.1524" layer="91"/>
<label x="190.5" y="35.56" size="1.778" layer="95"/>
</segment>
</net>
<net name="GND" class="1">
<segment>
<pinref part="U4" gate="G$1" pin="GND"/>
<wire x1="45.72" y1="111.76" x2="38.1" y2="111.76" width="0.1524" layer="91"/>
<label x="38.1" y="111.76" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="C4" gate="G$1" pin="2"/>
<wire x1="30.48" y1="50.8" x2="30.48" y2="45.72" width="0.1524" layer="91"/>
<label x="30.48" y="45.72" size="1.778" layer="95"/>
</segment>
</net>
<net name="CHAIN4" class="0">
<segment>
<pinref part="U4" gate="G$1" pin="QH'"/>
<wire x1="76.2" y1="17.78" x2="83.82" y2="17.78" width="0.1524" layer="91"/>
<label x="83.82" y="17.78" size="1.778" layer="95"/>
</segment>
</net>
</nets>
</sheet>
<sheet>
<description>U5: LED 17-20, first floor</description>
<plain>
<wire x1="0" y1="0" x2="277" y2="0" width="0.4" layer="97"/>
<wire x1="277" y1="0" x2="277" y2="190" width="0.4" layer="97"/>
<wire x1="277" y1="190" x2="0" y2="190" width="0.4" layer="97"/>
<wire x1="0" y1="190" x2="0" y2="0" width="0.4" layer="97"/>
<wire x1="5" y1="5" x2="272" y2="5" width="0.2" layer="97"/>
<wire x1="272" y1="5" x2="272" y2="185" width="0.2" layer="97"/>
<wire x1="272" y1="185" x2="5" y2="185" width="0.2" layer="97"/>
<wire x1="5" y1="185" x2="5" y2="5" width="0.2" layer="97"/>
<wire x1="49.5" y1="0" x2="49.5" y2="5" width="0.2" layer="97"/>
<wire x1="49.5" y1="185" x2="49.5" y2="190" width="0.2" layer="97"/>
<wire x1="94" y1="0" x2="94" y2="5" width="0.2" layer="97"/>
<wire x1="94" y1="185" x2="94" y2="190" width="0.2" layer="97"/>
<wire x1="138.5" y1="0" x2="138.5" y2="5" width="0.2" layer="97"/>
<wire x1="138.5" y1="185" x2="138.5" y2="190" width="0.2" layer="97"/>
<wire x1="183" y1="0" x2="183" y2="5" width="0.2" layer="97"/>
<wire x1="183" y1="185" x2="183" y2="190" width="0.2" layer="97"/>
<wire x1="227.5" y1="0" x2="227.5" y2="5" width="0.2" layer="97"/>
<wire x1="227.5" y1="185" x2="227.5" y2="190" width="0.2" layer="97"/>
<text x="27.25" y="2.5" size="2.5" layer="97" align="center">1</text>
<text x="27.25" y="187.5" size="2.5" layer="97" align="center">1</text>
<text x="71.75" y="2.5" size="2.5" layer="97" align="center">2</text>
<text x="71.75" y="187.5" size="2.5" layer="97" align="center">2</text>
<text x="116.25" y="2.5" size="2.5" layer="97" align="center">3</text>
<text x="116.25" y="187.5" size="2.5" layer="97" align="center">3</text>
<text x="160.75" y="2.5" size="2.5" layer="97" align="center">4</text>
<text x="160.75" y="187.5" size="2.5" layer="97" align="center">4</text>
<text x="205.25" y="2.5" size="2.5" layer="97" align="center">5</text>
<text x="205.25" y="187.5" size="2.5" layer="97" align="center">5</text>
<text x="249.75" y="2.5" size="2.5" layer="97" align="center">6</text>
<text x="249.75" y="187.5" size="2.5" layer="97" align="center">6</text>
<text x="2.5" y="27.5" size="2.5" layer="97" align="center">D</text>
<text x="274.5" y="27.5" size="2.5" layer="97" align="center">D</text>
<text x="2.5" y="72.5" size="2.5" layer="97" align="center">C</text>
<text x="274.5" y="72.5" size="2.5" layer="97" align="center">C</text>
<wire x1="0" y1="50" x2="5" y2="50" width="0.2" layer="97"/>
<wire x1="272" y1="50" x2="277" y2="50" width="0.2" layer="97"/>
<text x="2.5" y="117.5" size="2.5" layer="97" align="center">B</text>
<text x="274.5" y="117.5" size="2.5" layer="97" align="center">B</text>
<wire x1="0" y1="95" x2="5" y2="95" width="0.2" layer="97"/>
<wire x1="272" y1="95" x2="277" y2="95" width="0.2" layer="97"/>
<text x="2.5" y="162.5" size="2.5" layer="97" align="center">A</text>
<text x="274.5" y="162.5" size="2.5" layer="97" align="center">A</text>
<wire x1="0" y1="140" x2="5" y2="140" width="0.2" layer="97"/>
<wire x1="272" y1="140" x2="277" y2="140" width="0.2" layer="97"/>
<text x="267" y="174" size="6.5" layer="94" align="bottom-right">U5: LED 17-20</text>
<wire x1="197" y1="5" x2="272" y2="5" width="0.3" layer="97"/>
<wire x1="272" y1="5" x2="272" y2="29" width="0.3" layer="97"/>
<wire x1="272" y1="29" x2="197" y2="29" width="0.3" layer="97"/>
<wire x1="197" y1="29" x2="197" y2="5" width="0.3" layer="97"/>
<wire x1="197" y1="21" x2="272" y2="21" width="0.2" layer="97"/>
<wire x1="197" y1="13" x2="272" y2="13" width="0.2" layer="97"/>
<text x="200" y="23" size="4" layer="97">Home Sentinel</text>
<text x="200" y="15" size="2.5" layer="97">07/12/2026</text>
<text x="200" y="7" size="1.9" layer="97">Sheet 6/7: U5: LED 17-20, first floor</text>
</plain>
<instances>
<instance part="U5" gate="G$1" x="60.96" y="157.48" smashed="yes">
<attribute name="NAME" x="48.26" y="163.56" size="1.778" layer="95"/>
<attribute name="VALUE" x="48.26" y="9.7" size="1.778" layer="96"/>
</instance>
<instance part="C5" gate="G$1" x="30.48" y="55.88" smashed="yes">
<attribute name="NAME" x="33.28" y="56.48" size="1.778" layer="95"/>
<attribute name="VALUE" x="33.28" y="53.48" size="1.778" layer="96"/>
</instance>
<instance part="R33" gate="G$1" x="111.76" y="157.48" smashed="yes">
<attribute name="NAME" x="109.22" y="159.08" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="154.08" size="1.778" layer="96"/>
</instance>
<instance part="R34" gate="G$1" x="111.76" y="142.24" smashed="yes">
<attribute name="NAME" x="109.22" y="143.84" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="138.84" size="1.778" layer="96"/>
</instance>
<instance part="J17" gate="G$1" x="167.64" y="149.86" smashed="yes">
<attribute name="NAME" x="157.48" y="163.66" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="163.66" size="1.778" layer="96"/>
</instance>
<instance part="R35" gate="G$1" x="111.76" y="119.38" smashed="yes">
<attribute name="NAME" x="109.22" y="120.98" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="115.98" size="1.778" layer="96"/>
</instance>
<instance part="R36" gate="G$1" x="111.76" y="104.14" smashed="yes">
<attribute name="NAME" x="109.22" y="105.74" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="100.74" size="1.778" layer="96"/>
</instance>
<instance part="J18" gate="G$1" x="167.64" y="111.76" smashed="yes">
<attribute name="NAME" x="157.48" y="125.56" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="125.56" size="1.778" layer="96"/>
</instance>
<instance part="R37" gate="G$1" x="111.76" y="81.28" smashed="yes">
<attribute name="NAME" x="109.22" y="82.88" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="77.88" size="1.778" layer="96"/>
</instance>
<instance part="R38" gate="G$1" x="111.76" y="66.04" smashed="yes">
<attribute name="NAME" x="109.22" y="67.64" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="62.64" size="1.778" layer="96"/>
</instance>
<instance part="J19" gate="G$1" x="167.64" y="73.66" smashed="yes">
<attribute name="NAME" x="157.48" y="87.46" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="87.46" size="1.778" layer="96"/>
</instance>
<instance part="R39" gate="G$1" x="111.76" y="43.18" smashed="yes">
<attribute name="NAME" x="109.22" y="44.78" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="39.78" size="1.778" layer="96"/>
</instance>
<instance part="R40" gate="G$1" x="111.76" y="27.94" smashed="yes">
<attribute name="NAME" x="109.22" y="29.54" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="24.54" size="1.778" layer="96"/>
</instance>
<instance part="J20" gate="G$1" x="167.64" y="35.56" smashed="yes">
<attribute name="NAME" x="157.48" y="49.36" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="49.36" size="1.778" layer="96"/>
</instance>
</instances>
<busses>
</busses>
<nets>
<net name="U5_QA" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="QA"/>
<pinref part="R33" gate="G$1" pin="1"/>
<wire x1="76.2" y1="157.48" x2="106.68" y2="157.48" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L17_R" class="0">
<segment>
<pinref part="R33" gate="G$1" pin="2"/>
<pinref part="J17" gate="G$1" pin="1"/>
<wire x1="116.84" y1="157.48" x2="154.94" y2="157.48" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U5_QB" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="QB"/>
<pinref part="R34" gate="G$1" pin="1"/>
<wire x1="76.2" y1="142.24" x2="106.68" y2="142.24" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L17_G" class="0">
<segment>
<pinref part="R34" gate="G$1" pin="2"/>
<pinref part="J17" gate="G$1" pin="3"/>
<wire x1="116.84" y1="142.24" x2="154.94" y2="142.24" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U5_QC" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="QC"/>
<pinref part="R35" gate="G$1" pin="1"/>
<wire x1="76.2" y1="119.38" x2="106.68" y2="119.38" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L18_R" class="0">
<segment>
<pinref part="R35" gate="G$1" pin="2"/>
<pinref part="J18" gate="G$1" pin="1"/>
<wire x1="116.84" y1="119.38" x2="154.94" y2="119.38" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U5_QD" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="QD"/>
<pinref part="R36" gate="G$1" pin="1"/>
<wire x1="76.2" y1="104.14" x2="106.68" y2="104.14" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L18_G" class="0">
<segment>
<pinref part="R36" gate="G$1" pin="2"/>
<pinref part="J18" gate="G$1" pin="3"/>
<wire x1="116.84" y1="104.14" x2="154.94" y2="104.14" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U5_QE" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="QE"/>
<pinref part="R37" gate="G$1" pin="1"/>
<wire x1="76.2" y1="81.28" x2="106.68" y2="81.28" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L19_R" class="0">
<segment>
<pinref part="R37" gate="G$1" pin="2"/>
<pinref part="J19" gate="G$1" pin="1"/>
<wire x1="116.84" y1="81.28" x2="154.94" y2="81.28" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U5_QF" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="QF"/>
<pinref part="R38" gate="G$1" pin="1"/>
<wire x1="76.2" y1="66.04" x2="106.68" y2="66.04" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L19_G" class="0">
<segment>
<pinref part="R38" gate="G$1" pin="2"/>
<pinref part="J19" gate="G$1" pin="3"/>
<wire x1="116.84" y1="66.04" x2="154.94" y2="66.04" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U5_QG" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="QG"/>
<pinref part="R39" gate="G$1" pin="1"/>
<wire x1="76.2" y1="43.18" x2="106.68" y2="43.18" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L20_R" class="0">
<segment>
<pinref part="R39" gate="G$1" pin="2"/>
<pinref part="J20" gate="G$1" pin="1"/>
<wire x1="116.84" y1="43.18" x2="154.94" y2="43.18" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U5_QH" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="QH"/>
<pinref part="R40" gate="G$1" pin="1"/>
<wire x1="76.2" y1="27.94" x2="106.68" y2="27.94" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L20_G" class="0">
<segment>
<pinref part="R40" gate="G$1" pin="2"/>
<pinref part="J20" gate="G$1" pin="3"/>
<wire x1="116.84" y1="27.94" x2="154.94" y2="27.94" width="0.1524" layer="91"/>
</segment>
</net>
<net name="CHAIN4" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="SER"/>
<wire x1="45.72" y1="157.48" x2="38.1" y2="157.48" width="0.1524" layer="91"/>
<label x="38.1" y="157.48" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="CLOCK" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="SRCLK"/>
<wire x1="45.72" y1="149.86" x2="38.1" y2="149.86" width="0.1524" layer="91"/>
<label x="38.1" y="149.86" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="LATCH" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="RCLK"/>
<wire x1="45.72" y1="142.24" x2="38.1" y2="142.24" width="0.1524" layer="91"/>
<label x="38.1" y="142.24" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="OE" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="OE"/>
<wire x1="45.72" y1="134.62" x2="38.1" y2="134.62" width="0.1524" layer="91"/>
<label x="38.1" y="134.62" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="+5V" class="1">
<segment>
<pinref part="U5" gate="G$1" pin="SRCLR"/>
<wire x1="45.72" y1="127" x2="38.1" y2="127" width="0.1524" layer="91"/>
<label x="38.1" y="127" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="U5" gate="G$1" pin="VCC"/>
<wire x1="45.72" y1="119.38" x2="38.1" y2="119.38" width="0.1524" layer="91"/>
<label x="38.1" y="119.38" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="C5" gate="G$1" pin="1"/>
<wire x1="30.48" y1="60.96" x2="30.48" y2="66.04" width="0.1524" layer="91"/>
<label x="30.48" y="66.04" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J17" gate="G$1" pin="2"/>
<wire x1="182.88" y1="149.86" x2="190.5" y2="149.86" width="0.1524" layer="91"/>
<label x="190.5" y="149.86" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J18" gate="G$1" pin="2"/>
<wire x1="182.88" y1="111.76" x2="190.5" y2="111.76" width="0.1524" layer="91"/>
<label x="190.5" y="111.76" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J19" gate="G$1" pin="2"/>
<wire x1="182.88" y1="73.66" x2="190.5" y2="73.66" width="0.1524" layer="91"/>
<label x="190.5" y="73.66" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J20" gate="G$1" pin="2"/>
<wire x1="182.88" y1="35.56" x2="190.5" y2="35.56" width="0.1524" layer="91"/>
<label x="190.5" y="35.56" size="1.778" layer="95"/>
</segment>
</net>
<net name="GND" class="1">
<segment>
<pinref part="U5" gate="G$1" pin="GND"/>
<wire x1="45.72" y1="111.76" x2="38.1" y2="111.76" width="0.1524" layer="91"/>
<label x="38.1" y="111.76" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="C5" gate="G$1" pin="2"/>
<wire x1="30.48" y1="50.8" x2="30.48" y2="45.72" width="0.1524" layer="91"/>
<label x="30.48" y="45.72" size="1.778" layer="95"/>
</segment>
</net>
<net name="CHAIN5" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="QH'"/>
<wire x1="76.2" y1="17.78" x2="83.82" y2="17.78" width="0.1524" layer="91"/>
<label x="83.82" y="17.78" size="1.778" layer="95"/>
</segment>
</net>
</nets>
</sheet>
<sheet>
<description>U6: LED 21-21, first floor</description>
<plain>
<wire x1="0" y1="0" x2="277" y2="0" width="0.4" layer="97"/>
<wire x1="277" y1="0" x2="277" y2="190" width="0.4" layer="97"/>
<wire x1="277" y1="190" x2="0" y2="190" width="0.4" layer="97"/>
<wire x1="0" y1="190" x2="0" y2="0" width="0.4" layer="97"/>
<wire x1="5" y1="5" x2="272" y2="5" width="0.2" layer="97"/>
<wire x1="272" y1="5" x2="272" y2="185" width="0.2" layer="97"/>
<wire x1="272" y1="185" x2="5" y2="185" width="0.2" layer="97"/>
<wire x1="5" y1="185" x2="5" y2="5" width="0.2" layer="97"/>
<wire x1="49.5" y1="0" x2="49.5" y2="5" width="0.2" layer="97"/>
<wire x1="49.5" y1="185" x2="49.5" y2="190" width="0.2" layer="97"/>
<wire x1="94" y1="0" x2="94" y2="5" width="0.2" layer="97"/>
<wire x1="94" y1="185" x2="94" y2="190" width="0.2" layer="97"/>
<wire x1="138.5" y1="0" x2="138.5" y2="5" width="0.2" layer="97"/>
<wire x1="138.5" y1="185" x2="138.5" y2="190" width="0.2" layer="97"/>
<wire x1="183" y1="0" x2="183" y2="5" width="0.2" layer="97"/>
<wire x1="183" y1="185" x2="183" y2="190" width="0.2" layer="97"/>
<wire x1="227.5" y1="0" x2="227.5" y2="5" width="0.2" layer="97"/>
<wire x1="227.5" y1="185" x2="227.5" y2="190" width="0.2" layer="97"/>
<text x="27.25" y="2.5" size="2.5" layer="97" align="center">1</text>
<text x="27.25" y="187.5" size="2.5" layer="97" align="center">1</text>
<text x="71.75" y="2.5" size="2.5" layer="97" align="center">2</text>
<text x="71.75" y="187.5" size="2.5" layer="97" align="center">2</text>
<text x="116.25" y="2.5" size="2.5" layer="97" align="center">3</text>
<text x="116.25" y="187.5" size="2.5" layer="97" align="center">3</text>
<text x="160.75" y="2.5" size="2.5" layer="97" align="center">4</text>
<text x="160.75" y="187.5" size="2.5" layer="97" align="center">4</text>
<text x="205.25" y="2.5" size="2.5" layer="97" align="center">5</text>
<text x="205.25" y="187.5" size="2.5" layer="97" align="center">5</text>
<text x="249.75" y="2.5" size="2.5" layer="97" align="center">6</text>
<text x="249.75" y="187.5" size="2.5" layer="97" align="center">6</text>
<text x="2.5" y="27.5" size="2.5" layer="97" align="center">D</text>
<text x="274.5" y="27.5" size="2.5" layer="97" align="center">D</text>
<text x="2.5" y="72.5" size="2.5" layer="97" align="center">C</text>
<text x="274.5" y="72.5" size="2.5" layer="97" align="center">C</text>
<wire x1="0" y1="50" x2="5" y2="50" width="0.2" layer="97"/>
<wire x1="272" y1="50" x2="277" y2="50" width="0.2" layer="97"/>
<text x="2.5" y="117.5" size="2.5" layer="97" align="center">B</text>
<text x="274.5" y="117.5" size="2.5" layer="97" align="center">B</text>
<wire x1="0" y1="95" x2="5" y2="95" width="0.2" layer="97"/>
<wire x1="272" y1="95" x2="277" y2="95" width="0.2" layer="97"/>
<text x="2.5" y="162.5" size="2.5" layer="97" align="center">A</text>
<text x="274.5" y="162.5" size="2.5" layer="97" align="center">A</text>
<wire x1="0" y1="140" x2="5" y2="140" width="0.2" layer="97"/>
<wire x1="272" y1="140" x2="277" y2="140" width="0.2" layer="97"/>
<text x="267" y="174" size="6.5" layer="94" align="bottom-right">U6: LED 21-21</text>
<wire x1="197" y1="5" x2="272" y2="5" width="0.3" layer="97"/>
<wire x1="272" y1="5" x2="272" y2="29" width="0.3" layer="97"/>
<wire x1="272" y1="29" x2="197" y2="29" width="0.3" layer="97"/>
<wire x1="197" y1="29" x2="197" y2="5" width="0.3" layer="97"/>
<wire x1="197" y1="21" x2="272" y2="21" width="0.2" layer="97"/>
<wire x1="197" y1="13" x2="272" y2="13" width="0.2" layer="97"/>
<text x="200" y="23" size="4" layer="97">Home Sentinel</text>
<text x="200" y="15" size="2.5" layer="97">07/12/2026</text>
<text x="200" y="7" size="1.9" layer="97">Sheet 7/7: U6: LED 21-21, first floor</text>
</plain>
<instances>
<instance part="U6" gate="G$1" x="60.96" y="157.48" smashed="yes">
<attribute name="NAME" x="48.26" y="163.56" size="1.778" layer="95"/>
<attribute name="VALUE" x="48.26" y="9.7" size="1.778" layer="96"/>
</instance>
<instance part="C6" gate="G$1" x="30.48" y="55.88" smashed="yes">
<attribute name="NAME" x="33.28" y="56.48" size="1.778" layer="95"/>
<attribute name="VALUE" x="33.28" y="53.48" size="1.778" layer="96"/>
</instance>
<instance part="R41" gate="G$1" x="111.76" y="157.48" smashed="yes">
<attribute name="NAME" x="109.22" y="159.08" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="154.08" size="1.778" layer="96"/>
</instance>
<instance part="R42" gate="G$1" x="111.76" y="142.24" smashed="yes">
<attribute name="NAME" x="109.22" y="143.84" size="1.778" layer="95"/>
<attribute name="VALUE" x="109.22" y="138.84" size="1.778" layer="96"/>
</instance>
<instance part="J21" gate="G$1" x="167.64" y="149.86" smashed="yes">
<attribute name="NAME" x="157.48" y="163.66" size="1.778" layer="95"/>
<attribute name="VALUE" x="165.64" y="163.66" size="1.778" layer="96"/>
</instance>
</instances>
<busses>
</busses>
<nets>
<net name="U6_QA" class="0">
<segment>
<pinref part="U6" gate="G$1" pin="QA"/>
<pinref part="R41" gate="G$1" pin="1"/>
<wire x1="76.2" y1="157.48" x2="106.68" y2="157.48" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L21_R" class="0">
<segment>
<pinref part="R41" gate="G$1" pin="2"/>
<pinref part="J21" gate="G$1" pin="1"/>
<wire x1="116.84" y1="157.48" x2="154.94" y2="157.48" width="0.1524" layer="91"/>
</segment>
</net>
<net name="U6_QB" class="0">
<segment>
<pinref part="U6" gate="G$1" pin="QB"/>
<pinref part="R42" gate="G$1" pin="1"/>
<wire x1="76.2" y1="142.24" x2="106.68" y2="142.24" width="0.1524" layer="91"/>
</segment>
</net>
<net name="L21_G" class="0">
<segment>
<pinref part="R42" gate="G$1" pin="2"/>
<pinref part="J21" gate="G$1" pin="3"/>
<wire x1="116.84" y1="142.24" x2="154.94" y2="142.24" width="0.1524" layer="91"/>
</segment>
</net>
<net name="CHAIN5" class="0">
<segment>
<pinref part="U6" gate="G$1" pin="SER"/>
<wire x1="45.72" y1="157.48" x2="38.1" y2="157.48" width="0.1524" layer="91"/>
<label x="38.1" y="157.48" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="CLOCK" class="0">
<segment>
<pinref part="U6" gate="G$1" pin="SRCLK"/>
<wire x1="45.72" y1="149.86" x2="38.1" y2="149.86" width="0.1524" layer="91"/>
<label x="38.1" y="149.86" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="LATCH" class="0">
<segment>
<pinref part="U6" gate="G$1" pin="RCLK"/>
<wire x1="45.72" y1="142.24" x2="38.1" y2="142.24" width="0.1524" layer="91"/>
<label x="38.1" y="142.24" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="OE" class="0">
<segment>
<pinref part="U6" gate="G$1" pin="OE"/>
<wire x1="45.72" y1="134.62" x2="38.1" y2="134.62" width="0.1524" layer="91"/>
<label x="38.1" y="134.62" size="1.778" layer="95" rot="R180"/>
</segment>
</net>
<net name="+5V" class="1">
<segment>
<pinref part="U6" gate="G$1" pin="SRCLR"/>
<wire x1="45.72" y1="127" x2="38.1" y2="127" width="0.1524" layer="91"/>
<label x="38.1" y="127" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="U6" gate="G$1" pin="VCC"/>
<wire x1="45.72" y1="119.38" x2="38.1" y2="119.38" width="0.1524" layer="91"/>
<label x="38.1" y="119.38" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="C6" gate="G$1" pin="1"/>
<wire x1="30.48" y1="60.96" x2="30.48" y2="66.04" width="0.1524" layer="91"/>
<label x="30.48" y="66.04" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J21" gate="G$1" pin="2"/>
<wire x1="182.88" y1="149.86" x2="190.5" y2="149.86" width="0.1524" layer="91"/>
<label x="190.5" y="149.86" size="1.778" layer="95"/>
</segment>
</net>
<net name="GND" class="1">
<segment>
<pinref part="U6" gate="G$1" pin="GND"/>
<wire x1="45.72" y1="111.76" x2="38.1" y2="111.76" width="0.1524" layer="91"/>
<label x="38.1" y="111.76" size="1.778" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="C6" gate="G$1" pin="2"/>
<wire x1="30.48" y1="50.8" x2="30.48" y2="45.72" width="0.1524" layer="91"/>
<label x="30.48" y="45.72" size="1.778" layer="95"/>
</segment>
</net>
</nets>
</sheet>
</sheets>
</schematic>
</drawing>
<compatibility>
<note version="8.2" severity="warning">
Since Version 8.2, EAGLE supports online libraries. The ids
of those online libraries will not be understood (or retained)
with this version.
</note>
<note version="8.3" severity="warning">
Since Version 8.3, EAGLE supports URNs for individual library
assets (packages, symbols, and devices). The URNs of those assets
will not be understood (or retained) with this version.
</note>
<note version="8.3" severity="warning">
Since Version 8.3, EAGLE supports the association of 3D packages
with devices in libraries, schematics, and board files. Those 3D
packages will not be understood (or retained) with this version.
</note>
</compatibility>
</eagle>
