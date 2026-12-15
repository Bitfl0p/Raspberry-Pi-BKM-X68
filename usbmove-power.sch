EESchema Schematic File Version 4
EELAYER 30 0
EELAYER END
$Descr A3 16535 11693
encoding utf-8
Sheet 7 7
Title "BKM-68X Alternative derivative"
Date "2026-10-03"
Rev "D+pi"
Comp "L33T TEK"
Comment1 "Derivative. CERN-OHL-W. Additions are not Martin Hejnfelt's."
Comment2 ""
Comment3 ""
Comment4 ""
$EndDescr
$Comp
L pi-additions:USB_C_Inlet J25
U 1 1 61B30001
P 1950 1850
F 0 "J25" H 1950 1270 50  0000 C CNN
F 1 "USB4105" H 1950 2380 50  0000 C CNN
F 2 "Connector_USB:USB_C_Receptacle_GCT_USB4105-xx-A_16P_TopMnt_Horizontal" H 1950 1850 50  0001 C CNN
F 3 "" H 1950 1850 50  0001 C CNN
F 4 "USB4105-GF-A" H 1950 1850 50  0001 C CNN "MPN"
F 5 "GCT" H 1950 1850 50  0001 C CNN "Manufacturer"
F 6 "C3020560" H 1950 1850 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 1950 1850 50  0001 C CNN "Kit"
	1    1950 1850
	1    0    0    -1  
$EndComp
$Comp
L usbmove:STUSB4500 U24
U 1 1 6A2AC333
P 2200 3650
F 0 "U24" H 2200 2870 50  0000 C CNN
F 1 "STUSB4500QTR" H 2200 4430 50  0000 C CNN
F 2 "QFN-24-1EP_4x4mm_P0.5mm_EP2.70x2.70mm" H 2200 3650 50  0001 C CNN
F 3 "" H 2200 3650 50  0001 C CNN
F 4 "usbmove" H 2200 3650 50  0001 C CNN "Kit"
	1    2200 3650
	1    0    0    -1  
$EndComp
$Comp
L usbmove:AO4407C Q2
U 1 1 6A584171
P 1900 5250
F 0 "Q2" H 1900 4920 50  0000 C CNN
F 1 "AO4407C" H 1900 5580 50  0000 C CNN
F 2 "Package_SO:SOIC-8_3.9x4.9mm_P1.27mm" H 1900 5250 50  0001 C CNN
F 3 "" H 1900 5250 50  0001 C CNN
F 4 "usbmove" H 1900 5250 50  0001 C CNN "Kit"
	1    1900 5250
	1    0    0    -1  
$EndComp
$Comp
L usbmove:MMBT3906 Q4
U 1 1 6A529DBC
P 1850 6300
F 0 "Q4" H 1850 6070 50  0000 C CNN
F 1 "MMBT3906" H 1850 6530 50  0000 C CNN
F 2 "Package_TO_SOT_SMD:SOT-23_Handsoldering" H 1850 6300 50  0001 C CNN
F 3 "" H 1850 6300 50  0001 C CNN
F 4 "usbmove" H 1850 6300 50  0001 C CNN "Kit"
	1    1850 6300
	1    0    0    -1  
$EndComp
$Comp
L usbmove:TLV431 U25
U 1 1 6ACDF3BB
P 1850 7250
F 0 "U25" H 1850 7020 50  0000 C CNN
F 1 "TLV431CSN1T1G" H 1850 7480 50  0000 C CNN
F 2 "Package_TO_SOT_SMD:SOT-23_Handsoldering" H 1850 7250 50  0001 C CNN
F 3 "" H 1850 7250 50  0001 C CNN
F 4 "usbmove" H 1850 7250 50  0001 C CNN "Kit"
	1    1850 7250
	1    0    0    -1  
$EndComp
$Comp
L usbmove:D D15
U 1 1 6AEAFF93
P 5750 1450
F 0 "D15" H 5750 1270 50  0000 C CNN
F 1 "1N4148W" H 5750 1630 50  0000 C CNN
F 2 "Diode_SMD:D_SOD-123" H 5750 1450 50  0001 C CNN
F 3 "" H 5750 1450 50  0001 C CNN
F 4 "usbmove" H 5750 1450 50  0001 C CNN "Kit"
	1    5750 1450
	1    0    0    -1  
