EESchema Schematic File Version 4
EELAYER 30 0
EELAYER END
$Descr A2 23386 16535
encoding utf-8
Sheet 6 7
Title "Raspberry Pi BKM 68X derivative"
Date "2026-10-03"
Rev "D+pi"
Comp ""
Comment1 "Derivative. CERN-OHL-W. Additions are not Martin Hejnfelt's."
Comment2 ""
Comment3 ""
Comment4 ""
$EndDescr
$Comp
L pi-additions:ADV7123 U20
U 1 1 61C00020
P 2000 3100
F 0 "U20" H 2000 1270 50  0000 C CNN
F 1 "ADV7123KST140" H 2000 4930 50  0000 C CNN
F 2 "Package_QFP:LQFP-48_7x7mm_P0.5mm" H 2000 3100 50  0001 C CNN
F 3 "" H 2000 3100 50  0001 C CNN
F 4 "ADV7123KSTZ140" H 2000 3100 50  0001 C CNN "MPN"
F 5 "Analog Devices" H 2000 3100 50  0001 C CNN "Manufacturer"
F 6 "C22234" H 2000 3100 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 2000 3100 50  0001 C CNN "Kit"
	1    2000 3100
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:Conn_02x20 J32
U 1 1 61D20020
P 1800 6550
F 0 "J32" H 1800 5420 50  0000 C CNN
F 1 "PI5_GPIO" H 1800 7680 50  0000 C CNN
F 2 "Connector_IDC:IDC-Header_2x20_P2.54mm_Vertical" H 1800 6550 50  0001 C CNN
F 3 "" H 1800 6550 50  0001 C CNN
F 4 "TBD" H 1800 6550 50  0001 C CNN "MPN"
F 5 "" H 1800 6550 50  0001 C CNN "Manufacturer"
F 6 "" H 1800 6550 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 1800 6550 50  0001 C CNN "Kit"
	1    1800 6550
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:C C93
U 1 1 61C60093
P 1650 8350
F 0 "C93" H 1650 8170 50  0000 C CNN
F 1 "0.1uF" H 1650 8530 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 1650 8350 50  0001 C CNN
F 3 "" H 1650 8350 50  0001 C CNN
F 4 "CL21B104KBCNNNC" H 1650 8350 50  0001 C CNN "MPN"
F 5 "Samsung Electro-Mechanics" H 1650 8350 50  0001 C CNN "Manufacturer"
F 6 "C1711" H 1650 8350 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 1650 8350 50  0001 C CNN "Kit"
	1    1650 8350
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:C C94
U 1 1 61C60094
P 1650 9200
F 0 "C94" H 1650 9020 50  0000 C CNN
F 1 "0.1uF" H 1650 9380 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 1650 9200 50  0001 C CNN
F 3 "" H 1650 9200 50  0001 C CNN
F 4 "CL21B104KBCNNNC" H 1650 9200 50  0001 C CNN "MPN"
F 5 "Samsung Electro-Mechanics" H 1650 9200 50  0001 C CNN "Manufacturer"
F 6 "C1711" H 1650 9200 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 1650 9200 50  0001 C CNN "Kit"
	1    1650 9200
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:C C95
U 1 1 61C60095
P 1650 10050
F 0 "C95" H 1650 9870 50  0000 C CNN
F 1 "0.01uF" H 1650 10230 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 1650 10050 50  0001 C CNN
F 3 "" H 1650 10050 50  0001 C CNN
F 4 "CL21B103KBANNNC" H 1650 10050 50  0001 C CNN "MPN"
F 5 "Samsung Electro-Mechanics" H 1650 10050 50  0001 C CNN "Manufacturer"
F 6 "C1710" H 1650 10050 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 1650 10050 50  0001 C CNN "Kit"
	1    1650 10050
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:C C96
U 1 1 61C60096
P 5250 1450
F 0 "C96" H 5250 1270 50  0000 C CNN
F 1 "0.1uF" H 5250 1630 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 5250 1450 50  0001 C CNN
F 3 "" H 5250 1450 50  0001 C CNN
F 4 "CL21B104KBCNNNC" H 5250 1450 50  0001 C CNN "MPN"
F 5 "Samsung Electro-Mechanics" H 5250 1450 50  0001 C CNN "Manufacturer"
F 6 "C1711" H 5250 1450 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 5250 1450 50  0001 C CNN "Kit"
	1    5250 1450
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:C C97
U 1 1 61C60097
P 5250 2300
F 0 "C97" H 5250 2120 50  0000 C CNN
F 1 "0.01uF" H 5250 2480 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 5250 2300 50  0001 C CNN
F 3 "" H 5250 2300 50  0001 C CNN
F 4 "CL21B103KBANNNC" H 5250 2300 50  0001 C CNN "MPN"
F 5 "Samsung Electro-Mechanics" H 5250 2300 50  0001 C CNN "Manufacturer"
F 6 "C1710" H 5250 2300 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 5250 2300 50  0001 C CNN "Kit"
	1    5250 2300
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:C C98
U 1 1 61C60098
P 5250 3150
F 0 "C98" H 5250 2970 50  0000 C CNN
F 1 "0.1uF" H 5250 3330 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 5250 3150 50  0001 C CNN
F 3 "" H 5250 3150 50  0001 C CNN
F 4 "CL21B104KBCNNNC" H 5250 3150 50  0001 C CNN "MPN"
F 5 "Samsung Electro-Mechanics" H 5250 3150 50  0001 C CNN "Manufacturer"
F 6 "C1711" H 5250 3150 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 5250 3150 50  0001 C CNN "Kit"
	1    5250 3150
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:C C99
U 1 1 61C60099
P 5250 4000
F 0 "C99" H 5250 3820 50  0000 C CNN
F 1 "0.01uF" H 5250 4180 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 5250 4000 50  0001 C CNN
F 3 "" H 5250 4000 50  0001 C CNN
F 4 "CL21B103KBANNNC" H 5250 4000 50  0001 C CNN "MPN"
F 5 "Samsung Electro-Mechanics" H 5250 4000 50  0001 C CNN "Manufacturer"
F 6 "C1710" H 5250 4000 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 5250 4000 50  0001 C CNN "Kit"
	1    5250 4000
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:C C100
U 1 1 61C60100
P 5250 4850
F 0 "C100" H 5250 4670 50  0000 C CNN
F 1 "1uF" H 5250 5030 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 5250 4850 50  0001 C CNN
F 3 "" H 5250 4850 50  0001 C CNN
F 4 "CL21B105KBFNNNE" H 5250 4850 50  0001 C CNN "MPN"
F 5 "Samsung Electro-Mechanics" H 5250 4850 50  0001 C CNN "Manufacturer"
F 6 "C28323" H 5250 4850 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 5250 4850 50  0001 C CNN "Kit"
	1    5250 4850
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:C C101
U 1 1 61C60101
P 5250 5700
F 0 "C101" H 5250 5520 50  0000 C CNN
F 1 "1uF" H 5250 5880 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 5250 5700 50  0001 C CNN
F 3 "" H 5250 5700 50  0001 C CNN
F 4 "CL21B105KBFNNNE" H 5250 5700 50  0001 C CNN "MPN"
F 5 "Samsung Electro-Mechanics" H 5250 5700 50  0001 C CNN "Manufacturer"
F 6 "C28323" H 5250 5700 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 5250 5700 50  0001 C CNN "Kit"
	1    5250 5700
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:Conn_01x03 J26
U 1 1 61B40001
P 5250 6600
F 0 "J26" H 5250 6370 50  0000 C CNN
F 1 "PI_GPIO_2_4_6" H 5250 6880 50  0000 C CNN
F 2 "Connector_PinHeader_2.54mm:PinHeader_1x03_P2.54mm_Vertical" H 5250 6600 50  0001 C CNN
F 3 "" H 5250 6600 50  0001 C CNN
F 4 "PZ254V-11-03P" H 5250 6600 50  0001 C CNN "MPN"
F 5 "XFCN" H 5250 6600 50  0001 C CNN "Manufacturer"
F 6 "C2937625" H 5250 6600 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 5250 6600 50  0001 C CNN "Kit"
	1    5250 6600
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:Conn_01x02 J29
U 1 1 61C70029
P 5250 7550
F 0 "J29" H 5250 7350 50  0000 C CNN
F 1 "SH-R" H 5250 7750 50  0000 C CNN
F 2 "pi-additions:ShieldedPad_1x2" H 5250 7550 50  0001 C CNN
F 3 "" H 5250 7550 50  0001 C CNN
F 4 "PZ254V-11-02P" H 5250 7550 50  0001 C CNN "MPN"
F 5 "XFCN" H 5250 7550 50  0001 C CNN "Manufacturer"
F 6 "C492401" H 5250 7550 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 5250 7550 50  0001 C CNN "Kit"
	1    5250 7550
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:Conn_01x02 J30
U 1 1 61C70030
P 5250 8450
F 0 "J30" H 5250 8250 50  0000 C CNN
F 1 "SH-G" H 5250 8650 50  0000 C CNN
F 2 "pi-additions:ShieldedPad_1x2" H 5250 8450 50  0001 C CNN
F 3 "" H 5250 8450 50  0001 C CNN
F 4 "PZ254V-11-02P" H 5250 8450 50  0001 C CNN "MPN"
F 5 "XFCN" H 5250 8450 50  0001 C CNN "Manufacturer"
F 6 "C492401" H 5250 8450 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 5250 8450 50  0001 C CNN "Kit"
	1    5250 8450
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:Conn_01x02 J31
U 1 1 61C70031
P 5250 9350
F 0 "J31" H 5250 9150 50  0000 C CNN
F 1 "SH-B" H 5250 9550 50  0000 C CNN
F 2 "pi-additions:ShieldedPad_1x2" H 5250 9350 50  0001 C CNN
F 3 "" H 5250 9350 50  0001 C CNN
F 4 "PZ254V-11-02P" H 5250 9350 50  0001 C CNN "MPN"
F 5 "XFCN" H 5250 9350 50  0001 C CNN "Manufacturer"
F 6 "C492401" H 5250 9350 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 5250 9350 50  0001 C CNN "Kit"
	1    5250 9350
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R93
U 1 1 61C50093
P 5250 10200
F 0 "R93" H 5250 10020 50  0000 C CNN
F 1 "530" H 5250 10380 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric" H 5250 10200 50  0001 C CNN
F 3 "" H 5250 10200 50  0001 C CNN
F 4 "TBD" H 5250 10200 50  0001 C CNN "MPN"
F 5 "" H 5250 10200 50  0001 C CNN "Manufacturer"
F 6 "" H 5250 10200 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 5250 10200 50  0001 C CNN "Kit"
	1    5250 10200
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R94
U 1 1 61C50094
P 8200 1450
F 0 "R94" H 8200 1270 50  0000 C CNN
F 1 "75" H 8200 1630 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric" H 8200 1450 50  0001 C CNN
F 3 "" H 8200 1450 50  0001 C CNN
F 4 "0805W8F750JT5E" H 8200 1450 50  0001 C CNN "MPN"
F 5 "UNI-ROYAL(Uniroyal Elec)" H 8200 1450 50  0001 C CNN "Manufacturer"
F 6 "C17820" H 8200 1450 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 8200 1450 50  0001 C CNN "Kit"
	1    8200 1450
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R95
U 1 1 61C50095
P 8200 2300
F 0 "R95" H 8200 2120 50  0000 C CNN
F 1 "75" H 8200 2480 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric" H 8200 2300 50  0001 C CNN
F 3 "" H 8200 2300 50  0001 C CNN
F 4 "0805W8F750JT5E" H 8200 2300 50  0001 C CNN "MPN"
F 5 "UNI-ROYAL(Uniroyal Elec)" H 8200 2300 50  0001 C CNN "Manufacturer"
F 6 "C17820" H 8200 2300 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 8200 2300 50  0001 C CNN "Kit"
	1    8200 2300
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R96
U 1 1 61C50096
P 8200 3150
F 0 "R96" H 8200 2970 50  0000 C CNN
F 1 "75" H 8200 3330 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric" H 8200 3150 50  0001 C CNN
F 3 "" H 8200 3150 50  0001 C CNN
F 4 "0805W8F750JT5E" H 8200 3150 50  0001 C CNN "MPN"
F 5 "UNI-ROYAL(Uniroyal Elec)" H 8200 3150 50  0001 C CNN "Manufacturer"
F 6 "C17820" H 8200 3150 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 8200 3150 50  0001 C CNN "Kit"
	1    8200 3150
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:R R97
U 1 1 61C50097
P 8200 4000
F 0 "R97" H 8200 3820 50  0000 C CNN
F 1 "0" H 8200 4180 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric" H 8200 4000 50  0001 C CNN
F 3 "" H 8200 4000 50  0001 C CNN
F 4 "0805W8F0000T5E" H 8200 4000 50  0001 C CNN "MPN"
F 5 "UNI-ROYAL(Uniroyal Elec)" H 8200 4000 50  0001 C CNN "Manufacturer"
F 6 "C17477" H 8200 4000 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 8200 4000 50  0001 C CNN "Kit"
	1    8200 4000
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:AP2112 U22
U 1 1 61C00022
P 8350 4950
F 0 "U22" H 8350 4670 50  0000 C CNN
F 1 "AP2112K-3.3TRG1" H 8350 5230 50  0000 C CNN
F 2 "Package_TO_SOT_SMD:SOT-23-5" H 8350 4950 50  0001 C CNN
F 3 "" H 8350 4950 50  0001 C CNN
F 4 "AP2112K-3.3TRG1" H 8350 4950 50  0001 C CNN "MPN"
F 5 "Diodes Incorporated" H 8350 4950 50  0001 C CNN "Manufacturer"
F 6 "C51118" H 8350 4950 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 8350 4950 50  0001 C CNN "Kit"
	1    8350 4950
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:74LVC1G02 U23
U 1 1 61D30023
P 8400 5950
F 0 "U23" H 8400 5720 50  0000 C CNN
F 1 "74LVC1G02GW" H 8400 6230 50  0000 C CNN
F 2 "pi-additions:SOT353-1" H 8400 5950 50  0001 C CNN
F 3 "" H 8400 5950 50  0001 C CNN
F 4 "74LVC1G02GW,125" H 8400 5950 50  0001 C CNN "MPN"
F 5 "Nexperia" H 8400 5950 50  0001 C CNN "Manufacturer"
F 6 "" H 8400 5950 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 8400 5950 50  0001 C CNN "Kit"
	1    8400 5950
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:MountingHole_NPTH H3
U 1 1 61B10001
P 14500 10900
F 0 "H3" H 14500 10720 50  0000 C CNN
F 1 "NPTH-2.7" H 14500 11080 50  0000 C CNN
F 2 "MountingHole:MountingHole_2.7mm_NPTH" H 14500 10900 50  0001 C CNN
F 3 "" H 14500 10900 50  0001 C CNN
F 4 "N/A (NPTH mounting hole)" H 14500 10900 50  0001 C CNN "MPN"
F 5 "" H 14500 10900 50  0001 C CNN "Manufacturer"
F 6 "" H 14500 10900 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 14500 10900 50  0001 C CNN "Kit"
	1    14500 10900
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:MountingHole_NPTH H4
U 1 1 61B10002
P 14900 10900
F 0 "H4" H 14900 10720 50  0000 C CNN
F 1 "NPTH-2.7" H 14900 11080 50  0000 C CNN
F 2 "MountingHole:MountingHole_2.7mm_NPTH" H 14900 10900 50  0001 C CNN
F 3 "" H 14900 10900 50  0001 C CNN
F 4 "N/A (NPTH mounting hole)" H 14900 10900 50  0001 C CNN "MPN"
F 5 "" H 14900 10900 50  0001 C CNN "Manufacturer"
F 6 "" H 14900 10900 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 14900 10900 50  0001 C CNN "Kit"
	1    14900 10900
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:MountingHole_NPTH H5
U 1 1 61B10003
P 15300 10900
F 0 "H5" H 15300 10720 50  0000 C CNN
F 1 "NPTH-2.7" H 15300 11080 50  0000 C CNN
F 2 "MountingHole:MountingHole_2.7mm_NPTH" H 15300 10900 50  0001 C CNN
F 3 "" H 15300 10900 50  0001 C CNN
F 4 "N/A (NPTH mounting hole)" H 15300 10900 50  0001 C CNN "MPN"
F 5 "" H 15300 10900 50  0001 C CNN "Manufacturer"
F 6 "" H 15300 10900 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 15300 10900 50  0001 C CNN "Kit"
	1    15300 10900
	1    0    0    -1  
