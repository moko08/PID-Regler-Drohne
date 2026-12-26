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
<layer number="2" name="Route2" color="16" fill="1" visible="no" active="no"/>
<layer number="3" name="Route3" color="17" fill="1" visible="no" active="no"/>
<layer number="4" name="Route4" color="18" fill="1" visible="no" active="no"/>
<layer number="5" name="Route5" color="19" fill="1" visible="no" active="no"/>
<layer number="6" name="Route6" color="25" fill="1" visible="no" active="no"/>
<layer number="7" name="Route7" color="26" fill="1" visible="no" active="no"/>
<layer number="8" name="Route8" color="27" fill="1" visible="no" active="no"/>
<layer number="9" name="Route9" color="28" fill="1" visible="no" active="no"/>
<layer number="10" name="Route10" color="29" fill="1" visible="no" active="no"/>
<layer number="11" name="Route11" color="30" fill="1" visible="no" active="no"/>
<layer number="12" name="Route12" color="20" fill="1" visible="no" active="no"/>
<layer number="13" name="Route13" color="21" fill="1" visible="no" active="no"/>
<layer number="14" name="Route14" color="22" fill="1" visible="no" active="no"/>
<layer number="15" name="Route15" color="23" fill="1" visible="no" active="no"/>
<layer number="16" name="Bottom" color="1" fill="1" visible="no" active="no"/>
<layer number="17" name="Pads" color="2" fill="1" visible="no" active="no"/>
<layer number="18" name="Vias" color="2" fill="1" visible="no" active="no"/>
<layer number="19" name="Unrouted" color="6" fill="1" visible="no" active="no"/>
<layer number="20" name="Dimension" color="24" fill="1" visible="no" active="no"/>
<layer number="21" name="tPlace" color="7" fill="1" visible="no" active="no"/>
<layer number="22" name="bPlace" color="7" fill="1" visible="no" active="no"/>
<layer number="23" name="tOrigins" color="15" fill="1" visible="no" active="no"/>
<layer number="24" name="bOrigins" color="15" fill="1" visible="no" active="no"/>
<layer number="25" name="tNames" color="7" fill="1" visible="no" active="no"/>
<layer number="26" name="bNames" color="7" fill="1" visible="no" active="no"/>
<layer number="27" name="tValues" color="7" fill="1" visible="no" active="no"/>
<layer number="28" name="bValues" color="7" fill="1" visible="no" active="no"/>
<layer number="29" name="tStop" color="7" fill="3" visible="no" active="no"/>
<layer number="30" name="bStop" color="7" fill="6" visible="no" active="no"/>
<layer number="31" name="tCream" color="7" fill="4" visible="no" active="no"/>
<layer number="32" name="bCream" color="7" fill="5" visible="no" active="no"/>
<layer number="33" name="tFinish" color="6" fill="3" visible="no" active="no"/>
<layer number="34" name="bFinish" color="6" fill="6" visible="no" active="no"/>
<layer number="35" name="tGlue" color="7" fill="4" visible="no" active="no"/>
<layer number="36" name="bGlue" color="7" fill="5" visible="no" active="no"/>
<layer number="37" name="tTest" color="7" fill="1" visible="no" active="no"/>
<layer number="38" name="bTest" color="7" fill="1" visible="no" active="no"/>
<layer number="39" name="tKeepout" color="4" fill="11" visible="no" active="no"/>
<layer number="40" name="bKeepout" color="1" fill="11" visible="no" active="no"/>
<layer number="41" name="tRestrict" color="4" fill="10" visible="no" active="no"/>
<layer number="42" name="bRestrict" color="1" fill="10" visible="no" active="no"/>
<layer number="43" name="vRestrict" color="2" fill="10" visible="no" active="no"/>
<layer number="44" name="Drills" color="7" fill="1" visible="no" active="no"/>
<layer number="45" name="Holes" color="7" fill="1" visible="no" active="no"/>
<layer number="46" name="Milling" color="3" fill="1" visible="no" active="no"/>
<layer number="47" name="Measures" color="7" fill="1" visible="no" active="no"/>
<layer number="48" name="Document" color="7" fill="1" visible="no" active="no"/>
<layer number="49" name="Reference" color="7" fill="1" visible="no" active="no"/>
<layer number="51" name="tDocu" color="7" fill="1" visible="no" active="no"/>
<layer number="52" name="bDocu" color="7" fill="1" visible="no" active="no"/>
<layer number="88" name="SimResults" color="9" fill="1" visible="yes" active="yes"/>
<layer number="89" name="SimProbes" color="9" fill="1" visible="yes" active="yes"/>
<layer number="90" name="Modules" color="5" fill="1" visible="yes" active="yes"/>
<layer number="91" name="Nets" color="2" fill="1" visible="yes" active="yes"/>
<layer number="92" name="Busses" color="1" fill="1" visible="yes" active="yes"/>
<layer number="93" name="Pins" color="2" fill="1" visible="no" active="yes"/>
<layer number="94" name="Symbols" color="4" fill="1" visible="yes" active="yes"/>
<layer number="95" name="Names" color="7" fill="1" visible="yes" active="yes"/>
<layer number="96" name="Values" color="7" fill="1" visible="yes" active="yes"/>
<layer number="97" name="Info" color="7" fill="1" visible="yes" active="yes"/>
<layer number="98" name="Guide" color="6" fill="1" visible="yes" active="yes"/>
<layer number="255" name="Undefiniert" color="7" fill="1" visible="yes" active="yes"/>
</layers>
<schematic xreflabel="%F%N/%S.%C%R" xrefpart="/%S.%C%R">
<libraries>
<library name="ESP32_Drohne" urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw">
<packages>
<package name="USB-C-16P" library_version="5">
<description>USB-C-Buchse 16-polig (LCSC C2765186)</description>
<smd name="A1B12" x="-3.2" y="5" dx="0.54" dy="1.4" layer="1"/>
<smd name="A4B9" x="-2.4" y="5" dx="0.54" dy="1.4" layer="1"/>
<smd name="B8" x="-1.75" y="5" dx="0.24" dy="1.4" layer="1"/>
<smd name="A5" x="-1.25" y="5" dx="0.24" dy="1.4" layer="1"/>
<smd name="B7" x="-0.75" y="5" dx="0.24" dy="1.4" layer="1"/>
<smd name="A6" x="-0.25" y="5" dx="0.24" dy="1.4" layer="1"/>
<smd name="A7" x="0.25" y="5" dx="0.24" dy="1.4" layer="1"/>
<smd name="B6" x="0.75" y="5" dx="0.24" dy="1.4" layer="1"/>
<smd name="A8" x="1.25" y="5" dx="0.24" dy="1.4" layer="1"/>
<smd name="B5" x="1.75" y="5" dx="0.24" dy="1.4" layer="1"/>
<smd name="B4A9" x="2.4" y="5" dx="0.54" dy="1.4" layer="1"/>
<smd name="B1A12" x="3.2" y="5" dx="0.54" dy="1.4" layer="1"/>
<pad name="S1" x="-4.32" y="4.18" drill="1.3" diameter="1.85"/>
<pad name="S2" x="4.32" y="4.18" drill="1.3" diameter="1.85"/>
<pad name="S3" x="-4.32" y="0" drill="1.1" diameter="1.7"/>
<pad name="S4" x="4.32" y="0" drill="1.1" diameter="1.7"/>
<hole x="-2.89" y="3.68" drill="0.65"/>
<hole x="2.89" y="3.68" drill="0.65"/>
<wire x1="-4.6" y1="1.2" x2="-4.6" y2="2.9" width="0.15" layer="21"/>
<wire x1="4.6" y1="1.2" x2="4.6" y2="2.9" width="0.15" layer="21"/>
<wire x1="-4.47" y1="-2.6" x2="4.47" y2="-2.6" width="0.1" layer="51"/>
<wire x1="4.47" y1="-2.6" x2="4.47" y2="4.75" width="0.1" layer="51"/>
<wire x1="4.47" y1="4.75" x2="-4.47" y2="4.75" width="0.1" layer="51"/>
<wire x1="-4.47" y1="4.75" x2="-4.47" y2="-2.6" width="0.1" layer="51"/>
<text x="0" y="6.6" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-6.6" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="R0805" library_version="3">
<description>Widerstand 0805, Pads fuer Handloetung</description>
<smd name="1" x="-0.95" y="0" dx="1" dy="1.3" layer="1"/>
<smd name="2" x="0.95" y="0" dx="1" dy="1.3" layer="1"/>
<wire x1="-1" y1="-0.625" x2="1" y2="-0.625" width="0.1" layer="51"/>
<wire x1="1" y1="-0.625" x2="1" y2="0.625" width="0.1" layer="51"/>
<wire x1="1" y1="0.625" x2="-1" y2="0.625" width="0.1" layer="51"/>
<wire x1="-1" y1="0.625" x2="-1" y2="-0.625" width="0.1" layer="51"/>
<text x="0" y="1.2" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-1.2" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="SOT23-6" library_version="3">
<description>SOT23-6, Pads fuer Handloetung, Punkt = Pin 1</description>
<smd name="1" x="-1.35" y="0.95" dx="1.4" dy="0.6" layer="1"/>
<smd name="2" x="-1.35" y="0" dx="1.4" dy="0.6" layer="1"/>
<smd name="3" x="-1.35" y="-0.95" dx="1.4" dy="0.6" layer="1"/>
<smd name="4" x="1.35" y="-0.95" dx="1.4" dy="0.6" layer="1"/>
<smd name="5" x="1.35" y="0" dx="1.4" dy="0.6" layer="1"/>
<smd name="6" x="1.35" y="0.95" dx="1.4" dy="0.6" layer="1"/>
<wire x1="-0.8" y1="1.6" x2="0.8" y2="1.6" width="0.15" layer="21"/>
<wire x1="-0.8" y1="-1.6" x2="0.8" y2="-1.6" width="0.15" layer="21"/>
<circle x="-2.35" y="1" radius="0.1" width="0.2" layer="21"/>
<wire x1="-0.8" y1="-1.45" x2="0.8" y2="-1.45" width="0.1" layer="51"/>
<wire x1="0.8" y1="-1.45" x2="0.8" y2="1.45" width="0.1" layer="51"/>
<wire x1="0.8" y1="1.45" x2="-0.8" y2="1.45" width="0.1" layer="51"/>
<wire x1="-0.8" y1="1.45" x2="-0.8" y2="-1.45" width="0.1" layer="51"/>
<text x="0" y="2.2" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-2.2" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="SOIC8-EP" library_version="3">
<description>SOP-8 mit Massepad (TP4056), Punkt = Pin 1</description>
<smd name="1" x="-2.8" y="1.905" dx="2" dy="0.6" layer="1"/>
<smd name="2" x="-2.8" y="0.635" dx="2" dy="0.6" layer="1"/>
<smd name="3" x="-2.8" y="-0.635" dx="2" dy="0.6" layer="1"/>
<smd name="4" x="-2.8" y="-1.905" dx="2" dy="0.6" layer="1"/>
<smd name="5" x="2.8" y="-1.905" dx="2" dy="0.6" layer="1"/>
<smd name="6" x="2.8" y="-0.635" dx="2" dy="0.6" layer="1"/>
<smd name="7" x="2.8" y="0.635" dx="2" dy="0.6" layer="1"/>
<smd name="8" x="2.8" y="1.905" dx="2" dy="0.6" layer="1"/>
<smd name="9" x="0" y="0" dx="2.4" dy="3.3" layer="1"/>
<pad name="10" x="0" y="0" drill="1.5" diameter="2.2"/>
<wire x1="-1.95" y1="2.6" x2="1.95" y2="2.6" width="0.15" layer="21"/>
<wire x1="-1.95" y1="-2.6" x2="1.95" y2="-2.6" width="0.15" layer="21"/>
<circle x="-3.4" y="2.55" radius="0.1" width="0.2" layer="21"/>
<wire x1="-1.95" y1="-2.45" x2="1.95" y2="-2.45" width="0.1" layer="51"/>
<wire x1="1.95" y1="-2.45" x2="1.95" y2="2.45" width="0.1" layer="51"/>
<wire x1="1.95" y1="2.45" x2="-1.95" y2="2.45" width="0.1" layer="51"/>
<wire x1="-1.95" y1="2.45" x2="-1.95" y2="-2.45" width="0.1" layer="51"/>
<text x="0" y="3.2" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-3.2" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="C0805" library_version="3">
<description>Keramikkondensator 0805</description>
<smd name="1" x="-0.95" y="0" dx="1" dy="1.3" layer="1"/>
<smd name="2" x="0.95" y="0" dx="1" dy="1.3" layer="1"/>
<wire x1="-1" y1="-0.625" x2="1" y2="-0.625" width="0.1" layer="51"/>
<wire x1="1" y1="-0.625" x2="1" y2="0.625" width="0.1" layer="51"/>
<wire x1="1" y1="0.625" x2="-1" y2="0.625" width="0.1" layer="51"/>
<wire x1="-1" y1="0.625" x2="-1" y2="-0.625" width="0.1" layer="51"/>
<text x="0" y="1.2" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-1.2" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="LED0805" library_version="3">
<description>LED 0805, Strich = Kathode</description>
<smd name="A" x="0.95" y="0" dx="1" dy="1.3" layer="1"/>
<smd name="K" x="-0.95" y="0" dx="1" dy="1.3" layer="1"/>
<wire x1="-1.75" y1="-0.8" x2="-1.75" y2="0.8" width="0.15" layer="21"/>
<wire x1="-1" y1="-0.625" x2="1" y2="-0.625" width="0.1" layer="51"/>
<wire x1="1" y1="-0.625" x2="1" y2="0.625" width="0.1" layer="51"/>
<wire x1="1" y1="0.625" x2="-1" y2="0.625" width="0.1" layer="51"/>
<wire x1="-1" y1="0.625" x2="-1" y2="-0.625" width="0.1" layer="51"/>
<text x="0" y="1.2" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-1.2" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="AKKU-PAD" library_version="7">
<description>Loetaugen fuer die Akkulitze (1S LiPo)</description>
<pad name="+" x="-2.25" y="0" drill="1.6" diameter="3.2" shape="square"/>
<pad name="-" x="2.25" y="0" drill="1.6" diameter="3.2"/>
<text x="0" y="2.4" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-2.4" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="SMA" library_version="3">
<description>DO-214AC (SMA), Strich = Kathode</description>
<smd name="K" x="-2" y="0" dx="2" dy="1.7" layer="1"/>
<smd name="A" x="2" y="0" dx="2" dy="1.7" layer="1"/>
<wire x1="-2.15" y1="1.45" x2="2.15" y2="1.45" width="0.15" layer="21"/>
<wire x1="-2.15" y1="-1.45" x2="2.15" y2="-1.45" width="0.15" layer="21"/>
<wire x1="-3.25" y1="-1.1" x2="-3.25" y2="1.1" width="0.15" layer="21"/>
<wire x1="-2.15" y1="-1.3" x2="2.15" y2="-1.3" width="0.1" layer="51"/>
<wire x1="2.15" y1="-1.3" x2="2.15" y2="1.3" width="0.1" layer="51"/>
<wire x1="2.15" y1="1.3" x2="-2.15" y2="1.3" width="0.1" layer="51"/>
<wire x1="-2.15" y1="1.3" x2="-2.15" y2="-1.3" width="0.1" layer="51"/>
<text x="0" y="2" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-2" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="SOT23" library_version="3">
<description>SOT-23 (1 Gate, 2 Source, 3 Drain)</description>
<smd name="1" x="-0.95" y="-1.05" dx="0.8" dy="1.1" layer="1"/>
<smd name="2" x="0.95" y="-1.05" dx="0.8" dy="1.1" layer="1"/>
<smd name="3" x="0" y="1.05" dx="0.8" dy="1.1" layer="1"/>
<wire x1="-1.5" y1="-0.3" x2="-1.5" y2="0.7" width="0.15" layer="21"/>
<wire x1="1.5" y1="-0.3" x2="1.5" y2="0.7" width="0.15" layer="21"/>
<wire x1="-1.5" y1="0.7" x2="-0.6" y2="0.7" width="0.15" layer="21"/>
<wire x1="0.6" y1="0.7" x2="1.5" y2="0.7" width="0.15" layer="21"/>
<wire x1="-1.45" y1="-0.65" x2="1.45" y2="-0.65" width="0.1" layer="51"/>
<wire x1="1.45" y1="-0.65" x2="1.45" y2="0.65" width="0.1" layer="51"/>
<wire x1="1.45" y1="0.65" x2="-1.45" y2="0.65" width="0.1" layer="51"/>
<wire x1="-1.45" y1="0.65" x2="-1.45" y2="-0.65" width="0.1" layer="51"/>
<text x="0" y="2.2" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-2.2" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="MSK22D18G2" library_version="3">
<description>Schiebeschalter MSK-22D18G2 051 liegend (LCSC C7507431)</description>
<pad name="1" x="-2.5" y="-1.65" drill="0.9" diameter="1.5" shape="square"/>
<pad name="2" x="0" y="-1.65" drill="0.9" diameter="1.5"/>
<pad name="3" x="2.5" y="-1.65" drill="0.9" diameter="1.5"/>
<pad name="4" x="-2.5" y="1.65" drill="0.9" diameter="1.5"/>
<pad name="5" x="0" y="1.65" drill="0.9" diameter="1.5"/>
<pad name="6" x="2.5" y="1.65" drill="0.9" diameter="1.5"/>
<wire x1="-4.6" y1="-1.75" x2="-4.6" y2="1.85" width="0.15" layer="21"/>
<wire x1="4.6" y1="-1.75" x2="4.6" y2="1.85" width="0.15" layer="21"/>
<wire x1="-4.6" y1="1.85" x2="-3.5" y2="1.85" width="0.15" layer="21"/>
<wire x1="3.5" y1="1.85" x2="4.6" y2="1.85" width="0.15" layer="21"/>
<wire x1="-4.5" y1="-1.75" x2="-1.75" y2="-1.75" width="0.1" layer="51"/>
<wire x1="-0.25" y1="-1.75" x2="4.5" y2="-1.75" width="0.1" layer="51"/>
<wire x1="4.5" y1="-1.75" x2="4.5" y2="1.75" width="0.1" layer="51"/>
<wire x1="4.5" y1="1.75" x2="-4.5" y2="1.75" width="0.1" layer="51"/>
<wire x1="-4.5" y1="1.75" x2="-4.5" y2="-1.75" width="0.1" layer="51"/>
<wire x1="-1.75" y1="-3.75" x2="-0.25" y2="-3.75" width="0.1" layer="51"/>
<wire x1="-0.25" y1="-3.75" x2="-0.25" y2="-1.75" width="0.1" layer="51"/>
<wire x1="-0.25" y1="-1.75" x2="-1.75" y2="-1.75" width="0.1" layer="51"/>
<wire x1="-1.75" y1="-1.75" x2="-1.75" y2="-3.75" width="0.1" layer="51"/>
<text x="0" y="3" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-3" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="SOT23-5" library_version="3">
<description>SOT23-5, Pads fuer Handloetung, Punkt = Pin 1</description>
<smd name="1" x="-1.35" y="0.95" dx="1.4" dy="0.6" layer="1"/>
<smd name="2" x="-1.35" y="0" dx="1.4" dy="0.6" layer="1"/>
<smd name="3" x="-1.35" y="-0.95" dx="1.4" dy="0.6" layer="1"/>
<smd name="4" x="1.35" y="-0.95" dx="1.4" dy="0.6" layer="1"/>
<smd name="5" x="1.35" y="0.95" dx="1.4" dy="0.6" layer="1"/>
<wire x1="-0.8" y1="1.6" x2="0.8" y2="1.6" width="0.15" layer="21"/>
<wire x1="-0.8" y1="-1.6" x2="0.8" y2="-1.6" width="0.15" layer="21"/>
<circle x="-2.35" y="1" radius="0.1" width="0.2" layer="21"/>
<wire x1="-0.8" y1="-1.45" x2="0.8" y2="-1.45" width="0.1" layer="51"/>
<wire x1="0.8" y1="-1.45" x2="0.8" y2="1.45" width="0.1" layer="51"/>
<wire x1="0.8" y1="1.45" x2="-0.8" y2="1.45" width="0.1" layer="51"/>
<wire x1="-0.8" y1="1.45" x2="-0.8" y2="-1.45" width="0.1" layer="51"/>
<text x="0" y="2.2" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-2.2" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="ESP32-S3-WROOM-1U" library_version="3">
<description>ESP32-S3-WROOM-1U (IPEX), Pads 0,8 mm nach aussen verlaengert</description>
<smd name="1" x="-9.15" y="8.41" dx="2.3" dy="0.9" layer="1"/>
<smd name="2" x="-9.15" y="7.14" dx="2.3" dy="0.9" layer="1"/>
<smd name="3" x="-9.15" y="5.87" dx="2.3" dy="0.9" layer="1"/>
<smd name="4" x="-9.15" y="4.6" dx="2.3" dy="0.9" layer="1"/>
<smd name="5" x="-9.15" y="3.33" dx="2.3" dy="0.9" layer="1"/>
<smd name="6" x="-9.15" y="2.06" dx="2.3" dy="0.9" layer="1"/>
<smd name="7" x="-9.15" y="0.79" dx="2.3" dy="0.9" layer="1"/>
<smd name="8" x="-9.15" y="-0.48" dx="2.3" dy="0.9" layer="1"/>
<smd name="9" x="-9.15" y="-1.75" dx="2.3" dy="0.9" layer="1"/>
<smd name="10" x="-9.15" y="-3.02" dx="2.3" dy="0.9" layer="1"/>
<smd name="11" x="-9.15" y="-4.29" dx="2.3" dy="0.9" layer="1"/>
<smd name="12" x="-9.15" y="-5.56" dx="2.3" dy="0.9" layer="1"/>
<smd name="13" x="-9.15" y="-6.83" dx="2.3" dy="0.9" layer="1"/>
<smd name="14" x="-9.15" y="-8.1" dx="2.3" dy="0.9" layer="1"/>
<smd name="15" x="-6.985" y="-9.75" dx="0.9" dy="2.3" layer="1"/>
<smd name="16" x="-5.715" y="-9.75" dx="0.9" dy="2.3" layer="1"/>
<smd name="17" x="-4.445" y="-9.75" dx="0.9" dy="2.3" layer="1"/>
<smd name="18" x="-3.175" y="-9.75" dx="0.9" dy="2.3" layer="1"/>
<smd name="19" x="-1.905" y="-9.75" dx="0.9" dy="2.3" layer="1"/>
<smd name="20" x="-0.635" y="-9.75" dx="0.9" dy="2.3" layer="1"/>
<smd name="21" x="0.635" y="-9.75" dx="0.9" dy="2.3" layer="1"/>
<smd name="22" x="1.905" y="-9.75" dx="0.9" dy="2.3" layer="1"/>
<smd name="23" x="3.175" y="-9.75" dx="0.9" dy="2.3" layer="1"/>
<smd name="24" x="4.445" y="-9.75" dx="0.9" dy="2.3" layer="1"/>
<smd name="25" x="5.715" y="-9.75" dx="0.9" dy="2.3" layer="1"/>
<smd name="26" x="6.985" y="-9.75" dx="0.9" dy="2.3" layer="1"/>
<smd name="27" x="9.15" y="-8.1" dx="2.3" dy="0.9" layer="1"/>
<smd name="28" x="9.15" y="-6.83" dx="2.3" dy="0.9" layer="1"/>
<smd name="29" x="9.15" y="-5.56" dx="2.3" dy="0.9" layer="1"/>
<smd name="30" x="9.15" y="-4.29" dx="2.3" dy="0.9" layer="1"/>
<smd name="31" x="9.15" y="-3.02" dx="2.3" dy="0.9" layer="1"/>
<smd name="32" x="9.15" y="-1.75" dx="2.3" dy="0.9" layer="1"/>
<smd name="33" x="9.15" y="-0.48" dx="2.3" dy="0.9" layer="1"/>
<smd name="34" x="9.15" y="0.79" dx="2.3" dy="0.9" layer="1"/>
<smd name="35" x="9.15" y="2.06" dx="2.3" dy="0.9" layer="1"/>
<smd name="36" x="9.15" y="3.33" dx="2.3" dy="0.9" layer="1"/>
<smd name="37" x="9.15" y="4.6" dx="2.3" dy="0.9" layer="1"/>
<smd name="38" x="9.15" y="5.87" dx="2.3" dy="0.9" layer="1"/>
<smd name="39" x="9.15" y="7.14" dx="2.3" dy="0.9" layer="1"/>
<smd name="40" x="9.15" y="8.41" dx="2.3" dy="0.9" layer="1"/>
<smd name="41" x="-1.5" y="0.69" dx="3.9" dy="3.9" layer="1" cream="no"/>
<wire x1="-9.1" y1="9.75" x2="9.1" y2="9.75" width="0.15" layer="21"/>
<wire x1="-9.1" y1="9.75" x2="-9.1" y2="9.1" width="0.15" layer="21"/>
<wire x1="9.1" y1="9.75" x2="9.1" y2="9.1" width="0.15" layer="21"/>
<wire x1="-9.1" y1="-9.75" x2="-9.1" y2="-9" width="0.15" layer="21"/>
<wire x1="-9.1" y1="-9.75" x2="-7.7" y2="-9.75" width="0.15" layer="21"/>
<wire x1="9.1" y1="-9.75" x2="9.1" y2="-9" width="0.15" layer="21"/>
<wire x1="9.1" y1="-9.75" x2="7.7" y2="-9.75" width="0.15" layer="21"/>
<circle x="-10" y="9.3" radius="0.15" width="0.2" layer="21"/>
<wire x1="-9" y1="-9.6" x2="9" y2="-9.6" width="0.1" layer="51"/>
<wire x1="9" y1="-9.6" x2="9" y2="9.6" width="0.1" layer="51"/>
<wire x1="9" y1="9.6" x2="-9" y2="9.6" width="0.1" layer="51"/>
<wire x1="-9" y1="9.6" x2="-9" y2="-9.6" width="0.1" layer="51"/>
<text x="0" y="5" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-5" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="TS1088" library_version="3">
<description>Taster TS-1088-AR02016 (LCSC C720477)</description>
<smd name="1" x="-2.225" y="0" dx="1.05" dy="2" layer="1"/>
<smd name="2" x="2.225" y="0" dx="1.05" dy="2" layer="1"/>
<wire x1="-1.95" y1="1.6" x2="1.95" y2="1.6" width="0.15" layer="21"/>
<wire x1="-1.95" y1="-1.6" x2="1.95" y2="-1.6" width="0.15" layer="21"/>
<wire x1="-1.95" y1="-1.5" x2="1.95" y2="-1.5" width="0.1" layer="51"/>
<wire x1="1.95" y1="-1.5" x2="1.95" y2="1.5" width="0.1" layer="51"/>
<wire x1="1.95" y1="1.5" x2="-1.95" y2="1.5" width="0.1" layer="51"/>
<wire x1="-1.95" y1="1.5" x2="-1.95" y2="-1.5" width="0.1" layer="51"/>
<text x="0" y="2.2" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-2.2" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="GY-521" library_version="3">
<description>GY-521-Modul (MPU-6050), flach aufgeloetet auf Schaumklebeband</description>
<pad name="VCC" x="-7.14" y="8.89" drill="1" diameter="1.8" shape="square"/>
<pad name="GND" x="-7.14" y="6.35" drill="1" diameter="1.8"/>
<pad name="SCL" x="-7.14" y="3.81" drill="1" diameter="1.8"/>
<pad name="SDA" x="-7.14" y="1.27" drill="1" diameter="1.8"/>
<pad name="XDA" x="-7.14" y="-1.27" drill="1" diameter="1.8"/>
<pad name="XCL" x="-7.14" y="-3.81" drill="1" diameter="1.8"/>
<pad name="AD0" x="-7.14" y="-6.35" drill="1" diameter="1.8"/>
<pad name="INT" x="-7.14" y="-8.89" drill="1" diameter="1.8"/>
<wire x1="-8.56" y1="10.5" x2="7.2" y2="10.5" width="0.15" layer="21"/>
<wire x1="-8.56" y1="-10.5" x2="7.2" y2="-10.5" width="0.15" layer="21"/>
<wire x1="7.3" y1="10.5" x2="7.3" y2="-10.5" width="0.15" layer="21"/>
<wire x1="-8.56" y1="-10.4" x2="7.2" y2="-10.4" width="0.1" layer="51"/>
<wire x1="7.2" y1="-10.4" x2="7.2" y2="10.4" width="0.1" layer="51"/>
<wire x1="7.2" y1="10.4" x2="-8.56" y2="10.4" width="0.1" layer="51"/>
<wire x1="-8.56" y1="10.4" x2="-8.56" y2="-10.4" width="0.1" layer="51"/>
<text x="0" y="3" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-3" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="PAD-1X6" library_version="7">
<description>Loetaugen 1x6, 2,54 mm (unbestueckt)</description>
<pad name="1" x="-6.35" y="0" drill="1" diameter="1.7" shape="square"/>
<pad name="2" x="-3.81" y="0" drill="1" diameter="1.7"/>
<pad name="3" x="-1.27" y="0" drill="1" diameter="1.7"/>
<pad name="4" x="1.27" y="0" drill="1" diameter="1.7"/>
<pad name="5" x="3.81" y="0" drill="1" diameter="1.7"/>
<pad name="6" x="6.35" y="0" drill="1" diameter="1.7"/>
<wire x1="-7.62" y1="-1.27" x2="7.62" y2="-1.27" width="0.15" layer="21"/>
<wire x1="7.62" y1="-1.27" x2="7.62" y2="1.27" width="0.15" layer="21"/>
<wire x1="7.62" y1="1.27" x2="-7.62" y2="1.27" width="0.15" layer="21"/>
<wire x1="-7.62" y1="1.27" x2="-7.62" y2="-1.27" width="0.15" layer="21"/>
<text x="0" y="2" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-2" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="PAD-1X8" library_version="7">
<description>Loetaugen 1x8, 2,54 mm (unbestueckt)</description>
<pad name="1" x="-8.89" y="0" drill="1" diameter="1.7" shape="square"/>
<pad name="2" x="-6.35" y="0" drill="1" diameter="1.7"/>
<pad name="3" x="-3.81" y="0" drill="1" diameter="1.7"/>
<pad name="4" x="-1.27" y="0" drill="1" diameter="1.7"/>
<pad name="5" x="1.27" y="0" drill="1" diameter="1.7"/>
<pad name="6" x="3.81" y="0" drill="1" diameter="1.7"/>
<pad name="7" x="6.35" y="0" drill="1" diameter="1.7"/>
<pad name="8" x="8.89" y="0" drill="1" diameter="1.7"/>
<wire x1="-10.16" y1="-1.27" x2="10.16" y2="-1.27" width="0.15" layer="21"/>
<wire x1="10.16" y1="-1.27" x2="10.16" y2="1.27" width="0.15" layer="21"/>
<wire x1="10.16" y1="1.27" x2="-10.16" y2="1.27" width="0.15" layer="21"/>
<wire x1="-10.16" y1="1.27" x2="-10.16" y2="-1.27" width="0.15" layer="21"/>
<text x="0" y="2" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-2" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="TP_1R5" library_version="3">
<description>Testpunkt 1,5 mm</description>
<smd name="TP" x="0" y="0" dx="1.5" dy="1.5" layer="1" roundness="100"/>
<text x="0" y="1.3" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-1.3" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="MOTOR-PAD" library_version="7">
<description>Loetaugen fuer Motorlitzen (Buerstenmotor 720)</description>
<pad name="+" x="-1.9" y="0" drill="1" diameter="2.2" shape="square"/>
<pad name="-" x="1.9" y="0" drill="1" diameter="2.2"/>
<text x="0" y="1.9" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-1.9" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="PAD-1X2" library_version="6">
<description>Loetaugen 1x2, 2,54 mm (Piezo-Summer)</description>
<pad name="1" x="-1.27" y="0" drill="0.9" diameter="1.6"/>
<pad name="2" x="1.27" y="0" drill="0.9" diameter="1.6"/>
<text x="0" y="2" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="-2" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="ELKO-D6" library_version="7">
<description>Elko 6.3 mm, Raster 2.5, Plus markiert</description>
<pad name="+" x="-1.25" y="0" drill="0.9" diameter="1.7" shape="square"/>
<pad name="-" x="1.25" y="0" drill="0.9" diameter="1.7"/>
<wire x1="3.3" y1="0" x2="3.1876" y2="0.8541" width="0.15" layer="21"/>
<wire x1="3.1876" y1="0.8541" x2="2.8579" y2="1.65" width="0.15" layer="21"/>
<wire x1="2.8579" y1="1.65" x2="2.3335" y2="2.3335" width="0.15" layer="21"/>
<wire x1="2.3335" y1="2.3335" x2="1.65" y2="2.8579" width="0.15" layer="21"/>
<wire x1="1.65" y1="2.8579" x2="0.8541" y2="3.1876" width="0.15" layer="21"/>
<wire x1="0.8541" y1="3.1876" x2="0" y2="3.3" width="0.15" layer="21"/>
<wire x1="0" y1="3.3" x2="-0.8541" y2="3.1876" width="0.15" layer="21"/>
<wire x1="-0.8541" y1="3.1876" x2="-1.65" y2="2.8579" width="0.15" layer="21"/>
<wire x1="-1.65" y1="2.8579" x2="-2.3335" y2="2.3335" width="0.15" layer="21"/>
<wire x1="-2.3335" y1="2.3335" x2="-2.8579" y2="1.65" width="0.15" layer="21"/>
<wire x1="-2.8579" y1="1.65" x2="-3.1876" y2="0.8541" width="0.15" layer="21"/>
<wire x1="-3.1876" y1="0.8541" x2="-3.3" y2="0" width="0.15" layer="21"/>
<wire x1="-3.3" y1="0" x2="-3.1876" y2="-0.8541" width="0.15" layer="21"/>
<wire x1="-3.1876" y1="-0.8541" x2="-2.8579" y2="-1.65" width="0.15" layer="21"/>
<wire x1="-2.8579" y1="-1.65" x2="-2.3335" y2="-2.3335" width="0.15" layer="21"/>
<wire x1="-2.3335" y1="-2.3335" x2="-1.65" y2="-2.8579" width="0.15" layer="21"/>
<wire x1="-1.65" y1="-2.8579" x2="-0.8541" y2="-3.1876" width="0.15" layer="21"/>
<wire x1="-0.8541" y1="-3.1876" x2="0" y2="-3.3" width="0.15" layer="21"/>
<wire x1="0" y1="-3.3" x2="0.8541" y2="-3.1876" width="0.15" layer="21"/>
<wire x1="0.8541" y1="-3.1876" x2="1.65" y2="-2.8579" width="0.15" layer="21"/>
<wire x1="1.65" y1="-2.8579" x2="2.3335" y2="-2.3335" width="0.15" layer="21"/>
<wire x1="2.3335" y1="-2.3335" x2="2.8579" y2="-1.65" width="0.15" layer="21"/>
<wire x1="2.8579" y1="-1.65" x2="3.1876" y2="-0.8541" width="0.15" layer="21"/>
<wire x1="3.1876" y1="-0.8541" x2="3.3" y2="0" width="0.15" layer="21"/>
<wire x1="-4.55" y1="0" x2="-3.55" y2="0" width="0.15" layer="21"/>
<wire x1="-4.05" y1="-0.5" x2="-4.05" y2="0.5" width="0.15" layer="21"/>
<text x="0" y="-4.2" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="4.2" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
<package name="ELKO-D5" library_version="7">
<description>Elko 5.0 mm, Raster 2.0, Plus markiert</description>
<pad name="+" x="-1" y="0" drill="0.8" diameter="1.5" shape="square"/>
<pad name="-" x="1" y="0" drill="0.8" diameter="1.5"/>
<wire x1="2.65" y1="0" x2="2.5597" y2="0.6859" width="0.15" layer="21"/>
<wire x1="2.5597" y1="0.6859" x2="2.295" y2="1.325" width="0.15" layer="21"/>
<wire x1="2.295" y1="1.325" x2="1.8738" y2="1.8738" width="0.15" layer="21"/>
<wire x1="1.8738" y1="1.8738" x2="1.325" y2="2.295" width="0.15" layer="21"/>
<wire x1="1.325" y1="2.295" x2="0.6859" y2="2.5597" width="0.15" layer="21"/>
<wire x1="0.6859" y1="2.5597" x2="0" y2="2.65" width="0.15" layer="21"/>
<wire x1="0" y1="2.65" x2="-0.6859" y2="2.5597" width="0.15" layer="21"/>
<wire x1="-0.6859" y1="2.5597" x2="-1.325" y2="2.295" width="0.15" layer="21"/>
<wire x1="-1.325" y1="2.295" x2="-1.8738" y2="1.8738" width="0.15" layer="21"/>
<wire x1="-1.8738" y1="1.8738" x2="-2.295" y2="1.325" width="0.15" layer="21"/>
<wire x1="-2.295" y1="1.325" x2="-2.5597" y2="0.6859" width="0.15" layer="21"/>
<wire x1="-2.5597" y1="0.6859" x2="-2.65" y2="0" width="0.15" layer="21"/>
<wire x1="-2.65" y1="0" x2="-2.5597" y2="-0.6859" width="0.15" layer="21"/>
<wire x1="-2.5597" y1="-0.6859" x2="-2.295" y2="-1.325" width="0.15" layer="21"/>
<wire x1="-2.295" y1="-1.325" x2="-1.8738" y2="-1.8738" width="0.15" layer="21"/>
<wire x1="-1.8738" y1="-1.8738" x2="-1.325" y2="-2.295" width="0.15" layer="21"/>
<wire x1="-1.325" y1="-2.295" x2="-0.6859" y2="-2.5597" width="0.15" layer="21"/>
<wire x1="-0.6859" y1="-2.5597" x2="0" y2="-2.65" width="0.15" layer="21"/>
<wire x1="0" y1="-2.65" x2="0.6859" y2="-2.5597" width="0.15" layer="21"/>
<wire x1="0.6859" y1="-2.5597" x2="1.325" y2="-2.295" width="0.15" layer="21"/>
<wire x1="1.325" y1="-2.295" x2="1.8738" y2="-1.8738" width="0.15" layer="21"/>
<wire x1="1.8738" y1="-1.8738" x2="2.295" y2="-1.325" width="0.15" layer="21"/>
<wire x1="2.295" y1="-1.325" x2="2.5597" y2="-0.6859" width="0.15" layer="21"/>
<wire x1="2.5597" y1="-0.6859" x2="2.65" y2="0" width="0.15" layer="21"/>
<wire x1="-3.9" y1="0" x2="-2.9" y2="0" width="0.15" layer="21"/>
<wire x1="-3.4" y1="-0.5" x2="-3.4" y2="0.5" width="0.15" layer="21"/>
<text x="0" y="-3.55" size="1" layer="25" font="vector" ratio="15" align="center">&gt;NAME</text>
<text x="0" y="3.55" size="1" layer="27" font="vector" ratio="15" align="center">&gt;VALUE</text>
</package>
</packages>
<symbols>
<symbol name="USBC" library_version="3">
<wire x1="-10.16" y1="-12.7" x2="10.16" y2="-12.7" width="0.254" layer="94"/>
<wire x1="10.16" y1="-12.7" x2="10.16" y2="12.7" width="0.254" layer="94"/>
<wire x1="10.16" y1="12.7" x2="-10.16" y2="12.7" width="0.254" layer="94"/>
<wire x1="-10.16" y1="12.7" x2="-10.16" y2="-12.7" width="0.254" layer="94"/>
<pin name="VBUS" x="12.7" y="10.16" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="CC1" x="12.7" y="5.08" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="CC2" x="12.7" y="2.54" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="D+" x="12.7" y="0" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="D-" x="12.7" y="-2.54" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="SBU1" x="12.7" y="-5.08" visible="pin" length="short" direction="nc" rot="R180"/>
<pin name="SBU2" x="12.7" y="-7.62" visible="pin" length="short" direction="nc" rot="R180"/>
<pin name="GND" x="12.7" y="-10.16" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="SHIELD" x="-5.08" y="-15.24" visible="pin" length="short" direction="pas" rot="R90"/>
<text x="-10.16" y="13.97" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="-10.16" y="-15.748" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="SUP_VBUS" library_version="3">
<wire x1="0" y1="0" x2="0" y2="2.54" width="0.254" layer="94"/>
<wire x1="-1.524" y1="2.54" x2="1.524" y2="2.54" width="0.254" layer="94"/>
<pin name="VBUS" x="0" y="0" visible="off" length="point" direction="sup" rot="R90"/>
<text x="-2.032" y="3.302" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="GND" library_version="2">
<wire x1="0" y1="0" x2="0" y2="-2.54" width="0.254" layer="94"/>
<wire x1="-2.032" y1="-2.54" x2="2.032" y2="-2.54" width="0.254" layer="94"/>
<wire x1="-1.27" y1="-3.302" x2="1.27" y2="-3.302" width="0.254" layer="94"/>
<wire x1="-0.508" y1="-4.064" x2="0.508" y2="-4.064" width="0.254" layer="94"/>
<pin name="GND" x="0" y="0" visible="off" length="point" direction="sup" rot="R270"/>
</symbol>
<symbol name="R" library_version="3">
<wire x1="-5.08" y1="-1.27" x2="5.08" y2="-1.27" width="0.254" layer="94"/>
<wire x1="5.08" y1="-1.27" x2="5.08" y2="1.27" width="0.254" layer="94"/>
<wire x1="5.08" y1="1.27" x2="-5.08" y2="1.27" width="0.254" layer="94"/>
<wire x1="-5.08" y1="1.27" x2="-5.08" y2="-1.27" width="0.254" layer="94"/>
<pin name="1" x="-7.62" y="0" visible="off" length="short" direction="pas"/>
<pin name="2" x="7.62" y="0" visible="off" length="short" direction="pas" rot="R180"/>
<text x="-5.08" y="2.032" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="-5.08" y="-3.81" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="ESD2" library_version="3">
<wire x1="-7.62" y1="-5.08" x2="7.62" y2="-5.08" width="0.254" layer="94"/>
<wire x1="7.62" y1="-5.08" x2="7.62" y2="5.08" width="0.254" layer="94"/>
<wire x1="7.62" y1="5.08" x2="-7.62" y2="5.08" width="0.254" layer="94"/>
<wire x1="-7.62" y1="5.08" x2="-7.62" y2="-5.08" width="0.254" layer="94"/>
<pin name="IO1" x="-10.16" y="2.54" visible="pin" length="short" direction="pas"/>
<pin name="IO2" x="-10.16" y="-2.54" visible="pin" length="short" direction="pas"/>
<pin name="VBUS" x="10.16" y="2.54" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="GND" x="10.16" y="-2.54" visible="pin" length="short" direction="pas" rot="R180"/>
<text x="-7.62" y="6.35" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="-7.62" y="-8.128" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="TP4056" library_version="3">
<wire x1="-10.16" y1="-10.16" x2="10.16" y2="-10.16" width="0.254" layer="94"/>
<wire x1="10.16" y1="-10.16" x2="10.16" y2="10.16" width="0.254" layer="94"/>
<wire x1="10.16" y1="10.16" x2="-10.16" y2="10.16" width="0.254" layer="94"/>
<wire x1="-10.16" y1="10.16" x2="-10.16" y2="-10.16" width="0.254" layer="94"/>
<pin name="VCC" x="-12.7" y="7.62" visible="pin" length="short" direction="pas"/>
<pin name="CE" x="-12.7" y="2.54" visible="pin" length="short" direction="pas"/>
<pin name="TEMP" x="-12.7" y="-2.54" visible="pin" length="short" direction="pas"/>
<pin name="PROG" x="-12.7" y="-7.62" visible="pin" length="short" direction="pas"/>
<pin name="BAT" x="12.7" y="7.62" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="CHRG" x="12.7" y="2.54" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="STDBY" x="12.7" y="-2.54" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="GND" x="12.7" y="-7.62" visible="pin" length="short" direction="pas" rot="R180"/>
<text x="-10.16" y="11.43" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="-10.16" y="-13.208" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="C" library_version="3">
<wire x1="-2.54" y1="0" x2="-0.635" y2="0" width="0.254" layer="94"/>
<wire x1="0.635" y1="0" x2="2.54" y2="0" width="0.254" layer="94"/>
<wire x1="-0.635" y1="-2.032" x2="-0.635" y2="2.032" width="0.254" layer="94"/>
<wire x1="0.635" y1="-2.032" x2="0.635" y2="2.032" width="0.254" layer="94"/>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
<text x="-2.54" y="2.794" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="-2.54" y="-4.572" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="SUP_VBAT" library_version="3">
<wire x1="0" y1="0" x2="0" y2="2.54" width="0.254" layer="94"/>
<wire x1="-1.524" y1="2.54" x2="1.524" y2="2.54" width="0.254" layer="94"/>
<pin name="VBAT" x="0" y="0" visible="off" length="point" direction="sup" rot="R90"/>
<text x="-2.032" y="3.302" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="LED" library_version="3">
<wire x1="-2.54" y1="0" x2="1.27" y2="0" width="0.254" layer="94"/>
<wire x1="1.27" y1="0" x2="2.54" y2="0" width="0.254" layer="94"/>
<wire x1="-1.27" y1="1.524" x2="-1.27" y2="-1.524" width="0.254" layer="94"/>
<wire x1="-1.27" y1="1.524" x2="1.27" y2="0" width="0.254" layer="94"/>
<wire x1="-1.27" y1="-1.524" x2="1.27" y2="0" width="0.254" layer="94"/>
<wire x1="1.27" y1="1.524" x2="1.27" y2="-1.524" width="0.254" layer="94"/>
<wire x1="0" y1="2.032" x2="1.27" y2="3.556" width="0.254" layer="94"/>
<wire x1="1.27" y1="3.556" x2="0.762" y2="3.302" width="0.254" layer="94"/>
<wire x1="1.27" y1="3.556" x2="1.143" y2="2.9972" width="0.254" layer="94"/>
<wire x1="1.27" y1="1.778" x2="2.54" y2="3.302" width="0.254" layer="94"/>
<wire x1="2.54" y1="3.302" x2="2.032" y2="3.048" width="0.254" layer="94"/>
<wire x1="2.54" y1="3.302" x2="2.413" y2="2.7432" width="0.254" layer="94"/>
<pin name="A" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="K" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
<text x="-2.54" y="4.318" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="-2.54" y="-4.064" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="AKKU" library_version="3">
<wire x1="0" y1="2.54" x2="0" y2="0.762" width="0.254" layer="94"/>
<wire x1="-2.54" y1="0.762" x2="2.54" y2="0.762" width="0.254" layer="94"/>
<wire x1="-1.27" y1="-0.762" x2="0" y2="-0.762" width="0.254" layer="94"/>
<wire x1="0" y1="-0.762" x2="1.27" y2="-0.762" width="0.254" layer="94"/>
<wire x1="0" y1="-0.762" x2="0" y2="-2.54" width="0.254" layer="94"/>
<wire x1="-3.048" y1="1.778" x2="-1.524" y2="1.778" width="0.254" layer="94"/>
<wire x1="-2.286" y1="1.016" x2="-2.286" y2="2.54" width="0.254" layer="94"/>
<pin name="+" x="0" y="5.08" visible="off" length="short" direction="pas" rot="R270"/>
<pin name="-" x="0" y="-5.08" visible="off" length="short" direction="pas" rot="R90"/>
<text x="3.302" y="0.508" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="3.302" y="-2.286" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="D" library_version="3">
<wire x1="-2.54" y1="0" x2="1.27" y2="0" width="0.254" layer="94"/>
<wire x1="1.27" y1="0" x2="2.54" y2="0" width="0.254" layer="94"/>
<wire x1="-1.27" y1="1.524" x2="-1.27" y2="-1.524" width="0.254" layer="94"/>
<wire x1="-1.27" y1="1.524" x2="1.27" y2="0" width="0.254" layer="94"/>
<wire x1="-1.27" y1="-1.524" x2="1.27" y2="0" width="0.254" layer="94"/>
<wire x1="1.27" y1="1.524" x2="1.27" y2="-1.524" width="0.254" layer="94"/>
<wire x1="1.27" y1="1.524" x2="1.778" y2="1.524" width="0.254" layer="94"/>
<wire x1="1.778" y1="1.524" x2="1.778" y2="1.143" width="0.254" layer="94"/>
<wire x1="1.27" y1="-1.524" x2="0.762" y2="-1.524" width="0.254" layer="94"/>
<wire x1="0.762" y1="-1.524" x2="0.762" y2="-1.143" width="0.254" layer="94"/>
<pin name="A" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="K" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
<text x="-2.54" y="2.286" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="-2.54" y="-4.064" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="PMOS" library_version="3">
<wire x1="-2.54" y1="0" x2="-1.27" y2="0" width="0.254" layer="94"/>
<wire x1="-1.27" y1="-2.032" x2="-1.27" y2="2.032" width="0.254" layer="94"/>
<wire x1="0" y1="2.54" x2="0" y2="2.032" width="0.254" layer="94"/>
<wire x1="0" y1="2.032" x2="0" y2="1.524" width="0.254" layer="94"/>
<wire x1="0" y1="0.508" x2="0" y2="0" width="0.254" layer="94"/>
<wire x1="0" y1="0" x2="0" y2="-0.508" width="0.254" layer="94"/>
<wire x1="0" y1="-1.524" x2="0" y2="-2.032" width="0.254" layer="94"/>
<wire x1="0" y1="-2.032" x2="0" y2="-2.54" width="0.254" layer="94"/>
<wire x1="0" y1="2.032" x2="2.54" y2="2.032" width="0.254" layer="94"/>
<wire x1="2.54" y1="2.032" x2="2.54" y2="5.08" width="0.254" layer="94"/>
<wire x1="0" y1="-2.032" x2="2.54" y2="-2.032" width="0.254" layer="94"/>
<wire x1="2.54" y1="-2.032" x2="2.54" y2="-5.08" width="0.254" layer="94"/>
<wire x1="0" y1="0" x2="2.54" y2="0" width="0.254" layer="94"/>
<wire x1="2.54" y1="0" x2="2.54" y2="2.032" width="0.254" layer="94"/>
<wire x1="2.54" y1="0" x2="1.651" y2="0.508" width="0.254" layer="94"/>
<wire x1="2.54" y1="0" x2="1.651" y2="-0.508" width="0.254" layer="94"/>
<pin name="G" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="S" x="2.54" y="7.62" visible="off" length="short" direction="pas" rot="R270"/>
<pin name="D" x="2.54" y="-7.62" visible="off" length="short" direction="pas" rot="R90"/>
<text x="5.08" y="1.27" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="5.08" y="-1.27" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
<text x="3.302" y="4.318" size="1.27" layer="94" ratio="15">S</text>
<text x="3.302" y="-5.588" size="1.27" layer="94" ratio="15">D</text>
<text x="-4.318" y="0.508" size="1.27" layer="94" ratio="15">G</text>
</symbol>
<symbol name="SUP_VSYS" library_version="3">
<wire x1="0" y1="0" x2="0" y2="2.54" width="0.254" layer="94"/>
<wire x1="-1.524" y1="2.54" x2="1.524" y2="2.54" width="0.254" layer="94"/>
<pin name="VSYS" x="0" y="0" visible="off" length="point" direction="sup" rot="R90"/>
<text x="-2.032" y="3.302" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="SLIDE" library_version="3">
<wire x1="-2.54" y1="5.08" x2="1.524" y2="7.112" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-5.08" x2="1.524" y2="-3.048" width="0.254" layer="94"/>
<wire x1="-3.81" y1="-10.16" x2="3.81" y2="-10.16" width="0.254" layer="94"/>
<wire x1="3.81" y1="-10.16" x2="3.81" y2="10.16" width="0.254" layer="94"/>
<wire x1="3.81" y1="10.16" x2="-3.81" y2="10.16" width="0.254" layer="94"/>
<wire x1="-3.81" y1="10.16" x2="-3.81" y2="-10.16" width="0.254" layer="94"/>
<circle x="-2.54" y="5.08" radius="0.3048" width="0.254" layer="94"/>
<circle x="2.032" y="7.62" radius="0.3048" width="0.254" layer="94"/>
<circle x="2.032" y="2.54" radius="0.3048" width="0.254" layer="94"/>
<circle x="-2.54" y="-5.08" radius="0.3048" width="0.254" layer="94"/>
<circle x="2.032" y="-2.54" radius="0.3048" width="0.254" layer="94"/>
<circle x="2.032" y="-7.62" radius="0.3048" width="0.254" layer="94"/>
<pin name="2" x="-6.35" y="5.08" visible="pad" length="short" direction="pas"/>
<pin name="1" x="6.35" y="7.62" visible="pad" length="short" direction="pas" rot="R180"/>
<pin name="3" x="6.35" y="2.54" visible="pad" length="short" direction="nc" rot="R180"/>
<pin name="5" x="-6.35" y="-5.08" visible="pad" length="short" direction="pas"/>
<pin name="4" x="6.35" y="-2.54" visible="pad" length="short" direction="pas" rot="R180"/>
<pin name="6" x="6.35" y="-7.62" visible="pad" length="short" direction="nc" rot="R180"/>
<text x="-3.81" y="11.43" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="-3.81" y="-13.208" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="REG_EN" library_version="3">
<wire x1="-7.62" y1="-5.08" x2="7.62" y2="-5.08" width="0.254" layer="94"/>
<wire x1="7.62" y1="-5.08" x2="7.62" y2="5.08" width="0.254" layer="94"/>
<wire x1="7.62" y1="5.08" x2="-7.62" y2="5.08" width="0.254" layer="94"/>
<wire x1="-7.62" y1="5.08" x2="-7.62" y2="-5.08" width="0.254" layer="94"/>
<pin name="VIN" x="-10.16" y="2.54" visible="pin" length="short" direction="pas"/>
<pin name="CE" x="-10.16" y="-2.54" visible="pin" length="short" direction="pas"/>
<pin name="VOUT" x="10.16" y="2.54" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="GND" x="10.16" y="-2.54" visible="pin" length="short" direction="pas" rot="R180"/>
<text x="-7.62" y="6.35" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="-7.62" y="-8.128" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="SUP_3V3" library_version="3">
<wire x1="0" y1="0" x2="0" y2="2.54" width="0.254" layer="94"/>
<wire x1="-1.524" y1="2.54" x2="1.524" y2="2.54" width="0.254" layer="94"/>
<pin name="3V3" x="0" y="0" visible="off" length="point" direction="sup" rot="R90"/>
<text x="-2.032" y="3.302" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="ESP32S3" library_version="3">
<wire x1="-12.7" y1="-25.4" x2="12.7" y2="-25.4" width="0.254" layer="94"/>
<wire x1="12.7" y1="-25.4" x2="12.7" y2="27.94" width="0.254" layer="94"/>
<wire x1="12.7" y1="27.94" x2="-12.7" y2="27.94" width="0.254" layer="94"/>
<wire x1="-12.7" y1="27.94" x2="-12.7" y2="-25.4" width="0.254" layer="94"/>
<pin name="3V3" x="-15.24" y="24.13" visible="pin" length="short" direction="pas"/>
<pin name="EN" x="-15.24" y="21.59" visible="pin" length="short" direction="pas"/>
<pin name="IO0" x="-15.24" y="19.05" visible="pin" length="short" direction="pas"/>
<pin name="IO1" x="-15.24" y="16.51" visible="pin" length="short" direction="pas"/>
<pin name="IO2" x="-15.24" y="13.97" visible="pin" length="short" direction="pas"/>
<pin name="IO3" x="-15.24" y="11.43" visible="pin" length="short" direction="pas"/>
<pin name="IO4" x="-15.24" y="8.89" visible="pin" length="short" direction="pas"/>
<pin name="IO5" x="-15.24" y="6.35" visible="pin" length="short" direction="pas"/>
<pin name="IO6" x="-15.24" y="3.81" visible="pin" length="short" direction="pas"/>
<pin name="IO7" x="-15.24" y="1.27" visible="pin" length="short" direction="pas"/>
<pin name="IO8" x="-15.24" y="-1.27" visible="pin" length="short" direction="pas"/>
<pin name="IO9" x="-15.24" y="-3.81" visible="pin" length="short" direction="pas"/>
<pin name="IO10" x="-15.24" y="-6.35" visible="pin" length="short" direction="pas"/>
<pin name="IO11" x="-15.24" y="-8.89" visible="pin" length="short" direction="pas"/>
<pin name="IO12" x="-15.24" y="-11.43" visible="pin" length="short" direction="pas"/>
<pin name="IO13" x="-15.24" y="-13.97" visible="pin" length="short" direction="pas"/>
<pin name="IO14" x="-15.24" y="-16.51" visible="pin" length="short" direction="pas"/>
<pin name="IO15" x="-15.24" y="-19.05" visible="pin" length="short" direction="pas"/>
<pin name="IO16" x="-15.24" y="-21.59" visible="pin" length="short" direction="pas"/>
<pin name="GND" x="-15.24" y="-24.13" visible="pin" length="short" direction="pas"/>
<pin name="IO17" x="15.24" y="24.13" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO18" x="15.24" y="21.59" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO19" x="15.24" y="19.05" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO20" x="15.24" y="16.51" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO21" x="15.24" y="13.97" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO35" x="15.24" y="11.43" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO36" x="15.24" y="8.89" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO37" x="15.24" y="6.35" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO38" x="15.24" y="3.81" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO39" x="15.24" y="1.27" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO40" x="15.24" y="-1.27" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO41" x="15.24" y="-3.81" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO42" x="15.24" y="-6.35" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO45" x="15.24" y="-8.89" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO46" x="15.24" y="-11.43" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO47" x="15.24" y="-13.97" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="IO48" x="15.24" y="-16.51" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="RXD0" x="15.24" y="-19.05" visible="pin" length="short" direction="pas" rot="R180"/>
<pin name="TXD0" x="15.24" y="-21.59" visible="pin" length="short" direction="pas" rot="R180"/>
<text x="-12.7" y="29.21" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="-12.7" y="-28.448" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="SW" library_version="3">
<wire x1="-2.54" y1="0" x2="-2.032" y2="0" width="0.254" layer="94"/>
<wire x1="-2.032" y1="0" x2="0" y2="0.762" width="0.254" layer="94"/>
<wire x1="0" y1="0.762" x2="2.032" y2="1.524" width="0.254" layer="94"/>
<wire x1="2.032" y1="0" x2="2.54" y2="0" width="0.254" layer="94"/>
<wire x1="0" y1="0.762" x2="0" y2="2.54" width="0.254" layer="94"/>
<wire x1="-1.016" y1="2.54" x2="1.016" y2="2.54" width="0.254" layer="94"/>
<circle x="-2.032" y="0" radius="0.3048" width="0.254" layer="94"/>
<circle x="2.032" y="0" radius="0.3048" width="0.254" layer="94"/>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
<text x="-2.54" y="3.302" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="-2.54" y="-3.048" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="GY521" library_version="3">
<wire x1="-10.16" y1="-12.7" x2="10.16" y2="-12.7" width="0.254" layer="94"/>
<wire x1="10.16" y1="-12.7" x2="10.16" y2="10.16" width="0.254" layer="94"/>
<wire x1="10.16" y1="10.16" x2="-10.16" y2="10.16" width="0.254" layer="94"/>
<wire x1="-10.16" y1="10.16" x2="-10.16" y2="-12.7" width="0.254" layer="94"/>
<pin name="VCC" x="-12.7" y="7.62" visible="pin" length="short" direction="pas"/>
<pin name="GND" x="-12.7" y="5.08" visible="pin" length="short" direction="pas"/>
<pin name="SCL" x="-12.7" y="2.54" visible="pin" length="short" direction="pas"/>
<pin name="SDA" x="-12.7" y="0" visible="pin" length="short" direction="pas"/>
<pin name="XDA" x="-12.7" y="-2.54" visible="pin" length="short" direction="nc"/>
<pin name="XCL" x="-12.7" y="-5.08" visible="pin" length="short" direction="nc"/>
<pin name="AD0" x="-12.7" y="-7.62" visible="pin" length="short" direction="pas"/>
<pin name="INT" x="-12.7" y="-10.16" visible="pin" length="short" direction="pas"/>
<text x="-10.16" y="11.43" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="-10.16" y="-15.748" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="CONN_VL53" library_version="3">
<wire x1="-7.62" y1="-8.89" x2="7.62" y2="-8.89" width="0.254" layer="94"/>
<wire x1="7.62" y1="-8.89" x2="7.62" y2="8.89" width="0.254" layer="94"/>
<wire x1="7.62" y1="8.89" x2="-7.62" y2="8.89" width="0.254" layer="94"/>
<wire x1="-7.62" y1="8.89" x2="-7.62" y2="-8.89" width="0.254" layer="94"/>
<pin name="VIN" x="-10.16" y="6.35" visible="pin" length="short" direction="pas"/>
<pin name="GND" x="-10.16" y="3.81" visible="pin" length="short" direction="pas"/>
<pin name="SCL" x="-10.16" y="1.27" visible="pin" length="short" direction="pas"/>
<pin name="SDA" x="-10.16" y="-1.27" visible="pin" length="short" direction="pas"/>
<pin name="INT" x="-10.16" y="-3.81" visible="pin" length="short" direction="pas"/>
<pin name="XSHUT" x="-10.16" y="-6.35" visible="pin" length="short" direction="pas"/>
<text x="-7.62" y="10.16" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="-7.62" y="-11.938" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="CONN_PMW" library_version="3">
<wire x1="-7.62" y1="-11.43" x2="7.62" y2="-11.43" width="0.254" layer="94"/>
<wire x1="7.62" y1="-11.43" x2="7.62" y2="11.43" width="0.254" layer="94"/>
<wire x1="7.62" y1="11.43" x2="-7.62" y2="11.43" width="0.254" layer="94"/>
<wire x1="-7.62" y1="11.43" x2="-7.62" y2="-11.43" width="0.254" layer="94"/>
<pin name="3V3" x="-10.16" y="8.89" visible="pin" length="short" direction="pas"/>
<pin name="GND" x="-10.16" y="6.35" visible="pin" length="short" direction="pas"/>
<pin name="MOSI" x="-10.16" y="3.81" visible="pin" length="short" direction="pas"/>
<pin name="SCLK" x="-10.16" y="1.27" visible="pin" length="short" direction="pas"/>
<pin name="MISO" x="-10.16" y="-1.27" visible="pin" length="short" direction="pas"/>
<pin name="CS" x="-10.16" y="-3.81" visible="pin" length="short" direction="pas"/>
<pin name="MOT" x="-10.16" y="-6.35" visible="pin" length="short" direction="pas"/>
<pin name="RST" x="-10.16" y="-8.89" visible="pin" length="short" direction="pas"/>
<text x="-7.62" y="12.7" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="-7.62" y="-14.478" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="TP" library_version="3">
<circle x="0" y="0.762" radius="0.762" width="0.254" layer="94"/>
<pin name="TP" x="0" y="-2.54" visible="off" length="short" direction="pas" rot="R90"/>
<text x="1.27" y="0.508" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="1.27" y="-2.032" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
</symbol>
<symbol name="NMOS" library_version="3">
<wire x1="-2.54" y1="0" x2="-1.27" y2="0" width="0.254" layer="94"/>
<wire x1="-1.27" y1="-2.032" x2="-1.27" y2="2.032" width="0.254" layer="94"/>
<wire x1="0" y1="2.54" x2="0" y2="2.032" width="0.254" layer="94"/>
<wire x1="0" y1="2.032" x2="0" y2="1.524" width="0.254" layer="94"/>
<wire x1="0" y1="0.508" x2="0" y2="0" width="0.254" layer="94"/>
<wire x1="0" y1="0" x2="0" y2="-0.508" width="0.254" layer="94"/>
<wire x1="0" y1="-1.524" x2="0" y2="-2.032" width="0.254" layer="94"/>
<wire x1="0" y1="-2.032" x2="0" y2="-2.54" width="0.254" layer="94"/>
<wire x1="0" y1="2.032" x2="2.54" y2="2.032" width="0.254" layer="94"/>
<wire x1="2.54" y1="2.032" x2="2.54" y2="5.08" width="0.254" layer="94"/>
<wire x1="0" y1="-2.032" x2="2.54" y2="-2.032" width="0.254" layer="94"/>
<wire x1="2.54" y1="-2.032" x2="2.54" y2="-5.08" width="0.254" layer="94"/>
<wire x1="0" y1="0" x2="2.54" y2="0" width="0.254" layer="94"/>
<wire x1="2.54" y1="0" x2="2.54" y2="-2.032" width="0.254" layer="94"/>
<wire x1="0" y1="0" x2="0.889" y2="0.508" width="0.254" layer="94"/>
<wire x1="0" y1="0" x2="0.889" y2="-0.508" width="0.254" layer="94"/>
<pin name="G" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="D" x="2.54" y="7.62" visible="off" length="short" direction="pas" rot="R270"/>
<pin name="S" x="2.54" y="-7.62" visible="off" length="short" direction="pas" rot="R90"/>
<text x="5.08" y="1.27" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="5.08" y="-1.27" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
<text x="3.302" y="4.318" size="1.27" layer="94" ratio="15">D</text>
<text x="3.302" y="-5.588" size="1.27" layer="94" ratio="15">S</text>
<text x="-4.318" y="0.508" size="1.27" layer="94" ratio="15">G</text>
</symbol>
<symbol name="MOTOR" library_version="3">
<wire x1="-2.54" y1="5.08" x2="-2.54" y2="1.6764" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-1.6764" x2="-2.54" y2="-5.08" width="0.254" layer="94"/>
<circle x="0" y="0" radius="3.048" width="0.254" layer="94"/>
<pin name="+" x="-2.54" y="7.62" visible="off" length="short" direction="pas" rot="R270"/>
<pin name="-" x="-2.54" y="-7.62" visible="off" length="short" direction="pas" rot="R90"/>
<text x="3.81" y="0.508" size="1.778" layer="95" ratio="15">&gt;NAME</text>
<text x="3.81" y="-2.286" size="1.778" layer="96" ratio="15">&gt;VALUE</text>
<text x="-0.762" y="-0.889" size="2.032" layer="94" ratio="15">M</text>
<text x="-4.318" y="3.302" size="1.524" layer="94" ratio="15">+</text>
</symbol>
<symbol name="PIEZO" library_version="4">
<wire x1="-5.08" y1="0" x2="-3.048" y2="0" width="0.254" layer="94"/>
<wire x1="3.048" y1="0" x2="5.08" y2="0" width="0.254" layer="94"/>
<wire x1="-0.762" y1="-1.524" x2="-0.762" y2="1.524" width="0.254" layer="94"/>
<wire x1="0.762" y1="-1.524" x2="0.762" y2="1.524" width="0.254" layer="94"/>
<circle x="0" y="0" radius="3.048" width="0.254" layer="94"/>
<pin name="1" x="-7.62" y="0" visible="off" length="short" direction="pas"/>
<pin name="2" x="7.62" y="0" visible="off" length="short" direction="pas" rot="R180"/>
<text x="-3.048" y="4.318" size="1.778" layer="95">&gt;NAME</text>
<text x="-3.048" y="-6.096" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="CPOL" library_version="6">
<wire x1="-2.54" y1="0" x2="-0.635" y2="0" width="0.254" layer="94"/>
<wire x1="0.635" y1="0" x2="2.54" y2="0" width="0.254" layer="94"/>
<wire x1="-0.635" y1="-2.032" x2="-0.635" y2="2.032" width="0.254" layer="94"/>
<wire x1="0.635" y1="-2.032" x2="0.635" y2="2.032" width="0.254" layer="94"/>
<wire x1="-2.286" y1="1.27" x2="-1.27" y2="1.27" width="0.254" layer="94"/>
<wire x1="-1.778" y1="0.762" x2="-1.778" y2="1.778" width="0.254" layer="94"/>
<pin name="+" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="-" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
<text x="-2.54" y="2.794" size="1.778" layer="95">&gt;NAME</text>
<text x="-2.54" y="-4.572" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="CONN_FREI8" library_version="6">
<wire x1="-7.62" y1="-11.43" x2="7.62" y2="-11.43" width="0.254" layer="94"/>
<wire x1="7.62" y1="-11.43" x2="7.62" y2="11.43" width="0.254" layer="94"/>
<wire x1="7.62" y1="11.43" x2="-7.62" y2="11.43" width="0.254" layer="94"/>
<wire x1="-7.62" y1="11.43" x2="-7.62" y2="-11.43" width="0.254" layer="94"/>
<pin name="GND" x="-10.16" y="8.89" visible="pin" length="short" direction="pas"/>
<pin name="IO47" x="-10.16" y="6.35" visible="pin" length="short" direction="pas"/>
<pin name="IO21" x="-10.16" y="3.81" visible="pin" length="short" direction="pas"/>
<pin name="IO18" x="-10.16" y="1.27" visible="pin" length="short" direction="pas"/>
<pin name="IO17" x="-10.16" y="-1.27" visible="pin" length="short" direction="pas"/>
<pin name="IO16" x="-10.16" y="-3.81" visible="pin" length="short" direction="pas"/>
<pin name="IO15" x="-10.16" y="-6.35" visible="pin" length="short" direction="pas"/>
<pin name="VBAT" x="-10.16" y="-8.89" visible="pin" length="short" direction="pas"/>
<text x="-7.62" y="12.7" size="1.778" layer="95" font="vector" ratio="15">&gt;NAME</text>
<text x="-7.62" y="-14.478" size="1.778" layer="96" font="vector" ratio="15">&gt;VALUE</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="USB-C-16P" prefix="J" library_version="8">
<description>USB-C-Buchse 16-polig</description>
<gates>
<gate name="G$1" symbol="USBC" x="0" y="0"/>
</gates>
<devices>
<device name="" package="USB-C-16P">
<connects>
<connect gate="G$1" pin="CC1" pad="A5"/>
<connect gate="G$1" pin="CC2" pad="B5"/>
<connect gate="G$1" pin="D+" pad="A6 B6"/>
<connect gate="G$1" pin="D-" pad="A7 B7"/>
<connect gate="G$1" pin="GND" pad="A1B12 B1A12"/>
<connect gate="G$1" pin="SBU1" pad="A8"/>
<connect gate="G$1" pin="SBU2" pad="B8"/>
<connect gate="G$1" pin="SHIELD" pad="S1 S2 S3 S4"/>
<connect gate="G$1" pin="VBUS" pad="A4B9 B4A9"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="TYPE-C 16PIN 2MD(073)" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
<attribute name="LCSC" value="C2765186" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="VBUS" library_version="8">
<description>Versorgung VBUS</description>
<gates>
<gate name="G$1" symbol="SUP_VBUS" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="GND" library_version="8">
<description>Masse</description>
<gates>
<gate name="G$1" symbol="GND" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="R" prefix="R" uservalue="yes" library_version="8">
<description>Widerstand 0805</description>
<gates>
<gate name="G$1" symbol="R" x="0" y="0"/>
</gates>
<devices>
<device name="_0805" package="R0805">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="USBLC6-2SC6" prefix="U" library_version="8">
<description>ESD-Schutz USB, SOT-23-6</description>
<gates>
<gate name="G$1" symbol="ESD2" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT23-6">
<connects>
<connect gate="G$1" pin="GND" pad="2"/>
<connect gate="G$1" pin="IO1" pad="1 6"/>
<connect gate="G$1" pin="IO2" pad="3 4"/>
<connect gate="G$1" pin="VBUS" pad="5"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="USBLC6-2SC6" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
<attribute name="LCSC" value="C5261088" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="TP4056" prefix="U" library_version="8">
<description>LiPo-Lader 1 Zelle, SOP-8 mit Massepad</description>
<gates>
<gate name="G$1" symbol="TP4056" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOIC8-EP">
<connects>
<connect gate="G$1" pin="BAT" pad="5"/>
<connect gate="G$1" pin="CE" pad="8"/>
<connect gate="G$1" pin="CHRG" pad="7"/>
<connect gate="G$1" pin="GND" pad="3 9 10"/>
<connect gate="G$1" pin="PROG" pad="2"/>
<connect gate="G$1" pin="STDBY" pad="6"/>
<connect gate="G$1" pin="TEMP" pad="1"/>
<connect gate="G$1" pin="VCC" pad="4"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="TP4056" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="C" prefix="C" uservalue="yes" library_version="8">
<description>Keramikkondensator 0805</description>
<gates>
<gate name="G$1" symbol="C" x="0" y="0"/>
</gates>
<devices>
<device name="_0805" package="C0805">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="VBAT" library_version="8">
<description>Versorgung VBAT</description>
<gates>
<gate name="G$1" symbol="SUP_VBAT" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="LED" prefix="LED" uservalue="yes" library_version="8">
<description>LED 0805</description>
<gates>
<gate name="G$1" symbol="LED" x="0" y="0"/>
</gates>
<devices>
<device name="_0805" package="LED0805">
<connects>
<connect gate="G$1" pin="A" pad="A"/>
<connect gate="G$1" pin="K" pad="K"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="AKKU" prefix="J" uservalue="yes" library_version="8">
<description>Akkuanschluss 1S LiPo (Loetaugen)</description>
<gates>
<gate name="G$1" symbol="AKKU" x="0" y="0"/>
</gates>
<devices>
<device name="" package="AKKU-PAD">
<connects>
<connect gate="G$1" pin="+" pad="+"/>
<connect gate="G$1" pin="-" pad="-"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="SS34" prefix="D" library_version="8">
<description>Schottky 40 V / 3 A, SMA</description>
<gates>
<gate name="G$1" symbol="D" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SMA">
<connects>
<connect gate="G$1" pin="A" pad="A"/>
<connect gate="G$1" pin="K" pad="K"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="SS34" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
<attribute name="LCSC" value="C8678" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="AO3401A" prefix="Q" library_version="8">
<description>P-MOSFET 30 V / 4 A, SOT-23</description>
<gates>
<gate name="G$1" symbol="PMOS" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT23">
<connects>
<connect gate="G$1" pin="D" pad="3"/>
<connect gate="G$1" pin="G" pad="1"/>
<connect gate="G$1" pin="S" pad="2"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="AO3401A" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="VSYS" library_version="8">
<description>Versorgung VSYS</description>
<gates>
<gate name="G$1" symbol="SUP_VSYS" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="MSK-22D18G2" prefix="SW" library_version="8">
<description>Schiebeschalter 2xUM liegend</description>
<gates>
<gate name="G$1" symbol="SLIDE" x="0" y="0"/>
</gates>
<devices>
<device name="" package="MSK22D18G2">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
<connect gate="G$1" pin="3" pad="3"/>
<connect gate="G$1" pin="4" pad="4"/>
<connect gate="G$1" pin="5" pad="5"/>
<connect gate="G$1" pin="6" pad="6"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="MSK-22D18G2 051" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
<attribute name="LCSC" value="C7507431" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="ME6211C33" prefix="U" library_version="8">
<description>LDO 3,3 V / 500 mA, SOT-23-5 (Pin 4 frei)</description>
<gates>
<gate name="G$1" symbol="REG_EN" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT23-5">
<connects>
<connect gate="G$1" pin="CE" pad="3"/>
<connect gate="G$1" pin="GND" pad="2"/>
<connect gate="G$1" pin="VIN" pad="1"/>
<connect gate="G$1" pin="VOUT" pad="5"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="ME6211C33M5G-N" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
<attribute name="LCSC" value="C82942" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="3V3" library_version="8">
<description>Versorgung 3V3</description>
<gates>
<gate name="G$1" symbol="SUP_3V3" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="ESP32-S3-WROOM-1U" prefix="U" library_version="8">
<description>ESP32-S3-WROOM-1U (IPEX-Antenne)</description>
<gates>
<gate name="G$1" symbol="ESP32S3" x="0" y="0"/>
</gates>
<devices>
<device name="" package="ESP32-S3-WROOM-1U">
<connects>
<connect gate="G$1" pin="3V3" pad="2"/>
<connect gate="G$1" pin="EN" pad="3"/>
<connect gate="G$1" pin="GND" pad="1 40 41"/>
<connect gate="G$1" pin="IO0" pad="27"/>
<connect gate="G$1" pin="IO1" pad="39"/>
<connect gate="G$1" pin="IO10" pad="18"/>
<connect gate="G$1" pin="IO11" pad="19"/>
<connect gate="G$1" pin="IO12" pad="20"/>
<connect gate="G$1" pin="IO13" pad="21"/>
<connect gate="G$1" pin="IO14" pad="22"/>
<connect gate="G$1" pin="IO15" pad="8"/>
<connect gate="G$1" pin="IO16" pad="9"/>
<connect gate="G$1" pin="IO17" pad="10"/>
<connect gate="G$1" pin="IO18" pad="11"/>
<connect gate="G$1" pin="IO19" pad="13"/>
<connect gate="G$1" pin="IO2" pad="38"/>
<connect gate="G$1" pin="IO20" pad="14"/>
<connect gate="G$1" pin="IO21" pad="23"/>
<connect gate="G$1" pin="IO3" pad="15"/>
<connect gate="G$1" pin="IO35" pad="28"/>
<connect gate="G$1" pin="IO36" pad="29"/>
<connect gate="G$1" pin="IO37" pad="30"/>
<connect gate="G$1" pin="IO38" pad="31"/>
<connect gate="G$1" pin="IO39" pad="32"/>
<connect gate="G$1" pin="IO4" pad="4"/>
<connect gate="G$1" pin="IO40" pad="33"/>
<connect gate="G$1" pin="IO41" pad="34"/>
<connect gate="G$1" pin="IO42" pad="35"/>
<connect gate="G$1" pin="IO45" pad="26"/>
<connect gate="G$1" pin="IO46" pad="16"/>
<connect gate="G$1" pin="IO47" pad="24"/>
<connect gate="G$1" pin="IO48" pad="25"/>
<connect gate="G$1" pin="IO5" pad="5"/>
<connect gate="G$1" pin="IO6" pad="6"/>
<connect gate="G$1" pin="IO7" pad="7"/>
<connect gate="G$1" pin="IO8" pad="12"/>
<connect gate="G$1" pin="IO9" pad="17"/>
<connect gate="G$1" pin="RXD0" pad="36"/>
<connect gate="G$1" pin="TXD0" pad="37"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="ESP32-S3-WROOM-1U-N16R2" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
<attribute name="LCSC" value="C3013945" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="TS-1088" prefix="SW" uservalue="yes" library_version="8">
<description>Taster SMD 3,9 x 3,0 mm</description>
<gates>
<gate name="G$1" symbol="SW" x="0" y="0"/>
</gates>
<devices>
<device name="" package="TS1088">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="TS-1088-AR02016" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
<attribute name="LCSC" value="C720477" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="GY-521" prefix="U" library_version="8">
<description>GY-521-Modul mit MPU-6050</description>
<gates>
<gate name="G$1" symbol="GY521" x="0" y="0"/>
</gates>
<devices>
<device name="" package="GY-521">
<connects>
<connect gate="G$1" pin="AD0" pad="AD0"/>
<connect gate="G$1" pin="GND" pad="GND"/>
<connect gate="G$1" pin="INT" pad="INT"/>
<connect gate="G$1" pin="SCL" pad="SCL"/>
<connect gate="G$1" pin="SDA" pad="SDA"/>
<connect gate="G$1" pin="VCC" pad="VCC"/>
<connect gate="G$1" pin="XCL" pad="XCL"/>
<connect gate="G$1" pin="XDA" pad="XDA"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="VL53L1X" prefix="J" library_version="8">
<description>Loetaugen Hoehensensor VL53L1X</description>
<gates>
<gate name="G$1" symbol="CONN_VL53" x="0" y="0"/>
</gates>
<devices>
<device name="" package="PAD-1X6">
<connects>
<connect gate="G$1" pin="GND" pad="2"/>
<connect gate="G$1" pin="INT" pad="5"/>
<connect gate="G$1" pin="SCL" pad="3"/>
<connect gate="G$1" pin="SDA" pad="4"/>
<connect gate="G$1" pin="VIN" pad="1"/>
<connect gate="G$1" pin="XSHUT" pad="6"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="PMW3901" prefix="J" library_version="8">
<description>Loetaugen Flow-Sensor PMW3901</description>
<gates>
<gate name="G$1" symbol="CONN_PMW" x="0" y="0"/>
</gates>
<devices>
<device name="" package="PAD-1X8">
<connects>
<connect gate="G$1" pin="3V3" pad="1"/>
<connect gate="G$1" pin="CS" pad="6"/>
<connect gate="G$1" pin="GND" pad="2"/>
<connect gate="G$1" pin="MISO" pad="5"/>
<connect gate="G$1" pin="MOSI" pad="3"/>
<connect gate="G$1" pin="MOT" pad="7"/>
<connect gate="G$1" pin="RST" pad="8"/>
<connect gate="G$1" pin="SCLK" pad="4"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="TP" prefix="TP" uservalue="yes" library_version="8">
<description>Testpunkt</description>
<gates>
<gate name="G$1" symbol="TP" x="0" y="0"/>
</gates>
<devices>
<device name="" package="TP_1R5">
<connects>
<connect gate="G$1" pin="TP" pad="TP"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="AO3400A" prefix="Q" library_version="8">
<description>N-MOSFET 30 V / 5,8 A, SOT-23</description>
<gates>
<gate name="G$1" symbol="NMOS" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT23">
<connects>
<connect gate="G$1" pin="D" pad="3"/>
<connect gate="G$1" pin="G" pad="1"/>
<connect gate="G$1" pin="S" pad="2"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="AO3400A" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
<attribute name="LCSC" value="C347475" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="SS14" prefix="D" library_version="8">
<description>Schottky 40 V / 1 A, SMA</description>
<gates>
<gate name="G$1" symbol="D" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SMA">
<connects>
<connect gate="G$1" pin="A" pad="A"/>
<connect gate="G$1" pin="K" pad="K"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="SS14" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
<attribute name="LCSC" value="C2480" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="MOTOR" prefix="M" uservalue="yes" library_version="8">
<description>Buerstenmotor 720 (Loetaugen)</description>
<gates>
<gate name="G$1" symbol="MOTOR" x="0" y="0"/>
</gates>
<devices>
<device name="" package="MOTOR-PAD">
<connects>
<connect gate="G$1" pin="+" pad="+"/>
<connect gate="G$1" pin="-" pad="-"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="SUMMER" prefix="J" library_version="8">
<description>Loetaugen Piezo-Summer (passiv)</description>
<gates>
<gate name="G$1" symbol="PIEZO" x="0" y="0"/>
</gates>
<devices>
<device name="" package="PAD-1X2">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="ELKO" prefix="C" uservalue="yes" library_version="8">
<description>Elko bis 6,3 mm, bedrahtet oder SMD</description>
<gates>
<gate name="G$1" symbol="CPOL" x="0" y="0"/>
</gates>
<devices>
<device name="-D6" package="ELKO-D6">
<connects>
<connect gate="G$1" pin="+" pad="+"/>
<connect gate="G$1" pin="-" pad="-"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="-D5" package="ELKO-D5">
<connects>
<connect gate="G$1" pin="+" pad="+"/>
<connect gate="G$1" pin="-" pad="-"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="FREIE-PINS-8" prefix="J" library_version="8">
<description>Loetaugen freie ESP32-Pins</description>
<gates>
<gate name="G$1" symbol="CONN_FREI8" x="0" y="0"/>
</gates>
<devices>
<device name="" package="PAD-1X8">
<connects>
<connect gate="G$1" pin="GND" pad="1"/>
<connect gate="G$1" pin="IO15" pad="7"/>
<connect gate="G$1" pin="IO16" pad="6"/>
<connect gate="G$1" pin="IO17" pad="5"/>
<connect gate="G$1" pin="IO18" pad="4"/>
<connect gate="G$1" pin="IO21" pad="3"/>
<connect gate="G$1" pin="IO47" pad="2"/>
<connect gate="G$1" pin="VBAT" pad="8"/>
</connects>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="VALUE" value="" constant="no"/>
<attribute name="VENDOR" value="" constant="no"/>
<attribute name="VPN" value="" constant="no"/>
<attribute name="PACKAGE" value="" constant="no"/>
</technology>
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
<class number="0" name="default" width="0" drill="0">
</class>
</classes>
<parts>
<part name="J1" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="USB-C-16P" device="" value="USB-C-16P"/>
<part name="VBUS_1" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBUS" device="" value="VBUS"/>
<part name="GND_1" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="GND_2" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="R5" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="5.1k"/>
<part name="R6" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="5.1k"/>
<part name="GND_3" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="U4" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="USBLC6-2SC6" device="" value="USBLC6-2SC6"/>
<part name="VBUS_2" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBUS" device="" value="VBUS"/>
<part name="GND_4" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="U5" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="TP4056" device="" value="TP4056"/>
<part name="VBUS_3" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBUS" device="" value="VBUS"/>
<part name="C9" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="C" device="_0805" value="10uF"/>
<part name="GND_5" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="GND_6" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="R17" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="2k"/>
<part name="GND_7" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="VBAT_1" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBAT" device="" value="VBAT"/>
<part name="GND_8" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="LED4" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="LED" device="_0805" value="rot"/>
<part name="R18" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="1k"/>
<part name="LED5" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="LED" device="_0805" value="gruen"/>
<part name="R19" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="1k"/>
<part name="VBUS_4" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBUS" device="" value="VBUS"/>
<part name="J2" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="AKKU" device="" value="Akku 1S"/>
<part name="VBAT_2" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBAT" device="" value="VBAT"/>
<part name="GND_9" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="D5" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="SS34" device="" value="SS34"/>
<part name="VBUS_5" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBUS" device="" value="VBUS"/>
<part name="Q5" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="AO3401A" device="" value="AO3401A"/>
<part name="R7" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="10k"/>
<part name="GND_10" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="VSYS_1" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VSYS" device="" value="VSYS"/>
<part name="VBAT_3" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBAT" device="" value="VBAT"/>
<part name="SW1" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="MSK-22D18G2" device="" value="MSK-22D18G2"/>
<part name="VSYS_2" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VSYS" device="" value="VSYS"/>
<part name="R8" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="100k"/>
<part name="GND_11" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="U2" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="ME6211C33" device="" value="ME6211C33"/>
<part name="C10" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="C" device="_0805" value="10uF"/>
<part name="VSYS_3" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VSYS" device="" value="VSYS"/>
<part name="GND_12" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="C11" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="C" device="_0805" value="10uF"/>
<part name="3V3_1" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="3V3" device="" value="3V3"/>
<part name="GND_13" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="GND_14" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="U1" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="ESP32-S3-WROOM-1U" device="" value="ESP32-S3-WROOM-1U"/>
<part name="3V3_2" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="3V3" device="" value="3V3"/>
<part name="GND_15" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="C12" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="C" device="_0805" value="10uF"/>
<part name="C13" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="C" device="_0805" value="100nF"/>
<part name="GND_16" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="GND_17" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="R9" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="10k"/>
<part name="3V3_3" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="3V3" device="" value="3V3"/>
<part name="SW3" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="TS-1088" device="" value="RESET"/>
<part name="GND_18" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="C14" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="C" device="_0805" value="1uF"/>
<part name="GND_19" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="R10" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="10k"/>
<part name="3V3_4" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="3V3" device="" value="3V3"/>
<part name="SW2" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="TS-1088" device="" value="BOOT"/>
<part name="GND_20" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="R12" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="100k"/>
<part name="VBAT_4" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBAT" device="" value="VBAT"/>
<part name="R13" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="100k"/>
<part name="GND_21" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="C15" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="C" device="_0805" value="100nF"/>
<part name="GND_22" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="R14" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="100R"/>
<part name="LED1" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="LED" device="_0805" value="blau"/>
<part name="R15" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="470R"/>
<part name="LED2" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="LED" device="_0805" value="rot"/>
<part name="R16" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="220R"/>
<part name="LED3" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="LED" device="_0805" value="gruen"/>
<part name="GND_23" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="U3" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GY-521" device="" value="GY-521"/>
<part name="3V3_5" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="3V3" device="" value="3V3"/>
<part name="GND_24" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="GND_25" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="R11" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="10k"/>
<part name="3V3_6" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="3V3" device="" value="3V3"/>
<part name="J3" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VL53L1X" device="" value="VL53L1X"/>
<part name="3V3_7" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="3V3" device="" value="3V3"/>
<part name="GND_26" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="J4" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="PMW3901" device="" value="PMW3901"/>
<part name="3V3_8" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="3V3" device="" value="3V3"/>
<part name="GND_27" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="TP1" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="TP" device="" value="TX"/>
<part name="TP2" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="TP" device="" value="RX"/>
<part name="Q4" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="AO3400A" device="" value="AO3400A"/>
<part name="R4" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="10k"/>
<part name="GND_28" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="GND_29" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="D4" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="SS14" device="" value="SS14"/>
<part name="C4" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="C" device="_0805" value="100nF"/>
<part name="M4" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="MOTOR" device="" value="Motor 4"/>
<part name="VBAT_5" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBAT" device="" value="VBAT"/>
<part name="C8" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="C" device="_0805" value="10uF"/>
<part name="GND_30" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="Q1" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="AO3400A" device="" value="AO3400A"/>
<part name="R1" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="10k"/>
<part name="GND_31" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="GND_32" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="D1" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="SS14" device="" value="SS14"/>
<part name="C1" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="C" device="_0805" value="100nF"/>
<part name="M1" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="MOTOR" device="" value="Motor 1"/>
<part name="VBAT_6" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBAT" device="" value="VBAT"/>
<part name="C5" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="C" device="_0805" value="10uF"/>
<part name="GND_33" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="Q3" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="AO3400A" device="" value="AO3400A"/>
<part name="R3" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="10k"/>
<part name="GND_34" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="GND_35" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="D3" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="SS14" device="" value="SS14"/>
<part name="C3" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="C" device="_0805" value="100nF"/>
<part name="M3" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="MOTOR" device="" value="Motor 3"/>
<part name="VBAT_7" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBAT" device="" value="VBAT"/>
<part name="C7" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="C" device="_0805" value="10uF"/>
<part name="GND_36" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="Q2" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="AO3400A" device="" value="AO3400A"/>
<part name="R2" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="10k"/>
<part name="GND_37" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="GND_38" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="D2" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="SS14" device="" value="SS14"/>
<part name="C2" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="C" device="_0805" value="100nF"/>
<part name="M2" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="MOTOR" device="" value="Motor 2"/>
<part name="VBAT_8" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBAT" device="" value="VBAT"/>
<part name="C6" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="C" device="_0805" value="10uF"/>
<part name="GND_39" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="VBAT_9" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBAT" device=""/>
<part name="GND_40" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="3V3_9" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="3V3" device=""/>
<part name="GND_41" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="GND_42" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="VBAT_10" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBAT" device=""/>
<part name="J6" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="SUMMER" device="" value="SUMMER"/>
<part name="C16" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="ELKO" device="-D6" value="220uF 16V"/>
<part name="C17" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="ELKO" device="-D5" value="100uF 16V"/>
<part name="J5" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="FREIE-PINS-8" device="" value="FREIE-PINS-8"/>
<part name="Q6" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="AO3400A" device=""/>
<part name="R24" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="10k"/>
<part name="GND_43" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="GND_44" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="R20" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="100R"/>
<part name="LED6" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="LED" device="_0805" value="weiss"/>
<part name="VBAT_11" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBAT" device=""/>
<part name="R23" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="100R"/>
<part name="LED9" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="LED" device="_0805" value="weiss"/>
<part name="VBAT_12" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBAT" device=""/>
<part name="Q7" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="AO3400A" device=""/>
<part name="R25" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="10k"/>
<part name="GND_45" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="GND_46" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="GND" device=""/>
<part name="R21" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="220R"/>
<part name="LED7" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="LED" device="_0805" value="rot"/>
<part name="VBAT_13" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBAT" device=""/>
<part name="R22" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="R" device="_0805" value="220R"/>
<part name="LED8" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="LED" device="_0805" value="rot"/>
<part name="VBAT_14" library="ESP32_Drohne" library_urn="urn:adsk.wipprod:fs.file:vf.TH-2Hhy7SRWLf-5IwECoDw" deviceset="VBAT" device=""/>
</parts>
<sheets>
<sheet>
<plain>
<text x="12.7" y="203.2" size="4.064" layer="97">PID-Testmodell - Versorgung, USB, Laden</text>
<text x="15.24" y="177.8" size="2.032" layer="97">USB-C: Flashen und Laden</text>
<text x="121.92" y="182.88" size="2.032" layer="97">Akku laden ueber USB-C (TP4056), Ladestrom 1200 V / R17 = 0,6 A</text>
<text x="195.58" y="138.43" size="1.524" layer="97">LED4 rot = laedt, LED5 gruen = voll</text>
<text x="15.24" y="114.3" size="2.032" layer="97">Akku / USB-Umschaltung</text>
<text x="15.24" y="50.8" size="1.524" layer="97">USB steckt: Q5 sperrt, die Elektronik laeuft ueber D5 aus dem USB.</text>
<text x="15.24" y="46.99" size="1.524" layer="97">USB weg: R7 zieht das Gate auf Masse, Q5 leitet, die Elektronik laeuft aus dem Akku.</text>
<text x="15.24" y="43.18" size="1.524" layer="97">R7 = 10k (nicht 100k), damit der Sperrstrom von D5 das Gate nicht anhebt.</text>
<text x="121.92" y="114.3" size="2.032" layer="97">3,3 V und Ein/Aus</text>
<text x="121.92" y="39.37" size="1.524" layer="97">SW1 schaltet nur die Elektronik. Ohne 3,3 V halten R1-R4 die Motor-MOSFETs gesperrt.</text>
<text x="121.92" y="35.56" size="1.524" layer="97">Nach dem Fliegen den Akku abstecken.</text>
<text x="121.92" y="31.75" size="1.524" layer="97">C16 und C17 puffern Spannungseinbrueche beim Gasgeben (Elko 16 V, Polung beachten).</text>
</plain>
<instances>
<instance part="J1" gate="G$1" x="30.48" y="157.48" smashed="yes">
<attribute name="NAME" x="20.32" y="171.45" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="20.32" y="141.732" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="VBUS_1" gate="G$1" x="50.8" y="167.64" smashed="yes">
<attribute name="VALUE" x="48.768" y="170.942" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="GND_1" gate="G$1" x="45.72" y="139.7" smashed="yes"/>
<instance part="GND_2" gate="G$1" x="25.4" y="139.7" smashed="yes"/>
<instance part="R5" gate="G$1" x="78.74" y="165.1" smashed="yes">
<attribute name="NAME" x="73.66" y="167.132" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="73.66" y="161.29" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="R6" gate="G$1" x="78.74" y="157.48" smashed="yes">
<attribute name="NAME" x="73.66" y="159.512" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="73.66" y="153.67" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="GND_3" gate="G$1" x="88.9" y="152.4" smashed="yes"/>
<instance part="U4" gate="G$1" x="76.2" y="132.08" smashed="yes">
<attribute name="NAME" x="68.58" y="138.43" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="68.58" y="123.952" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="VBUS_2" gate="G$1" x="91.44" y="139.7" smashed="yes">
<attribute name="VALUE" x="89.408" y="143.002" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="GND_4" gate="G$1" x="91.44" y="124.46" smashed="yes"/>
<instance part="U5" gate="G$1" x="162.56" y="157.48" smashed="yes">
<attribute name="NAME" x="152.4" y="168.91" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="152.4" y="144.272" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="VBUS_3" gate="G$1" x="129.54" y="170.18" smashed="yes">
<attribute name="VALUE" x="127.508" y="173.482" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="C9" gate="G$1" x="129.54" y="154.94" smashed="yes" rot="R270">
<attribute name="NAME" x="132.334" y="157.48" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="124.968" y="157.48" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="GND_5" gate="G$1" x="129.54" y="147.32" smashed="yes"/>
<instance part="GND_6" gate="G$1" x="144.78" y="152.4" smashed="yes"/>
<instance part="R17" gate="G$1" x="149.86" y="134.62" smashed="yes" rot="R270">
<attribute name="NAME" x="151.892" y="139.7" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="146.05" y="139.7" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="GND_7" gate="G$1" x="149.86" y="124.46" smashed="yes"/>
<instance part="VBAT_1" gate="G$1" x="182.88" y="170.18" smashed="yes">
<attribute name="VALUE" x="180.848" y="173.482" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="GND_8" gate="G$1" x="180.34" y="142.24" smashed="yes"/>
<instance part="LED4" gate="G$1" x="200.66" y="160.02" smashed="yes" rot="MR0">
<attribute name="NAME" x="203.2" y="164.338" size="1.778" layer="95" font="vector" ratio="15" rot="MR0"/>
<attribute name="VALUE" x="203.2" y="155.956" size="1.778" layer="96" font="vector" ratio="15" rot="MR0"/>
</instance>
<instance part="R18" gate="G$1" x="218.44" y="160.02" smashed="yes" rot="R180">
<attribute name="NAME" x="223.52" y="157.988" size="1.778" layer="95" font="vector" ratio="15" rot="R180"/>
<attribute name="VALUE" x="223.52" y="163.83" size="1.778" layer="96" font="vector" ratio="15" rot="R180"/>
</instance>
<instance part="LED5" gate="G$1" x="200.66" y="149.86" smashed="yes" rot="MR0">
<attribute name="NAME" x="203.2" y="154.178" size="1.778" layer="95" font="vector" ratio="15" rot="MR0"/>
<attribute name="VALUE" x="203.2" y="145.796" size="1.778" layer="96" font="vector" ratio="15" rot="MR0"/>
</instance>
<instance part="R19" gate="G$1" x="218.44" y="149.86" smashed="yes" rot="R180">
<attribute name="NAME" x="223.52" y="147.828" size="1.778" layer="95" font="vector" ratio="15" rot="R180"/>
<attribute name="VALUE" x="223.52" y="153.67" size="1.778" layer="96" font="vector" ratio="15" rot="R180"/>
</instance>
<instance part="VBUS_4" gate="G$1" x="231.14" y="165.1" smashed="yes">
<attribute name="VALUE" x="229.108" y="168.402" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="J2" gate="G$1" x="25.4" y="81.28" smashed="yes">
<attribute name="NAME" x="28.702" y="81.788" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="28.702" y="78.994" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="VBAT_2" gate="G$1" x="25.4" y="91.44" smashed="yes">
<attribute name="VALUE" x="23.368" y="94.742" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="GND_9" gate="G$1" x="25.4" y="73.66" smashed="yes"/>
<instance part="D5" gate="G$1" x="63.5" y="96.52" smashed="yes">
<attribute name="NAME" x="60.96" y="98.806" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="60.96" y="92.456" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="VBUS_5" gate="G$1" x="50.8" y="99.06" smashed="yes">
<attribute name="VALUE" x="48.768" y="102.362" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="Q5" gate="G$1" x="73.66" y="81.28" smashed="yes">
<attribute name="NAME" x="78.74" y="82.55" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="78.74" y="80.01" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="R7" gate="G$1" x="50.8" y="71.12" smashed="yes" rot="R270">
<attribute name="NAME" x="52.832" y="76.2" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="46.99" y="76.2" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="GND_10" gate="G$1" x="50.8" y="60.96" smashed="yes"/>
<instance part="VSYS_1" gate="G$1" x="91.44" y="99.06" smashed="yes">
<attribute name="VALUE" x="89.408" y="102.362" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="VBAT_3" gate="G$1" x="76.2" y="68.58" smashed="yes" rot="R180">
<attribute name="VALUE" x="78.232" y="65.278" size="1.778" layer="96" font="vector" ratio="15" rot="R180"/>
</instance>
<instance part="SW1" gate="G$1" x="137.16" y="71.12" smashed="yes" rot="MR0">
<attribute name="NAME" x="140.97" y="82.55" size="1.778" layer="95" font="vector" ratio="15" rot="MR0"/>
<attribute name="VALUE" x="140.97" y="57.912" size="1.778" layer="96" font="vector" ratio="15" rot="MR0"/>
</instance>
<instance part="VSYS_2" gate="G$1" x="121.92" y="88.9" smashed="yes">
<attribute name="VALUE" x="119.888" y="92.202" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="R8" gate="G$1" x="152.4" y="55.88" smashed="yes" rot="R270">
<attribute name="NAME" x="154.432" y="60.96" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="148.59" y="60.96" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="GND_11" gate="G$1" x="152.4" y="45.72" smashed="yes"/>
<instance part="U2" gate="G$1" x="187.96" y="78.74" smashed="yes">
<attribute name="NAME" x="180.34" y="85.09" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="180.34" y="70.612" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="C10" gate="G$1" x="165.1" y="88.9" smashed="yes" rot="R270">
<attribute name="NAME" x="167.894" y="91.44" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="160.528" y="91.44" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="VSYS_3" gate="G$1" x="175.26" y="99.06" smashed="yes">
<attribute name="VALUE" x="173.228" y="102.362" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="GND_12" gate="G$1" x="165.1" y="81.28" smashed="yes"/>
<instance part="C11" gate="G$1" x="208.28" y="73.66" smashed="yes" rot="R270">
<attribute name="NAME" x="211.074" y="76.2" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="203.708" y="76.2" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="3V3_1" gate="G$1" x="208.28" y="88.9" smashed="yes">
<attribute name="VALUE" x="206.248" y="92.202" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="GND_13" gate="G$1" x="208.28" y="66.04" smashed="yes"/>
<instance part="GND_14" gate="G$1" x="200.66" y="71.12" smashed="yes"/>
<instance part="VBAT_9" gate="G$1" x="41.91" y="88.9" smashed="yes">
<attribute name="VALUE" x="39.878" y="92.202" size="1.778" layer="96" ratio="15"/>
</instance>
<instance part="GND_40" gate="G$1" x="41.91" y="73.66" smashed="yes"/>
<instance part="3V3_9" gate="G$1" x="226.06" y="81.28" smashed="yes">
<attribute name="VALUE" x="224.028" y="84.582" size="1.778" layer="96" ratio="15"/>
</instance>
<instance part="GND_41" gate="G$1" x="226.06" y="66.04" smashed="yes"/>
<instance part="C16" gate="G$1" x="41.91" y="81.28" smashed="yes" rot="R270">
<attribute name="NAME" x="44.704" y="83.82" size="1.778" layer="95" rot="R270"/>
<attribute name="VALUE" x="37.338" y="83.82" size="1.778" layer="96" rot="R270"/>
</instance>
<instance part="C17" gate="G$1" x="226.06" y="73.66" smashed="yes" rot="R270">
<attribute name="NAME" x="228.854" y="76.2" size="1.778" layer="95" rot="R270"/>
<attribute name="VALUE" x="221.488" y="76.2" size="1.778" layer="96" rot="R270"/>
</instance>
</instances>
<busses>
</busses>
<nets>
<net name="VBUS" class="0">
<segment>
<wire x1="43.18" y1="167.64" x2="50.8" y2="167.64" width="0.1524" layer="91"/>
<pinref part="VBUS_1" gate="G$1" pin="VBUS"/>
<pinref part="J1" gate="G$1" pin="VBUS"/>
</segment>
<segment>
<wire x1="86.36" y1="134.62" x2="91.44" y2="134.62" width="0.1524" layer="91"/>
<wire x1="91.44" y1="134.62" x2="91.44" y2="139.7" width="0.1524" layer="91"/>
<pinref part="U4" gate="G$1" pin="VBUS"/>
<pinref part="VBUS_2" gate="G$1" pin="VBUS"/>
</segment>
<segment>
<wire x1="129.54" y1="160.02" x2="129.54" y2="165.1" width="0.1524" layer="91"/>
<wire x1="149.86" y1="160.02" x2="142.24" y2="160.02" width="0.1524" layer="91"/>
<wire x1="142.24" y1="160.02" x2="142.24" y2="165.1" width="0.1524" layer="91"/>
<wire x1="149.86" y1="165.1" x2="142.24" y2="165.1" width="0.1524" layer="91"/>
<wire x1="142.24" y1="165.1" x2="129.54" y2="165.1" width="0.1524" layer="91"/>
<junction x="142.24" y="165.1"/>
<wire x1="129.54" y1="165.1" x2="129.54" y2="170.18" width="0.1524" layer="91"/>
<junction x="129.54" y="165.1"/>
<pinref part="U5" gate="G$1" pin="VCC"/>
<pinref part="U5" gate="G$1" pin="CE"/>
<pinref part="VBUS_3" gate="G$1" pin="VBUS"/>
<pinref part="C9" gate="G$1" pin="1"/>
</segment>
<segment>
<wire x1="226.06" y1="160.02" x2="231.14" y2="160.02" width="0.1524" layer="91"/>
<wire x1="226.06" y1="149.86" x2="231.14" y2="149.86" width="0.1524" layer="91"/>
<wire x1="231.14" y1="149.86" x2="231.14" y2="160.02" width="0.1524" layer="91"/>
<wire x1="231.14" y1="160.02" x2="231.14" y2="165.1" width="0.1524" layer="91"/>
<junction x="231.14" y="160.02"/>
<pinref part="R18" gate="G$1" pin="1"/>
<pinref part="R19" gate="G$1" pin="1"/>
<pinref part="VBUS_4" gate="G$1" pin="VBUS"/>
</segment>
<segment>
<wire x1="50.8" y1="78.74" x2="50.8" y2="81.28" width="0.1524" layer="91"/>
<wire x1="58.42" y1="96.52" x2="50.8" y2="96.52" width="0.1524" layer="91"/>
<wire x1="50.8" y1="96.52" x2="50.8" y2="99.06" width="0.1524" layer="91"/>
<wire x1="50.8" y1="96.52" x2="50.8" y2="81.28" width="0.1524" layer="91"/>
<junction x="50.8" y="96.52"/>
<wire x1="50.8" y1="81.28" x2="68.58" y2="81.28" width="0.1524" layer="91"/>
<junction x="50.8" y="81.28"/>
<pinref part="D5" gate="G$1" pin="A"/>
<pinref part="VBUS_5" gate="G$1" pin="VBUS"/>
<pinref part="Q5" gate="G$1" pin="G"/>
<pinref part="R7" gate="G$1" pin="1"/>
</segment>
</net>
<net name="CC1" class="0">
<segment>
<wire x1="43.18" y1="162.56" x2="55.88" y2="162.56" width="0.1524" layer="91"/>
<label x="44.45" y="163.068" size="1.778" layer="95"/>
<pinref part="J1" gate="G$1" pin="CC1"/>
</segment>
<segment>
<wire x1="71.12" y1="165.1" x2="60.96" y2="165.1" width="0.1524" layer="91"/>
<label x="62.23" y="165.608" size="1.778" layer="95"/>
<pinref part="R5" gate="G$1" pin="1"/>
</segment>
</net>
<net name="CC2" class="0">
<segment>
<wire x1="43.18" y1="160.02" x2="55.88" y2="160.02" width="0.1524" layer="91"/>
<label x="44.45" y="160.528" size="1.778" layer="95"/>
<pinref part="J1" gate="G$1" pin="CC2"/>
</segment>
<segment>
<wire x1="71.12" y1="157.48" x2="60.96" y2="157.48" width="0.1524" layer="91"/>
<label x="62.23" y="157.988" size="1.778" layer="95"/>
<pinref part="R6" gate="G$1" pin="1"/>
</segment>
</net>
<net name="USB_DP" class="0">
<segment>
<wire x1="43.18" y1="157.48" x2="58.42" y2="157.48" width="0.1524" layer="91"/>
<label x="44.45" y="157.988" size="1.778" layer="95"/>
<pinref part="J1" gate="G$1" pin="D+"/>
</segment>
<segment>
<wire x1="66.04" y1="129.54" x2="50.8" y2="129.54" width="0.1524" layer="91"/>
<label x="52.07" y="130.048" size="1.778" layer="95"/>
<pinref part="U4" gate="G$1" pin="IO2"/>
</segment>
</net>
<net name="USB_DN" class="0">
<segment>
<wire x1="43.18" y1="154.94" x2="58.42" y2="154.94" width="0.1524" layer="91"/>
<label x="44.45" y="155.448" size="1.778" layer="95"/>
<pinref part="J1" gate="G$1" pin="D-"/>
</segment>
<segment>
<wire x1="66.04" y1="134.62" x2="50.8" y2="134.62" width="0.1524" layer="91"/>
<label x="52.07" y="135.128" size="1.778" layer="95"/>
<pinref part="U4" gate="G$1" pin="IO1"/>
</segment>
</net>
<net name="GND" class="0">
<segment>
<wire x1="43.18" y1="147.32" x2="45.72" y2="147.32" width="0.1524" layer="91"/>
<wire x1="45.72" y1="147.32" x2="45.72" y2="139.7" width="0.1524" layer="91"/>
<pinref part="GND_1" gate="G$1" pin="GND"/>
<pinref part="J1" gate="G$1" pin="GND"/>
</segment>
<segment>
<wire x1="25.4" y1="142.24" x2="25.4" y2="139.7" width="0.1524" layer="91"/>
<pinref part="GND_2" gate="G$1" pin="GND"/>
<pinref part="J1" gate="G$1" pin="SHIELD"/>
</segment>
<segment>
<wire x1="86.36" y1="157.48" x2="88.9" y2="157.48" width="0.1524" layer="91"/>
<wire x1="86.36" y1="165.1" x2="88.9" y2="165.1" width="0.1524" layer="91"/>
<wire x1="88.9" y1="165.1" x2="88.9" y2="157.48" width="0.1524" layer="91"/>
<wire x1="88.9" y1="157.48" x2="88.9" y2="152.4" width="0.1524" layer="91"/>
<junction x="88.9" y="157.48"/>
<pinref part="GND_3" gate="G$1" pin="GND"/>
<pinref part="R5" gate="G$1" pin="2"/>
<pinref part="R6" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="86.36" y1="129.54" x2="91.44" y2="129.54" width="0.1524" layer="91"/>
<wire x1="91.44" y1="129.54" x2="91.44" y2="124.46" width="0.1524" layer="91"/>
<pinref part="GND_4" gate="G$1" pin="GND"/>
<pinref part="U4" gate="G$1" pin="GND"/>
</segment>
<segment>
<wire x1="129.54" y1="149.86" x2="129.54" y2="147.32" width="0.1524" layer="91"/>
<pinref part="GND_5" gate="G$1" pin="GND"/>
<pinref part="C9" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="149.86" y1="154.94" x2="144.78" y2="154.94" width="0.1524" layer="91"/>
<wire x1="144.78" y1="154.94" x2="144.78" y2="152.4" width="0.1524" layer="91"/>
<pinref part="GND_6" gate="G$1" pin="GND"/>
<pinref part="U5" gate="G$1" pin="TEMP"/>
</segment>
<segment>
<wire x1="149.86" y1="127" x2="149.86" y2="124.46" width="0.1524" layer="91"/>
<pinref part="GND_7" gate="G$1" pin="GND"/>
<pinref part="R17" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="175.26" y1="149.86" x2="180.34" y2="149.86" width="0.1524" layer="91"/>
<wire x1="180.34" y1="149.86" x2="180.34" y2="142.24" width="0.1524" layer="91"/>
<pinref part="GND_8" gate="G$1" pin="GND"/>
<pinref part="U5" gate="G$1" pin="GND"/>
</segment>
<segment>
<wire x1="25.4" y1="76.2" x2="25.4" y2="73.66" width="0.1524" layer="91"/>
<pinref part="GND_9" gate="G$1" pin="GND"/>
<pinref part="J2" gate="G$1" pin="-"/>
</segment>
<segment>
<wire x1="50.8" y1="63.5" x2="50.8" y2="60.96" width="0.1524" layer="91"/>
<pinref part="GND_10" gate="G$1" pin="GND"/>
<pinref part="R7" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="152.4" y1="48.26" x2="152.4" y2="45.72" width="0.1524" layer="91"/>
<pinref part="GND_11" gate="G$1" pin="GND"/>
<pinref part="R8" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="165.1" y1="83.82" x2="165.1" y2="81.28" width="0.1524" layer="91"/>
<pinref part="GND_12" gate="G$1" pin="GND"/>
<pinref part="C10" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="208.28" y1="68.58" x2="208.28" y2="66.04" width="0.1524" layer="91"/>
<pinref part="GND_13" gate="G$1" pin="GND"/>
<pinref part="C11" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="198.12" y1="76.2" x2="200.66" y2="76.2" width="0.1524" layer="91"/>
<wire x1="200.66" y1="76.2" x2="200.66" y2="71.12" width="0.1524" layer="91"/>
<pinref part="GND_14" gate="G$1" pin="GND"/>
<pinref part="U2" gate="G$1" pin="GND"/>
</segment>
<segment>
<wire x1="41.91" y1="76.2" x2="41.91" y2="73.66" width="0.1524" layer="91"/>
<pinref part="GND_40" gate="G$1" pin="GND"/>
<pinref part="C16" gate="G$1" pin="-"/>
</segment>
<segment>
<wire x1="226.06" y1="68.58" x2="226.06" y2="66.04" width="0.1524" layer="91"/>
<pinref part="GND_41" gate="G$1" pin="GND"/>
<pinref part="C17" gate="G$1" pin="-"/>
</segment>
</net>
<net name="PROG" class="0">
<segment>
<wire x1="149.86" y1="149.86" x2="149.86" y2="142.24" width="0.1524" layer="91"/>
<pinref part="U5" gate="G$1" pin="PROG"/>
<pinref part="R17" gate="G$1" pin="1"/>
</segment>
</net>
<net name="VBAT" class="0">
<segment>
<wire x1="175.26" y1="165.1" x2="182.88" y2="165.1" width="0.1524" layer="91"/>
<wire x1="182.88" y1="165.1" x2="182.88" y2="170.18" width="0.1524" layer="91"/>
<pinref part="U5" gate="G$1" pin="BAT"/>
<pinref part="VBAT_1" gate="G$1" pin="VBAT"/>
</segment>
<segment>
<wire x1="25.4" y1="86.36" x2="25.4" y2="91.44" width="0.1524" layer="91"/>
<pinref part="VBAT_2" gate="G$1" pin="VBAT"/>
<pinref part="J2" gate="G$1" pin="+"/>
</segment>
<segment>
<wire x1="76.2" y1="73.66" x2="76.2" y2="68.58" width="0.1524" layer="91"/>
<pinref part="Q5" gate="G$1" pin="D"/>
<pinref part="VBAT_3" gate="G$1" pin="VBAT"/>
</segment>
<segment>
<wire x1="41.91" y1="86.36" x2="41.91" y2="88.9" width="0.1524" layer="91"/>
<pinref part="VBAT_9" gate="G$1" pin="VBAT"/>
<pinref part="C16" gate="G$1" pin="+"/>
</segment>
</net>
<net name="CHRG" class="0">
<segment>
<wire x1="175.26" y1="160.02" x2="195.58" y2="160.02" width="0.1524" layer="91"/>
<pinref part="U5" gate="G$1" pin="CHRG"/>
<pinref part="LED4" gate="G$1" pin="K"/>
</segment>
</net>
<net name="CHRG_A" class="0">
<segment>
<wire x1="205.74" y1="160.02" x2="210.82" y2="160.02" width="0.1524" layer="91"/>
<pinref part="LED4" gate="G$1" pin="A"/>
<pinref part="R18" gate="G$1" pin="2"/>
</segment>
</net>
<net name="STDBY" class="0">
<segment>
<wire x1="175.26" y1="154.94" x2="190.5" y2="154.94" width="0.1524" layer="91"/>
<wire x1="190.5" y1="154.94" x2="190.5" y2="149.86" width="0.1524" layer="91"/>
<wire x1="190.5" y1="149.86" x2="195.58" y2="149.86" width="0.1524" layer="91"/>
<pinref part="U5" gate="G$1" pin="STDBY"/>
<pinref part="LED5" gate="G$1" pin="K"/>
</segment>
</net>
<net name="STBY_A" class="0">
<segment>
<wire x1="205.74" y1="149.86" x2="210.82" y2="149.86" width="0.1524" layer="91"/>
<pinref part="LED5" gate="G$1" pin="A"/>
<pinref part="R19" gate="G$1" pin="2"/>
</segment>
</net>
<net name="VSYS" class="0">
<segment>
<wire x1="68.58" y1="96.52" x2="76.2" y2="96.52" width="0.1524" layer="91"/>
<wire x1="76.2" y1="88.9" x2="76.2" y2="96.52" width="0.1524" layer="91"/>
<wire x1="76.2" y1="96.52" x2="91.44" y2="96.52" width="0.1524" layer="91"/>
<junction x="76.2" y="96.52"/>
<wire x1="91.44" y1="96.52" x2="91.44" y2="99.06" width="0.1524" layer="91"/>
<pinref part="D5" gate="G$1" pin="K"/>
<pinref part="Q5" gate="G$1" pin="S"/>
<pinref part="VSYS_1" gate="G$1" pin="VSYS"/>
</segment>
<segment>
<wire x1="130.81" y1="68.58" x2="121.92" y2="68.58" width="0.1524" layer="91"/>
<wire x1="121.92" y1="68.58" x2="121.92" y2="78.74" width="0.1524" layer="91"/>
<wire x1="130.81" y1="78.74" x2="121.92" y2="78.74" width="0.1524" layer="91"/>
<wire x1="121.92" y1="78.74" x2="121.92" y2="88.9" width="0.1524" layer="91"/>
<junction x="121.92" y="78.74"/>
<pinref part="SW1" gate="G$1" pin="1"/>
<pinref part="SW1" gate="G$1" pin="4"/>
<pinref part="VSYS_2" gate="G$1" pin="VSYS"/>
</segment>
<segment>
<wire x1="165.1" y1="93.98" x2="175.26" y2="93.98" width="0.1524" layer="91"/>
<wire x1="177.8" y1="81.28" x2="175.26" y2="81.28" width="0.1524" layer="91"/>
<wire x1="175.26" y1="81.28" x2="175.26" y2="93.98" width="0.1524" layer="91"/>
<wire x1="175.26" y1="93.98" x2="175.26" y2="99.06" width="0.1524" layer="91"/>
<junction x="175.26" y="93.98"/>
<pinref part="U2" gate="G$1" pin="VIN"/>
<pinref part="C10" gate="G$1" pin="1"/>
<pinref part="VSYS_3" gate="G$1" pin="VSYS"/>
</segment>
</net>
<net name="LDO_EN" class="0">
<segment>
<wire x1="152.4" y1="63.5" x2="152.4" y2="66.04" width="0.1524" layer="91"/>
<wire x1="143.51" y1="66.04" x2="152.4" y2="66.04" width="0.1524" layer="91"/>
<wire x1="152.4" y1="66.04" x2="152.4" y2="76.2" width="0.1524" layer="91"/>
<wire x1="143.51" y1="76.2" x2="152.4" y2="76.2" width="0.1524" layer="91"/>
<junction x="152.4" y="66.04"/>
<wire x1="152.4" y1="76.2" x2="177.8" y2="76.2" width="0.1524" layer="91"/>
<junction x="152.4" y="76.2"/>
<pinref part="SW1" gate="G$1" pin="2"/>
<pinref part="SW1" gate="G$1" pin="5"/>
<pinref part="R8" gate="G$1" pin="1"/>
<pinref part="U2" gate="G$1" pin="CE"/>
</segment>
</net>
<net name="3V3" class="0">
<segment>
<wire x1="208.28" y1="78.74" x2="208.28" y2="81.28" width="0.1524" layer="91"/>
<wire x1="198.12" y1="81.28" x2="208.28" y2="81.28" width="0.1524" layer="91"/>
<wire x1="208.28" y1="81.28" x2="208.28" y2="88.9" width="0.1524" layer="91"/>
<junction x="208.28" y="81.28"/>
<pinref part="U2" gate="G$1" pin="VOUT"/>
<pinref part="C11" gate="G$1" pin="1"/>
<pinref part="3V3_1" gate="G$1" pin="3V3"/>
</segment>
<segment>
<wire x1="226.06" y1="78.74" x2="226.06" y2="81.28" width="0.1524" layer="91"/>
<pinref part="3V3_9" gate="G$1" pin="3V3"/>
<pinref part="C17" gate="G$1" pin="+"/>
</segment>
</net>
</nets>
</sheet>
<sheet>
<plain>
<text x="12.7" y="203.2" size="4.064" layer="97">ESP32-S3, Lagesensor, Bedienung (Pinbelegung wie LiteWing)</text>
<text x="15.24" y="191.77" size="2.032" layer="97">Reset und Boot</text>
<text x="15.24" y="139.7" size="2.032" layer="97">Akkuspannung (1:2)</text>
<text x="15.24" y="78.74" size="2.032" layer="97">Status-LEDs</text>
<text x="15.24" y="35.56" size="1.524" layer="97">LED1 blau: Verbindung, LED2 rot: Fehler / Akku leer, LED3 gruen: bereit</text>
<text x="198.12" y="187.96" size="2.032" layer="97">Lagesensor MPU-6050 (GY-521), I2C 0x68</text>
<text x="198.12" y="127" size="1.524" layer="97">Einbaulage beachten: Stiftreihe rechts, VCC hinten (wie auf der Platine gezeichnet)</text>
<text x="198.12" y="114.3" size="2.032" layer="97">Erweiterung (nur Loetaugen)</text>
<text x="121.92" y="73.66" size="2.032" layer="97">Debug-UART</text>
<text x="121.92" y="36.83" size="2.032" layer="97">Piezo-Summer (passiv, optional)</text>
</plain>
<instances>
<instance part="U1" gate="G$1" x="142.24" y="132.08" smashed="yes">
<attribute name="NAME" x="129.54" y="161.29" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="129.54" y="103.632" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="3V3_2" gate="G$1" x="119.38" y="175.26" smashed="yes">
<attribute name="VALUE" x="117.348" y="178.562" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="GND_15" gate="G$1" x="119.38" y="101.6" smashed="yes"/>
<instance part="C12" gate="G$1" x="99.06" y="167.64" smashed="yes" rot="R270">
<attribute name="NAME" x="101.854" y="170.18" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="94.488" y="170.18" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="C13" gate="G$1" x="88.9" y="167.64" smashed="yes" rot="R270">
<attribute name="NAME" x="91.694" y="170.18" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="84.328" y="170.18" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="GND_16" gate="G$1" x="99.06" y="160.02" smashed="yes"/>
<instance part="GND_17" gate="G$1" x="88.9" y="160.02" smashed="yes"/>
<instance part="R9" gate="G$1" x="25.4" y="172.72" smashed="yes" rot="R90">
<attribute name="NAME" x="23.368" y="167.64" size="1.778" layer="95" font="vector" ratio="15" rot="R90"/>
<attribute name="VALUE" x="29.21" y="167.64" size="1.778" layer="96" font="vector" ratio="15" rot="R90"/>
</instance>
<instance part="3V3_3" gate="G$1" x="25.4" y="182.88" smashed="yes">
<attribute name="VALUE" x="23.368" y="186.182" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="SW3" gate="G$1" x="25.4" y="154.94" smashed="yes" rot="R270">
<attribute name="NAME" x="28.702" y="157.48" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="22.352" y="157.48" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="GND_18" gate="G$1" x="25.4" y="147.32" smashed="yes"/>
<instance part="C14" gate="G$1" x="38.1" y="154.94" smashed="yes" rot="R270">
<attribute name="NAME" x="40.894" y="157.48" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="33.528" y="157.48" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="GND_19" gate="G$1" x="38.1" y="147.32" smashed="yes"/>
<instance part="R10" gate="G$1" x="63.5" y="172.72" smashed="yes" rot="R270">
<attribute name="NAME" x="65.532" y="177.8" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="59.69" y="177.8" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="3V3_4" gate="G$1" x="63.5" y="182.88" smashed="yes">
<attribute name="VALUE" x="61.468" y="186.182" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="SW2" gate="G$1" x="63.5" y="154.94" smashed="yes" rot="R270">
<attribute name="NAME" x="66.802" y="157.48" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="60.452" y="157.48" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="GND_20" gate="G$1" x="63.5" y="147.32" smashed="yes"/>
<instance part="R12" gate="G$1" x="25.4" y="121.92" smashed="yes" rot="R270">
<attribute name="NAME" x="27.432" y="127" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="21.59" y="127" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="VBAT_4" gate="G$1" x="25.4" y="132.08" smashed="yes">
<attribute name="VALUE" x="23.368" y="135.382" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="R13" gate="G$1" x="25.4" y="101.6" smashed="yes" rot="R90">
<attribute name="NAME" x="23.368" y="96.52" size="1.778" layer="95" font="vector" ratio="15" rot="R90"/>
<attribute name="VALUE" x="29.21" y="96.52" size="1.778" layer="96" font="vector" ratio="15" rot="R90"/>
</instance>
<instance part="GND_21" gate="G$1" x="25.4" y="91.44" smashed="yes"/>
<instance part="C15" gate="G$1" x="38.1" y="104.14" smashed="yes" rot="R90">
<attribute name="NAME" x="35.306" y="101.6" size="1.778" layer="95" font="vector" ratio="15" rot="R90"/>
<attribute name="VALUE" x="42.672" y="101.6" size="1.778" layer="96" font="vector" ratio="15" rot="R90"/>
</instance>
<instance part="GND_22" gate="G$1" x="38.1" y="96.52" smashed="yes"/>
<instance part="R14" gate="G$1" x="40.64" y="71.12" smashed="yes">
<attribute name="NAME" x="35.56" y="73.152" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="35.56" y="67.31" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="LED1" gate="G$1" x="58.42" y="71.12" smashed="yes">
<attribute name="NAME" x="55.88" y="75.438" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="55.88" y="67.056" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="R15" gate="G$1" x="40.64" y="60.96" smashed="yes">
<attribute name="NAME" x="35.56" y="62.992" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="35.56" y="57.15" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="LED2" gate="G$1" x="58.42" y="60.96" smashed="yes">
<attribute name="NAME" x="55.88" y="65.278" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="55.88" y="56.896" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="R16" gate="G$1" x="40.64" y="50.8" smashed="yes">
<attribute name="NAME" x="35.56" y="52.832" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="35.56" y="46.99" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="LED3" gate="G$1" x="58.42" y="50.8" smashed="yes">
<attribute name="NAME" x="55.88" y="55.118" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="55.88" y="46.736" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="GND_23" gate="G$1" x="68.58" y="45.72" smashed="yes"/>
<instance part="U3" gate="G$1" x="238.76" y="167.64" smashed="yes">
<attribute name="NAME" x="228.6" y="179.07" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="228.6" y="151.892" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="3V3_5" gate="G$1" x="220.98" y="180.34" smashed="yes">
<attribute name="VALUE" x="218.948" y="183.642" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="GND_24" gate="G$1" x="215.9" y="172.72" smashed="yes" rot="R270"/>
<instance part="GND_25" gate="G$1" x="218.44" y="160.02" smashed="yes" rot="R270"/>
<instance part="R11" gate="G$1" x="213.36" y="147.32" smashed="yes" rot="R270">
<attribute name="NAME" x="215.392" y="152.4" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="209.55" y="152.4" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="3V3_6" gate="G$1" x="213.36" y="137.16" smashed="yes" rot="R180">
<attribute name="VALUE" x="215.392" y="133.858" size="1.778" layer="96" font="vector" ratio="15" rot="R180"/>
</instance>
<instance part="J3" gate="G$1" x="238.76" y="96.52" smashed="yes">
<attribute name="NAME" x="231.14" y="106.68" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="231.14" y="84.582" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="3V3_7" gate="G$1" x="220.98" y="106.68" smashed="yes">
<attribute name="VALUE" x="218.948" y="109.982" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="GND_26" gate="G$1" x="215.9" y="100.33" smashed="yes" rot="R270"/>
<instance part="J4" gate="G$1" x="238.76" y="63.5" smashed="yes">
<attribute name="NAME" x="231.14" y="76.2" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="231.14" y="49.022" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="3V3_8" gate="G$1" x="220.98" y="76.2" smashed="yes">
<attribute name="VALUE" x="218.948" y="79.502" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="GND_27" gate="G$1" x="215.9" y="69.85" smashed="yes" rot="R270"/>
<instance part="TP1" gate="G$1" x="142.24" y="66.04" smashed="yes">
<attribute name="NAME" x="143.51" y="66.548" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="143.51" y="64.008" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="TP2" gate="G$1" x="142.24" y="53.34" smashed="yes">
<attribute name="NAME" x="143.51" y="53.848" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="143.51" y="51.308" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="GND_42" gate="G$1" x="215.9" y="35.56" smashed="yes" rot="R270"/>
<instance part="VBAT_10" gate="G$1" x="215.9" y="17.78" smashed="yes" rot="R90">
<attribute name="VALUE" x="212.598" y="15.748" size="1.778" layer="96" ratio="15" rot="R90"/>
</instance>
<instance part="J6" gate="G$1" x="142.24" y="25.4" smashed="yes">
<attribute name="NAME" x="139.192" y="29.718" size="1.778" layer="95"/>
<attribute name="VALUE" x="139.192" y="19.304" size="1.778" layer="96"/>
</instance>
<instance part="J5" gate="G$1" x="238.76" y="26.67" smashed="yes">
<attribute name="NAME" x="231.14" y="39.37" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="231.14" y="12.192" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
</instances>
<busses>
</busses>
<nets>
<net name="3V3" class="0">
<segment>
<wire x1="88.9" y1="172.72" x2="99.06" y2="172.72" width="0.1524" layer="91"/>
<wire x1="99.06" y1="172.72" x2="119.38" y2="172.72" width="0.1524" layer="91"/>
<junction x="99.06" y="172.72"/>
<wire x1="127" y1="156.21" x2="119.38" y2="156.21" width="0.1524" layer="91"/>
<wire x1="119.38" y1="156.21" x2="119.38" y2="172.72" width="0.1524" layer="91"/>
<wire x1="119.38" y1="172.72" x2="119.38" y2="175.26" width="0.1524" layer="91"/>
<junction x="119.38" y="172.72"/>
<pinref part="U1" gate="G$1" pin="3V3"/>
<pinref part="3V3_2" gate="G$1" pin="3V3"/>
<pinref part="C12" gate="G$1" pin="1"/>
<pinref part="C13" gate="G$1" pin="1"/>
</segment>
<segment>
<wire x1="25.4" y1="180.34" x2="25.4" y2="182.88" width="0.1524" layer="91"/>
<pinref part="R9" gate="G$1" pin="2"/>
<pinref part="3V3_3" gate="G$1" pin="3V3"/>
</segment>
<segment>
<wire x1="63.5" y1="180.34" x2="63.5" y2="182.88" width="0.1524" layer="91"/>
<pinref part="R10" gate="G$1" pin="1"/>
<pinref part="3V3_4" gate="G$1" pin="3V3"/>
</segment>
<segment>
<wire x1="226.06" y1="175.26" x2="220.98" y2="175.26" width="0.1524" layer="91"/>
<wire x1="220.98" y1="175.26" x2="220.98" y2="180.34" width="0.1524" layer="91"/>
<pinref part="U3" gate="G$1" pin="VCC"/>
<pinref part="3V3_5" gate="G$1" pin="3V3"/>
</segment>
<segment>
<wire x1="213.36" y1="139.7" x2="213.36" y2="137.16" width="0.1524" layer="91"/>
<pinref part="R11" gate="G$1" pin="2"/>
<pinref part="3V3_6" gate="G$1" pin="3V3"/>
</segment>
<segment>
<wire x1="228.6" y1="102.87" x2="220.98" y2="102.87" width="0.1524" layer="91"/>
<wire x1="220.98" y1="102.87" x2="220.98" y2="106.68" width="0.1524" layer="91"/>
<pinref part="3V3_7" gate="G$1" pin="3V3"/>
<pinref part="J3" gate="G$1" pin="VIN"/>
</segment>
<segment>
<wire x1="228.6" y1="72.39" x2="220.98" y2="72.39" width="0.1524" layer="91"/>
<wire x1="220.98" y1="72.39" x2="220.98" y2="76.2" width="0.1524" layer="91"/>
<pinref part="3V3_8" gate="G$1" pin="3V3"/>
<pinref part="J4" gate="G$1" pin="3V3"/>
</segment>
</net>
<net name="EN" class="0">
<segment>
<wire x1="127" y1="153.67" x2="109.22" y2="153.67" width="0.1524" layer="91"/>
<label x="110.49" y="154.178" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="EN"/>
</segment>
<segment>
<wire x1="25.4" y1="165.1" x2="25.4" y2="162.56" width="0.1524" layer="91"/>
<wire x1="25.4" y1="162.56" x2="25.4" y2="160.02" width="0.1524" layer="91"/>
<junction x="25.4" y="162.56"/>
<wire x1="25.4" y1="162.56" x2="38.1" y2="162.56" width="0.1524" layer="91"/>
<wire x1="38.1" y1="160.02" x2="38.1" y2="162.56" width="0.1524" layer="91"/>
<wire x1="38.1" y1="162.56" x2="48.26" y2="162.56" width="0.1524" layer="91"/>
<junction x="38.1" y="162.56"/>
<label x="39.37" y="163.068" size="1.778" layer="95"/>
<pinref part="R9" gate="G$1" pin="1"/>
<pinref part="SW3" gate="G$1" pin="1"/>
<pinref part="C14" gate="G$1" pin="1"/>
</segment>
</net>
<net name="IO0" class="0">
<segment>
<wire x1="127" y1="151.13" x2="109.22" y2="151.13" width="0.1524" layer="91"/>
<label x="110.49" y="151.638" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO0"/>
</segment>
<segment>
<wire x1="63.5" y1="165.1" x2="63.5" y2="162.56" width="0.1524" layer="91"/>
<wire x1="63.5" y1="162.56" x2="63.5" y2="160.02" width="0.1524" layer="91"/>
<junction x="63.5" y="162.56"/>
<wire x1="63.5" y1="162.56" x2="73.66" y2="162.56" width="0.1524" layer="91"/>
<label x="64.77" y="163.068" size="1.778" layer="95"/>
<pinref part="R10" gate="G$1" pin="2"/>
<pinref part="SW2" gate="G$1" pin="1"/>
</segment>
</net>
<net name="EXT" class="0">
<segment>
<wire x1="127" y1="148.59" x2="109.22" y2="148.59" width="0.1524" layer="91"/>
<label x="110.49" y="149.098" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO1"/>
</segment>
<segment>
<wire x1="228.6" y1="57.15" x2="213.36" y2="57.15" width="0.1524" layer="91"/>
<label x="214.63" y="57.658" size="1.778" layer="95"/>
<pinref part="J4" gate="G$1" pin="MOT"/>
</segment>
</net>
<net name="ADC_BAT" class="0">
<segment>
<wire x1="127" y1="146.05" x2="109.22" y2="146.05" width="0.1524" layer="91"/>
<label x="110.49" y="146.558" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO2"/>
</segment>
<segment>
<wire x1="25.4" y1="114.3" x2="25.4" y2="111.76" width="0.1524" layer="91"/>
<wire x1="25.4" y1="111.76" x2="25.4" y2="109.22" width="0.1524" layer="91"/>
<junction x="25.4" y="111.76"/>
<wire x1="25.4" y1="111.76" x2="38.1" y2="111.76" width="0.1524" layer="91"/>
<wire x1="38.1" y1="109.22" x2="38.1" y2="111.76" width="0.1524" layer="91"/>
<wire x1="38.1" y1="111.76" x2="53.34" y2="111.76" width="0.1524" layer="91"/>
<junction x="38.1" y="111.76"/>
<label x="39.37" y="112.268" size="1.778" layer="95"/>
<pinref part="R12" gate="G$1" pin="2"/>
<pinref part="R13" gate="G$1" pin="2"/>
<pinref part="C15" gate="G$1" pin="2"/>
</segment>
</net>
<net name="M3_G" class="0">
<segment>
<wire x1="127" y1="143.51" x2="109.22" y2="143.51" width="0.1524" layer="91"/>
<label x="110.49" y="144.018" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO3"/>
</segment>
</net>
<net name="M4_G" class="0">
<segment>
<wire x1="127" y1="140.97" x2="109.22" y2="140.97" width="0.1524" layer="91"/>
<label x="110.49" y="141.478" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO4"/>
</segment>
</net>
<net name="M1_G" class="0">
<segment>
<wire x1="127" y1="138.43" x2="109.22" y2="138.43" width="0.1524" layer="91"/>
<label x="110.49" y="138.938" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO5"/>
</segment>
</net>
<net name="M2_G" class="0">
<segment>
<wire x1="127" y1="135.89" x2="109.22" y2="135.89" width="0.1524" layer="91"/>
<label x="110.49" y="136.398" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO6"/>
</segment>
</net>
<net name="LED_G" class="0">
<segment>
<wire x1="127" y1="133.35" x2="109.22" y2="133.35" width="0.1524" layer="91"/>
<label x="110.49" y="133.858" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO7"/>
</segment>
<segment>
<wire x1="33.02" y1="50.8" x2="17.78" y2="50.8" width="0.1524" layer="91"/>
<label x="19.05" y="51.308" size="1.778" layer="95"/>
<pinref part="R16" gate="G$1" pin="1"/>
</segment>
</net>
<net name="LED_R" class="0">
<segment>
<wire x1="127" y1="130.81" x2="109.22" y2="130.81" width="0.1524" layer="91"/>
<label x="110.49" y="131.318" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO8"/>
</segment>
<segment>
<wire x1="33.02" y1="60.96" x2="17.78" y2="60.96" width="0.1524" layer="91"/>
<label x="19.05" y="61.468" size="1.778" layer="95"/>
<pinref part="R15" gate="G$1" pin="1"/>
</segment>
</net>
<net name="LED_B" class="0">
<segment>
<wire x1="127" y1="128.27" x2="109.22" y2="128.27" width="0.1524" layer="91"/>
<label x="110.49" y="128.778" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO9"/>
</segment>
<segment>
<wire x1="33.02" y1="71.12" x2="17.78" y2="71.12" width="0.1524" layer="91"/>
<label x="19.05" y="71.628" size="1.778" layer="95"/>
<pinref part="R14" gate="G$1" pin="1"/>
</segment>
</net>
<net name="SCL" class="0">
<segment>
<wire x1="127" y1="125.73" x2="109.22" y2="125.73" width="0.1524" layer="91"/>
<label x="110.49" y="126.238" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO10"/>
</segment>
<segment>
<wire x1="226.06" y1="170.18" x2="210.82" y2="170.18" width="0.1524" layer="91"/>
<label x="212.09" y="170.688" size="1.778" layer="95"/>
<pinref part="U3" gate="G$1" pin="SCL"/>
</segment>
</net>
<net name="SDA" class="0">
<segment>
<wire x1="127" y1="123.19" x2="109.22" y2="123.19" width="0.1524" layer="91"/>
<label x="110.49" y="123.698" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO11"/>
</segment>
<segment>
<wire x1="226.06" y1="167.64" x2="210.82" y2="167.64" width="0.1524" layer="91"/>
<label x="212.09" y="168.148" size="1.778" layer="95"/>
<pinref part="U3" gate="G$1" pin="SDA"/>
</segment>
</net>
<net name="MPU_INT" class="0">
<segment>
<wire x1="127" y1="120.65" x2="109.22" y2="120.65" width="0.1524" layer="91"/>
<label x="110.49" y="121.158" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO12"/>
</segment>
<segment>
<wire x1="213.36" y1="154.94" x2="213.36" y2="157.48" width="0.1524" layer="91"/>
<wire x1="226.06" y1="157.48" x2="213.36" y2="157.48" width="0.1524" layer="91"/>
<wire x1="213.36" y1="157.48" x2="198.12" y2="157.48" width="0.1524" layer="91"/>
<junction x="213.36" y="157.48"/>
<label x="199.39" y="157.988" size="1.778" layer="95"/>
<pinref part="U3" gate="G$1" pin="INT"/>
<pinref part="R11" gate="G$1" pin="1"/>
</segment>
</net>
<net name="USB_DN" class="0">
<segment>
<wire x1="157.48" y1="151.13" x2="175.26" y2="151.13" width="0.1524" layer="91"/>
<label x="158.75" y="151.638" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO19"/>
</segment>
</net>
<net name="USB_DP" class="0">
<segment>
<wire x1="157.48" y1="148.59" x2="175.26" y2="148.59" width="0.1524" layer="91"/>
<label x="158.75" y="149.098" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO20"/>
</segment>
</net>
<net name="MOSI" class="0">
<segment>
<wire x1="157.48" y1="143.51" x2="175.26" y2="143.51" width="0.1524" layer="91"/>
<label x="158.75" y="144.018" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO35"/>
</segment>
<segment>
<wire x1="228.6" y1="67.31" x2="213.36" y2="67.31" width="0.1524" layer="91"/>
<label x="214.63" y="67.818" size="1.778" layer="95"/>
<pinref part="J4" gate="G$1" pin="MOSI"/>
</segment>
</net>
<net name="SCLK" class="0">
<segment>
<wire x1="157.48" y1="140.97" x2="175.26" y2="140.97" width="0.1524" layer="91"/>
<label x="158.75" y="141.478" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO36"/>
</segment>
<segment>
<wire x1="228.6" y1="64.77" x2="213.36" y2="64.77" width="0.1524" layer="91"/>
<label x="214.63" y="65.278" size="1.778" layer="95"/>
<pinref part="J4" gate="G$1" pin="SCLK"/>
</segment>
</net>
<net name="MISO" class="0">
<segment>
<wire x1="157.48" y1="138.43" x2="175.26" y2="138.43" width="0.1524" layer="91"/>
<label x="158.75" y="138.938" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO37"/>
</segment>
<segment>
<wire x1="228.6" y1="62.23" x2="213.36" y2="62.23" width="0.1524" layer="91"/>
<label x="214.63" y="62.738" size="1.778" layer="95"/>
<pinref part="J4" gate="G$1" pin="MISO"/>
</segment>
</net>
<net name="SDA1" class="0">
<segment>
<wire x1="157.48" y1="130.81" x2="175.26" y2="130.81" width="0.1524" layer="91"/>
<label x="158.75" y="131.318" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO40"/>
</segment>
<segment>
<wire x1="228.6" y1="95.25" x2="213.36" y2="95.25" width="0.1524" layer="91"/>
<label x="214.63" y="95.758" size="1.778" layer="95"/>
<pinref part="J3" gate="G$1" pin="SDA"/>
</segment>
</net>
<net name="SCL1" class="0">
<segment>
<wire x1="157.48" y1="128.27" x2="175.26" y2="128.27" width="0.1524" layer="91"/>
<label x="158.75" y="128.778" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO41"/>
</segment>
<segment>
<wire x1="228.6" y1="97.79" x2="213.36" y2="97.79" width="0.1524" layer="91"/>
<label x="214.63" y="98.298" size="1.778" layer="95"/>
<pinref part="J3" gate="G$1" pin="SCL"/>
</segment>
</net>
<net name="CS" class="0">
<segment>
<wire x1="157.48" y1="125.73" x2="175.26" y2="125.73" width="0.1524" layer="91"/>
<label x="158.75" y="126.238" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="IO42"/>
</segment>
<segment>
<wire x1="228.6" y1="59.69" x2="213.36" y2="59.69" width="0.1524" layer="91"/>
<label x="214.63" y="60.198" size="1.778" layer="95"/>
<pinref part="J4" gate="G$1" pin="CS"/>
</segment>
</net>
<net name="RXD" class="0">
<segment>
<wire x1="157.48" y1="113.03" x2="175.26" y2="113.03" width="0.1524" layer="91"/>
<label x="158.75" y="113.538" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="RXD0"/>
</segment>
<segment>
<wire x1="142.24" y1="50.8" x2="142.24" y2="48.26" width="0.1524" layer="91"/>
<wire x1="142.24" y1="48.26" x2="127" y2="48.26" width="0.1524" layer="91"/>
<label x="128.27" y="48.768" size="1.778" layer="95"/>
<pinref part="TP2" gate="G$1" pin="TP"/>
</segment>
</net>
<net name="TXD" class="0">
<segment>
<wire x1="157.48" y1="110.49" x2="175.26" y2="110.49" width="0.1524" layer="91"/>
<label x="158.75" y="110.998" size="1.778" layer="95"/>
<pinref part="U1" gate="G$1" pin="TXD0"/>
</segment>
<segment>
<wire x1="142.24" y1="63.5" x2="142.24" y2="60.96" width="0.1524" layer="91"/>
<wire x1="142.24" y1="60.96" x2="127" y2="60.96" width="0.1524" layer="91"/>
<label x="128.27" y="61.468" size="1.778" layer="95"/>
<pinref part="TP1" gate="G$1" pin="TP"/>
</segment>
</net>
<net name="GND" class="0">
<segment>
<wire x1="127" y1="107.95" x2="119.38" y2="107.95" width="0.1524" layer="91"/>
<wire x1="119.38" y1="107.95" x2="119.38" y2="101.6" width="0.1524" layer="91"/>
<pinref part="GND_15" gate="G$1" pin="GND"/>
<pinref part="U1" gate="G$1" pin="GND"/>
</segment>
<segment>
<wire x1="99.06" y1="162.56" x2="99.06" y2="160.02" width="0.1524" layer="91"/>
<pinref part="GND_16" gate="G$1" pin="GND"/>
<pinref part="C12" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="88.9" y1="162.56" x2="88.9" y2="160.02" width="0.1524" layer="91"/>
<pinref part="GND_17" gate="G$1" pin="GND"/>
<pinref part="C13" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="25.4" y1="149.86" x2="25.4" y2="147.32" width="0.1524" layer="91"/>
<pinref part="GND_18" gate="G$1" pin="GND"/>
<pinref part="SW3" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="38.1" y1="149.86" x2="38.1" y2="147.32" width="0.1524" layer="91"/>
<pinref part="GND_19" gate="G$1" pin="GND"/>
<pinref part="C14" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="63.5" y1="149.86" x2="63.5" y2="147.32" width="0.1524" layer="91"/>
<pinref part="GND_20" gate="G$1" pin="GND"/>
<pinref part="SW2" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="25.4" y1="93.98" x2="25.4" y2="91.44" width="0.1524" layer="91"/>
<pinref part="GND_21" gate="G$1" pin="GND"/>
<pinref part="R13" gate="G$1" pin="1"/>
</segment>
<segment>
<wire x1="38.1" y1="99.06" x2="38.1" y2="96.52" width="0.1524" layer="91"/>
<pinref part="GND_22" gate="G$1" pin="GND"/>
<pinref part="C15" gate="G$1" pin="1"/>
</segment>
<segment>
<wire x1="63.5" y1="71.12" x2="68.58" y2="71.12" width="0.1524" layer="91"/>
<wire x1="68.58" y1="71.12" x2="68.58" y2="60.96" width="0.1524" layer="91"/>
<wire x1="63.5" y1="60.96" x2="68.58" y2="60.96" width="0.1524" layer="91"/>
<wire x1="68.58" y1="60.96" x2="68.58" y2="50.8" width="0.1524" layer="91"/>
<junction x="68.58" y="60.96"/>
<wire x1="63.5" y1="50.8" x2="68.58" y2="50.8" width="0.1524" layer="91"/>
<wire x1="68.58" y1="50.8" x2="68.58" y2="45.72" width="0.1524" layer="91"/>
<junction x="68.58" y="50.8"/>
<pinref part="GND_23" gate="G$1" pin="GND"/>
<pinref part="LED1" gate="G$1" pin="K"/>
<pinref part="LED2" gate="G$1" pin="K"/>
<pinref part="LED3" gate="G$1" pin="K"/>
</segment>
<segment>
<wire x1="226.06" y1="172.72" x2="215.9" y2="172.72" width="0.1524" layer="91"/>
<pinref part="GND_24" gate="G$1" pin="GND"/>
<pinref part="U3" gate="G$1" pin="GND"/>
</segment>
<segment>
<wire x1="226.06" y1="160.02" x2="218.44" y2="160.02" width="0.1524" layer="91"/>
<pinref part="GND_25" gate="G$1" pin="GND"/>
<pinref part="U3" gate="G$1" pin="AD0"/>
</segment>
<segment>
<wire x1="228.6" y1="100.33" x2="215.9" y2="100.33" width="0.1524" layer="91"/>
<pinref part="GND_26" gate="G$1" pin="GND"/>
<pinref part="J3" gate="G$1" pin="GND"/>
</segment>
<segment>
<wire x1="228.6" y1="69.85" x2="215.9" y2="69.85" width="0.1524" layer="91"/>
<pinref part="GND_27" gate="G$1" pin="GND"/>
<pinref part="J4" gate="G$1" pin="GND"/>
</segment>
<segment>
<wire x1="228.6" y1="35.56" x2="215.9" y2="35.56" width="0.1524" layer="91"/>
<pinref part="GND_42" gate="G$1" pin="GND"/>
<pinref part="J5" gate="G$1" pin="GND"/>
</segment>
</net>
<net name="VBAT" class="0">
<segment>
<wire x1="25.4" y1="129.54" x2="25.4" y2="132.08" width="0.1524" layer="91"/>
<pinref part="R12" gate="G$1" pin="1"/>
<pinref part="VBAT_4" gate="G$1" pin="VBAT"/>
</segment>
<segment>
<wire x1="228.6" y1="17.78" x2="215.9" y2="17.78" width="0.1524" layer="91"/>
<pinref part="VBAT_10" gate="G$1" pin="VBAT"/>
<pinref part="J5" gate="G$1" pin="VBAT"/>
</segment>
</net>
<net name="LED_B_A" class="0">
<segment>
<wire x1="48.26" y1="71.12" x2="53.34" y2="71.12" width="0.1524" layer="91"/>
<pinref part="R14" gate="G$1" pin="2"/>
<pinref part="LED1" gate="G$1" pin="A"/>
</segment>
</net>
<net name="LED_R_A" class="0">
<segment>
<wire x1="48.26" y1="60.96" x2="53.34" y2="60.96" width="0.1524" layer="91"/>
<pinref part="R15" gate="G$1" pin="2"/>
<pinref part="LED2" gate="G$1" pin="A"/>
</segment>
</net>
<net name="LED_G_A" class="0">
<segment>
<wire x1="48.26" y1="50.8" x2="53.34" y2="50.8" width="0.1524" layer="91"/>
<pinref part="R16" gate="G$1" pin="2"/>
<pinref part="LED3" gate="G$1" pin="A"/>
</segment>
</net>
<net name="IO15" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="IO15"/>
<wire x1="127" y1="113.03" x2="109.22" y2="113.03" width="0.1524" layer="91"/>
<label x="110.49" y="113.538" size="1.778" layer="95"/>
</segment>
<segment>
<wire x1="228.6" y1="20.32" x2="213.36" y2="20.32" width="0.1524" layer="91"/>
<label x="214.63" y="20.828" size="1.778" layer="95"/>
<pinref part="J5" gate="G$1" pin="IO15"/>
</segment>
</net>
<net name="IO16" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="IO16"/>
<wire x1="127" y1="110.49" x2="109.22" y2="110.49" width="0.1524" layer="91"/>
<label x="110.49" y="110.998" size="1.778" layer="95"/>
</segment>
<segment>
<wire x1="228.6" y1="22.86" x2="213.36" y2="22.86" width="0.1524" layer="91"/>
<label x="214.63" y="23.368" size="1.778" layer="95"/>
<pinref part="J5" gate="G$1" pin="IO16"/>
</segment>
</net>
<net name="IO17" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="IO17"/>
<wire x1="157.48" y1="156.21" x2="175.26" y2="156.21" width="0.1524" layer="91"/>
<label x="158.75" y="156.718" size="1.778" layer="95"/>
</segment>
<segment>
<wire x1="228.6" y1="25.4" x2="213.36" y2="25.4" width="0.1524" layer="91"/>
<label x="214.63" y="25.908" size="1.778" layer="95"/>
<pinref part="J5" gate="G$1" pin="IO17"/>
</segment>
</net>
<net name="IO18" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="IO18"/>
<wire x1="157.48" y1="153.67" x2="175.26" y2="153.67" width="0.1524" layer="91"/>
<label x="158.75" y="154.178" size="1.778" layer="95"/>
</segment>
<segment>
<wire x1="228.6" y1="27.94" x2="213.36" y2="27.94" width="0.1524" layer="91"/>
<label x="214.63" y="28.448" size="1.778" layer="95"/>
<pinref part="J5" gate="G$1" pin="IO18"/>
</segment>
</net>
<net name="IO21" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="IO21"/>
<wire x1="157.48" y1="146.05" x2="175.26" y2="146.05" width="0.1524" layer="91"/>
<label x="158.75" y="146.558" size="1.778" layer="95"/>
</segment>
<segment>
<wire x1="228.6" y1="30.48" x2="213.36" y2="30.48" width="0.1524" layer="91"/>
<label x="214.63" y="30.988" size="1.778" layer="95"/>
<pinref part="J5" gate="G$1" pin="IO21"/>
</segment>
</net>
<net name="IO47" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="IO47"/>
<wire x1="157.48" y1="118.11" x2="175.26" y2="118.11" width="0.1524" layer="91"/>
<label x="158.75" y="118.618" size="1.778" layer="95"/>
</segment>
<segment>
<wire x1="228.6" y1="33.02" x2="213.36" y2="33.02" width="0.1524" layer="91"/>
<label x="214.63" y="33.528" size="1.778" layer="95"/>
<pinref part="J5" gate="G$1" pin="IO47"/>
</segment>
</net>
<net name="BUZ1" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="IO38"/>
<wire x1="157.48" y1="135.89" x2="175.26" y2="135.89" width="0.1524" layer="91"/>
<label x="158.75" y="136.398" size="1.778" layer="95"/>
</segment>
<segment>
<wire x1="134.62" y1="25.4" x2="119.38" y2="25.4" width="0.1524" layer="91"/>
<label x="120.65" y="25.908" size="1.778" layer="95"/>
<pinref part="J6" gate="G$1" pin="1"/>
</segment>
</net>
<net name="BUZ2" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="IO39"/>
<wire x1="157.48" y1="133.35" x2="175.26" y2="133.35" width="0.1524" layer="91"/>
<label x="158.75" y="133.858" size="1.778" layer="95"/>
</segment>
<segment>
<wire x1="149.86" y1="25.4" x2="165.1" y2="25.4" width="0.1524" layer="91"/>
<label x="151.13" y="25.908" size="1.778" layer="95"/>
<pinref part="J6" gate="G$1" pin="2"/>
</segment>
</net>
<net name="LICHT_V_G" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="IO13"/>
<wire x1="127" y1="118.11" x2="109.22" y2="118.11" width="0.1524" layer="91"/>
<label x="110.49" y="118.618" size="1.778" layer="95"/>
</segment>
</net>
<net name="LICHT_H_G" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="IO14"/>
<wire x1="127" y1="115.57" x2="109.22" y2="115.57" width="0.1524" layer="91"/>
<label x="110.49" y="116.078" size="1.778" layer="95"/>
</segment>
</net>
</nets>
</sheet>
<sheet>
<plain>
<text x="12.7" y="203.2" size="4.064" layer="97">Motortreiber (4 x AO3400A mit Freilaufdiode)</text>
<text x="25.4" y="195.58" size="2.032" layer="97">Motor 4: vorne links, CW</text>
<text x="157.48" y="195.58" size="2.032" layer="97">Motor 1: vorne rechts, CCW</text>
<text x="25.4" y="99.06" size="2.032" layer="97">Motor 3: hinten links, CCW</text>
<text x="157.48" y="99.06" size="2.032" layer="97">Motor 2: hinten rechts, CW</text>
<text x="15.24" y="13.97" size="1.524" layer="97">Dreht ein Motor falsch herum: Litzen + und - tauschen und Propellertyp (A = CW, B = CCW) pruefen.</text>
<text x="25.4" y="195.58" size="2.032" layer="97">Motor 4: vorne links, CW</text>
<text x="157.48" y="195.58" size="2.032" layer="97">Motor 1: vorne rechts, CCW</text>
<text x="289.56" y="203.2" size="4.064" layer="97">Positionslichter</text>
<text x="289.56" y="195.58" size="2.032" layer="97">Vorne weiss: LED6 (rechts), LED9 (links), geschaltet von IO13</text>
<text x="289.56" y="99.06" size="2.032" layer="97">Hinten rot: LED7 (rechts), LED8 (links), geschaltet von IO14</text>
</plain>
<instances>
<instance part="Q4" gate="G$1" x="60.96" y="147.32" smashed="yes">
<attribute name="NAME" x="66.04" y="148.59" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="66.04" y="146.05" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="R4" gate="G$1" x="48.26" y="137.16" smashed="yes" rot="R90">
<attribute name="NAME" x="46.228" y="132.08" size="1.778" layer="95" font="vector" ratio="15" rot="R90"/>
<attribute name="VALUE" x="52.07" y="132.08" size="1.778" layer="96" font="vector" ratio="15" rot="R90"/>
</instance>
<instance part="GND_28" gate="G$1" x="48.26" y="127" smashed="yes"/>
<instance part="GND_29" gate="G$1" x="63.5" y="137.16" smashed="yes"/>
<instance part="D4" gate="G$1" x="63.5" y="170.18" smashed="yes" rot="R90">
<attribute name="NAME" x="61.214" y="167.64" size="1.778" layer="95" font="vector" ratio="15" rot="R90"/>
<attribute name="VALUE" x="67.564" y="167.64" size="1.778" layer="96" font="vector" ratio="15" rot="R90"/>
</instance>
<instance part="C4" gate="G$1" x="78.74" y="170.18" smashed="yes" rot="R270">
<attribute name="NAME" x="81.534" y="172.72" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="74.168" y="172.72" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="M4" gate="G$1" x="96.52" y="170.18" smashed="yes">
<attribute name="NAME" x="100.33" y="170.688" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="100.33" y="167.894" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="VBAT_5" gate="G$1" x="63.5" y="185.42" smashed="yes">
<attribute name="VALUE" x="61.468" y="188.722" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="C8" gate="G$1" x="119.38" y="172.72" smashed="yes" rot="R270">
<attribute name="NAME" x="122.174" y="175.26" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="114.808" y="175.26" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="GND_30" gate="G$1" x="119.38" y="165.1" smashed="yes"/>
<instance part="Q1" gate="G$1" x="193.04" y="147.32" smashed="yes">
<attribute name="NAME" x="198.12" y="148.59" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="198.12" y="146.05" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="R1" gate="G$1" x="180.34" y="137.16" smashed="yes" rot="R90">
<attribute name="NAME" x="178.308" y="132.08" size="1.778" layer="95" font="vector" ratio="15" rot="R90"/>
<attribute name="VALUE" x="184.15" y="132.08" size="1.778" layer="96" font="vector" ratio="15" rot="R90"/>
</instance>
<instance part="GND_31" gate="G$1" x="180.34" y="127" smashed="yes"/>
<instance part="GND_32" gate="G$1" x="195.58" y="137.16" smashed="yes"/>
<instance part="D1" gate="G$1" x="195.58" y="170.18" smashed="yes" rot="R90">
<attribute name="NAME" x="193.294" y="167.64" size="1.778" layer="95" font="vector" ratio="15" rot="R90"/>
<attribute name="VALUE" x="199.644" y="167.64" size="1.778" layer="96" font="vector" ratio="15" rot="R90"/>
</instance>
<instance part="C1" gate="G$1" x="210.82" y="170.18" smashed="yes" rot="R270">
<attribute name="NAME" x="213.614" y="172.72" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="206.248" y="172.72" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="M1" gate="G$1" x="228.6" y="170.18" smashed="yes">
<attribute name="NAME" x="232.41" y="170.688" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="232.41" y="167.894" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="VBAT_6" gate="G$1" x="195.58" y="185.42" smashed="yes">
<attribute name="VALUE" x="193.548" y="188.722" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="C5" gate="G$1" x="251.46" y="172.72" smashed="yes" rot="R270">
<attribute name="NAME" x="254.254" y="175.26" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="246.888" y="175.26" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="GND_33" gate="G$1" x="251.46" y="165.1" smashed="yes"/>
<instance part="Q3" gate="G$1" x="60.96" y="50.8" smashed="yes">
<attribute name="NAME" x="66.04" y="52.07" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="66.04" y="49.53" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="R3" gate="G$1" x="48.26" y="40.64" smashed="yes" rot="R90">
<attribute name="NAME" x="46.228" y="35.56" size="1.778" layer="95" font="vector" ratio="15" rot="R90"/>
<attribute name="VALUE" x="52.07" y="35.56" size="1.778" layer="96" font="vector" ratio="15" rot="R90"/>
</instance>
<instance part="GND_34" gate="G$1" x="48.26" y="30.48" smashed="yes"/>
<instance part="GND_35" gate="G$1" x="63.5" y="40.64" smashed="yes"/>
<instance part="D3" gate="G$1" x="63.5" y="73.66" smashed="yes" rot="R90">
<attribute name="NAME" x="61.214" y="71.12" size="1.778" layer="95" font="vector" ratio="15" rot="R90"/>
<attribute name="VALUE" x="67.564" y="71.12" size="1.778" layer="96" font="vector" ratio="15" rot="R90"/>
</instance>
<instance part="C3" gate="G$1" x="78.74" y="73.66" smashed="yes" rot="R270">
<attribute name="NAME" x="81.534" y="76.2" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="74.168" y="76.2" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="M3" gate="G$1" x="96.52" y="73.66" smashed="yes">
<attribute name="NAME" x="100.33" y="74.168" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="100.33" y="71.374" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="VBAT_7" gate="G$1" x="63.5" y="88.9" smashed="yes">
<attribute name="VALUE" x="61.468" y="92.202" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="C7" gate="G$1" x="119.38" y="76.2" smashed="yes" rot="R270">
<attribute name="NAME" x="122.174" y="78.74" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="114.808" y="78.74" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="GND_36" gate="G$1" x="119.38" y="68.58" smashed="yes"/>
<instance part="Q2" gate="G$1" x="193.04" y="50.8" smashed="yes">
<attribute name="NAME" x="198.12" y="52.07" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="198.12" y="49.53" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="R2" gate="G$1" x="180.34" y="40.64" smashed="yes" rot="R90">
<attribute name="NAME" x="178.308" y="35.56" size="1.778" layer="95" font="vector" ratio="15" rot="R90"/>
<attribute name="VALUE" x="184.15" y="35.56" size="1.778" layer="96" font="vector" ratio="15" rot="R90"/>
</instance>
<instance part="GND_37" gate="G$1" x="180.34" y="30.48" smashed="yes"/>
<instance part="GND_38" gate="G$1" x="195.58" y="40.64" smashed="yes"/>
<instance part="D2" gate="G$1" x="195.58" y="73.66" smashed="yes" rot="R90">
<attribute name="NAME" x="193.294" y="71.12" size="1.778" layer="95" font="vector" ratio="15" rot="R90"/>
<attribute name="VALUE" x="199.644" y="71.12" size="1.778" layer="96" font="vector" ratio="15" rot="R90"/>
</instance>
<instance part="C2" gate="G$1" x="210.82" y="73.66" smashed="yes" rot="R270">
<attribute name="NAME" x="213.614" y="76.2" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="206.248" y="76.2" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="M2" gate="G$1" x="228.6" y="73.66" smashed="yes">
<attribute name="NAME" x="232.41" y="74.168" size="1.778" layer="95" font="vector" ratio="15"/>
<attribute name="VALUE" x="232.41" y="71.374" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="VBAT_8" gate="G$1" x="195.58" y="88.9" smashed="yes">
<attribute name="VALUE" x="193.548" y="92.202" size="1.778" layer="96" font="vector" ratio="15"/>
</instance>
<instance part="C6" gate="G$1" x="251.46" y="76.2" smashed="yes" rot="R270">
<attribute name="NAME" x="254.254" y="78.74" size="1.778" layer="95" font="vector" ratio="15" rot="R270"/>
<attribute name="VALUE" x="246.888" y="78.74" size="1.778" layer="96" font="vector" ratio="15" rot="R270"/>
</instance>
<instance part="GND_39" gate="G$1" x="251.46" y="68.58" smashed="yes"/>
<instance part="Q6" gate="G$1" x="325.12" y="142.24" smashed="yes">
<attribute name="NAME" x="330.2" y="143.51" size="1.778" layer="95" ratio="15"/>
<attribute name="VALUE" x="330.2" y="140.97" size="1.778" layer="96" ratio="15"/>
</instance>
<instance part="R24" gate="G$1" x="312.42" y="132.08" smashed="yes" rot="R90">
<attribute name="NAME" x="310.388" y="127" size="1.778" layer="95" ratio="15" rot="R90"/>
<attribute name="VALUE" x="316.23" y="127" size="1.778" layer="96" ratio="15" rot="R90"/>
</instance>
<instance part="GND_43" gate="G$1" x="312.42" y="121.92" smashed="yes"/>
<instance part="GND_44" gate="G$1" x="327.66" y="132.08" smashed="yes"/>
<instance part="R20" gate="G$1" x="327.66" y="177.8" smashed="yes" rot="R270">
<attribute name="NAME" x="329.692" y="182.88" size="1.778" layer="95" ratio="15" rot="R270"/>
<attribute name="VALUE" x="323.85" y="182.88" size="1.778" layer="96" ratio="15" rot="R270"/>
</instance>
<instance part="LED6" gate="G$1" x="327.66" y="162.56" smashed="yes" rot="R270">
<attribute name="NAME" x="331.978" y="165.1" size="1.778" layer="95" ratio="15" rot="R270"/>
<attribute name="VALUE" x="323.596" y="165.1" size="1.778" layer="96" ratio="15" rot="R270"/>
</instance>
<instance part="VBAT_11" gate="G$1" x="327.66" y="187.96" smashed="yes">
<attribute name="VALUE" x="325.628" y="191.262" size="1.778" layer="96" ratio="15"/>
</instance>
<instance part="R23" gate="G$1" x="347.98" y="177.8" smashed="yes" rot="R270">
<attribute name="NAME" x="350.012" y="182.88" size="1.778" layer="95" ratio="15" rot="R270"/>
<attribute name="VALUE" x="344.17" y="182.88" size="1.778" layer="96" ratio="15" rot="R270"/>
</instance>
<instance part="LED9" gate="G$1" x="347.98" y="162.56" smashed="yes" rot="R270">
<attribute name="NAME" x="352.298" y="165.1" size="1.778" layer="95" ratio="15" rot="R270"/>
<attribute name="VALUE" x="343.916" y="165.1" size="1.778" layer="96" ratio="15" rot="R270"/>
</instance>
<instance part="VBAT_12" gate="G$1" x="347.98" y="187.96" smashed="yes">
<attribute name="VALUE" x="345.948" y="191.262" size="1.778" layer="96" ratio="15"/>
</instance>
<instance part="Q7" gate="G$1" x="325.12" y="45.72" smashed="yes">
<attribute name="NAME" x="330.2" y="46.99" size="1.778" layer="95" ratio="15"/>
<attribute name="VALUE" x="330.2" y="44.45" size="1.778" layer="96" ratio="15"/>
</instance>
<instance part="R25" gate="G$1" x="312.42" y="35.56" smashed="yes" rot="R90">
<attribute name="NAME" x="310.388" y="30.48" size="1.778" layer="95" ratio="15" rot="R90"/>
<attribute name="VALUE" x="316.23" y="30.48" size="1.778" layer="96" ratio="15" rot="R90"/>
</instance>
<instance part="GND_45" gate="G$1" x="312.42" y="25.4" smashed="yes"/>
<instance part="GND_46" gate="G$1" x="327.66" y="35.56" smashed="yes"/>
<instance part="R21" gate="G$1" x="327.66" y="81.28" smashed="yes" rot="R270">
<attribute name="NAME" x="329.692" y="86.36" size="1.778" layer="95" ratio="15" rot="R270"/>
<attribute name="VALUE" x="323.85" y="86.36" size="1.778" layer="96" ratio="15" rot="R270"/>
</instance>
<instance part="LED7" gate="G$1" x="327.66" y="66.04" smashed="yes" rot="R270">
<attribute name="NAME" x="331.978" y="68.58" size="1.778" layer="95" ratio="15" rot="R270"/>
<attribute name="VALUE" x="323.596" y="68.58" size="1.778" layer="96" ratio="15" rot="R270"/>
</instance>
<instance part="VBAT_13" gate="G$1" x="327.66" y="91.44" smashed="yes">
<attribute name="VALUE" x="325.628" y="94.742" size="1.778" layer="96" ratio="15"/>
</instance>
<instance part="R22" gate="G$1" x="347.98" y="81.28" smashed="yes" rot="R270">
<attribute name="NAME" x="350.012" y="86.36" size="1.778" layer="95" ratio="15" rot="R270"/>
<attribute name="VALUE" x="344.17" y="86.36" size="1.778" layer="96" ratio="15" rot="R270"/>
</instance>
<instance part="LED8" gate="G$1" x="347.98" y="66.04" smashed="yes" rot="R270">
<attribute name="NAME" x="352.298" y="68.58" size="1.778" layer="95" ratio="15" rot="R270"/>
<attribute name="VALUE" x="343.916" y="68.58" size="1.778" layer="96" ratio="15" rot="R270"/>
</instance>
<instance part="VBAT_14" gate="G$1" x="347.98" y="91.44" smashed="yes">
<attribute name="VALUE" x="345.948" y="94.742" size="1.778" layer="96" ratio="15"/>
</instance>
</instances>
<busses>
</busses>
<nets>
<net name="M4_G" class="0">
<segment>
<wire x1="48.26" y1="144.78" x2="48.26" y2="147.32" width="0.1524" layer="91"/>
<wire x1="48.26" y1="147.32" x2="55.88" y2="147.32" width="0.1524" layer="91"/>
<wire x1="48.26" y1="147.32" x2="33.02" y2="147.32" width="0.1524" layer="91"/>
<junction x="48.26" y="147.32"/>
<label x="34.29" y="147.828" size="1.778" layer="95"/>
<pinref part="Q4" gate="G$1" pin="G"/>
<pinref part="R4" gate="G$1" pin="2"/>
</segment>
</net>
<net name="GND" class="0">
<segment>
<wire x1="48.26" y1="129.54" x2="48.26" y2="127" width="0.1524" layer="91"/>
<pinref part="GND_28" gate="G$1" pin="GND"/>
<pinref part="R4" gate="G$1" pin="1"/>
</segment>
<segment>
<wire x1="63.5" y1="139.7" x2="63.5" y2="137.16" width="0.1524" layer="91"/>
<pinref part="GND_29" gate="G$1" pin="GND"/>
<pinref part="Q4" gate="G$1" pin="S"/>
</segment>
<segment>
<wire x1="119.38" y1="167.64" x2="119.38" y2="165.1" width="0.1524" layer="91"/>
<pinref part="GND_30" gate="G$1" pin="GND"/>
<pinref part="C8" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="180.34" y1="129.54" x2="180.34" y2="127" width="0.1524" layer="91"/>
<pinref part="GND_31" gate="G$1" pin="GND"/>
<pinref part="R1" gate="G$1" pin="1"/>
</segment>
<segment>
<wire x1="195.58" y1="139.7" x2="195.58" y2="137.16" width="0.1524" layer="91"/>
<pinref part="GND_32" gate="G$1" pin="GND"/>
<pinref part="Q1" gate="G$1" pin="S"/>
</segment>
<segment>
<wire x1="251.46" y1="167.64" x2="251.46" y2="165.1" width="0.1524" layer="91"/>
<pinref part="GND_33" gate="G$1" pin="GND"/>
<pinref part="C5" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="48.26" y1="33.02" x2="48.26" y2="30.48" width="0.1524" layer="91"/>
<pinref part="GND_34" gate="G$1" pin="GND"/>
<pinref part="R3" gate="G$1" pin="1"/>
</segment>
<segment>
<wire x1="63.5" y1="43.18" x2="63.5" y2="40.64" width="0.1524" layer="91"/>
<pinref part="GND_35" gate="G$1" pin="GND"/>
<pinref part="Q3" gate="G$1" pin="S"/>
</segment>
<segment>
<wire x1="119.38" y1="71.12" x2="119.38" y2="68.58" width="0.1524" layer="91"/>
<pinref part="GND_36" gate="G$1" pin="GND"/>
<pinref part="C7" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="180.34" y1="33.02" x2="180.34" y2="30.48" width="0.1524" layer="91"/>
<pinref part="GND_37" gate="G$1" pin="GND"/>
<pinref part="R2" gate="G$1" pin="1"/>
</segment>
<segment>
<wire x1="195.58" y1="43.18" x2="195.58" y2="40.64" width="0.1524" layer="91"/>
<pinref part="GND_38" gate="G$1" pin="GND"/>
<pinref part="Q2" gate="G$1" pin="S"/>
</segment>
<segment>
<wire x1="251.46" y1="71.12" x2="251.46" y2="68.58" width="0.1524" layer="91"/>
<pinref part="GND_39" gate="G$1" pin="GND"/>
<pinref part="C6" gate="G$1" pin="2"/>
</segment>
<segment>
<pinref part="R24" gate="G$1" pin="1"/>
<wire x1="312.42" y1="124.46" x2="312.42" y2="121.92" width="0.1524" layer="91"/>
<pinref part="GND_43" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="Q6" gate="G$1" pin="S"/>
<wire x1="327.66" y1="134.62" x2="327.66" y2="132.08" width="0.1524" layer="91"/>
<pinref part="GND_44" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="R25" gate="G$1" pin="1"/>
<wire x1="312.42" y1="27.94" x2="312.42" y2="25.4" width="0.1524" layer="91"/>
<pinref part="GND_45" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="Q7" gate="G$1" pin="S"/>
<wire x1="327.66" y1="38.1" x2="327.66" y2="35.56" width="0.1524" layer="91"/>
<pinref part="GND_46" gate="G$1" pin="GND"/>
</segment>
</net>
<net name="M4_D" class="0">
<segment>
<wire x1="93.98" y1="162.56" x2="93.98" y2="160.02" width="0.1524" layer="91"/>
<wire x1="78.74" y1="165.1" x2="78.74" y2="160.02" width="0.1524" layer="91"/>
<wire x1="63.5" y1="165.1" x2="63.5" y2="160.02" width="0.1524" layer="91"/>
<wire x1="63.5" y1="154.94" x2="63.5" y2="160.02" width="0.1524" layer="91"/>
<wire x1="63.5" y1="160.02" x2="78.74" y2="160.02" width="0.1524" layer="91"/>
<junction x="63.5" y="160.02"/>
<wire x1="78.74" y1="160.02" x2="93.98" y2="160.02" width="0.1524" layer="91"/>
<junction x="78.74" y="160.02"/>
<pinref part="Q4" gate="G$1" pin="D"/>
<pinref part="D4" gate="G$1" pin="A"/>
<pinref part="C4" gate="G$1" pin="2"/>
<pinref part="M4" gate="G$1" pin="-"/>
</segment>
</net>
<net name="VBAT" class="0">
<segment>
<wire x1="119.38" y1="177.8" x2="119.38" y2="182.88" width="0.1524" layer="91"/>
<wire x1="93.98" y1="177.8" x2="93.98" y2="182.88" width="0.1524" layer="91"/>
<wire x1="78.74" y1="175.26" x2="78.74" y2="182.88" width="0.1524" layer="91"/>
<wire x1="63.5" y1="175.26" x2="63.5" y2="182.88" width="0.1524" layer="91"/>
<wire x1="63.5" y1="182.88" x2="78.74" y2="182.88" width="0.1524" layer="91"/>
<wire x1="78.74" y1="182.88" x2="93.98" y2="182.88" width="0.1524" layer="91"/>
<junction x="78.74" y="182.88"/>
<wire x1="93.98" y1="182.88" x2="119.38" y2="182.88" width="0.1524" layer="91"/>
<junction x="93.98" y="182.88"/>
<wire x1="63.5" y1="182.88" x2="63.5" y2="185.42" width="0.1524" layer="91"/>
<junction x="63.5" y="182.88"/>
<pinref part="D4" gate="G$1" pin="K"/>
<pinref part="C4" gate="G$1" pin="1"/>
<pinref part="VBAT_5" gate="G$1" pin="VBAT"/>
<pinref part="C8" gate="G$1" pin="1"/>
<pinref part="M4" gate="G$1" pin="+"/>
</segment>
<segment>
<wire x1="251.46" y1="177.8" x2="251.46" y2="182.88" width="0.1524" layer="91"/>
<wire x1="226.06" y1="177.8" x2="226.06" y2="182.88" width="0.1524" layer="91"/>
<wire x1="210.82" y1="175.26" x2="210.82" y2="182.88" width="0.1524" layer="91"/>
<wire x1="195.58" y1="175.26" x2="195.58" y2="182.88" width="0.1524" layer="91"/>
<wire x1="195.58" y1="182.88" x2="210.82" y2="182.88" width="0.1524" layer="91"/>
<wire x1="210.82" y1="182.88" x2="226.06" y2="182.88" width="0.1524" layer="91"/>
<junction x="210.82" y="182.88"/>
<wire x1="226.06" y1="182.88" x2="251.46" y2="182.88" width="0.1524" layer="91"/>
<junction x="226.06" y="182.88"/>
<wire x1="195.58" y1="182.88" x2="195.58" y2="185.42" width="0.1524" layer="91"/>
<junction x="195.58" y="182.88"/>
<pinref part="D1" gate="G$1" pin="K"/>
<pinref part="C1" gate="G$1" pin="1"/>
<pinref part="VBAT_6" gate="G$1" pin="VBAT"/>
<pinref part="C5" gate="G$1" pin="1"/>
<pinref part="M1" gate="G$1" pin="+"/>
</segment>
<segment>
<wire x1="119.38" y1="81.28" x2="119.38" y2="86.36" width="0.1524" layer="91"/>
<wire x1="93.98" y1="81.28" x2="93.98" y2="86.36" width="0.1524" layer="91"/>
<wire x1="78.74" y1="78.74" x2="78.74" y2="86.36" width="0.1524" layer="91"/>
<wire x1="63.5" y1="78.74" x2="63.5" y2="86.36" width="0.1524" layer="91"/>
<wire x1="63.5" y1="86.36" x2="78.74" y2="86.36" width="0.1524" layer="91"/>
<wire x1="78.74" y1="86.36" x2="93.98" y2="86.36" width="0.1524" layer="91"/>
<junction x="78.74" y="86.36"/>
<wire x1="93.98" y1="86.36" x2="119.38" y2="86.36" width="0.1524" layer="91"/>
<junction x="93.98" y="86.36"/>
<wire x1="63.5" y1="86.36" x2="63.5" y2="88.9" width="0.1524" layer="91"/>
<junction x="63.5" y="86.36"/>
<pinref part="D3" gate="G$1" pin="K"/>
<pinref part="C3" gate="G$1" pin="1"/>
<pinref part="VBAT_7" gate="G$1" pin="VBAT"/>
<pinref part="C7" gate="G$1" pin="1"/>
<pinref part="M3" gate="G$1" pin="+"/>
</segment>
<segment>
<wire x1="251.46" y1="81.28" x2="251.46" y2="86.36" width="0.1524" layer="91"/>
<wire x1="226.06" y1="81.28" x2="226.06" y2="86.36" width="0.1524" layer="91"/>
<wire x1="210.82" y1="78.74" x2="210.82" y2="86.36" width="0.1524" layer="91"/>
<wire x1="195.58" y1="78.74" x2="195.58" y2="86.36" width="0.1524" layer="91"/>
<wire x1="195.58" y1="86.36" x2="210.82" y2="86.36" width="0.1524" layer="91"/>
<wire x1="210.82" y1="86.36" x2="226.06" y2="86.36" width="0.1524" layer="91"/>
<junction x="210.82" y="86.36"/>
<wire x1="226.06" y1="86.36" x2="251.46" y2="86.36" width="0.1524" layer="91"/>
<junction x="226.06" y="86.36"/>
<wire x1="195.58" y1="86.36" x2="195.58" y2="88.9" width="0.1524" layer="91"/>
<junction x="195.58" y="86.36"/>
<pinref part="D2" gate="G$1" pin="K"/>
<pinref part="C2" gate="G$1" pin="1"/>
<pinref part="VBAT_8" gate="G$1" pin="VBAT"/>
<pinref part="C6" gate="G$1" pin="1"/>
<pinref part="M2" gate="G$1" pin="+"/>
</segment>
<segment>
<pinref part="R20" gate="G$1" pin="1"/>
<wire x1="327.66" y1="185.42" x2="327.66" y2="187.96" width="0.1524" layer="91"/>
<pinref part="VBAT_11" gate="G$1" pin="VBAT"/>
</segment>
<segment>
<pinref part="R23" gate="G$1" pin="1"/>
<wire x1="347.98" y1="185.42" x2="347.98" y2="187.96" width="0.1524" layer="91"/>
<pinref part="VBAT_12" gate="G$1" pin="VBAT"/>
</segment>
<segment>
<pinref part="R21" gate="G$1" pin="1"/>
<wire x1="327.66" y1="88.9" x2="327.66" y2="91.44" width="0.1524" layer="91"/>
<pinref part="VBAT_13" gate="G$1" pin="VBAT"/>
</segment>
<segment>
<pinref part="R22" gate="G$1" pin="1"/>
<wire x1="347.98" y1="88.9" x2="347.98" y2="91.44" width="0.1524" layer="91"/>
<pinref part="VBAT_14" gate="G$1" pin="VBAT"/>
</segment>
</net>
<net name="M1_G" class="0">
<segment>
<wire x1="180.34" y1="144.78" x2="180.34" y2="147.32" width="0.1524" layer="91"/>
<wire x1="180.34" y1="147.32" x2="187.96" y2="147.32" width="0.1524" layer="91"/>
<wire x1="180.34" y1="147.32" x2="165.1" y2="147.32" width="0.1524" layer="91"/>
<junction x="180.34" y="147.32"/>
<label x="166.37" y="147.828" size="1.778" layer="95"/>
<pinref part="Q1" gate="G$1" pin="G"/>
<pinref part="R1" gate="G$1" pin="2"/>
</segment>
</net>
<net name="M1_D" class="0">
<segment>
<wire x1="226.06" y1="162.56" x2="226.06" y2="160.02" width="0.1524" layer="91"/>
<wire x1="210.82" y1="165.1" x2="210.82" y2="160.02" width="0.1524" layer="91"/>
<wire x1="195.58" y1="165.1" x2="195.58" y2="160.02" width="0.1524" layer="91"/>
<wire x1="195.58" y1="154.94" x2="195.58" y2="160.02" width="0.1524" layer="91"/>
<wire x1="195.58" y1="160.02" x2="210.82" y2="160.02" width="0.1524" layer="91"/>
<junction x="195.58" y="160.02"/>
<wire x1="210.82" y1="160.02" x2="226.06" y2="160.02" width="0.1524" layer="91"/>
<junction x="210.82" y="160.02"/>
<pinref part="Q1" gate="G$1" pin="D"/>
<pinref part="D1" gate="G$1" pin="A"/>
<pinref part="C1" gate="G$1" pin="2"/>
<pinref part="M1" gate="G$1" pin="-"/>
</segment>
</net>
<net name="M3_G" class="0">
<segment>
<wire x1="48.26" y1="48.26" x2="48.26" y2="50.8" width="0.1524" layer="91"/>
<wire x1="48.26" y1="50.8" x2="55.88" y2="50.8" width="0.1524" layer="91"/>
<wire x1="48.26" y1="50.8" x2="33.02" y2="50.8" width="0.1524" layer="91"/>
<junction x="48.26" y="50.8"/>
<label x="34.29" y="51.308" size="1.778" layer="95"/>
<pinref part="Q3" gate="G$1" pin="G"/>
<pinref part="R3" gate="G$1" pin="2"/>
</segment>
</net>
<net name="M3_D" class="0">
<segment>
<wire x1="93.98" y1="66.04" x2="93.98" y2="63.5" width="0.1524" layer="91"/>
<wire x1="78.74" y1="68.58" x2="78.74" y2="63.5" width="0.1524" layer="91"/>
<wire x1="63.5" y1="68.58" x2="63.5" y2="63.5" width="0.1524" layer="91"/>
<wire x1="63.5" y1="58.42" x2="63.5" y2="63.5" width="0.1524" layer="91"/>
<wire x1="63.5" y1="63.5" x2="78.74" y2="63.5" width="0.1524" layer="91"/>
<junction x="63.5" y="63.5"/>
<wire x1="78.74" y1="63.5" x2="93.98" y2="63.5" width="0.1524" layer="91"/>
<junction x="78.74" y="63.5"/>
<pinref part="Q3" gate="G$1" pin="D"/>
<pinref part="D3" gate="G$1" pin="A"/>
<pinref part="C3" gate="G$1" pin="2"/>
<pinref part="M3" gate="G$1" pin="-"/>
</segment>
</net>
<net name="M2_G" class="0">
<segment>
<wire x1="180.34" y1="48.26" x2="180.34" y2="50.8" width="0.1524" layer="91"/>
<wire x1="180.34" y1="50.8" x2="187.96" y2="50.8" width="0.1524" layer="91"/>
<wire x1="180.34" y1="50.8" x2="165.1" y2="50.8" width="0.1524" layer="91"/>
<junction x="180.34" y="50.8"/>
<label x="166.37" y="51.308" size="1.778" layer="95"/>
<pinref part="Q2" gate="G$1" pin="G"/>
<pinref part="R2" gate="G$1" pin="2"/>
</segment>
</net>
<net name="M2_D" class="0">
<segment>
<wire x1="226.06" y1="66.04" x2="226.06" y2="63.5" width="0.1524" layer="91"/>
<wire x1="210.82" y1="68.58" x2="210.82" y2="63.5" width="0.1524" layer="91"/>
<wire x1="195.58" y1="68.58" x2="195.58" y2="63.5" width="0.1524" layer="91"/>
<wire x1="195.58" y1="58.42" x2="195.58" y2="63.5" width="0.1524" layer="91"/>
<wire x1="195.58" y1="63.5" x2="210.82" y2="63.5" width="0.1524" layer="91"/>
<junction x="195.58" y="63.5"/>
<wire x1="210.82" y1="63.5" x2="226.06" y2="63.5" width="0.1524" layer="91"/>
<junction x="210.82" y="63.5"/>
<pinref part="Q2" gate="G$1" pin="D"/>
<pinref part="D2" gate="G$1" pin="A"/>
<pinref part="C2" gate="G$1" pin="2"/>
<pinref part="M2" gate="G$1" pin="-"/>
</segment>
</net>
<net name="LICHT_V_G" class="0">
<segment>
<pinref part="R24" gate="G$1" pin="2"/>
<wire x1="312.42" y1="139.7" x2="312.42" y2="142.24" width="0.1524" layer="91"/>
<wire x1="312.42" y1="142.24" x2="320.04" y2="142.24" width="0.1524" layer="91"/>
<pinref part="Q6" gate="G$1" pin="G"/>
<wire x1="312.42" y1="142.24" x2="294.64" y2="142.24" width="0.1524" layer="91"/>
<junction x="312.42" y="142.24"/>
<label x="295.91" y="142.748" size="1.778" layer="95"/>
</segment>
</net>
<net name="LED6_A" class="0">
<segment>
<pinref part="R20" gate="G$1" pin="2"/>
<wire x1="327.66" y1="170.18" x2="327.66" y2="167.64" width="0.1524" layer="91"/>
<pinref part="LED6" gate="G$1" pin="A"/>
</segment>
</net>
<net name="LICHT_V" class="0">
<segment>
<pinref part="LED6" gate="G$1" pin="K"/>
<wire x1="327.66" y1="157.48" x2="327.66" y2="153.67" width="0.1524" layer="91"/>
<pinref part="Q6" gate="G$1" pin="D"/>
<wire x1="327.66" y1="153.67" x2="327.66" y2="149.86" width="0.1524" layer="91"/>
<junction x="327.66" y="153.67"/>
<wire x1="327.66" y1="153.67" x2="347.98" y2="153.67" width="0.1524" layer="91"/>
<pinref part="LED9" gate="G$1" pin="K"/>
<wire x1="347.98" y1="157.48" x2="347.98" y2="153.67" width="0.1524" layer="91"/>
<wire x1="347.98" y1="153.67" x2="363.22" y2="153.67" width="0.1524" layer="91"/>
<junction x="347.98" y="153.67"/>
<label x="349.25" y="154.178" size="1.778" layer="95"/>
</segment>
</net>
<net name="LED9_A" class="0">
<segment>
<pinref part="R23" gate="G$1" pin="2"/>
<wire x1="347.98" y1="170.18" x2="347.98" y2="167.64" width="0.1524" layer="91"/>
<pinref part="LED9" gate="G$1" pin="A"/>
</segment>
</net>
<net name="LICHT_H_G" class="0">
<segment>
<pinref part="R25" gate="G$1" pin="2"/>
<wire x1="312.42" y1="43.18" x2="312.42" y2="45.72" width="0.1524" layer="91"/>
<wire x1="312.42" y1="45.72" x2="320.04" y2="45.72" width="0.1524" layer="91"/>
<pinref part="Q7" gate="G$1" pin="G"/>
<wire x1="312.42" y1="45.72" x2="294.64" y2="45.72" width="0.1524" layer="91"/>
<junction x="312.42" y="45.72"/>
<label x="295.91" y="46.228" size="1.778" layer="95"/>
</segment>
</net>
<net name="LED7_A" class="0">
<segment>
<pinref part="R21" gate="G$1" pin="2"/>
<wire x1="327.66" y1="73.66" x2="327.66" y2="71.12" width="0.1524" layer="91"/>
<pinref part="LED7" gate="G$1" pin="A"/>
</segment>
</net>
<net name="LICHT_H" class="0">
<segment>
<pinref part="LED7" gate="G$1" pin="K"/>
<wire x1="327.66" y1="60.96" x2="327.66" y2="57.15" width="0.1524" layer="91"/>
<pinref part="Q7" gate="G$1" pin="D"/>
<wire x1="327.66" y1="57.15" x2="327.66" y2="53.34" width="0.1524" layer="91"/>
<junction x="327.66" y="57.15"/>
<wire x1="327.66" y1="57.15" x2="347.98" y2="57.15" width="0.1524" layer="91"/>
<pinref part="LED8" gate="G$1" pin="K"/>
<wire x1="347.98" y1="60.96" x2="347.98" y2="57.15" width="0.1524" layer="91"/>
<wire x1="347.98" y1="57.15" x2="363.22" y2="57.15" width="0.1524" layer="91"/>
<junction x="347.98" y="57.15"/>
<label x="349.25" y="57.658" size="1.778" layer="95"/>
</segment>
</net>
<net name="LED8_A" class="0">
<segment>
<pinref part="R22" gate="G$1" pin="2"/>
<wire x1="347.98" y1="73.66" x2="347.98" y2="71.12" width="0.1524" layer="91"/>
<pinref part="LED8" gate="G$1" pin="A"/>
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
Since Version 8.3, EAGLE supports the association of 3D packages
with devices in libraries, schematics, and board files. Those 3D
packages will not be understood (or retained) with this version.
</note>
</compatibility>
</eagle>