$EndComp
$Comp
L usbmove:D D16
U 1 1 6AE15725
P 5750 2300
F 0 "D16" H 5750 2120 50  0000 C CNN
F 1 "1N4148W" H 5750 2480 50  0000 C CNN
F 2 "Diode_SMD:D_SOD-123" H 5750 2300 50  0001 C CNN
F 3 "" H 5750 2300 50  0001 C CNN
F 4 "usbmove" H 5750 2300 50  0001 C CNN "Kit"
	1    5750 2300
	1    0    0    -1  
$EndComp
$Comp
L usbmove:Conn_01x04 J33
U 1 1 6AEE4EE4
P 5650 3300
F 0 "J33" H 5650 2970 50  0000 C CNN
F 1 "PD_I2C" H 5650 3630 50  0000 C CNN
F 2 "Connector_PinHeader_2.54mm:PinHeader_1x04_P2.54mm_Vertical" H 5650 3300 50  0001 C CNN
F 3 "" H 5650 3300 50  0001 C CNN
F 4 "usbmove" H 5650 3300 50  0001 C CNN "Kit"
	1    5650 3300
	1    0    0    -1  
$EndComp
$Comp
L usbmove:Conn_01x02 J34
U 1 1 6AEA88A5
P 5650 4350
F 0 "J34" H 5650 4120 50  0000 C CNN
F 1 "B2P-VH" H 5650 4580 50  0000 C CNN
F 2 "Connector_JST:JST_VH_B2P-VH_1x02_P3.96mm_Vertical" H 5650 4350 50  0001 C CNN
F 3 "" H 5650 4350 50  0001 C CNN
F 4 "usbmove" H 5650 4350 50  0001 C CNN "Kit"
	1    5650 4350
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:C C102
U 1 1 6A82D81E
P 5650 5250
F 0 "C102" H 5650 5070 50  0000 C CNN
F 1 "1uF" H 5650 5430 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric_Pad1.18x1.45mm_HandSolder" H 5650 5250 50  0001 C CNN
F 3 "" H 5650 5250 50  0001 C CNN
F 4 "usbmove" H 5650 5250 50  0001 C CNN "Kit"
	1    5650 5250
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:C C103
U 1 1 6A7CC2B2
P 5650 6100
F 0 "C103" H 5650 5920 50  0000 C CNN
F 1 "1uF" H 5650 6280 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric_Pad1.18x1.45mm_HandSolder" H 5650 6100 50  0001 C CNN
F 3 "" H 5650 6100 50  0001 C CNN
F 4 "usbmove" H 5650 6100 50  0001 C CNN "Kit"
	1    5650 6100
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:C C104
U 1 1 6A6033F2
P 5650 6950
F 0 "C104" H 5650 6770 50  0000 C CNN
F 1 "0.1uF" H 5650 7130 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric_Pad1.18x1.45mm_HandSolder" H 5650 6950 50  0001 C CNN
F 3 "" H 5650 6950 50  0001 C CNN
F 4 "usbmove" H 5650 6950 50  0001 C CNN "Kit"
	1    5650 6950
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:C C105
U 1 1 6ABDBB70
P 8750 1450
F 0 "C105" H 8750 1270 50  0000 C CNN
F 1 "4.7uF" H 8750 1630 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric_Pad1.18x1.45mm_HandSolder" H 8750 1450 50  0001 C CNN
F 3 "" H 8750 1450 50  0001 C CNN
F 4 "usbmove" H 8750 1450 50  0001 C CNN "Kit"
	1    8750 1450
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R98
U 1 1 6AFB1A15
P 8750 2300
F 0 "R98" H 8750 2120 50  0000 C CNN
F 1 "1k" H 8750 2480 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 8750 2300 50  0001 C CNN
F 3 "" H 8750 2300 50  0001 C CNN
F 4 "usbmove" H 8750 2300 50  0001 C CNN "Kit"
	1    8750 2300
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R99
U 1 1 6A6F7D4A
P 8750 3150
F 0 "R99" H 8750 2970 50  0000 C CNN
F 1 "470R" H 8750 3330 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 8750 3150 50  0001 C CNN
F 3 "" H 8750 3150 50  0001 C CNN
F 4 "usbmove" H 8750 3150 50  0001 C CNN "Kit"
	1    8750 3150
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R100
U 1 1 6A6EEB4E
P 8750 4000
F 0 "R100" H 8750 3820 50  0000 C CNN
F 1 "10k" H 8750 4180 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 8750 4000 50  0001 C CNN
F 3 "" H 8750 4000 50  0001 C CNN
F 4 "usbmove" H 8750 4000 50  0001 C CNN "Kit"
	1    8750 4000
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R101
U 1 1 6AC5E182
P 8750 4850
F 0 "R101" H 8750 4670 50  0000 C CNN
F 1 "4.7k" H 8750 5030 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 8750 4850 50  0001 C CNN
F 3 "" H 8750 4850 50  0001 C CNN
F 4 "usbmove" H 8750 4850 50  0001 C CNN "Kit"
	1    8750 4850
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R102
U 1 1 6A2E72EA
P 8750 5700
F 0 "R102" H 8750 5520 50  0000 C CNN
F 1 "4.7k" H 8750 5880 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 8750 5700 50  0001 C CNN
F 3 "" H 8750 5700 50  0001 C CNN
F 4 "usbmove" H 8750 5700 50  0001 C CNN "Kit"
	1    8750 5700
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R103
U 1 1 6A2CC35E
P 8750 6550
F 0 "R103" H 8750 6370 50  0000 C CNN
F 1 "10k" H 8750 6730 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 8750 6550 50  0001 C CNN
F 3 "" H 8750 6550 50  0001 C CNN
F 4 "usbmove" H 8750 6550 50  0001 C CNN "Kit"
	1    8750 6550
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R104
U 1 1 6AE5AA36
P 11650 1450
F 0 "R104" H 11650 1270 50  0000 C CNN
F 1 "100k" H 11650 1630 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 11650 1450 50  0001 C CNN
F 3 "" H 11650 1450 50  0001 C CNN
F 4 "usbmove" H 11650 1450 50  0001 C CNN "Kit"
	1    11650 1450
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R105
U 1 1 6A9AA135
P 11650 2300
F 0 "R105" H 11650 2120 50  0000 C CNN
F 1 "75k" H 11650 2480 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 11650 2300 50  0001 C CNN
F 3 "" H 11650 2300 50  0001 C CNN
F 4 "usbmove" H 11650 2300 50  0001 C CNN "Kit"
	1    11650 2300
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R106
U 1 1 6AC5B11C
P 11650 3150
F 0 "R106" H 11650 2970 50  0000 C CNN
F 1 "4.7k" H 11650 3330 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 11650 3150 50  0001 C CNN
F 3 "" H 11650 3150 50  0001 C CNN
F 4 "usbmove" H 11650 3150 50  0001 C CNN "Kit"
	1    11650 3150
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R107
U 1 1 6AB2B70F
P 11650 4000
F 0 "R107" H 11650 3820 50  0000 C CNN
F 1 "100k" H 11650 4180 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 11650 4000 50  0001 C CNN
F 3 "" H 11650 4000 50  0001 C CNN
F 4 "usbmove" H 11650 4000 50  0001 C CNN "Kit"
	1    11650 4000
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R108
U 1 1 6AC06D52
P 11650 4850
F 0 "R108" H 11650 4670 50  0000 C CNN
F 1 "20k" H 11650 5030 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 11650 4850 50  0001 C CNN
F 3 "" H 11650 4850 50  0001 C CNN
F 4 "usbmove" H 11650 4850 50  0001 C CNN "Kit"
	1    11650 4850
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R109
U 1 1 6ADD295D
P 11650 5700
F 0 "R109" H 11650 5520 50  0000 C CNN
F 1 "430k" H 11650 5880 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 11650 5700 50  0001 C CNN
F 3 "" H 11650 5700 50  0001 C CNN
F 4 "usbmove" H 11650 5700 50  0001 C CNN "Kit"
	1    11650 5700
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R110
U 1 1 6A58C9EF
P 11650 6550
F 0 "R110" H 11650 6370 50  0000 C CNN
F 1 "100k" H 11650 6730 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 11650 6550 50  0001 C CNN
F 3 "" H 11650 6550 50  0001 C CNN
F 4 "usbmove" H 11650 6550 50  0001 C CNN "Kit"
	1    11650 6550
	1    0    0    -1  