$EndComp
$Comp
L pi-additions:MountingHole_NPTH H6
U 1 1 61B10004
P 15700 10900
F 0 "H6" H 15700 10720 50  0000 C CNN
F 1 "NPTH-2.7" H 15700 11080 50  0000 C CNN
F 2 "MountingHole:MountingHole_2.7mm_NPTH" H 15700 10900 50  0001 C CNN
F 3 "" H 15700 10900 50  0001 C CNN
F 4 "N/A (NPTH mounting hole)" H 15700 10900 50  0001 C CNN "MPN"
F 5 "" H 15700 10900 50  0001 C CNN "Manufacturer"
F 6 "" H 15700 10900 50  0001 C CNN "LCSC"
F 7 "Pi addition" H 15700 10900 50  0001 C CNN "Kit"
	1    15700 10900
	1    0    0    -1  
$EndComp
Text GLabel 1500 1500 0    40   BiDi ~ 0
DPI_R9
Text GLabel 1500 1600 0    40   BiDi ~ 0
DPI_R8
Text GLabel 1500 1700 0    40   BiDi ~ 0
DPI_R7
Text GLabel 1500 1800 0    40   BiDi ~ 0
DPI_R6
Text GLabel 1500 1900 0    40   BiDi ~ 0
DPI_R5
Text GLabel 1500 2000 0    40   BiDi ~ 0
DPI_R4
Text GLabel 1500 2100 0    40   BiDi ~ 0
GND
Text GLabel 1500 2200 0    40   BiDi ~ 0
GND
Text GLabel 1500 2300 0    40   BiDi ~ 0
GND
Text GLabel 1500 2400 0    40   BiDi ~ 0
GND
Text GLabel 1500 2500 0    40   BiDi ~ 0
DPI_G9
Text GLabel 1500 2600 0    40   BiDi ~ 0
DPI_G8
Text GLabel 1500 2700 0    40   BiDi ~ 0
DPI_G7
Text GLabel 1500 2800 0    40   BiDi ~ 0
DPI_G6
Text GLabel 1500 2900 0    40   BiDi ~ 0
DPI_G5
Text GLabel 1500 3000 0    40   BiDi ~ 0
DPI_G4
Text GLabel 1500 3100 0    40   BiDi ~ 0
GND
Text GLabel 1500 3200 0    40   BiDi ~ 0
GND
Text GLabel 1500 3300 0    40   BiDi ~ 0
GND
Text GLabel 1500 3400 0    40   BiDi ~ 0
GND
Text GLabel 1500 3500 0    40   BiDi ~ 0
DPI_B9
Text GLabel 1500 3600 0    40   BiDi ~ 0
DPI_B8
Text GLabel 1500 3700 0    40   BiDi ~ 0
DPI_B7
Text GLabel 1500 3800 0    40   BiDi ~ 0
DPI_B6
Text GLabel 1500 3900 0    40   BiDi ~ 0
DPI_B5
Text GLabel 1500 4000 0    40   BiDi ~ 0
DPI_B4
Text GLabel 1500 4100 0    40   BiDi ~ 0
GND
Text GLabel 1500 4200 0    40   BiDi ~ 0
GND
Text GLabel 1500 4300 0    40   BiDi ~ 0
GND
Text GLabel 1500 4400 0    40   BiDi ~ 0
GND
Text GLabel 1500 4500 0    40   BiDi ~ 0
DPI_PCLK
Text GLabel 1500 4600 0    40   BiDi ~ 0
DPI_DE
Text GLabel 1500 4700 0    40   BiDi ~ 0
DPI_SYNC
Text GLabel 2500 2400 2    40   BiDi ~ 0
PI_5V
Text GLabel 2500 2500 2    40   BiDi ~ 0
PI_5V
Text GLabel 2500 2600 2    40   BiDi ~ 0
PI_5V
Text GLabel 2500 2700 2    40   BiDi ~ 0
PI_5V
Text GLabel 2500 2800 2    40   BiDi ~ 0
GND
Text GLabel 2500 2900 2    40   BiDi ~ 0
GND
Text GLabel 2500 3000 2    40   BiDi ~ 0
PR_R_IN
Text GLabel 2500 3100 2    40   BiDi ~ 0
GND
Text GLabel 2500 3200 2    40   BiDi ~ 0
Y_G_IN
Text GLabel 2500 3300 2    40   BiDi ~ 0
GND
Text GLabel 2500 3400 2    40   BiDi ~ 0
PB_B_IN
Text GLabel 2500 3500 2    40   BiDi ~ 0
GND
Text GLabel 2500 3600 2    40   BiDi ~ 0
DAC_COMP
Text GLabel 2500 3700 2    40   BiDi ~ 0
DAC_VREF
Text GLabel 2500 3800 2    40   BiDi ~ 0
DAC_RSET
NoConn ~ 1500 5550
NoConn ~ 2100 5550
Text GLabel 1500 5650 0    40   BiDi ~ 0
DPI_VSYNC
NoConn ~ 2100 5650
Text GLabel 1500 5750 0    40   BiDi ~ 0
DPI_HSYNC
Text GLabel 2100 5750 2    40   BiDi ~ 0
PI_GND
Text GLabel 1500 5850 0    40   BiDi ~ 0
DPI_B4
Text GLabel 2100 5850 2    40   BiDi ~ 0
DPI_G8
Text GLabel 1500 5950 0    40   BiDi ~ 0
PI_GND
Text GLabel 2100 5950 2    40   BiDi ~ 0
DPI_G9
Text GLabel 1500 6050 0    40   BiDi ~ 0
DPI_R5
Text GLabel 2100 6050 2    40   BiDi ~ 0
DPI_R6
NoConn ~ 1500 6150
Text GLabel 2100 6150 2    40   BiDi ~ 0
PI_GND
NoConn ~ 1500 6250
NoConn ~ 2100 6250
NoConn ~ 1500 6350
NoConn ~ 2100 6350
Text GLabel 1500 6450 0    40   BiDi ~ 0
DPI_G4
Text GLabel 2100 6450 2    40   BiDi ~ 0
PI_GND
Text GLabel 1500 6550 0    40   BiDi ~ 0
DPI_B9
NoConn ~ 2100 6550
Text GLabel 1500 6650 0    40   BiDi ~ 0
DPI_G5
Text GLabel 2100 6650 2    40   BiDi ~ 0
DPI_B8
Text GLabel 1500 6750 0    40   BiDi ~ 0
PI_GND
Text GLabel 2100 6750 2    40   BiDi ~ 0
DPI_B7
Text GLabel 1500 6850 0    40   BiDi ~ 0
DPI_PCLK
Text GLabel 2100 6850 2    40   BiDi ~ 0
DPI_DE
Text GLabel 1500 6950 0    40   BiDi ~ 0
DPI_B5
Text GLabel 2100 6950 2    40   BiDi ~ 0
PI_GND
Text GLabel 1500 7050 0    40   BiDi ~ 0
DPI_B6
Text GLabel 2100 7050 2    40   BiDi ~ 0
DPI_G6
Text GLabel 1500 7150 0    40   BiDi ~ 0
DPI_G7
Text GLabel 2100 7150 2    40   BiDi ~ 0
PI_GND
Text GLabel 1500 7250 0    40   BiDi ~ 0
DPI_R7
Text GLabel 2100 7250 2    40   BiDi ~ 0
DPI_R4
NoConn ~ 1500 7350
Text GLabel 2100 7350 2    40   BiDi ~ 0
DPI_R8
Text GLabel 1500 7450 0    40   BiDi ~ 0
PI_GND
Text GLabel 2100 7450 2    40   BiDi ~ 0
DPI_R9
Text GLabel 1500 8350 0    40   BiDi ~ 0
DAC_COMP
Text GLabel 1800 8350 2    40   BiDi ~ 0
PI_5V
Text GLabel 1500 9200 0    40   BiDi ~ 0
GND
Text GLabel 1800 9200 2    40   BiDi ~ 0
PI_5V
Text GLabel 1500 10050 0    40   BiDi ~ 0
GND
Text GLabel 1800 10050 2    40   BiDi ~ 0
PI_5V
Text GLabel 5100 1450 0    40   BiDi ~ 0
GND
Text GLabel 5400 1450 2    40   BiDi ~ 0
PI_5V
Text GLabel 5100 2300 0    40   BiDi ~ 0
GND
Text GLabel 5400 2300 2    40   BiDi ~ 0
PI_5V
Text GLabel 5100 3150 0    40   BiDi ~ 0
DAC_VREF
Text GLabel 5400 3150 2    40   BiDi ~ 0
GND
Text GLabel 5100 4000 0    40   BiDi ~ 0
GND
Text GLabel 5400 4000 2    40   BiDi ~ 0
PI_5V
Text GLabel 5100 4850 0    40   BiDi ~ 0
PI_GND
Text GLabel 5400 4850 2    40   BiDi ~ 0
PI_5V
Text GLabel 5100 5700 0    40   BiDi ~ 0
DAC_3V3
Text GLabel 5400 5700 2    40   BiDi ~ 0
GND
Text GLabel 5000 6500 0    40   BiDi ~ 0
PI_5V
Text GLabel 5000 6600 0    40   BiDi ~ 0
PI_5V
Text GLabel 5000 6700 0    40   BiDi ~ 0
PI_GND
Text GLabel 5000 7500 0    40   BiDi ~ 0
PR_R_IN
Text GLabel 5000 7600 0    40   BiDi ~ 0
GND
Text GLabel 5000 8400 0    40   BiDi ~ 0
Y_G_IN
Text GLabel 5000 8500 0    40   BiDi ~ 0
GND
Text GLabel 5000 9300 0    40   BiDi ~ 0
PB_B_IN
Text GLabel 5000 9400 0    40   BiDi ~ 0
GND
Text GLabel 5100 10200 0    40   BiDi ~ 0
DAC_RSET
Text GLabel 5400 10200 2    40   BiDi ~ 0
GND
Text GLabel 8050 1450 0    40   BiDi ~ 0
PR_R_IN
Text GLabel 8350 1450 2    40   BiDi ~ 0
GND
Text GLabel 8050 2300 0    40   BiDi ~ 0
Y_G_IN
Text GLabel 8350 2300 2    40   BiDi ~ 0
GND
Text GLabel 8050 3150 0    40   BiDi ~ 0
PB_B_IN
Text GLabel 8350 3150 2    40   BiDi ~ 0
GND
Text GLabel 8050 4000 0    40   BiDi ~ 0
GND
Text GLabel 8350 4000 2    40   BiDi ~ 0
PI_GND
Text GLabel 8050 4850 0    40   BiDi ~ 0
PI_5V
Text GLabel 8050 4950 0    40   BiDi ~ 0
GND
Text GLabel 8050 5050 0    40   BiDi ~ 0
PI_5V
NoConn ~ 8650 5050
Text GLabel 8650 4850 2    40   BiDi ~ 0
DAC_3V3
Text GLabel 8050 5850 0    40   BiDi ~ 0
DPI_VSYNC
Text GLabel 8050 5950 0    40   BiDi ~ 0
DPI_HSYNC
Text GLabel 8050 6050 0    40   BiDi ~ 0
PI_GND
Text GLabel 8750 5900 2    40   BiDi ~ 0
DPI_SYNC
Text GLabel 8750 6000 2    40   BiDi ~ 0
DAC_3V3
Text Notes 1200 12200 0    50   ~ 0
Synced to board lock 91ddb082 on 2026-12-14: every pin is tied by a global label named exactly like the board net. R91/R92 removed (not on board). J25 moved to sheet usbmove-power.
Text Notes 1200 12350 0    50   ~ 0
J32 pins 1, 2, 4, 13, 15-18, 22, 37 have no net on the board (no PI_5V on the 40-pin header). Pi 5 V goes through J34 on sheet usbmove-power.
Text Notes 1200 12500 0    50   ~ 0
Derivative sheet. Martin Hejnfelt copyright and CERN-OHL-W kept. Additions are not his.
Text Notes 1200 12650 0    50   ~ 0
U20 VAA is PI_5V. ADV7123 Rev B 5 V VIH minimum is 2.0 V, so a 3.3 V GPIO high meets it.
Text Notes 1200 12800 0    50   ~ 0
U22 makes 3.3 V only for U23. 74LVC1G VIH at 5 V is 0.7 times VCC, which 3.3 V does not meet.
Text Notes 1200 12950 0    50   ~ 0
One 75 ohm from IOR, IOG and IOB to GND, then that node is PR_R_IN, Y_G_IN or PB_B_IN. The card input termination switches must be ON, not passthrough.
Text Notes 1200 13100 0    50   ~ 0
R93 = 530 ohm. ADV7123: for nominal video into a doubly terminated 75 ohm load, RSET = 530 ohm. Both 75 ohm loads stay.
Text Notes 1200 13250 0    50   ~ 0
R97 is the single PI_GND to GND tie. U22 pin 4 is NC, DS39724. J32 is the Pi 5 2x20. J26 is still only the 3-pin power header.
Text Notes 1200 13400 0    50   ~ 0
GPIO 1 DE goes straight to U20 BLANK. Logic 0 blanks and logic 1 is the picture, so there is no inverter. U23 is a 74LVC1G02 NOR: SYNC is low when H or V is high.
Text Notes 11200 1100 0    60   ~ 0
HDMI: OFF-BOARD. Digital only, no HDMI copper or circuitry on this card.
Text Notes 11200 1280 0    60   ~ 0
Pi 5 micro-HDMI (Type D) -> 300 mm panel-mount cable (BOM W1, Farsince FSP1003) -> HDMI Type A jack on the rear faceplate
Text Notes 11200 1460 0    60   ~ 0
(cutout 16.8 x 22.3 mm at board Y 164.25, M3 screws 29.0 mm pitch).
Text Notes 11200 1640 0    60   ~ 0
The board reserves the rear-edge box x 51.54-91.54, y 146-182.5 labelled HDMI PANEL KEEPOUT (no copper).
$EndSCHEMATC