$EndComp
Text GLabel 1500 1550 0    40   BiDi ~ 0
PI_GND
Text GLabel 1500 1650 0    40   BiDi ~ 0
J25_VBUS
Text GLabel 1500 1750 0    40   BiDi ~ 0
J25_CC1
NoConn ~ 1500 1850
NoConn ~ 1500 1950
NoConn ~ 1500 2050
Text GLabel 1500 2150 0    40   BiDi ~ 0
J25_VBUS
Text GLabel 1500 2250 0    40   BiDi ~ 0
PI_GND
Text GLabel 2400 1550 2    40   BiDi ~ 0
PI_GND
Text GLabel 2400 1650 2    40   BiDi ~ 0
J25_VBUS
NoConn ~ 2400 1750
NoConn ~ 2400 1850
NoConn ~ 2400 1950
Text GLabel 2400 2050 2    40   BiDi ~ 0
J25_CC2
Text GLabel 2400 2150 2    40   BiDi ~ 0
J25_VBUS
Text GLabel 2400 2250 2    40   BiDi ~ 0
PI_GND
Text GLabel 1950 1350 1    40   BiDi ~ 0
PI_GND
Text GLabel 1500 3050 0    40   BiDi ~ 0
J25_CC1
Text GLabel 1500 3150 0    40   BiDi ~ 0
J25_CC1
NoConn ~ 1500 3250
Text GLabel 1500 3350 0    40   BiDi ~ 0
J25_CC2
Text GLabel 1500 3450 0    40   BiDi ~ 0
J25_CC2
Text GLabel 1500 3550 0    40   BiDi ~ 0
STUSB_RESET
Text GLabel 1500 3650 0    40   BiDi ~ 0
STUSB_SCL
Text GLabel 1500 3750 0    40   BiDi ~ 0
STUSB_SDA
Text GLabel 1500 3850 0    40   BiDi ~ 0
STUSB_DISCH
Text GLabel 1500 3950 0    40   BiDi ~ 0
PI_GND
NoConn ~ 1500 4050
Text GLabel 1500 4150 0    40   BiDi ~ 0
PI_GND
Text GLabel 1500 4250 0    40   BiDi ~ 0
PI_GND
Text GLabel 2900 3050 2    40   BiDi ~ 0
J25_VBUS
Text GLabel 2900 3150 2    40   BiDi ~ 0
STUSB_VREG_2V7
Text GLabel 2900 3250 2    40   BiDi ~ 0
STUSB_VREG_1V2
Text GLabel 2900 3350 2    40   BiDi ~ 0
PI_GND
Text GLabel 2900 3450 2    40   BiDi ~ 0
STUSB_VBUS_SENSE
Text GLabel 2900 3550 2    40   BiDi ~ 0
VBUS_EN_SNK
NoConn ~ 2900 3650
NoConn ~ 2900 3750
NoConn ~ 2900 3850
NoConn ~ 2900 3950
NoConn ~ 2900 4050
Text GLabel 2900 4150 2    40   BiDi ~ 0
PI_GND
Text GLabel 1500 5100 0    40   BiDi ~ 0
J25_VBUS
Text GLabel 1500 5200 0    40   BiDi ~ 0
J25_VBUS
Text GLabel 1500 5300 0    40   BiDi ~ 0
J25_VBUS
Text GLabel 1500 5400 0    40   BiDi ~ 0
VBUS_GATE
Text GLabel 2300 5100 2    40   BiDi ~ 0
PI_5V
Text GLabel 2300 5200 2    40   BiDi ~ 0
PI_5V
Text GLabel 2300 5300 2    40   BiDi ~ 0
PI_5V
Text GLabel 2300 5400 2    40   BiDi ~ 0
PI_5V
Text GLabel 1500 6250 0    40   BiDi ~ 0
OVP_PBASE
Text GLabel 2200 6250 2    40   BiDi ~ 0
J25_VBUS
Text GLabel 2200 6350 2    40   BiDi ~ 0
OVP_CLAMP
Text GLabel 1500 7200 0    40   BiDi ~ 0
OVP_REF
Text GLabel 2200 7200 2    40   BiDi ~ 0
OVP_COL
Text GLabel 2200 7300 2    40   BiDi ~ 0
PI_GND
Text GLabel 5500 1450 0    40   BiDi ~ 0
OVP_CLAMP
Text GLabel 6000 1450 2    40   BiDi ~ 0
OVP_HYST
Text GLabel 5500 2300 0    40   BiDi ~ 0
OVP_CLAMP
Text GLabel 6000 2300 2    40   BiDi ~ 0
VBUS_GATE
Text GLabel 5400 3150 0    40   BiDi ~ 0
PI_GND
Text GLabel 5400 3250 0    40   BiDi ~ 0
STUSB_3V3
Text GLabel 5400 3350 0    40   BiDi ~ 0
STUSB_SCL
Text GLabel 5400 3450 0    40   BiDi ~ 0
STUSB_SDA
Text GLabel 5400 4300 0    40   BiDi ~ 0
PI_5V
Text GLabel 5400 4400 0    40   BiDi ~ 0
PI_GND
Text GLabel 5500 5250 0    40   BiDi ~ 0
STUSB_VREG_2V7
Text GLabel 5800 5250 2    40   BiDi ~ 0
PI_GND
Text GLabel 5500 6100 0    40   BiDi ~ 0
STUSB_VREG_1V2
Text GLabel 5800 6100 2    40   BiDi ~ 0
PI_GND
Text GLabel 5500 6950 0    40   BiDi ~ 0
J25_VBUS
Text GLabel 5800 6950 2    40   BiDi ~ 0
PI_GND
Text GLabel 8600 1450 0    40   BiDi ~ 0
J25_VBUS
Text GLabel 8900 1450 2    40   BiDi ~ 0
PI_GND
Text GLabel 8600 2300 0    40   BiDi ~ 0
STUSB_VBUS_SENSE
Text GLabel 8900 2300 2    40   BiDi ~ 0
J25_VBUS
Text GLabel 8600 3150 0    40   BiDi ~ 0
STUSB_DISCH
Text GLabel 8900 3150 2    40   BiDi ~ 0
J25_VBUS
Text GLabel 8600 4000 0    40   BiDi ~ 0
STUSB_RESET
Text GLabel 8900 4000 2    40   BiDi ~ 0
PI_GND
Text GLabel 8600 4850 0    40   BiDi ~ 0
STUSB_SCL
Text GLabel 8900 4850 2    40   BiDi ~ 0
STUSB_3V3
Text GLabel 8600 5700 0    40   BiDi ~ 0
STUSB_SDA
Text GLabel 8900 5700 2    40   BiDi ~ 0
STUSB_3V3
Text GLabel 8600 6550 0    40   BiDi ~ 0
VBUS_EN_SNK
Text GLabel 8900 6550 2    40   BiDi ~ 0
VBUS_GATE
Text GLabel 11500 1450 0    40   BiDi ~ 0
VBUS_GATE
Text GLabel 11800 1450 2    40   BiDi ~ 0
J25_VBUS
Text GLabel 11500 2300 0    40   BiDi ~ 0
OVP_REF
Text GLabel 11800 2300 2    40   BiDi ~ 0
J25_VBUS
Text GLabel 11500 3150 0    40   BiDi ~ 0
OVP_COL
Text GLabel 11800 3150 2    40   BiDi ~ 0
OVP_PBASE
Text GLabel 11500 4000 0    40   BiDi ~ 0
OVP_PBASE
Text GLabel 11800 4000 2    40   BiDi ~ 0
J25_VBUS
Text GLabel 11500 4850 0    40   BiDi ~ 0
OVP_REF
Text GLabel 11800 4850 2    40   BiDi ~ 0
PI_GND
Text GLabel 11500 5700 0    40   BiDi ~ 0
OVP_REF
Text GLabel 11800 5700 2    40   BiDi ~ 0
OVP_HYST
Text GLabel 11500 6550 0    40   BiDi ~ 0
OVP_CLAMP
Text GLabel 11800 6550 2    40   BiDi ~ 0
PI_GND
Text Notes 1200 8200 0    50   ~ 0
usbmove USB-C PD power path, drawn from board lock 91ddb082 on 2026-12-14. Connectivity is by global labels named like the board nets.
Text Notes 1200 8350 0    50   ~ 0
Not manufacture-ready. Values, pin nets and footprint fields copied from the board (U24 board footprint has no library nickname).
Text Notes 1200 8500 0    50   ~ 0
U24 STUSB4500 pins (DS12499): 1 CC1DB 2 CC1 3 NC 4 CC2 5 CC2DB 6 RESET 7 SCL 8 SDA 9 DISCH 10 GND 11 ATTACH 12 ADDR0 13 ADDR1 14 POWER_OK3 15 GPIO 16 VBUS_EN_SNK 17 A_B_SIDE 18 VBUS_VS_DISCH 19 ALERT 20 POWER_OK2 21 VREG_1V2 22 VSYS 23 VREG_2V7 24 VDD.
$EndSCHEMATC
