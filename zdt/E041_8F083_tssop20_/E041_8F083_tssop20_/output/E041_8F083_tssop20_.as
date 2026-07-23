opt subtitle "Microchip Technology Omniscient Code Generator v1.45 (PRO mode) build 201711160504"

opt pagewidth 120

	opt pm

	processor	SC8F083
opt include "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\include\sc8f083.cgen.inc"
clrc	macro
	bcf	3,0
	endm
clrz	macro
	bcf	3,2
	endm
setc	macro
	bsf	3,0
	endm
setz	macro
	bsf	3,2
	endm
skipc	macro
	btfss	3,0
	endm
skipz	macro
	btfss	3,2
	endm
skipnc	macro
	btfsc	3,0
	endm
skipnz	macro
	btfsc	3,2
	endm
	FNCALL	_main,_CheckTouchKey
	FNCALL	_main,_Init_System
	FNCALL	_main,_KeyServer
	FNCALL	_main,_Refurbish_Sfr
	FNCALL	_main,_WorkSleep
	FNCALL	_main,_chrgCtr
	FNCALL	_main,_setBatStep
	FNCALL	_main,_workCtr
	FNCALL	_workCtr,_ADC_Sample
	FNCALL	_workCtr,___ftdiv
	FNCALL	_workCtr,___fttol
	FNCALL	_workCtr,___lwtoft
	FNCALL	_workCtr,_setMode
	FNCALL	___lwtoft,___ftpack
	FNCALL	___ftdiv,___ftpack
	FNCALL	_setBatStep,___lwdiv
	FNCALL	_chrgCtr,_showWork
	FNCALL	_showWork,___awdiv
	FNCALL	_showWork,___awmod
	FNCALL	_showWork,___lbdiv
	FNCALL	_showWork,___lbmod
	FNCALL	_showWork,_checkHotAD
	FNCALL	_checkHotAD,_ADC_Sample
	FNCALL	_WorkSleep,_Refurbish_Sfr
	FNCALL	_WorkSleep,_SystemEnterSleep
	FNCALL	_SystemEnterSleep,_ClearResSum
	FNCALL	_SystemEnterSleep,_GetTouchKeyValue
	FNCALL	_SystemEnterSleep,_KeyClearOne
	FNCALL	_CheckTouchKey,_CheckKeyOldValue
	FNCALL	_CheckTouchKey,_CheckOnceResult
	FNCALL	_CheckTouchKey,_CheckValidTime
	FNCALL	_CheckTouchKey,_ClearResSum
	FNCALL	_CheckTouchKey,_GetTouchKeyValue
	FNCALL	_CheckTouchKey,_KeyStopClear
	FNCALL	_CheckTouchKey,_TurnKeyFlags
	FNCALL	_TurnKeyFlags,_KeyClearIn
	FNCALL	_KeyClearIn,_KeyClearOne
	FNCALL	_KeyClearIn,_KeyIsIn
	FNCALL	_KeyStopClear,_KeyClearOne
	FNCALL	_GetTouchKeyValue,_ClearResSum
	FNCALL	_CheckOnceResult,_KeyClearOne
	FNCALL	_CheckOnceResult,_KeyHave
	FNCALL	_CheckOnceResult,_KeyIsIn
	FNCALL	_CheckKeyOldValue,_KeyIsIn
	FNROOT	_main
	FNCALL	_Isr_Timer,_refreshLed
	FNCALL	_refreshLed,_ledOpen
	FNCALL	intlevel1,_Isr_Timer
	global	intlevel1
	FNROOT	intlevel1
	global	_showBatNumStep
	global	_showNumAShi
	global	_showNtcTemp
	global	_showNumBge
	global	_showNumBShi
	global	_showNumAge
psect	idataCOMMON,class=CODE,space=0,delta=2,noexec
global __pidataCOMMON
__pidataCOMMON:
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\number.c"
	line	10

;initializer for _showBatNumStep
	retlw	0FFh
	line	6

;initializer for _showNumAShi
	retlw	0FFh
psect	idataBANK0,class=CODE,space=0,delta=2,noexec
global __pidataBANK0
__pidataBANK0:
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	65

;initializer for _showNtcTemp
	retlw	0Ah
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\number.c"
	line	9

;initializer for _showNumBge
	retlw	07Fh
	line	8

;initializer for _showNumBShi
	retlw	07Fh
	line	7

;initializer for _showNumAge
	retlw	07Fh
	global	checkHotAD@adc_table
psect	strings,class=STRING,delta=2,noexec
global __pstrings
__pstrings:
stringtab:
	global    __stringtab
__stringtab:
;	String table - string pointers are 1 byte each
stringcode:stringdir:
movlw high(stringdir)
movwf pclath
movf fsr,w
incf fsr
	addwf pc
	global __stringbase
__stringbase:
	retlw	0
psect	strings
	global    __end_of__stringtab
__end_of__stringtab:
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	661
checkHotAD@adc_table:
	retlw	09h
	retlw	08h

	retlw	0D6h
	retlw	07h

	retlw	0A5h
	retlw	07h

	retlw	073h
	retlw	07h

	retlw	042h
	retlw	07h

	retlw	012h
	retlw	07h

	retlw	0E3h
	retlw	06h

	retlw	0B4h
	retlw	06h

	retlw	085h
	retlw	06h

	retlw	056h
	retlw	06h

	retlw	02Ah
	retlw	06h

	retlw	0FEh
	retlw	05h

	retlw	0D2h
	retlw	05h

	retlw	0A8h
	retlw	05h

	retlw	07Eh
	retlw	05h

	retlw	055h
	retlw	05h

	retlw	02Dh
	retlw	05h

	retlw	06h
	retlw	05h

	retlw	0E0h
	retlw	04h

	retlw	0BAh
	retlw	04h

	retlw	096h
	retlw	04h

	retlw	072h
	retlw	04h

	retlw	050h
	retlw	04h

	retlw	02Eh
	retlw	04h

	retlw	0Dh
	retlw	04h

	retlw	0EDh
	retlw	03h

	retlw	0CDh
	retlw	03h

	retlw	0AFh
	retlw	03h

	retlw	092h
	retlw	03h

	retlw	075h
	retlw	03h

	retlw	059h
	retlw	03h

	global __end_ofcheckHotAD@adc_table
__end_ofcheckHotAD@adc_table:
	global	_numArray
psect	strings
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	19
_numArray:
	retlw	03Fh
	retlw	06h
	retlw	05Bh
	retlw	04Fh
	retlw	066h
	retlw	06Dh
	retlw	07Dh
	retlw	07h
	retlw	07Fh
	retlw	06Fh
	retlw	073h
	retlw	038h
	retlw	050h
	global __end_of_numArray
__end_of_numArray:
	global	_Table_KeyFalg
psect	strings
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
_Table_KeyFalg:
	retlw	01h
	retlw	02h
	retlw	04h
	retlw	08h
	retlw	010h
	retlw	020h
	retlw	040h
	retlw	080h
	global __end_of_Table_KeyFalg
__end_of_Table_KeyFalg:
	global	_Table_KeyDown
psect	strings
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\Touch_Kscan_Library.h"
	line	79
_Table_KeyDown:
	retlw	0Ah
	retlw	0Ah
	retlw	0Ah
	retlw	0Ah
	global __end_of_Table_KeyDown
__end_of_Table_KeyDown:
	global	_Table_KeyCap
psect	strings
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\Touch_Kscan_Library.h"
	line	71
_Table_KeyCap:
	retlw	02h
	retlw	02h
	retlw	02h
	retlw	02h
	global __end_of_Table_KeyCap
__end_of_Table_KeyCap:
	global	_Table_KeyChannel
psect	strings
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\Touch_Kscan_Library.h"
	line	63
_Table_KeyChannel:
	retlw	040h
	retlw	041h
	retlw	042h
	retlw	043h
	global __end_of_Table_KeyChannel
__end_of_Table_KeyChannel:
	global	checkHotAD@adc_table
	global	_numArray
	global	_Table_KeyFalg
	global	_Table_KeyDown
	global	_Table_KeyCap
	global	_Table_KeyChannel
	global	_KeyData
	global	_showBatStep
	global	_b_ksleep
	global	_b_kerr
	global	_b_kclr
	global	_b_kover1
	global	_b_kover
	global	_B_OnOff
	global	_B_MainLoop
	global	_KeyOldData
	global	_power_ad
	global	_count30s
	global	_KeyFlag
	global	TurnKeyFlags@F84
	global	TurnKeyFlags@F83
	global	CheckKeyOldValue@F77
	global	_KeyMaxSub
	global	_KeyCounter
	global	KeyServer@KeyOldFlag
	global	_test_adc
	global	_timeStep
	global	_count60s
	global	_modeStep
	global	_showWorkSecond
	global	_showWorkMinute
	global	_powerFlag
	global	_curBatStep
	global	_ledCnt
	global	_lowBatLock
	global	_chrgFullTime
	global	_chrgFullFlag
	global	_chrgFlag
	global	_workStep
	global	_count1s
	global	_MainTime
	global	_adresult
	global	_KeyReference
	global	_KeyOldValue2
	global	_KeyOldValue1
	global	_KeyOldValue0
	global	_KeyResSum
	global	_KeyUpShake
	global	CheckValidTime@F87
	global	_result
	global	_showWorkTime
	global	_showModeTime
	global	_hotData
	global	_closeTime
	global	_workTime
	global	_count15s
	global	_lowBatTime
	global	_time
	global	_firstTime
psect	nvBANK1,class=BANK1,space=1,noexec
global __pnvBANK1
__pnvBANK1:
_firstTime:
       ds      1

	global	_OSCCON
_OSCCON	set	20
	global	_T2CON
_T2CON	set	19
	global	_PR2
_PR2	set	17
	global	_PIE1
_PIE1	set	14
	global	_PIR1
_PIR1	set	13
	global	_INTCON
_INTCON	set	11
	global	_PORTB
_PORTB	set	6
	global	_TRISB
_TRISB	set	5
	global	_OPTION_REG
_OPTION_REG	set	1
	global	_RAIE
_RAIE	set	115
	global	_TMR2IF
_TMR2IF	set	105
	global	_RAIF
_RAIF	set	107
	global	_RBIF
_RBIF	set	88
	global	_INTF
_INTF	set	89
	global	_RB5
_RB5	set	53
	global	_RB6
_RB6	set	54
	global	_RB7
_RB7	set	55
	global	_TRISB6
_TRISB6	set	46
	global	_ADRESH
_ADRESH	set	153
	global	_ADRESL
_ADRESL	set	152
	global	_ADCON1
_ADCON1	set	150
	global	_ADCON0
_ADCON0	set	149
	global	_WPUA
_WPUA	set	136
	global	_PORTA
_PORTA	set	134
	global	_TRISA
_TRISA	set	133
	global	_TMR0
_TMR0	set	129
	global	_LDO_EN
_LDO_EN	set	1202
	global	_CHS4
_CHS4	set	1206
	global	_ADON
_ADON	set	1192
	global	_GODONE
_GODONE	set	1193
	global	_IOCA5
_IOCA5	set	1101
	global	_RA0
_RA0	set	1072
	global	_RA1
_RA1	set	1073
	global	_RA2
_RA2	set	1074
	global	_RA3
_RA3	set	1075
	global	_RA4
_RA4	set	1076
	global	_RA7
_RA7	set	1079
	global	_KEYDATAH
_KEYDATAH	set	279
	global	_KEYDATAL
_KEYDATAL	set	278
	global	_KEYCON2
_KEYCON2	set	275
	global	_KEYCON1
_KEYCON1	set	274
	global	_KEYCON0
_KEYCON0	set	273
	global	_PIE2
_PIE2	set	272
	global	_PIR2
_PIR2	set	271
	global	_PORTC
_PORTC	set	262
	global	_TRISC
_TRISC	set	261
	global	_RC0
_RC0	set	2096
	global	_RC1
_RC1	set	2097
; #config settings
	file	"E041_8F083_tssop20_.as"
	line	#
psect cinit,class=CODE,delta=2
global start_initialization
start_initialization:

global __initialization
__initialization:
psect	bitbssCOMMON,class=COMMON,bit,space=1,noexec
global __pbitbssCOMMON
__pbitbssCOMMON:
_b_ksleep:
       ds      1

_b_kerr:
       ds      1

_b_kclr:
       ds      1

_b_kover1:
       ds      1

_b_kover:
       ds      1

_B_OnOff:
       ds      1

_B_MainLoop:
       ds      1

psect	bssCOMMON,class=COMMON,space=1,noexec
global __pbssCOMMON
__pbssCOMMON:
_KeyData:
       ds      2

_showBatStep:
       ds      1

psect	dataCOMMON,class=COMMON,space=1,noexec
global __pdataCOMMON
__pdataCOMMON:
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\number.c"
	line	10
_showBatNumStep:
       ds      1

psect	dataCOMMON
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\number.c"
	line	6
_showNumAShi:
       ds      1

psect	bssBANK0,class=BANK0,space=1,noexec
global __pbssBANK0
__pbssBANK0:
_KeyOldData:
       ds      2

_power_ad:
       ds      2

_count30s:
       ds      2

_KeyFlag:
       ds      2

TurnKeyFlags@F84:
       ds      1

TurnKeyFlags@F83:
       ds      1

CheckKeyOldValue@F77:
       ds      1

_KeyMaxSub:
       ds      1

_KeyCounter:
       ds      1

KeyServer@KeyOldFlag:
       ds      1

_test_adc:
       ds      1

_timeStep:
       ds      1

_count60s:
       ds      1

_modeStep:
       ds      1

_showWorkSecond:
       ds      1

_showWorkMinute:
       ds      1

_powerFlag:
       ds      1

_curBatStep:
       ds      1

_ledCnt:
       ds      1

_lowBatLock:
       ds      1

_chrgFullTime:
       ds      1

_chrgFullFlag:
       ds      1

_chrgFlag:
       ds      1

_workStep:
       ds      1

_count1s:
       ds      1

_MainTime:
       ds      1

_adresult:
       ds      2

psect	dataBANK0,class=BANK0,space=1,noexec
global __pdataBANK0
__pdataBANK0:
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	65
_showNtcTemp:
       ds      1

psect	dataBANK0
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\number.c"
	line	9
_showNumBge:
       ds      1

psect	dataBANK0
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\number.c"
	line	8
_showNumBShi:
       ds      1

psect	dataBANK0
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\number.c"
	line	7
_showNumAge:
       ds      1

psect	bssBANK1,class=BANK1,space=1,noexec
global __pbssBANK1
__pbssBANK1:
_KeyReference:
       ds      8

_KeyOldValue2:
       ds      8

_KeyOldValue1:
       ds      8

_KeyOldValue0:
       ds      8

_KeyResSum:
       ds      8

_KeyUpShake:
       ds      4

CheckValidTime@F87:
       ds      2

_result:
       ds      2

_showWorkTime:
       ds      2

_showModeTime:
       ds      2

_hotData:
       ds      2

_closeTime:
       ds      2

_workTime:
       ds      2

_count15s:
       ds      2

_lowBatTime:
       ds      2

_time:
       ds      2

	file	"E041_8F083_tssop20_.as"
	line	#
; Initialize objects allocated to BANK0
	global __pidataBANK0
psect cinit,class=CODE,delta=2,merge=1
	fcall	__pidataBANK0+0		;fetch initializer
	movwf	__pdataBANK0+0&07fh		
	fcall	__pidataBANK0+1		;fetch initializer
	movwf	__pdataBANK0+1&07fh		
	fcall	__pidataBANK0+2		;fetch initializer
	movwf	__pdataBANK0+2&07fh		
	fcall	__pidataBANK0+3		;fetch initializer
	movwf	__pdataBANK0+3&07fh		
; Initialize objects allocated to COMMON
	global __pidataCOMMON
psect cinit,class=CODE,delta=2,merge=1
	fcall	__pidataCOMMON+0		;fetch initializer
	movwf	__pdataCOMMON+0&07fh		
	fcall	__pidataCOMMON+1		;fetch initializer
	movwf	__pdataCOMMON+1&07fh		
	line	#
psect clrtext,class=CODE,delta=2
global clear_ram0
;	Called with FSR containing the base address, and
;	W with the last address+1
clear_ram0:
	clrwdt			;clear the watchdog before getting into this loop
clrloop0:
	clrf	indf		;clear RAM location pointed to by FSR
	incf	fsr,f		;increment pointer
	xorwf	fsr,w		;XOR with final address
	btfsc	status,2	;have we reached the end yet?
	retlw	0		;all done for this memory range, return
	xorwf	fsr,w		;XOR again to restore value
	goto	clrloop0		;do the next byte

; Clear objects allocated to BANK1
psect cinit,class=CODE,delta=2,merge=1
	bcf	status, 7	;select IRP bank0
	movlw	low(__pbssBANK1)
	movwf	fsr
	movlw	low((__pbssBANK1)+040h)
	fcall	clear_ram0
; Clear objects allocated to BANK0
psect cinit,class=CODE,delta=2,merge=1
	movlw	low(__pbssBANK0)
	movwf	fsr
	movlw	low((__pbssBANK0)+020h)
	fcall	clear_ram0
; Clear objects allocated to COMMON
psect cinit,class=CODE,delta=2,merge=1
	clrf	((__pbssCOMMON)+0)&07Fh
	clrf	((__pbssCOMMON)+1)&07Fh
	clrf	((__pbssCOMMON)+2)&07Fh
; Clear objects allocated to BITCOMMON
psect cinit,class=CODE,delta=2,merge=1
	clrf	((__pbitbssCOMMON/8)+0)&07Fh
psect cinit,class=CODE,delta=2,merge=1
global end_of_initialization,__end_of__initialization

;End of C runtime variable initialization code

end_of_initialization:
__end_of__initialization:
clrf status
ljmp _main	;jump to C main() function
psect	cstackCOMMON,class=COMMON,space=1,noexec
global __pcstackCOMMON
__pcstackCOMMON:
?_refreshLed:	; 1 bytes @ 0x0
?_SystemEnterSleep:	; 1 bytes @ 0x0
?_checkHotAD:	; 1 bytes @ 0x0
?_CheckTouchKey:	; 1 bytes @ 0x0
?_Init_System:	; 1 bytes @ 0x0
?_Refurbish_Sfr:	; 1 bytes @ 0x0
?_KeyServer:	; 1 bytes @ 0x0
?_Isr_Timer:	; 1 bytes @ 0x0
?_WorkSleep:	; 1 bytes @ 0x0
?_setBatStep:	; 1 bytes @ 0x0
?_showWork:	; 1 bytes @ 0x0
?_chrgCtr:	; 1 bytes @ 0x0
?_workCtr:	; 1 bytes @ 0x0
?_main:	; 1 bytes @ 0x0
?_ledOpen:	; 1 bytes @ 0x0
?_KeyIsIn:	; 1 bytes @ 0x0
?_KeyClearOne:	; 1 bytes @ 0x0
?_KeyClearIn:	; 1 bytes @ 0x0
?_KeyStopClear:	; 1 bytes @ 0x0
?_ClearResSum:	; 1 bytes @ 0x0
?_GetTouchKeyValue:	; 1 bytes @ 0x0
?_CheckOnceResult:	; 1 bytes @ 0x0
?_CheckKeyOldValue:	; 1 bytes @ 0x0
?_TurnKeyFlags:	; 1 bytes @ 0x0
?_CheckValidTime:	; 1 bytes @ 0x0
	global	ledOpen@low
ledOpen@low:	; 1 bytes @ 0x0
	ds	1
??_ledOpen:	; 1 bytes @ 0x1
	global	ledOpen@hight
ledOpen@hight:	; 1 bytes @ 0x1
	ds	1
??_refreshLed:	; 1 bytes @ 0x2
??_Isr_Timer:	; 1 bytes @ 0x2
	ds	3
psect	cstackBANK0,class=BANK0,space=1,noexec
global __pcstackBANK0
__pcstackBANK0:
??_Init_System:	; 1 bytes @ 0x0
??_Refurbish_Sfr:	; 1 bytes @ 0x0
??_KeyServer:	; 1 bytes @ 0x0
?_ADC_Sample:	; 1 bytes @ 0x0
?_setMode:	; 1 bytes @ 0x0
??_KeyIsIn:	; 1 bytes @ 0x0
??_KeyClearOne:	; 1 bytes @ 0x0
??_ClearResSum:	; 1 bytes @ 0x0
?_KeyHave:	; 1 bytes @ 0x0
??_CheckValidTime:	; 1 bytes @ 0x0
?___lbdiv:	; 1 bytes @ 0x0
?___lbmod:	; 1 bytes @ 0x0
	global	?___awdiv
?___awdiv:	; 2 bytes @ 0x0
	global	?___awmod
?___awmod:	; 2 bytes @ 0x0
	global	?___lwdiv
?___lwdiv:	; 2 bytes @ 0x0
	global	?___ftpack
?___ftpack:	; 3 bytes @ 0x0
	global	ADC_Sample@adldo
ADC_Sample@adldo:	; 1 bytes @ 0x0
	global	KeyIsIn@46
KeyIsIn@46:	; 1 bytes @ 0x0
	global	KeyClearOne@49
KeyClearOne@49:	; 1 bytes @ 0x0
	global	ClearResSum@56
ClearResSum@56:	; 1 bytes @ 0x0
	global	___lbdiv@divisor
___lbdiv@divisor:	; 1 bytes @ 0x0
	global	___lbmod@divisor
___lbmod@divisor:	; 1 bytes @ 0x0
	global	setMode@maxTime
setMode@maxTime:	; 2 bytes @ 0x0
	global	KeyHave@59
KeyHave@59:	; 2 bytes @ 0x0
	global	___awdiv@divisor
___awdiv@divisor:	; 2 bytes @ 0x0
	global	___awmod@divisor
___awmod@divisor:	; 2 bytes @ 0x0
	global	___lwdiv@divisor
___lwdiv@divisor:	; 2 bytes @ 0x0
	global	___ftpack@arg
___ftpack@arg:	; 3 bytes @ 0x0
	ds	1
??_ADC_Sample:	; 1 bytes @ 0x1
??_KeyStopClear:	; 1 bytes @ 0x1
??_GetTouchKeyValue:	; 1 bytes @ 0x1
??___lbdiv:	; 1 bytes @ 0x1
??___lbmod:	; 1 bytes @ 0x1
	global	KeyIsIn@45
KeyIsIn@45:	; 1 bytes @ 0x1
	global	KeyStopClear@53
KeyStopClear@53:	; 1 bytes @ 0x1
	global	___lbdiv@dividend
___lbdiv@dividend:	; 1 bytes @ 0x1
	global	GetTouchKeyValue@64
GetTouchKeyValue@64:	; 2 bytes @ 0x1
	ds	1
??_KeyClearIn:	; 1 bytes @ 0x2
??_KeyHave:	; 1 bytes @ 0x2
??_CheckKeyOldValue:	; 1 bytes @ 0x2
	global	KeyClearIn@51
KeyClearIn@51:	; 1 bytes @ 0x2
	global	KeyHave@58
KeyHave@58:	; 1 bytes @ 0x2
	global	___lbdiv@counter
___lbdiv@counter:	; 1 bytes @ 0x2
	global	___lbmod@dividend
___lbmod@dividend:	; 1 bytes @ 0x2
	global	setMode@halfTime
setMode@halfTime:	; 2 bytes @ 0x2
	global	___awdiv@dividend
___awdiv@dividend:	; 2 bytes @ 0x2
	global	___awmod@dividend
___awmod@dividend:	; 2 bytes @ 0x2
	global	___lwdiv@dividend
___lwdiv@dividend:	; 2 bytes @ 0x2
	ds	1
??_CheckOnceResult:	; 1 bytes @ 0x3
??_TurnKeyFlags:	; 1 bytes @ 0x3
	global	___ftpack@exp
___ftpack@exp:	; 1 bytes @ 0x3
	global	___lbdiv@quotient
___lbdiv@quotient:	; 1 bytes @ 0x3
	global	___lbmod@counter
___lbmod@counter:	; 1 bytes @ 0x3
	global	GetTouchKeyValue@63
GetTouchKeyValue@63:	; 2 bytes @ 0x3
	ds	1
??_setMode:	; 1 bytes @ 0x4
??___awdiv:	; 1 bytes @ 0x4
??___awmod:	; 1 bytes @ 0x4
??___lwdiv:	; 1 bytes @ 0x4
	global	___awdiv@counter
___awdiv@counter:	; 1 bytes @ 0x4
	global	___awmod@counter
___awmod@counter:	; 1 bytes @ 0x4
	global	___ftpack@sign
___ftpack@sign:	; 1 bytes @ 0x4
	global	___lbmod@rem
___lbmod@rem:	; 1 bytes @ 0x4
	global	___lwdiv@counter
___lwdiv@counter:	; 1 bytes @ 0x4
	global	CheckKeyOldValue@79
CheckKeyOldValue@79:	; 2 bytes @ 0x4
	ds	1
??___ftpack:	; 1 bytes @ 0x5
	global	ADC_Sample@j
ADC_Sample@j:	; 1 bytes @ 0x5
	global	GetTouchKeyValue@62
GetTouchKeyValue@62:	; 1 bytes @ 0x5
	global	___awdiv@sign
___awdiv@sign:	; 1 bytes @ 0x5
	global	___awmod@sign
___awmod@sign:	; 1 bytes @ 0x5
	global	___lwdiv@quotient
___lwdiv@quotient:	; 2 bytes @ 0x5
	ds	1
??_SystemEnterSleep:	; 1 bytes @ 0x6
	global	ADC_Sample@adch
ADC_Sample@adch:	; 1 bytes @ 0x6
	global	CheckKeyOldValue@80
CheckKeyOldValue@80:	; 2 bytes @ 0x6
	global	___awdiv@quotient
___awdiv@quotient:	; 2 bytes @ 0x6
	ds	1
??_setBatStep:	; 1 bytes @ 0x7
	global	ADC_Sample@i
ADC_Sample@i:	; 1 bytes @ 0x7
	global	setBatStep@tempSubBatTime
setBatStep@tempSubBatTime:	; 2 bytes @ 0x7
	global	CheckOnceResult@73
CheckOnceResult@73:	; 2 bytes @ 0x7
	ds	1
	global	?___lwtoft
?___lwtoft:	; 3 bytes @ 0x8
	global	CheckKeyOldValue@78
CheckKeyOldValue@78:	; 1 bytes @ 0x8
	global	SystemEnterSleep@94
SystemEnterSleep@94:	; 2 bytes @ 0x8
	global	___lwtoft@c
___lwtoft@c:	; 2 bytes @ 0x8
	global	ADC_Sample@adsum
ADC_Sample@adsum:	; 4 bytes @ 0x8
	ds	1
	global	CheckOnceResult@70
CheckOnceResult@70:	; 1 bytes @ 0x9
	ds	1
	global	CheckOnceResult@72
CheckOnceResult@72:	; 2 bytes @ 0xA
	global	SystemEnterSleep@93
SystemEnterSleep@93:	; 2 bytes @ 0xA
	ds	1
??___lwtoft:	; 1 bytes @ 0xB
	global	?___ftdiv
?___ftdiv:	; 3 bytes @ 0xB
	global	___ftdiv@f2
___ftdiv@f2:	; 3 bytes @ 0xB
	ds	1
	global	CheckOnceResult@69
CheckOnceResult@69:	; 1 bytes @ 0xC
	global	ADC_Sample@admin
ADC_Sample@admin:	; 2 bytes @ 0xC
	global	SystemEnterSleep@92
SystemEnterSleep@92:	; 2 bytes @ 0xC
	ds	1
	global	CheckOnceResult@71
CheckOnceResult@71:	; 2 bytes @ 0xD
	ds	1
	global	SystemEnterSleep@91
SystemEnterSleep@91:	; 1 bytes @ 0xE
	global	ADC_Sample@admax
ADC_Sample@admax:	; 2 bytes @ 0xE
	global	___ftdiv@f1
___ftdiv@f1:	; 3 bytes @ 0xE
	ds	1
??_WorkSleep:	; 1 bytes @ 0xF
	global	CheckOnceResult@68
CheckOnceResult@68:	; 1 bytes @ 0xF
	ds	1
??_CheckTouchKey:	; 1 bytes @ 0x10
	global	ADC_Sample@ad_temp
ADC_Sample@ad_temp:	; 2 bytes @ 0x10
	ds	1
??___ftdiv:	; 1 bytes @ 0x11
	ds	1
??_checkHotAD:	; 1 bytes @ 0x12
	ds	2
	global	checkHotAD@ntc_temp
checkHotAD@ntc_temp:	; 1 bytes @ 0x14
	global	___ftdiv@cntr
___ftdiv@cntr:	; 1 bytes @ 0x14
	ds	1
	global	checkHotAD@i
checkHotAD@i:	; 1 bytes @ 0x15
	global	___ftdiv@f3
___ftdiv@f3:	; 3 bytes @ 0x15
	ds	1
??_showWork:	; 1 bytes @ 0x16
	ds	1
??_chrgCtr:	; 1 bytes @ 0x17
	ds	1
	global	___ftdiv@exp
___ftdiv@exp:	; 1 bytes @ 0x18
	ds	1
	global	___ftdiv@sign
___ftdiv@sign:	; 1 bytes @ 0x19
	ds	1
	global	?___fttol
?___fttol:	; 4 bytes @ 0x1A
	global	___fttol@f1
___fttol@f1:	; 3 bytes @ 0x1A
	ds	4
??___fttol:	; 1 bytes @ 0x1E
	ds	3
	global	___fttol@sign1
___fttol@sign1:	; 1 bytes @ 0x21
	ds	1
	global	___fttol@lval
___fttol@lval:	; 4 bytes @ 0x22
	ds	4
	global	___fttol@exp1
___fttol@exp1:	; 1 bytes @ 0x26
	ds	1
??_workCtr:	; 1 bytes @ 0x27
	global	workCtr@power_temp
workCtr@power_temp:	; 4 bytes @ 0x27
	ds	4
??_main:	; 1 bytes @ 0x2B
;!
;!Data Sizes:
;!    Strings     0
;!    Constant    95
;!    Data        6
;!    BSS         99
;!    Persistent  1
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMMON           14      5      11
;!    BANK0            80     43      79
;!    BANK1            80      0      65
;!    BANK2            80      0       0

;!
;!Pointer List with Targets:
;!
;!    None.


;!
;!Critical Paths under _main in COMMON
;!
;!    None.
;!
;!Critical Paths under _Isr_Timer in COMMON
;!
;!    _refreshLed->_ledOpen
;!
;!Critical Paths under _main in BANK0
;!
;!    _main->_workCtr
;!    _workCtr->___fttol
;!    ___lwtoft->___ftpack
;!    ___fttol->___ftdiv
;!    ___ftdiv->___lwtoft
;!    _setBatStep->___lwdiv
;!    _chrgCtr->_showWork
;!    _showWork->_checkHotAD
;!    _checkHotAD->_ADC_Sample
;!    _WorkSleep->_SystemEnterSleep
;!    _SystemEnterSleep->_GetTouchKeyValue
;!    _CheckTouchKey->_CheckOnceResult
;!    _TurnKeyFlags->_KeyClearIn
;!    _KeyClearIn->_KeyIsIn
;!    _KeyStopClear->_KeyClearOne
;!    _GetTouchKeyValue->_ClearResSum
;!    _CheckOnceResult->_KeyHave
;!    _CheckKeyOldValue->_KeyIsIn
;!
;!Critical Paths under _Isr_Timer in BANK0
;!
;!    None.
;!
;!Critical Paths under _main in BANK1
;!
;!    None.
;!
;!Critical Paths under _Isr_Timer in BANK1
;!
;!    None.
;!
;!Critical Paths under _main in BANK2
;!
;!    None.
;!
;!Critical Paths under _Isr_Timer in BANK2
;!
;!    None.

;;
;;Main: autosize = 0, tempsize = 0, incstack = 0, save=0
;;

;!
;!Call Graph Tables:
;!
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (0) _main                                                 0     0      0   14014
;!                      _CheckTouchKey
;!                        _Init_System
;!                          _KeyServer
;!                      _Refurbish_Sfr
;!                          _WorkSleep
;!                            _chrgCtr
;!                         _setBatStep
;!                            _workCtr
;! ---------------------------------------------------------------------------------
;! (1) _workCtr                                              4     4      0    5445
;!                                             39 BANK0      4     4      0
;!                         _ADC_Sample
;!                            ___ftdiv
;!                            ___fttol
;!                           ___lwtoft
;!                            _setMode
;! ---------------------------------------------------------------------------------
;! (2) _setMode                                              4     0      4     452
;!                                              0 BANK0      4     0      4
;! ---------------------------------------------------------------------------------
;! (2) ___lwtoft                                             3     0      3    1725
;!                                              8 BANK0      3     0      3
;!                           ___ftpack
;! ---------------------------------------------------------------------------------
;! (2) ___fttol                                             13     9      4     305
;!                                             26 BANK0     13     9      4
;!                            ___ftdiv (ARG)
;!                           ___lwtoft (ARG)
;! ---------------------------------------------------------------------------------
;! (2) ___ftdiv                                             15     9      6    2017
;!                                             11 BANK0     15     9      6
;!                           ___ftpack
;!                           ___lwtoft (ARG)
;! ---------------------------------------------------------------------------------
;! (3) ___ftpack                                             8     3      5    1629
;!                                              0 BANK0      8     3      5
;! ---------------------------------------------------------------------------------
;! (1) _setBatStep                                           2     2      0     538
;!                                              7 BANK0      2     2      0
;!                            ___lwdiv
;! ---------------------------------------------------------------------------------
;! (2) ___lwdiv                                              7     3      4     501
;!                                              0 BANK0      7     3      4
;! ---------------------------------------------------------------------------------
;! (1) _chrgCtr                                              0     0      0    3176
;!                           _showWork
;! ---------------------------------------------------------------------------------
;! (2) _showWork                                             1     1      0    3176
;!                                             22 BANK0      1     1      0
;!                            ___awdiv
;!                            ___awmod
;!                            ___lbdiv
;!                            ___lbmod
;!                         _checkHotAD
;! ---------------------------------------------------------------------------------
;! (3) _checkHotAD                                           4     4      0    1048
;!                                             18 BANK0      4     4      0
;!                         _ADC_Sample
;! ---------------------------------------------------------------------------------
;! (2) _ADC_Sample                                          18    17      1     912
;!                                              0 BANK0     18    17      1
;! ---------------------------------------------------------------------------------
;! (3) ___lbmod                                              5     4      1     492
;!                                              0 BANK0      5     4      1
;! ---------------------------------------------------------------------------------
;! (3) ___lbdiv                                              4     3      1     436
;!                                              0 BANK0      4     3      1
;! ---------------------------------------------------------------------------------
;! (3) ___awmod                                              6     2      4     594
;!                                              0 BANK0      6     2      4
;! ---------------------------------------------------------------------------------
;! (3) ___awdiv                                              8     4      4     606
;!                                              0 BANK0      8     4      4
;! ---------------------------------------------------------------------------------
;! (1) _WorkSleep                                            0     0      0     975
;!                      _Refurbish_Sfr
;!                   _SystemEnterSleep
;! ---------------------------------------------------------------------------------
;! (2) _SystemEnterSleep                                     9     9      0     975
;!                                              6 BANK0      9     9      0
;!                        _ClearResSum
;!                   _GetTouchKeyValue
;!                        _KeyClearOne
;! ---------------------------------------------------------------------------------
;! (2) _Refurbish_Sfr                                        0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _KeyServer                                            0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _Init_System                                          0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _CheckTouchKey                                        0     0      0    3880
;!                   _CheckKeyOldValue
;!                    _CheckOnceResult
;!                     _CheckValidTime
;!                        _ClearResSum
;!                   _GetTouchKeyValue
;!                       _KeyStopClear
;!                       _TurnKeyFlags
;! ---------------------------------------------------------------------------------
;! (2) _TurnKeyFlags                                         0     0      0     356
;!                         _KeyClearIn
;! ---------------------------------------------------------------------------------
;! (3) _KeyClearIn                                           1     1      0     356
;!                                              2 BANK0      1     1      0
;!                        _KeyClearOne
;!                            _KeyIsIn
;! ---------------------------------------------------------------------------------
;! (2) _KeyStopClear                                         1     1      0     254
;!                                              1 BANK0      1     1      0
;!                        _KeyClearOne
;! ---------------------------------------------------------------------------------
;! (3) _GetTouchKeyValue                                     5     5      0     263
;!                                              1 BANK0      5     5      0
;!                        _ClearResSum
;! ---------------------------------------------------------------------------------
;! (4) _ClearResSum                                          1     1      0      65
;!                                              0 BANK0      1     1      0
;! ---------------------------------------------------------------------------------
;! (2) _CheckValidTime                                       0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _CheckOnceResult                                     13    13      0    2103
;!                                              3 BANK0     13    13      0
;!                        _KeyClearOne
;!                            _KeyHave
;!                            _KeyIsIn
;! ---------------------------------------------------------------------------------
;! (3) _KeyHave                                              3     1      2     446
;!                                              0 BANK0      3     1      2
;! ---------------------------------------------------------------------------------
;! (3) _KeyClearOne                                          1     1      0     124
;!                                              0 BANK0      1     1      0
;! ---------------------------------------------------------------------------------
;! (2) _CheckKeyOldValue                                     7     7      0     839
;!                                              2 BANK0      7     7      0
;!                            _KeyIsIn
;! ---------------------------------------------------------------------------------
;! (4) _KeyIsIn                                              2     2      0     102
;!                                              0 BANK0      2     2      0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 4
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (5) _Isr_Timer                                            3     3      0    2058
;!                                              2 COMMON     3     3      0
;!                         _refreshLed
;! ---------------------------------------------------------------------------------
;! (6) _refreshLed                                           0     0      0    2058
;!                            _ledOpen
;! ---------------------------------------------------------------------------------
;! (7) _ledOpen                                              2     1      1    2058
;!                                              0 COMMON     2     1      1
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 7
;! ---------------------------------------------------------------------------------
;!
;! Call Graph Graphs:
;!
;! _main (ROOT)
;!   _CheckTouchKey
;!     _CheckKeyOldValue
;!       _KeyIsIn
;!     _CheckOnceResult
;!       _KeyClearOne
;!       _KeyHave
;!       _KeyIsIn
;!     _CheckValidTime
;!     _ClearResSum
;!     _GetTouchKeyValue
;!       _ClearResSum
;!     _KeyStopClear
;!       _KeyClearOne
;!     _TurnKeyFlags
;!       _KeyClearIn
;!         _KeyClearOne
;!         _KeyIsIn
;!   _Init_System
;!   _KeyServer
;!   _Refurbish_Sfr
;!   _WorkSleep
;!     _Refurbish_Sfr
;!     _SystemEnterSleep
;!       _ClearResSum
;!       _GetTouchKeyValue
;!         _ClearResSum
;!       _KeyClearOne
;!   _chrgCtr
;!     _showWork
;!       ___awdiv
;!       ___awmod
;!       ___lbdiv
;!       ___lbmod
;!       _checkHotAD
;!         _ADC_Sample
;!   _setBatStep
;!     ___lwdiv
;!   _workCtr
;!     _ADC_Sample
;!     ___ftdiv
;!       ___ftpack
;!       ___lwtoft (ARG)
;!         ___ftpack
;!     ___fttol
;!       ___ftdiv (ARG)
;!         ___ftpack
;!         ___lwtoft (ARG)
;!           ___ftpack
;!       ___lwtoft (ARG)
;!         ___ftpack
;!     ___lwtoft
;!       ___ftpack
;!     _setMode
;!
;! _Isr_Timer (ROOT)
;!   _refreshLed
;!     _ledOpen
;!

;! Address spaces:

;!Name               Size   Autos  Total    Cost      Usage
;!SFR3                 0      0       0       4        0.0%
;!BITSFR3              0      0       0       4        0.0%
;!BANK2               50      0       0       7        0.0%
;!BITBANK2            50      0       0      10        0.0%
;!SFR2                 0      0       0       5        0.0%
;!BITSFR2              0      0       0       5        0.0%
;!BANK1               50      0      41       6       81.3%
;!BITBANK1            50      0       0       5        0.0%
;!SFR1                 0      0       0       2        0.0%
;!BITSFR1              0      0       0       2        0.0%
;!BANK0               50     2B      4F       4       98.8%
;!BITBANK0            50      0       0       3        0.0%
;!SFR0                 0      0       0       1        0.0%
;!BITSFR0              0      0       0       1        0.0%
;!COMMON               E      5       B       1       78.6%
;!BITCOMMON            E      0       1       0        7.1%
;!CODE                 0      0       0       0        0.0%
;!DATA                 0      0      9B       9        0.0%
;!ABS                  0      0      9B       8        0.0%
;!NULL                 0      0       0       0        0.0%
;!STACK                0      0       0       2        0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 835 in file "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : B00/0
;;		On exit  : 300/100
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels required when called:    7
;; This function calls:
;;		_CheckTouchKey
;;		_Init_System
;;		_KeyServer
;;		_Refurbish_Sfr
;;		_WorkSleep
;;		_chrgCtr
;;		_setBatStep
;;		_workCtr
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext,global,class=CODE,delta=2,split=1,group=0
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	835
global __pmaintext
__pmaintext:	;psect for function _main
psect	maintext
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	835
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
;incstack = 0
	opt	stack 1
; Regs used in _main: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	837
	
l6396:	
;main.c: 838: firstLock = 1;
	fcall	_Init_System
	line	839
	
l6398:	
;main.c: 839: firstTime = 250;
	movlw	low(0FAh)
	movwf	(_firstTime)^080h
	line	843
	
l6400:	
;main.c: 841: {
;main.c: 843: if(B_MainLoop)
	btfss	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	goto	u6231
	goto	u6230
u6231:
	goto	l6400
u6230:
	line	845
	
l6402:	
;main.c: 844: {
;main.c: 845: B_MainLoop = 0;
	bcf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	line	846
# 846 "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
clrwdt ;# 
psect	maintext
	line	847
	
l6404:	
;main.c: 847: CheckTouchKey();
	fcall	_CheckTouchKey
	line	848
;main.c: 848: chrgCtr();
	fcall	_chrgCtr
	line	849
	
l6406:	
;main.c: 849: Refurbish_Sfr();
	fcall	_Refurbish_Sfr
	line	850
	
l6408:	
;main.c: 850: KeyServer();
	fcall	_KeyServer
	line	851
	
l6410:	
;main.c: 851: workCtr();
	fcall	_workCtr
	line	852
	
l6412:	
;main.c: 852: setBatStep();
	fcall	_setBatStep
	line	853
	
l6414:	
;main.c: 853: if(firstTime == 0 && chrgFlag == 0 && powerFlag == 0 )
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstTime)^080h),w
	btfss	status,2
	goto	u6241
	goto	u6240
u6241:
	goto	l6424
u6240:
	
l6416:	
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u6251
	goto	u6250
u6251:
	goto	l6424
u6250:
	
l6418:	
	movf	((_powerFlag)),w
	btfss	status,2
	goto	u6261
	goto	u6260
u6261:
	goto	l6424
u6260:
	line	855
	
l6420:	
;main.c: 854: {
;main.c: 855: showNumAShi = 0;
	clrf	(_showNumAShi)
	line	856
;main.c: 856: showNumAge = 0;
	clrf	(_showNumAge)
	line	857
;main.c: 857: showNumBShi = 0;
	clrf	(_showNumBShi)
	line	858
;main.c: 858: showNumBge = 0;
	clrf	(_showNumBge)
	line	859
;main.c: 859: showBatNumStep = 0;
	clrf	(_showBatNumStep)
	line	860
	
l6422:	
;main.c: 860: WorkSleep();
	fcall	_WorkSleep
	line	861
;main.c: 861: }
	goto	l6400
	line	864
	
l6424:	
;main.c: 862: else
;main.c: 863: {
;main.c: 864: time = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_time)^080h
	clrf	(_time+1)^080h
	goto	l6400
	global	start
	ljmp	start
	opt stack 0
	line	868
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_workCtr

;; *************** function _workCtr *****************
;; Defined at:
;;		line 711 in file "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  power_temp      4   39[BANK0 ] volatile unsigned long 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       4       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       4       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_ADC_Sample
;;		___ftdiv
;;		___fttol
;;		___lwtoft
;;		_setMode
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1,local,class=CODE,delta=2,merge=1,group=0
	line	711
global __ptext1
__ptext1:	;psect for function _workCtr
psect	text1
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	711
	global	__size_of_workCtr
	__size_of_workCtr	equ	__end_of_workCtr-_workCtr
	
_workCtr:	
;incstack = 0
	opt	stack 2
; Regs used in _workCtr: [wreg+status,2+status,0+pclath+cstack]
	line	713
	
l6270:	
;main.c: 713: test_adc = ADC_Sample(31, 0);
	clrf	(ADC_Sample@adldo)
	movlw	low(01Fh)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	714
	
l6272:	
;main.c: 714: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u5971
	goto	u5970
u5971:
	goto	l6278
u5970:
	line	718
	
l6274:	
;main.c: 715: {
;main.c: 716: volatile unsigned long power_temp;
;main.c: 718: power_temp = (unsigned long)(((4096UL*1.2*1000))/adresult);
	movlw	0x0
	movwf	(___ftdiv@f1)
	movlw	0x96
	movwf	(___ftdiv@f1+1)
	movlw	0x4a
	movwf	(___ftdiv@f1+2)
	movf	(_adresult+1),w	;volatile
	movwf	(___lwtoft@c+1)
	movf	(_adresult),w	;volatile
	movwf	(___lwtoft@c)
	fcall	___lwtoft
	movf	(0+(?___lwtoft)),w
	movwf	(___ftdiv@f2)
	movf	(1+(?___lwtoft)),w
	movwf	(___ftdiv@f2+1)
	movf	(2+(?___lwtoft)),w
	movwf	(___ftdiv@f2+2)
	fcall	___ftdiv
	movf	(0+(?___ftdiv)),w
	movwf	(___fttol@f1)
	movf	(1+(?___ftdiv)),w
	movwf	(___fttol@f1+1)
	movf	(2+(?___ftdiv)),w
	movwf	(___fttol@f1+2)
	fcall	___fttol
	movf	(3+(?___fttol)),w
	movwf	(workCtr@power_temp+3)	;volatile
	movf	(2+(?___fttol)),w
	movwf	(workCtr@power_temp+2)	;volatile
	movf	(1+(?___fttol)),w
	movwf	(workCtr@power_temp+1)	;volatile
	movf	(0+(?___fttol)),w
	movwf	(workCtr@power_temp)	;volatile

	line	719
	
l6276:	
;main.c: 719: power_ad = (unsigned int)(power_temp);
	movf	(workCtr@power_temp+1),w	;volatile
	movwf	(_power_ad+1)	;volatile
	movf	(workCtr@power_temp),w	;volatile
	movwf	(_power_ad)	;volatile
	line	722
	
l6278:	
;main.c: 720: }
;main.c: 722: if(power_ad < 3000)
	movlw	0Bh
	subwf	(_power_ad+1),w	;volatile
	movlw	0B8h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5981
	goto	u5980
u5981:
	goto	l6286
u5980:
	line	724
	
l6280:	
;main.c: 723: {
;main.c: 724: if(++lowBatTime > 1000)
	bsf	status, 5	;RP0=1, select bank1
	incf	(_lowBatTime)^080h,f
	skipnz
	incf	(_lowBatTime+1)^080h,f
	movlw	03h
	subwf	((_lowBatTime+1)^080h),w
	movlw	0E9h
	skipnz
	subwf	((_lowBatTime)^080h),w
	skipc
	goto	u5991
	goto	u5990
u5991:
	goto	l6288
u5990:
	line	726
	
l6282:	
;main.c: 725: {
;main.c: 726: lowBatTime = 0;
	clrf	(_lowBatTime)^080h
	clrf	(_lowBatTime+1)^080h
	line	727
	
l6284:	
;main.c: 727: lowBatLock = 1;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_lowBatLock)
	incf	(_lowBatLock),f
	line	728
;main.c: 728: modeStep = 0;
	clrf	(_modeStep)
	line	729
;main.c: 729: workStep = 0;
	clrf	(_workStep)
	line	730
;main.c: 730: powerFlag = 0;
	clrf	(_powerFlag)
	line	731
;main.c: 731: showWorkMinute = 0;
	clrf	(_showWorkMinute)
	line	732
;main.c: 732: count60s = 0;
	clrf	(_count60s)
	line	733
;main.c: 733: showBatStep = 0;
	clrf	(_showBatStep)
	goto	l6288
	line	738
	
l6286:	
;main.c: 736: else
;main.c: 737: {
;main.c: 738: lowBatTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_lowBatTime)^080h
	clrf	(_lowBatTime+1)^080h
	line	740
	
l6288:	
;main.c: 739: }
;main.c: 740: if(firstTime > 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstTime)^080h),w
	btfsc	status,2
	goto	u6001
	goto	u6000
u6001:
	goto	l6292
u6000:
	line	742
	
l6290:	
;main.c: 741: {
;main.c: 742: firstTime--;
	decf	(_firstTime)^080h,f
	line	744
	
l6292:	
;main.c: 743: }
;main.c: 744: if(showModeTime > 0)
	movf	((_showModeTime)^080h),w
iorwf	((_showModeTime+1)^080h),w
	btfsc	status,2
	goto	u6011
	goto	u6010
u6011:
	goto	l6296
u6010:
	line	746
	
l6294:	
;main.c: 745: {
;main.c: 746: showModeTime--;
	movlw	01h
	subwf	(_showModeTime)^080h,f
	movlw	0
	skipc
	decf	(_showModeTime+1)^080h,f
	subwf	(_showModeTime+1)^080h,f
	line	748
	
l6296:	
;main.c: 747: }
;main.c: 748: if(showWorkTime > 0)
	movf	((_showWorkTime)^080h),w
iorwf	((_showWorkTime+1)^080h),w
	btfsc	status,2
	goto	u6021
	goto	u6020
u6021:
	goto	l6300
u6020:
	line	750
	
l6298:	
;main.c: 749: {
;main.c: 750: showWorkTime--;
	movlw	01h
	subwf	(_showWorkTime)^080h,f
	movlw	0
	skipc
	decf	(_showWorkTime+1)^080h,f
	subwf	(_showWorkTime+1)^080h,f
	line	752
	
l6300:	
;main.c: 751: }
;main.c: 752: if(++count1s >= 250)
	movlw	low(0FAh)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_count1s),f
	subwf	((_count1s)),w
	skipc
	goto	u6031
	goto	u6030
u6031:
	goto	l1127
u6030:
	line	754
	
l6302:	
;main.c: 753: {
;main.c: 754: count1s = 0;
	clrf	(_count1s)
	line	755
	
l6304:	
;main.c: 755: if(++count60s >= 60)
	movlw	low(03Ch)
	incf	(_count60s),f
	subwf	((_count60s)),w
	skipc
	goto	u6041
	goto	u6040
u6041:
	goto	l6314
u6040:
	line	757
	
l6306:	
;main.c: 756: {
;main.c: 757: showWorkSecond = 60 - count60s;
	movf	(_count60s),w
	sublw	03Ch
	movwf	(_showWorkSecond)
	line	758
	
l6308:	
;main.c: 758: count60s = 0;
	clrf	(_count60s)
	line	759
	
l6310:	
;main.c: 759: if(showWorkMinute > 0)
	movf	((_showWorkMinute)),w
	btfsc	status,2
	goto	u6051
	goto	u6050
u6051:
	goto	l1127
u6050:
	line	761
	
l6312:	
;main.c: 760: {
;main.c: 761: showWorkMinute--;
	decf	(_showWorkMinute),f
	goto	l1127
	line	766
	
l6314:	
;main.c: 764: else
;main.c: 765: {
;main.c: 766: showWorkSecond = 60 - count60s;
	movf	(_count60s),w
	sublw	03Ch
	movwf	(_showWorkSecond)
	line	769
	
l1127:	
	line	770
;main.c: 767: }
;main.c: 769: }
;main.c: 770: if(showWorkMinute == 0)
	movf	((_showWorkMinute)),w
	btfss	status,2
	goto	u6061
	goto	u6060
u6061:
	goto	l6318
u6060:
	line	772
	
l6316:	
;main.c: 771: {
;main.c: 772: modeStep = 0;
	clrf	(_modeStep)
	line	773
;main.c: 773: workStep = 0;
	clrf	(_workStep)
	line	774
;main.c: 774: powerFlag = 0;
	clrf	(_powerFlag)
	line	775
;main.c: 775: showWorkMinute = 0;
	clrf	(_showWorkMinute)
	line	776
;main.c: 776: showWorkSecond = 0;
	clrf	(_showWorkSecond)
	line	777
;main.c: 777: count60s = 0;
	clrf	(_count60s)
	line	780
	
l6318:	
;main.c: 778: }
;main.c: 780: if(powerFlag > 0 && workStep == 0 && modeStep == 0)
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u6071
	goto	u6070
u6071:
	goto	l6328
u6070:
	
l6320:	
	movf	((_workStep)),w
	btfss	status,2
	goto	u6081
	goto	u6080
u6081:
	goto	l6328
u6080:
	
l6322:	
	movf	((_modeStep)),w
	btfss	status,2
	goto	u6091
	goto	u6090
u6091:
	goto	l6328
u6090:
	line	782
	
l6324:	
;main.c: 781: {
;main.c: 782: if(++closeTime > 1250)
	bsf	status, 5	;RP0=1, select bank1
	incf	(_closeTime)^080h,f
	skipnz
	incf	(_closeTime+1)^080h,f
	movlw	04h
	subwf	((_closeTime+1)^080h),w
	movlw	0E3h
	skipnz
	subwf	((_closeTime)^080h),w
	skipc
	goto	u6101
	goto	u6100
u6101:
	goto	l6330
u6100:
	line	784
	
l6326:	
;main.c: 783: {
;main.c: 784: closeTime = 0;
	clrf	(_closeTime)^080h
	clrf	(_closeTime+1)^080h
	line	785
;main.c: 785: powerFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_powerFlag)
	goto	l6330
	line	790
	
l6328:	
;main.c: 788: else
;main.c: 789: {
;main.c: 790: closeTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_closeTime)^080h
	clrf	(_closeTime+1)^080h
	line	792
	
l6330:	
;main.c: 791: }
;main.c: 792: workTime++;
	bsf	status, 5	;RP0=1, select bank1
	incf	(_workTime)^080h,f
	skipnz
	incf	(_workTime+1)^080h,f
	line	793
	
l6332:	
;main.c: 793: if(workStep == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_workStep)),w
	btfss	status,2
	goto	u6111
	goto	u6110
u6111:
	goto	l6336
u6110:
	line	795
	
l6334:	
;main.c: 794: {
;main.c: 795: RA1 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1073/8)^080h,(1073)&7	;volatile
	line	796
;main.c: 796: }
	goto	l6348
	line	797
	
l6336:	
;main.c: 797: else if(workStep == 1)
		decf	((_workStep)),w
	btfss	status,2
	goto	u6121
	goto	u6120
u6121:
	goto	l6340
u6120:
	line	799
	
l6338:	
;main.c: 798: {
;main.c: 799: setMode(850,425);
	movlw	052h
	movwf	(setMode@maxTime)
	movlw	03h
	movwf	((setMode@maxTime))+1
	movlw	0A9h
	movwf	(setMode@halfTime)
	movlw	01h
	movwf	((setMode@halfTime))+1
	fcall	_setMode
	line	800
;main.c: 800: }
	goto	l6348
	line	801
	
l6340:	
;main.c: 801: else if(workStep == 2)
		movlw	2
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6131
	goto	u6130
u6131:
	goto	l6344
u6130:
	line	803
	
l6342:	
;main.c: 802: {
;main.c: 803: setMode(850,642);
	movlw	052h
	movwf	(setMode@maxTime)
	movlw	03h
	movwf	((setMode@maxTime))+1
	movlw	082h
	movwf	(setMode@halfTime)
	movlw	02h
	movwf	((setMode@halfTime))+1
	fcall	_setMode
	line	804
;main.c: 804: }
	goto	l6348
	line	805
	
l6344:	
;main.c: 805: else if(workStep == 3)
		movlw	3
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6141
	goto	u6140
u6141:
	goto	l1138
u6140:
	line	807
	
l6346:	
;main.c: 806: {
;main.c: 807: setMode(640,425);
	movlw	080h
	movwf	(setMode@maxTime)
	movlw	02h
	movwf	((setMode@maxTime))+1
	movlw	0A9h
	movwf	(setMode@halfTime)
	movlw	01h
	movwf	((setMode@halfTime))+1
	fcall	_setMode
	goto	l6348
	line	809
	
l1138:	
	
l6348:	
;main.c: 808: }
;main.c: 809: if(modeStep == 1)
	bcf	status, 5	;RP0=0, select bank0
		decf	((_modeStep)),w
	btfss	status,2
	goto	u6151
	goto	u6150
u6151:
	goto	l6352
u6150:
	line	811
	
l6350:	
;main.c: 810: {
;main.c: 811: RA0 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1072/8)^080h,(1072)&7	;volatile
	line	812
;main.c: 812: RB5 = 1;
	bcf	status, 5	;RP0=0, select bank0
	bsf	(53/8),(53)&7	;volatile
	line	814
;main.c: 814: }
	goto	l1148
	line	815
	
l6352:	
;main.c: 815: else if(modeStep == 2)
		movlw	2
	xorwf	((_modeStep)),w
	btfss	status,2
	goto	u6161
	goto	u6160
u6161:
	goto	l6356
u6160:
	goto	l6350
	line	820
	
l6356:	
;main.c: 820: else if(modeStep == 3)
		movlw	3
	xorwf	((_modeStep)),w
	btfss	status,2
	goto	u6171
	goto	u6170
u6171:
	goto	l1146
u6170:
	goto	l6350
	line	825
	
l1146:	
	line	827
;main.c: 825: else
;main.c: 826: {
;main.c: 827: RA0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1072/8)^080h,(1072)&7	;volatile
	line	828
;main.c: 828: RB5 = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(53/8),(53)&7	;volatile
	line	830
	
l1148:	
	return
	opt stack 0
GLOBAL	__end_of_workCtr
	__end_of_workCtr:
	signat	_workCtr,89
	global	_setMode

;; *************** function _setMode *****************
;; Defined at:
;;		line 636 in file "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;  maxTime         2    0[BANK0 ] unsigned int 
;;  halfTime        2    2[BANK0 ] unsigned int 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/100
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       4       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       4       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text2,local,class=CODE,delta=2,merge=1,group=0
	line	636
global __ptext2
__ptext2:	;psect for function _setMode
psect	text2
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	636
	global	__size_of_setMode
	__size_of_setMode	equ	__end_of_setMode-_setMode
	
_setMode:	
;incstack = 0
	opt	stack 3
; Regs used in _setMode: [wreg+status,2]
	line	638
	
l5818:	
;main.c: 638: if(workTime < maxTime)
	movf	(setMode@maxTime+1),w
	bsf	status, 5	;RP0=1, select bank1
	subwf	(_workTime+1)^080h,w
	skipz
	goto	u5125
	bcf	status, 5	;RP0=0, select bank0
	movf	(setMode@maxTime),w
	bsf	status, 5	;RP0=1, select bank1
	subwf	(_workTime)^080h,w
u5125:
	skipnc
	goto	u5121
	goto	u5120
u5121:
	goto	l5824
u5120:
	line	640
	
l5820:	
;main.c: 639: {
;main.c: 640: if(workTime < halfTime)
	bcf	status, 5	;RP0=0, select bank0
	movf	(setMode@halfTime+1),w
	bsf	status, 5	;RP0=1, select bank1
	subwf	(_workTime+1)^080h,w
	skipz
	goto	u5135
	bcf	status, 5	;RP0=0, select bank0
	movf	(setMode@halfTime),w
	bsf	status, 5	;RP0=1, select bank1
	subwf	(_workTime)^080h,w
u5135:
	skipnc
	goto	u5131
	goto	u5130
u5131:
	goto	l1104
u5130:
	line	642
	
l5822:	
;main.c: 641: {
;main.c: 642: RA1 = 1;
	bsf	(1073/8)^080h,(1073)&7	;volatile
	line	643
;main.c: 643: }
	goto	l1107
	line	644
	
l1104:	
	line	646
;main.c: 644: else
;main.c: 645: {
;main.c: 646: RA1 = 0;
	bcf	(1073/8)^080h,(1073)&7	;volatile
	goto	l1107
	line	651
	
l5824:	
;main.c: 649: else
;main.c: 650: {
;main.c: 651: workTime = 0;
	clrf	(_workTime)^080h
	clrf	(_workTime+1)^080h
	line	653
	
l1107:	
	return
	opt stack 0
GLOBAL	__end_of_setMode
	__end_of_setMode:
	signat	_setMode,8313
	global	___lwtoft

;; *************** function ___lwtoft *****************
;; Defined at:
;;		line 28 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwtoft.c"
;; Parameters:    Size  Location     Type
;;  c               2    8[BANK0 ] unsigned int 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  3    8[BANK0 ] float 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       3       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       3       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		___ftpack
;; This function is called by:
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text3,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwtoft.c"
	line	28
global __ptext3
__ptext3:	;psect for function ___lwtoft
psect	text3
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwtoft.c"
	line	28
	global	__size_of___lwtoft
	__size_of___lwtoft	equ	__end_of___lwtoft-___lwtoft
	
___lwtoft:	
;incstack = 0
	opt	stack 2
; Regs used in ___lwtoft: [wreg+status,2+status,0+pclath+cstack]
	line	30
	
l6028:	
	movf	(___lwtoft@c),w
	movwf	(___ftpack@arg)
	movf	(___lwtoft@c+1),w
	movwf	(___ftpack@arg+1)
	clrf	(___ftpack@arg+2)
	movlw	low(08Eh)
	movwf	(___ftpack@exp)
	clrf	(___ftpack@sign)
	fcall	___ftpack
	movf	(0+(?___ftpack)),w
	movwf	(?___lwtoft)
	movf	(1+(?___ftpack)),w
	movwf	(?___lwtoft+1)
	movf	(2+(?___ftpack)),w
	movwf	(?___lwtoft+2)
	line	31
	
l2710:	
	return
	opt stack 0
GLOBAL	__end_of___lwtoft
	__end_of___lwtoft:
	signat	___lwtoft,4219
	global	___fttol

;; *************** function ___fttol *****************
;; Defined at:
;;		line 44 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\fttol.c"
;; Parameters:    Size  Location     Type
;;  f1              3   26[BANK0 ] float 
;; Auto vars:     Size  Location     Type
;;  lval            4   34[BANK0 ] unsigned long 
;;  exp1            1   38[BANK0 ] unsigned char 
;;  sign1           1   33[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  4   26[BANK0 ] long 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       4       0       0
;;      Locals:         0       6       0       0
;;      Temps:          0       3       0       0
;;      Totals:         0      13       0       0
;;Total ram usage:       13 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text4,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\fttol.c"
	line	44
global __ptext4
__ptext4:	;psect for function ___fttol
psect	text4
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\fttol.c"
	line	44
	global	__size_of___fttol
	__size_of___fttol	equ	__end_of___fttol-___fttol
	
___fttol:	
;incstack = 0
	opt	stack 3
; Regs used in ___fttol: [wreg+status,2+status,0]
	line	49
	
l4760:	
	movf	(___fttol@f1),w
	movwf	((??___fttol+0)+0)
	movf	(___fttol@f1+1),w
	movwf	((??___fttol+0)+0+1)
	movf	(___fttol@f1+2),w
	movwf	((??___fttol+0)+0+2)
	clrc
	rlf	(??___fttol+0)+1,w
	rlf	(??___fttol+0)+2,w
	movwf	(___fttol@exp1)
	movf	(((___fttol@exp1))),w
	btfss	status,2
	goto	u3131
	goto	u3130
u3131:
	goto	l4764
u3130:
	line	50
	
l4762:	
	clrf	(?___fttol)
	clrf	(?___fttol+1)
	clrf	(?___fttol+2)
	clrf	(?___fttol+3)
	goto	l2601
	line	51
	
l4764:	
	movf	(___fttol@f1),w
	movwf	((??___fttol+0)+0)
	movf	(___fttol@f1+1),w
	movwf	((??___fttol+0)+0+1)
	movf	(___fttol@f1+2),w
	movwf	((??___fttol+0)+0+2)
	movlw	017h
u3145:
	clrc
	rrf	(??___fttol+0)+2,f
	rrf	(??___fttol+0)+1,f
	rrf	(??___fttol+0)+0,f
u3140:
	addlw	-1
	skipz
	goto	u3145
	movf	0+(??___fttol+0)+0,w
	movwf	(___fttol@sign1)
	line	52
	
l4766:	
	bsf	(___fttol@f1)+(15/8),(15)&7
	line	53
	
l4768:	
	movlw	0FFh
	andwf	(___fttol@f1),f
	movlw	0FFh
	andwf	(___fttol@f1+1),f
	movlw	0
	andwf	(___fttol@f1+2),f
	line	54
	
l4770:	
	movf	(___fttol@f1),w
	movwf	(___fttol@lval)
	movf	(___fttol@f1+1),w
	movwf	((___fttol@lval))+1
	movf	(___fttol@f1+2),w
	movwf	((___fttol@lval))+2
	clrf	((___fttol@lval))+3
	line	55
	
l4772:	
	movlw	08Eh
	subwf	(___fttol@exp1),f
	line	56
	
l4774:	
	btfss	(___fttol@exp1),7
	goto	u3151
	goto	u3150
u3151:
	goto	l4784
u3150:
	line	57
	
l4776:	
	movf	(___fttol@exp1),w
	xorlw	80h
	addlw	-((-15)^80h)
	skipnc
	goto	u3161
	goto	u3160
u3161:
	goto	l4780
u3160:
	goto	l4762
	line	60
	
l4780:	
	clrc
	rrf	(___fttol@lval+3),f
	rrf	(___fttol@lval+2),f
	rrf	(___fttol@lval+1),f
	rrf	(___fttol@lval),f
	line	61
	
l4782:	
	incfsz	(___fttol@exp1),f
	goto	u3171
	goto	u3170
u3171:
	goto	l4780
u3170:
	goto	l4792
	line	63
	
l4784:	
	movlw	low(018h)
	subwf	(___fttol@exp1),w
	skipc
	goto	u3181
	goto	u3180
u3181:
	goto	l4790
u3180:
	goto	l4762
	line	66
	
l4788:	
	clrc
	rlf	(___fttol@lval),f
	rlf	(___fttol@lval+1),f
	rlf	(___fttol@lval+2),f
	rlf	(___fttol@lval+3),f
	line	67
	decf	(___fttol@exp1),f
	line	65
	
l4790:	
	movf	((___fttol@exp1)),w
	btfss	status,2
	goto	u3191
	goto	u3190
u3191:
	goto	l4788
u3190:
	line	70
	
l4792:	
	movf	((___fttol@sign1)),w
	btfsc	status,2
	goto	u3201
	goto	u3200
u3201:
	goto	l4796
u3200:
	line	71
	
l4794:	
	comf	(___fttol@lval),f
	comf	(___fttol@lval+1),f
	comf	(___fttol@lval+2),f
	comf	(___fttol@lval+3),f
	incf	(___fttol@lval),f
	skipnz
	incf	(___fttol@lval+1),f
	skipnz
	incf	(___fttol@lval+2),f
	skipnz
	incf	(___fttol@lval+3),f
	line	72
	
l4796:	
	movf	(___fttol@lval+3),w
	movwf	(?___fttol+3)
	movf	(___fttol@lval+2),w
	movwf	(?___fttol+2)
	movf	(___fttol@lval+1),w
	movwf	(?___fttol+1)
	movf	(___fttol@lval),w
	movwf	(?___fttol)

	line	73
	
l2601:	
	return
	opt stack 0
GLOBAL	__end_of___fttol
	__end_of___fttol:
	signat	___fttol,4220
	global	___ftdiv

;; *************** function ___ftdiv *****************
;; Defined at:
;;		line 56 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\ftdiv.c"
;; Parameters:    Size  Location     Type
;;  f2              3   11[BANK0 ] float 
;;  f1              3   14[BANK0 ] float 
;; Auto vars:     Size  Location     Type
;;  f3              3   21[BANK0 ] float 
;;  sign            1   25[BANK0 ] unsigned char 
;;  exp             1   24[BANK0 ] unsigned char 
;;  cntr            1   20[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  3   11[BANK0 ] float 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       6       0       0
;;      Locals:         0       6       0       0
;;      Temps:          0       3       0       0
;;      Totals:         0      15       0       0
;;Total ram usage:       15 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		___ftpack
;; This function is called by:
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text5,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\ftdiv.c"
	line	56
global __ptext5
__ptext5:	;psect for function ___ftdiv
psect	text5
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\ftdiv.c"
	line	56
	global	__size_of___ftdiv
	__size_of___ftdiv	equ	__end_of___ftdiv-___ftdiv
	
___ftdiv:	
;incstack = 0
	opt	stack 2
; Regs used in ___ftdiv: [wreg+status,2+status,0+pclath+cstack]
	line	63
	
l4720:	
	movf	(___ftdiv@f1),w
	movwf	((??___ftdiv+0)+0)
	movf	(___ftdiv@f1+1),w
	movwf	((??___ftdiv+0)+0+1)
	movf	(___ftdiv@f1+2),w
	movwf	((??___ftdiv+0)+0+2)
	clrc
	rlf	(??___ftdiv+0)+1,w
	rlf	(??___ftdiv+0)+2,w
	movwf	(___ftdiv@exp)
	movf	(((___ftdiv@exp))),w
	btfss	status,2
	goto	u3091
	goto	u3090
u3091:
	goto	l4724
u3090:
	line	64
	
l4722:	
	clrf	(?___ftdiv)
	clrf	(?___ftdiv+1)
	clrf	(?___ftdiv+2)
	goto	l2565
	line	65
	
l4724:	
	movf	(___ftdiv@f2),w
	movwf	((??___ftdiv+0)+0)
	movf	(___ftdiv@f2+1),w
	movwf	((??___ftdiv+0)+0+1)
	movf	(___ftdiv@f2+2),w
	movwf	((??___ftdiv+0)+0+2)
	clrc
	rlf	(??___ftdiv+0)+1,w
	rlf	(??___ftdiv+0)+2,w
	movwf	(___ftdiv@sign)
	movf	(((___ftdiv@sign))),w
	btfss	status,2
	goto	u3101
	goto	u3100
u3101:
	goto	l2566
u3100:
	line	66
	
l4726:	
	clrf	(?___ftdiv)
	clrf	(?___ftdiv+1)
	clrf	(?___ftdiv+2)
	goto	l2565
	
l2566:	
	line	67
	clrf	(___ftdiv@f3)
	clrf	(___ftdiv@f3+1)
	clrf	(___ftdiv@f3+2)
	line	68
	
l4728:	
	movlw	low(089h)
	addwf	(___ftdiv@sign),w
	movwf	(??___ftdiv+0)+0
	movf	0+(??___ftdiv+0)+0,w
	subwf	(___ftdiv@exp),f
	line	69
	
l4730:	
	movf	0+(___ftdiv@f1)+02h,w
	movwf	(___ftdiv@sign)
	line	70
	
l4732:	
	movf	0+(___ftdiv@f2)+02h,w
	xorwf	(___ftdiv@sign),f
	line	71
	
l4734:	
	movlw	low(080h)
	andwf	(___ftdiv@sign),f
	line	72
	
l4736:	
	bsf	(___ftdiv@f1)+(15/8),(15)&7
	line	73
	
l4738:	
	movlw	0FFh
	andwf	(___ftdiv@f1),f
	movlw	0FFh
	andwf	(___ftdiv@f1+1),f
	movlw	0
	andwf	(___ftdiv@f1+2),f
	line	74
	
l4740:	
	bsf	(___ftdiv@f2)+(15/8),(15)&7
	line	75
	
l4742:	
	movlw	0FFh
	andwf	(___ftdiv@f2),f
	movlw	0FFh
	andwf	(___ftdiv@f2+1),f
	movlw	0
	andwf	(___ftdiv@f2+2),f
	line	76
	
l4744:	
	movlw	low(018h)
	movwf	(___ftdiv@cntr)
	line	78
	
l4746:	
	clrc
	rlf	(___ftdiv@f3),f
	rlf	(___ftdiv@f3+1),f
	rlf	(___ftdiv@f3+2),f
	line	79
	movf	(___ftdiv@f2+2),w
	subwf	(___ftdiv@f1+2),w
	skipz
	goto	u3115
	movf	(___ftdiv@f2+1),w
	subwf	(___ftdiv@f1+1),w
	skipz
	goto	u3115
	movf	(___ftdiv@f2),w
	subwf	(___ftdiv@f1),w
u3115:
	skipc
	goto	u3111
	goto	u3110
u3111:
	goto	l4752
u3110:
	line	80
	
l4748:	
	movf	(___ftdiv@f2),w
	subwf	(___ftdiv@f1),f
	movf	(___ftdiv@f2+1),w
	skipc
	incfsz	(___ftdiv@f2+1),w
	subwf	(___ftdiv@f1+1),f
	movf	(___ftdiv@f2+2),w
	skipc
	incf	(___ftdiv@f2+2),w
	subwf	(___ftdiv@f1+2),f
	line	81
	
l4750:	
	bsf	(___ftdiv@f3)+(0/8),(0)&7
	line	83
	
l4752:	
	clrc
	rlf	(___ftdiv@f1),f
	rlf	(___ftdiv@f1+1),f
	rlf	(___ftdiv@f1+2),f
	line	84
	
l4754:	
	decfsz	(___ftdiv@cntr),f
	goto	u3121
	goto	u3120
u3121:
	goto	l4746
u3120:
	line	85
	
l4756:	
	movf	(___ftdiv@f3),w
	movwf	(___ftpack@arg)
	movf	(___ftdiv@f3+1),w
	movwf	(___ftpack@arg+1)
	movf	(___ftdiv@f3+2),w
	movwf	(___ftpack@arg+2)
	movf	(___ftdiv@exp),w
	movwf	(___ftpack@exp)
	movf	(___ftdiv@sign),w
	movwf	(___ftpack@sign)
	fcall	___ftpack
	movf	(0+(?___ftpack)),w
	movwf	(?___ftdiv)
	movf	(1+(?___ftpack)),w
	movwf	(?___ftdiv+1)
	movf	(2+(?___ftpack)),w
	movwf	(?___ftdiv+2)
	line	86
	
l2565:	
	return
	opt stack 0
GLOBAL	__end_of___ftdiv
	__end_of___ftdiv:
	signat	___ftdiv,8315
	global	___ftpack

;; *************** function ___ftpack *****************
;; Defined at:
;;		line 62 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\float.c"
;; Parameters:    Size  Location     Type
;;  arg             3    0[BANK0 ] unsigned um
;;  exp             1    3[BANK0 ] unsigned char 
;;  sign            1    4[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  3    0[BANK0 ] float 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       5       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       3       0       0
;;      Totals:         0       8       0       0
;;Total ram usage:        8 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		___ftdiv
;;		___lwtoft
;; This function uses a non-reentrant model
;;
psect	text6,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\float.c"
	line	62
global __ptext6
__ptext6:	;psect for function ___ftpack
psect	text6
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\float.c"
	line	62
	global	__size_of___ftpack
	__size_of___ftpack	equ	__end_of___ftpack-___ftpack
	
___ftpack:	
;incstack = 0
	opt	stack 2
; Regs used in ___ftpack: [wreg+status,2+status,0]
	line	64
	
l4228:	
	movf	((___ftpack@exp)),w
	btfsc	status,2
	goto	u2281
	goto	u2280
u2281:
	goto	l2512
u2280:
	
l4230:	
	movf	(___ftpack@arg+2),w
	iorwf	(___ftpack@arg+1),w
	iorwf	(___ftpack@arg),w
	skipz
	goto	u2291
	goto	u2290
u2291:
	goto	l4234
u2290:
	
l2512:	
	line	65
	clrf	(?___ftpack)
	clrf	(?___ftpack+1)
	clrf	(?___ftpack+2)
	goto	l2513
	line	67
	
l4232:	
	incf	(___ftpack@exp),f
	line	68
	clrc
	rrf	(___ftpack@arg+2),f
	rrf	(___ftpack@arg+1),f
	rrf	(___ftpack@arg),f
	line	66
	
l4234:	
	movlw	low highword(0FE0000h)
	andwf	(___ftpack@arg+2),w
	btfss	status,2
	goto	u2301
	goto	u2300
u2301:
	goto	l4232
u2300:
	goto	l4238
	line	71
	
l4236:	
	incf	(___ftpack@exp),f
	line	72
	incf	(___ftpack@arg),f
	skipnz
	incf	(___ftpack@arg+1),f
	skipnz
	incf	(___ftpack@arg+2),f
	line	73
	clrc
	rrf	(___ftpack@arg+2),f
	rrf	(___ftpack@arg+1),f
	rrf	(___ftpack@arg),f
	line	70
	
l4238:	
	movlw	low highword(0FF0000h)
	andwf	(___ftpack@arg+2),w
	btfss	status,2
	goto	u2311
	goto	u2310
u2311:
	goto	l4236
u2310:
	goto	l4242
	line	76
	
l4240:	
	decf	(___ftpack@exp),f
	line	77
	clrc
	rlf	(___ftpack@arg),f
	rlf	(___ftpack@arg+1),f
	rlf	(___ftpack@arg+2),f
	line	75
	
l4242:	
	btfsc	(___ftpack@arg+1),(15)&7
	goto	u2321
	goto	u2320
u2321:
	goto	l2524
u2320:
	
l4244:	
	movlw	low(02h)
	subwf	(___ftpack@exp),w
	skipnc
	goto	u2331
	goto	u2330
u2331:
	goto	l4240
u2330:
	
l2524:	
	line	79
	btfsc	(___ftpack@exp),(0)&7
	goto	u2341
	goto	u2340
u2341:
	goto	l2525
u2340:
	line	80
	
l4246:	
	bcf	(___ftpack@arg)+(15/8),(15)&7
	
l2525:	
	line	81
	clrc
	rrf	(___ftpack@exp),f
	line	82
	
l4248:	
	movf	(___ftpack@exp),w
	movwf	((??___ftpack+0)+0+2)
	clrf	((??___ftpack+0)+0+1)
	clrf	((??___ftpack+0)+0+0)
	movf	0+(??___ftpack+0)+0,w
	iorwf	(___ftpack@arg),f
	movf	1+(??___ftpack+0)+0,w
	iorwf	(___ftpack@arg+1),f
	movf	2+(??___ftpack+0)+0,w
	iorwf	(___ftpack@arg+2),f
	line	83
	movf	((___ftpack@sign)),w
	btfsc	status,2
	goto	u2351
	goto	u2350
u2351:
	goto	l2526
u2350:
	line	84
	
l4250:	
	bsf	(___ftpack@arg)+(23/8),(23)&7
	
l2526:	
	line	85
	line	86
	
l2513:	
	return
	opt stack 0
GLOBAL	__end_of___ftpack
	__end_of___ftpack:
	signat	___ftpack,12411
	global	_setBatStep

;; *************** function _setBatStep *****************
;; Defined at:
;;		line 424 in file "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  tempSubBatTi    2    7[BANK0 ] unsigned int 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       2       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       2       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		___lwdiv
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text7,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	424
global __ptext7
__ptext7:	;psect for function _setBatStep
psect	text7
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	424
	global	__size_of_setBatStep
	__size_of_setBatStep	equ	__end_of_setBatStep-_setBatStep
	
_setBatStep:	
;incstack = 0
	opt	stack 3
; Regs used in _setBatStep: [wreg+status,2+status,0+pclath+cstack]
	line	426
	
l6178:	
;main.c: 426: if(lowBatLock == 1)
		decf	((_lowBatLock)),w
	btfss	status,2
	goto	u5731
	goto	u5730
u5731:
	goto	l6182
u5730:
	line	428
	
l6180:	
;main.c: 427: {
;main.c: 428: showBatStep = 0;
	clrf	(_showBatStep)
	line	429
;main.c: 429: curBatStep = 0;
	clrf	(_curBatStep)
	line	430
;main.c: 430: }
	goto	l1069
	line	431
	
l6182:	
;main.c: 431: else if(power_ad < 3000)
	movlw	0Bh
	subwf	(_power_ad+1),w	;volatile
	movlw	0B8h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5741
	goto	u5740
u5741:
	goto	l6192
u5740:
	line	433
	
l6184:	
;main.c: 432: {
;main.c: 433: if(count1s == 0)
	movf	((_count1s)),w
	btfss	status,2
	goto	u5751
	goto	u5750
u5751:
	goto	l1049
u5750:
	line	435
	
l6186:	
;main.c: 434: {
;main.c: 435: if(showBatStep > 1)
	movlw	low(02h)
	subwf	(_showBatStep),w
	skipc
	goto	u5761
	goto	u5760
u5761:
	goto	l1050
u5760:
	line	437
	
l6188:	
;main.c: 436: {
;main.c: 437: if(chrgFlag == 0)
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u5771
	goto	u5770
u5771:
	goto	l1052
u5770:
	line	438
	
l6190:	
;main.c: 438: showBatStep--;
	decf	(_showBatStep),f
	goto	l1052
	line	440
	
l1050:	
	line	442
;main.c: 440: else
;main.c: 441: {
;main.c: 442: showBatStep = 1;
	clrf	(_showBatStep)
	incf	(_showBatStep),f
	line	443
	
l1052:	
	line	444
;main.c: 443: }
;main.c: 444: curBatStep = 1;
	clrf	(_curBatStep)
	incf	(_curBatStep),f
	line	445
	
l1049:	
	line	446
;main.c: 445: }
;main.c: 446: curBatStep = 1;
	clrf	(_curBatStep)
	incf	(_curBatStep),f
	line	447
;main.c: 447: }
	goto	l1069
	line	450
	
l6192:	
;main.c: 448: else
;main.c: 449: {
;main.c: 450: if(power_ad < 3600)
	movlw	0Eh
	subwf	(_power_ad+1),w	;volatile
	movlw	010h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5781
	goto	u5780
u5781:
	goto	l6196
u5780:
	line	452
	
l6194:	
;main.c: 451: {
;main.c: 452: curBatStep = (power_ad - 3000)/30;
	movlw	01Eh
	movwf	(___lwdiv@divisor)
	clrf	(___lwdiv@divisor+1)
	movf	(_power_ad),w	;volatile
	addlw	low(0F448h)
	movwf	(___lwdiv@dividend)
	movf	(_power_ad+1),w	;volatile
	skipnc
	addlw	1
	addlw	high(0F448h)
	movwf	1+(___lwdiv@dividend)
	fcall	___lwdiv
	movf	(0+(?___lwdiv)),w
	movwf	(_curBatStep)
	line	453
;main.c: 453: }
	goto	l6198
	line	456
	
l6196:	
;main.c: 454: else
;main.c: 455: {
;main.c: 456: curBatStep = 20 + ((power_ad - 3600)/5);
	movlw	05h
	movwf	(___lwdiv@divisor)
	clrf	(___lwdiv@divisor+1)
	movf	(_power_ad),w	;volatile
	addlw	low(0F1F0h)
	movwf	(___lwdiv@dividend)
	movf	(_power_ad+1),w	;volatile
	skipnc
	addlw	1
	addlw	high(0F1F0h)
	movwf	1+(___lwdiv@dividend)
	fcall	___lwdiv
	movf	(0+(?___lwdiv)),w
	addlw	014h
	movwf	(_curBatStep)
	line	458
	
l6198:	
;main.c: 457: }
;main.c: 458: if(curBatStep > 99)
	movlw	low(064h)
	subwf	(_curBatStep),w
	skipc
	goto	u5791
	goto	u5790
u5791:
	goto	l6202
u5790:
	line	460
	
l6200:	
;main.c: 459: {
;main.c: 460: curBatStep = 99;
	movlw	low(063h)
	movwf	(_curBatStep)
	line	463
	
l6202:	
;main.c: 461: }
;main.c: 463: if(chrgFlag)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u5801
	goto	u5800
u5801:
	goto	l6228
u5800:
	line	465
	
l6204:	
;main.c: 464: {
;main.c: 465: if(chrgFullFlag && showBatStep < 99)
	movf	((_chrgFullFlag)),w
	btfsc	status,2
	goto	u5811
	goto	u5810
u5811:
	goto	l6214
u5810:
	
l6206:	
	movlw	low(063h)
	subwf	(_showBatStep),w
	skipnc
	goto	u5821
	goto	u5820
u5821:
	goto	l6214
u5820:
	line	467
	
l6208:	
;main.c: 466: {
;main.c: 467: if(++count15s >= 7500)
	bsf	status, 5	;RP0=1, select bank1
	incf	(_count15s)^080h,f
	skipnz
	incf	(_count15s+1)^080h,f
	movlw	01Dh
	subwf	((_count15s+1)^080h),w
	movlw	04Ch
	skipnz
	subwf	((_count15s)^080h),w
	skipc
	goto	u5831
	goto	u5830
u5831:
	goto	l6216
u5830:
	line	469
	
l6210:	
;main.c: 468: {
;main.c: 469: count15s = 0;
	clrf	(_count15s)^080h
	clrf	(_count15s+1)^080h
	line	470
	
l6212:	
;main.c: 470: showBatStep++;
	incf	(_showBatStep),f
	goto	l6216
	line	475
	
l6214:	
;main.c: 473: else
;main.c: 474: {
;main.c: 475: count15s = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_count15s)^080h
	clrf	(_count15s+1)^080h
	line	477
	
l6216:	
;main.c: 476: }
;main.c: 477: if(curBatStep > showBatStep)
	bcf	status, 5	;RP0=0, select bank0
	movf	(_curBatStep),w
	subwf	(_showBatStep),w
	skipnc
	goto	u5841
	goto	u5840
u5841:
	goto	l6226
u5840:
	line	479
	
l6218:	
;main.c: 478: {
;main.c: 479: if(++count30s >= 15000 && showBatStep < 99)
	incf	(_count30s),f
	skipnz
	incf	(_count30s+1),f
	movlw	03Ah
	subwf	((_count30s+1)),w
	movlw	098h
	skipnz
	subwf	((_count30s)),w
	skipc
	goto	u5851
	goto	u5850
u5851:
	goto	l1053
u5850:
	
l6220:	
	movlw	low(063h)
	subwf	(_showBatStep),w
	skipnc
	goto	u5861
	goto	u5860
u5861:
	goto	l1053
u5860:
	line	481
	
l6222:	
;main.c: 480: {
;main.c: 481: count30s = 0;
	clrf	(_count30s)
	clrf	(_count30s+1)
	line	482
	
l6224:	
;main.c: 482: showBatStep++;
	incf	(_showBatStep),f
	goto	l1069
	line	488
	
l6226:	
;main.c: 486: else
;main.c: 487: {
;main.c: 488: count30s = 0;
	clrf	(_count30s)
	clrf	(_count30s+1)
	goto	l1069
	line	493
	
l6228:	
;main.c: 491: else
;main.c: 492: {
;main.c: 493: unsigned int tempSubBatTime = 15000;
	movlw	098h
	movwf	(setBatStep@tempSubBatTime)
	movlw	03Ah
	movwf	((setBatStep@tempSubBatTime))+1
	line	494
;main.c: 494: if(showBatStep < 40)
	movlw	low(028h)
	subwf	(_showBatStep),w
	skipnc
	goto	u5871
	goto	u5870
u5871:
	goto	l1065
u5870:
	line	496
	
l6230:	
;main.c: 495: {
;main.c: 496: tempSubBatTime = 8000;
	movlw	040h
	movwf	(setBatStep@tempSubBatTime)
	movlw	01Fh
	movwf	((setBatStep@tempSubBatTime))+1
	line	497
	
l1065:	
	line	498
;main.c: 497: }
;main.c: 498: if(curBatStep < showBatStep && showBatStep > 1)
	movf	(_showBatStep),w
	subwf	(_curBatStep),w
	skipnc
	goto	u5881
	goto	u5880
u5881:
	goto	l6226
u5880:
	
l6232:	
	movlw	low(02h)
	subwf	(_showBatStep),w
	skipc
	goto	u5891
	goto	u5890
u5891:
	goto	l6226
u5890:
	line	500
	
l6234:	
;main.c: 499: {
;main.c: 500: if(++count30s >= tempSubBatTime && showBatStep > 1)
	incf	(_count30s),f
	skipnz
	incf	(_count30s+1),f
	movf	(setBatStep@tempSubBatTime+1),w
	subwf	((_count30s+1)),w
	skipz
	goto	u5905
	movf	(setBatStep@tempSubBatTime),w
	subwf	((_count30s)),w
u5905:
	skipc
	goto	u5901
	goto	u5900
u5901:
	goto	l1053
u5900:
	
l6236:	
	movlw	low(02h)
	subwf	(_showBatStep),w
	skipc
	goto	u5911
	goto	u5910
u5911:
	goto	l1053
u5910:
	line	502
	
l6238:	
;main.c: 501: {
;main.c: 502: count30s = 0;
	clrf	(_count30s)
	clrf	(_count30s+1)
	line	503
	
l6240:	
;main.c: 503: showBatStep--;
	decf	(_showBatStep),f
	goto	l1069
	line	512
	
l1053:	
	line	513
	
l1069:	
	return
	opt stack 0
GLOBAL	__end_of_setBatStep
	__end_of_setBatStep:
	signat	_setBatStep,89
	global	___lwdiv

;; *************** function ___lwdiv *****************
;; Defined at:
;;		line 6 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwdiv.c"
;; Parameters:    Size  Location     Type
;;  divisor         2    0[BANK0 ] unsigned int 
;;  dividend        2    2[BANK0 ] unsigned int 
;; Auto vars:     Size  Location     Type
;;  quotient        2    5[BANK0 ] unsigned int 
;;  counter         1    4[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    0[BANK0 ] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       4       0       0
;;      Locals:         0       3       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       7       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_setBatStep
;; This function uses a non-reentrant model
;;
psect	text8,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwdiv.c"
	line	6
global __ptext8
__ptext8:	;psect for function ___lwdiv
psect	text8
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwdiv.c"
	line	6
	global	__size_of___lwdiv
	__size_of___lwdiv	equ	__end_of___lwdiv-___lwdiv
	
___lwdiv:	
;incstack = 0
	opt	stack 3
; Regs used in ___lwdiv: [wreg+status,2+status,0]
	line	14
	
l6002:	
	clrf	(___lwdiv@quotient)
	clrf	(___lwdiv@quotient+1)
	line	15
	
l6004:	
	movf	((___lwdiv@divisor)),w
iorwf	((___lwdiv@divisor+1)),w
	btfsc	status,2
	goto	u5451
	goto	u5450
u5451:
	goto	l6024
u5450:
	line	16
	
l6006:	
	clrf	(___lwdiv@counter)
	incf	(___lwdiv@counter),f
	line	17
	goto	l6010
	line	18
	
l6008:	
	clrc
	rlf	(___lwdiv@divisor),f
	rlf	(___lwdiv@divisor+1),f
	line	19
	incf	(___lwdiv@counter),f
	line	17
	
l6010:	
	btfss	(___lwdiv@divisor+1),(15)&7
	goto	u5461
	goto	u5460
u5461:
	goto	l6008
u5460:
	line	22
	
l6012:	
	clrc
	rlf	(___lwdiv@quotient),f
	rlf	(___lwdiv@quotient+1),f
	line	23
	
l6014:	
	movf	(___lwdiv@divisor+1),w
	subwf	(___lwdiv@dividend+1),w
	skipz
	goto	u5475
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),w
u5475:
	skipc
	goto	u5471
	goto	u5470
u5471:
	goto	l6020
u5470:
	line	24
	
l6016:	
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),f
	movf	(___lwdiv@divisor+1),w
	skipc
	decf	(___lwdiv@dividend+1),f
	subwf	(___lwdiv@dividend+1),f
	line	25
	
l6018:	
	bsf	(___lwdiv@quotient)+(0/8),(0)&7
	line	27
	
l6020:	
	clrc
	rrf	(___lwdiv@divisor+1),f
	rrf	(___lwdiv@divisor),f
	line	28
	
l6022:	
	decfsz	(___lwdiv@counter),f
	goto	u5481
	goto	u5480
u5481:
	goto	l6012
u5480:
	line	30
	
l6024:	
	movf	(___lwdiv@quotient+1),w
	movwf	(?___lwdiv+1)
	movf	(___lwdiv@quotient),w
	movwf	(?___lwdiv)
	line	31
	
l2695:	
	return
	opt stack 0
GLOBAL	__end_of___lwdiv
	__end_of___lwdiv:
	signat	___lwdiv,8314
	global	_chrgCtr

;; *************** function _chrgCtr *****************
;; Defined at:
;;		line 591 in file "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 0/100
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    6
;; This function calls:
;;		_showWork
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text9,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	591
global __ptext9
__ptext9:	;psect for function _chrgCtr
psect	text9
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	591
	global	__size_of_chrgCtr
	__size_of_chrgCtr	equ	__end_of_chrgCtr-_chrgCtr
	
_chrgCtr:	
;incstack = 0
	opt	stack 1
; Regs used in _chrgCtr: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	593
	
l6244:	
;main.c: 593: if(PORTA & 0x20)
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	btfss	(134)^080h,(5)&7	;volatile
	goto	u5921
	goto	u5920
u5921:
	goto	l6260
u5920:
	line	595
	
l6246:	
;main.c: 596: firstLock = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgFlag)
	incf	(_chrgFlag),f
	line	597
	
l6248:	
;main.c: 597: lowBatLock = 0;
	clrf	(_lowBatLock)
	line	599
	
l6250:	
;main.c: 599: if(PORTA & 0x40)
	bsf	status, 5	;RP0=1, select bank1
	btfss	(134)^080h,(6)&7	;volatile
	goto	u5931
	goto	u5930
u5931:
	goto	l6258
u5930:
	line	601
	
l6252:	
;main.c: 600: {
;main.c: 601: if(++chrgFullTime > 200)
	movlw	low(0C9h)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_chrgFullTime),f
	subwf	((_chrgFullTime)),w
	skipc
	goto	u5941
	goto	u5940
u5941:
	goto	l6262
u5940:
	line	603
	
l6254:	
;main.c: 602: {
;main.c: 603: chrgFullTime = 0;
	clrf	(_chrgFullTime)
	line	604
	
l6256:	
;main.c: 604: chrgFullFlag = 1;
	clrf	(_chrgFullFlag)
	incf	(_chrgFullFlag),f
	goto	l6262
	line	609
	
l6258:	
;main.c: 607: else
;main.c: 608: {
;main.c: 609: chrgFullTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgFullTime)
	goto	l6262
	line	615
	
l6260:	
;main.c: 613: else
;main.c: 614: {
;main.c: 615: chrgFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgFlag)
	line	616
;main.c: 616: chrgFullTime = 0;
	clrf	(_chrgFullTime)
	line	617
;main.c: 617: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	line	621
	
l6262:	
;main.c: 620: }
;main.c: 621: if(firstTime == 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstTime)^080h),w
	btfss	status,2
	goto	u5951
	goto	u5950
u5951:
	goto	l6266
u5950:
	line	623
	
l6264:	
;main.c: 622: {
;main.c: 623: showWork();
	fcall	_showWork
	line	624
;main.c: 624: }
	goto	l1100
	line	627
	
l6266:	
;main.c: 625: else
;main.c: 626: {
;main.c: 627: if(showBatStep < curBatStep)
	bcf	status, 5	;RP0=0, select bank0
	movf	(_curBatStep),w
	subwf	(_showBatStep),w
	skipnc
	goto	u5961
	goto	u5960
u5961:
	goto	l1100
u5960:
	line	629
	
l6268:	
;main.c: 628: {
;main.c: 629: showBatStep = curBatStep;
	movf	(_curBatStep),w
	movwf	(_showBatStep)
	line	633
	
l1100:	
	return
	opt stack 0
GLOBAL	__end_of_chrgCtr
	__end_of_chrgCtr:
	signat	_chrgCtr,89
	global	_showWork

;; *************** function _showWork *****************
;; Defined at:
;;		line 516 in file "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 300/100
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       1       0       0
;;      Totals:         0       1       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		___awdiv
;;		___awmod
;;		___lbdiv
;;		___lbmod
;;		_checkHotAD
;; This function is called by:
;;		_chrgCtr
;; This function uses a non-reentrant model
;;
psect	text10,local,class=CODE,delta=2,merge=1,group=0
	line	516
global __ptext10
__ptext10:	;psect for function _showWork
psect	text10
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	516
	global	__size_of_showWork
	__size_of_showWork	equ	__end_of_showWork-_showWork
	
_showWork:	
;incstack = 0
	opt	stack 1
; Regs used in _showWork: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	518
	
l5758:	
;main.c: 518: if(powerFlag > 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u5031
	goto	u5030
u5031:
	goto	l5816
u5030:
	line	520
	
l5760:	
;main.c: 519: {
;main.c: 520: if(showModeTime > 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_showModeTime)^080h),w
iorwf	((_showModeTime+1)^080h),w
	btfsc	status,2
	goto	u5041
	goto	u5040
u5041:
	goto	l5770
u5040:
	line	522
	
l5762:	
;main.c: 521: {
;main.c: 522: showNumAShi = 0;
	clrf	(_showNumAShi)
	line	523
	
l5764:	
;main.c: 523: showNumAge = numArray[10];
	movlw	low((((_numArray+0Ah)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_showNumAge)
	line	524
	
l5766:	
;main.c: 524: showNumBShi = numArray[modeStep];
	movf	(_modeStep),w
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumBShi)
	line	525
	
l5768:	
;main.c: 525: showNumBge = 0;
	clrf	(_showNumBge)
	line	527
;main.c: 527: }
	goto	l5798
	line	528
	
l5770:	
;main.c: 528: else if(showWorkTime > 0)
	movf	((_showWorkTime)^080h),w
iorwf	((_showWorkTime+1)^080h),w
	btfsc	status,2
	goto	u5051
	goto	u5050
u5051:
	goto	l5780
u5050:
	line	530
	
l5772:	
;main.c: 529: {
;main.c: 530: showNumAShi = 0;
	clrf	(_showNumAShi)
	line	531
	
l5774:	
;main.c: 531: showNumAge = numArray[11];
	movlw	low((((_numArray+0Bh)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_showNumAge)
	line	532
	
l5776:	
;main.c: 532: showNumBShi = numArray[workStep];
	movf	(_workStep),w
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumBShi)
	goto	l5768
	line	535
	
l5780:	
;main.c: 535: else if(showWorkSecond % 20 >= 10)
	movlw	low(014h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(___lbmod@divisor)
	movf	(_showWorkSecond),w
	fcall	___lbmod
	movwf	(??_showWork+0)+0
	movlw	0Ah
	subwf	(??_showWork+0)+0,w
	skipc
	goto	u5061
	goto	u5060
u5061:
	goto	l5792
u5060:
	line	537
	
l5782:	
;main.c: 536: {
;main.c: 537: checkHotAD();
	fcall	_checkHotAD
	line	538
	
l5784:	
;main.c: 538: if(showWorkSecond == 0)
	movf	((_showWorkSecond)),w
	btfss	status,2
	goto	u5071
	goto	u5070
u5071:
	goto	l5788
u5070:
	line	540
	
l5786:	
;main.c: 539: {
;main.c: 540: showNumAShi = numArray[showWorkMinute/10];
	movlw	low(0Ah)
	movwf	(___lbdiv@divisor)
	movf	(_showWorkMinute),w
	fcall	___lbdiv
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	541
;main.c: 541: showNumAge = numArray[showWorkMinute%10];
	movlw	low(0Ah)
	movwf	(___lbmod@divisor)
	movf	(_showWorkMinute),w
	fcall	___lbmod
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	542
;main.c: 542: }
	goto	l5790
	line	545
	
l5788:	
;main.c: 543: else
;main.c: 544: {
;main.c: 545: showNumAShi = numArray[(showWorkMinute-1)/10];
	movf	(_showWorkMinute),w
	movwf	(___awdiv@dividend)
	clrf	(___awdiv@dividend+1)
	movlw	-1
	addwf	(___awdiv@dividend),f
	skipc
	decf	(___awdiv@dividend+1),f
	movlw	0Ah
	movwf	(___awdiv@divisor)
	clrf	(___awdiv@divisor+1)
	fcall	___awdiv
	movf	(0+(?___awdiv)),w
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	546
;main.c: 546: showNumAge = numArray[(showWorkMinute-1)%10];
	movf	(_showWorkMinute),w
	movwf	(___awmod@dividend)
	clrf	(___awmod@dividend+1)
	movlw	-1
	addwf	(___awmod@dividend),f
	skipc
	decf	(___awmod@dividend+1),f
	movlw	0Ah
	movwf	(___awmod@divisor)
	clrf	(___awmod@divisor+1)
	fcall	___awmod
	movf	(0+(?___awmod)),w
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	549
	
l5790:	
;main.c: 547: }
;main.c: 549: showNumAShi |= 0x80;
	bsf	(_showNumAShi)+(7/8),(7)&7
	line	551
;main.c: 551: showNumBShi = numArray[showWorkSecond/10];
	movlw	low(0Ah)
	movwf	(___lbdiv@divisor)
	movf	(_showWorkSecond),w
	fcall	___lbdiv
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumBShi)
	line	552
;main.c: 552: showNumBge = numArray[showWorkSecond%10];
	movlw	low(0Ah)
	movwf	(___lbmod@divisor)
	movf	(_showWorkSecond),w
	fcall	___lbmod
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumBge)
	line	553
;main.c: 553: }
	goto	l5798
	line	556
	
l5792:	
;main.c: 554: else
;main.c: 555: {
;main.c: 556: showNumAShi = 0;
	clrf	(_showNumAShi)
	line	557
	
l5794:	
;main.c: 557: showNumAge = numArray[showNtcTemp/10];
	movlw	low(0Ah)
	movwf	(___lbdiv@divisor)
	movf	(_showNtcTemp),w
	fcall	___lbdiv
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	558
	
l5796:	
;main.c: 558: showNumBShi = numArray[showNtcTemp%10];
	movlw	low(0Ah)
	movwf	(___lbmod@divisor)
	movf	(_showNtcTemp),w
	fcall	___lbmod
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumBShi)
	line	559
;main.c: 559: showNumBge = 0;
	clrf	(_showNumBge)
	line	561
	
l5798:	
;main.c: 560: }
;main.c: 561: if(showBatStep < 25)
	movlw	low(019h)
	subwf	(_showBatStep),w
	skipnc
	goto	u5081
	goto	u5080
u5081:
	goto	l5802
u5080:
	line	563
	
l5800:	
;main.c: 562: {
;main.c: 563: showBatNumStep = 0x01;
	clrf	(_showBatNumStep)
	incf	(_showBatNumStep),f
	line	564
;main.c: 564: }
	goto	l5814
	line	565
	
l5802:	
;main.c: 565: else if(showBatStep < 50)
	movlw	low(032h)
	subwf	(_showBatStep),w
	skipnc
	goto	u5091
	goto	u5090
u5091:
	goto	l5806
u5090:
	line	567
	
l5804:	
;main.c: 566: {
;main.c: 567: showBatNumStep = 0x03;
	movlw	low(03h)
	movwf	(_showBatNumStep)
	line	568
;main.c: 568: }
	goto	l5814
	line	569
	
l5806:	
;main.c: 569: else if(showBatStep < 50)
	movlw	low(032h)
	subwf	(_showBatStep),w
	skipnc
	goto	u5101
	goto	u5100
u5101:
	goto	l5810
u5100:
	line	571
	
l5808:	
;main.c: 570: {
;main.c: 571: showBatNumStep = 0x07;
	movlw	low(07h)
	movwf	(_showBatNumStep)
	line	572
;main.c: 572: }
	goto	l5814
	line	573
	
l5810:	
;main.c: 573: else if(showBatStep < 100)
	movlw	low(064h)
	subwf	(_showBatStep),w
	skipnc
	goto	u5111
	goto	u5110
u5111:
	goto	l1084
u5110:
	line	575
	
l5812:	
;main.c: 574: {
;main.c: 575: showBatNumStep = 0x0F;
	movlw	low(0Fh)
	movwf	(_showBatNumStep)
	goto	l5814
	line	577
	
l1084:	
	
l5814:	
;main.c: 576: }
;main.c: 577: showBatNumStep |= 0xF0;
	movlw	low(0F0h)
	iorwf	(_showBatNumStep),f
	line	579
;main.c: 579: }
	goto	l1089
	line	582
	
l5816:	
;main.c: 580: else
;main.c: 581: {
;main.c: 582: showNumAShi = 0;
	clrf	(_showNumAShi)
	line	583
;main.c: 583: showNumAge = 0;
	clrf	(_showNumAge)
	line	584
;main.c: 584: showNumBShi = 0;
	clrf	(_showNumBShi)
	line	585
;main.c: 585: showNumBge = 0;
	clrf	(_showNumBge)
	line	586
;main.c: 586: showBatNumStep = 0;
	clrf	(_showBatNumStep)
	line	589
	
l1089:	
	return
	opt stack 0
GLOBAL	__end_of_showWork
	__end_of_showWork:
	signat	_showWork,89
	global	_checkHotAD

;; *************** function _checkHotAD *****************
;; Defined at:
;;		line 655 in file "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               1   21[BANK0 ] unsigned char 
;;  ntc_temp        1   20[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       2       0       0
;;      Temps:          0       2       0       0
;;      Totals:         0       4       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_ADC_Sample
;; This function is called by:
;;		_showWork
;; This function uses a non-reentrant model
;;
psect	text11,local,class=CODE,delta=2,merge=1,group=0
	line	655
global __ptext11
__ptext11:	;psect for function _checkHotAD
psect	text11
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	655
	global	__size_of_checkHotAD
	__size_of_checkHotAD	equ	__end_of_checkHotAD-_checkHotAD
	
_checkHotAD:	
;incstack = 0
	opt	stack 1
; Regs used in _checkHotAD: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	657
	
l5452:	
;main.c: 657: test_adc = ADC_Sample(12, 0);
	clrf	(ADC_Sample@adldo)
	movlw	low(0Ch)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	658
	
l5454:	
;main.c: 658: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u4611
	goto	u4610
u4611:
	goto	l1117
u4610:
	line	660
	
l5456:	
;main.c: 659: {
;main.c: 660: hotData = adresult;
	movf	(_adresult+1),w	;volatile
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_hotData+1)^080h
	bcf	status, 5	;RP0=0, select bank0
	movf	(_adresult),w	;volatile
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_hotData)^080h
	line	696
;main.c: 661: static const unsigned int adc_table[] = {
;main.c: 662: 2057,
;main.c: 663: 2006,
;main.c: 664: 1957,
;main.c: 665: 1907,
;main.c: 666: 1858,
;main.c: 667: 1810,
;main.c: 668: 1763,
;main.c: 669: 1716,
;main.c: 670: 1669,
;main.c: 671: 1622,
;main.c: 672: 1578,
;main.c: 673: 1534,
;main.c: 674: 1490,
;main.c: 675: 1448,
;main.c: 676: 1406,
;main.c: 677: 1365,
;main.c: 678: 1325,
;main.c: 679: 1286,
;main.c: 680: 1248,
;main.c: 681: 1210,
;main.c: 682: 1174,
;main.c: 683: 1138,
;main.c: 684: 1104,
	movlw	low(0Ah)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(checkHotAD@ntc_temp)
	line	697
;main.c: 697: i = 31;
	movlw	low(01Fh)
	movwf	(checkHotAD@i)
	line	698
;main.c: 698: while (i > 0)
	goto	l5464
	line	700
	
l5458:	
;main.c: 699: {
;main.c: 700: i--;
	decf	(checkHotAD@i),f
	line	701
	
l5460:	
;main.c: 701: if (hotData <= adc_table[i])
	clrc
	rlf	(checkHotAD@i),w
	addlw	low((((checkHotAD@adc_table)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(??_checkHotAD+0)+0
	fcall	stringdir
	movwf	(??_checkHotAD+0)+0+1
	bsf	status, 5	;RP0=1, select bank1
	movf	(_hotData+1)^080h,w
	bcf	status, 5	;RP0=0, select bank0
	subwf	1+(??_checkHotAD+0)+0,w
	skipz
	goto	u4625
	bsf	status, 5	;RP0=1, select bank1
	movf	(_hotData)^080h,w
	bcf	status, 5	;RP0=0, select bank0
	subwf	0+(??_checkHotAD+0)+0,w
u4625:
	skipc
	goto	u4621
	goto	u4620
u4621:
	goto	l5464
u4620:
	line	703
	
l5462:	
;main.c: 702: {
;main.c: 703: ntc_temp = i + 10;
	movf	(checkHotAD@i),w
	addlw	0Ah
	movwf	(checkHotAD@ntc_temp)
	line	704
;main.c: 704: break;
	goto	l5466
	line	698
	
l5464:	
	movf	((checkHotAD@i)),w
	btfss	status,2
	goto	u4631
	goto	u4630
u4631:
	goto	l5458
u4630:
	line	707
	
l5466:	
;main.c: 705: }
;main.c: 706: }
;main.c: 707: showNtcTemp = ntc_temp;
	movf	(checkHotAD@ntc_temp),w
	movwf	(_showNtcTemp)
	line	709
	
l1117:	
	return
	opt stack 0
GLOBAL	__end_of_checkHotAD
	__end_of_checkHotAD:
	signat	_checkHotAD,89
	global	_ADC_Sample

;; *************** function _ADC_Sample *****************
;; Defined at:
;;		line 354 in file "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;  adch            1    wreg     unsigned char 
;;  adldo           1    0[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;  adch            1    6[BANK0 ] unsigned char 
;;  j               1    5[BANK0 ] unsigned char 
;;  adsum           4    8[BANK0 ] volatile unsigned long 
;;  ad_temp         2   16[BANK0 ] volatile unsigned int 
;;  admax           2   14[BANK0 ] volatile unsigned int 
;;  admin           2   12[BANK0 ] volatile unsigned int 
;;  i               1    7[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       1       0       0
;;      Locals:         0      13       0       0
;;      Temps:          0       4       0       0
;;      Totals:         0      18       0       0
;;Total ram usage:       18 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_checkHotAD
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text12,local,class=CODE,delta=2,merge=1,group=0
	line	354
global __ptext12
__ptext12:	;psect for function _ADC_Sample
psect	text12
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	354
	global	__size_of_ADC_Sample
	__size_of_ADC_Sample	equ	__end_of_ADC_Sample-_ADC_Sample
	
_ADC_Sample:	
;incstack = 0
	opt	stack 3
; Regs used in _ADC_Sample: [wreg+status,2+status,0]
;ADC_Sample@adch stored from wreg
	movwf	(ADC_Sample@adch)
	line	356
	
l5352:	
;main.c: 356: volatile unsigned long adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	357
	
l5354:	
;main.c: 357: volatile unsigned int admin = 0, admax = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	358
;main.c: 358: volatile unsigned int ad_temp = 0;
	clrf	(ADC_Sample@ad_temp)	;volatile
	clrf	(ADC_Sample@ad_temp+1)	;volatile
	line	360
	
l5356:	
;main.c: 360: if ((!LDO_EN) && (adldo & 0x04) )
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1202/8)^080h,(1202)&7	;volatile
	goto	u4441
	goto	u4440
u4441:
	goto	l5362
u4440:
	
l5358:	
	bcf	status, 5	;RP0=0, select bank0
	btfss	(ADC_Sample@adldo),(2)&7
	goto	u4451
	goto	u4450
u4451:
	goto	l5362
u4450:
	line	363
	
l5360:	
;main.c: 361: {
;main.c: 363: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	line	364
;main.c: 364: _delay((unsigned long)((100)*(8000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	66
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
movwf	((??_ADC_Sample+0)+0),f
	u6277:
decfsz	(??_ADC_Sample+0)+0,f
	goto	u6277
opt asmopt_pop

	line	365
;main.c: 365: }
	goto	l5364
	line	367
	
l5362:	
;main.c: 366: else
;main.c: 367: ADCON1 = adldo;
	bcf	status, 5	;RP0=0, select bank0
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	line	369
	
l5364:	
;main.c: 369: if(adch & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(ADC_Sample@adch),(4)&7
	goto	u4461
	goto	u4460
u4461:
	goto	l5370
u4460:
	line	371
	
l5366:	
;main.c: 370: {
;main.c: 371: CHS4 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1206/8)^080h,(1206)&7	;volatile
	line	372
	
l5368:	
;main.c: 372: adch &= 0x0f;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(ADC_Sample@adch),f
	line	374
	
l5370:	
	line	375
	
l5372:	
;main.c: 375: for (i = 0; i < 10; i++)
	clrf	(ADC_Sample@i)
	line	377
	
l5378:	
;main.c: 376: {
;main.c: 377: ADCON0 = (unsigned char)(0X41 | (adch << 2));
	movf	(ADC_Sample@adch),w
	movwf	(??_ADC_Sample+0)+0
	movlw	(02h)-1
u4475:
	clrc
	rlf	(??_ADC_Sample+0)+0,f
	addlw	-1
	skipz
	goto	u4475
	clrc
	rlf	(??_ADC_Sample+0)+0,w
	iorlw	041h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	378
# 378 "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
nop ;# 
	line	379
# 379 "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
nop ;# 
	line	380
# 380 "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
nop ;# 
	line	381
# 381 "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
nop ;# 
psect	text12
	line	382
	
l5380:	
;main.c: 382: GODONE = 1;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bsf	(1193/8)^080h,(1193)&7	;volatile
	line	384
	
l5382:	
;main.c: 384: unsigned char j = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(ADC_Sample@j)
	line	385
;main.c: 385: while (GODONE)
	goto	l1032
	
l1033:	
	line	387
;main.c: 386: {
;main.c: 387: _delay((unsigned long)((2)*(8000000/4000000.0)));
		opt asmopt_push
	opt asmopt_off
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	opt asmopt_pop

	line	389
;main.c: 389: if (0 == (--j))
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	decfsz	(ADC_Sample@j),f
	goto	u4481
	goto	u4480
u4481:
	goto	l1032
u4480:
	line	390
	
l5384:	
;main.c: 390: return 0;
	movlw	low(0)
	goto	l1035
	line	391
	
l1032:	
	line	385
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1193/8)^080h,(1193)&7	;volatile
	goto	u4491
	goto	u4490
u4491:
	goto	l1033
u4490:
	line	393
	
l5388:	
;main.c: 391: }
;main.c: 393: ad_temp = (unsigned int)((ADRESH << 4) + (ADRESL >> 4));
	movf	(153)^080h,w	;volatile
	bcf	status, 5	;RP0=0, select bank0
	movwf	(ADC_Sample@ad_temp)	;volatile
	clrf	(ADC_Sample@ad_temp+1)	;volatile
	swapf	(ADC_Sample@ad_temp),f	;volatile
	swapf	(ADC_Sample@ad_temp+1),f	;volatile
	movlw	0f0h
	andwf	(ADC_Sample@ad_temp+1),f	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	andlw	0fh
	iorwf	(ADC_Sample@ad_temp+1),f	;volatile
	movlw	0f0h
	andwf	(ADC_Sample@ad_temp),f	;volatile
	
l5390:	
	bsf	status, 5	;RP0=1, select bank1
	swapf	(152)^080h,w	;volatile
	andlw	(0ffh shr 4) & 0ffh
	bcf	status, 5	;RP0=0, select bank0
	addwf	(ADC_Sample@ad_temp),f	;volatile
	skipnc
	incf	(ADC_Sample@ad_temp+1),f	;volatile
	line	395
	
l5392:	
;main.c: 395: if (0 == admax)
	movf	((ADC_Sample@admax)),w	;volatile
iorwf	((ADC_Sample@admax+1)),w	;volatile
	btfss	status,2
	goto	u4501
	goto	u4500
u4501:
	goto	l5396
u4500:
	line	397
	
l5394:	
;main.c: 396: {
;main.c: 397: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	line	398
;main.c: 398: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	399
;main.c: 399: }
	goto	l1038
	line	400
	
l5396:	
;main.c: 400: else if (ad_temp > admax)
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	subwf	(ADC_Sample@admax+1),w	;volatile
	skipz
	goto	u4515
	movf	(ADC_Sample@ad_temp),w	;volatile
	subwf	(ADC_Sample@admax),w	;volatile
u4515:
	skipnc
	goto	u4511
	goto	u4510
u4511:
	goto	l5400
u4510:
	line	401
	
l5398:	
;main.c: 401: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	goto	l1038
	line	402
	
l5400:	
;main.c: 402: else if (ad_temp < admin)
	movf	(ADC_Sample@admin+1),w	;volatile
	subwf	(ADC_Sample@ad_temp+1),w	;volatile
	skipz
	goto	u4525
	movf	(ADC_Sample@admin),w	;volatile
	subwf	(ADC_Sample@ad_temp),w	;volatile
u4525:
	skipnc
	goto	u4521
	goto	u4520
u4521:
	goto	l1038
u4520:
	line	403
	
l5402:	
;main.c: 403: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	405
	
l1038:	
;main.c: 405: adsum += ad_temp;
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	((??_ADC_Sample+0)+0)
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	clrf	((??_ADC_Sample+0)+0+2)
	clrf	((??_ADC_Sample+0)+0+3)
	movf	0+(??_ADC_Sample+0)+0,w
	addwf	(ADC_Sample@adsum),f	;volatile
	movf	1+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u4531
	addwf	(ADC_Sample@adsum+1),f	;volatile
u4531:
	movf	2+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u4532
	addwf	(ADC_Sample@adsum+2),f	;volatile
u4532:
	movf	3+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u4533
	addwf	(ADC_Sample@adsum+3),f	;volatile
u4533:

	line	375
	
l5404:	
	incf	(ADC_Sample@i),f
	
l5406:	
	movlw	low(0Ah)
	subwf	(ADC_Sample@i),w
	skipc
	goto	u4541
	goto	u4540
u4541:
	goto	l5378
u4540:
	line	407
	
l5408:	
;main.c: 406: }
;main.c: 407: adsum -= admax;
	movf	(ADC_Sample@admax),w	;volatile
	movwf	((??_ADC_Sample+0)+0)
	movf	(ADC_Sample@admax+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	clrf	((??_ADC_Sample+0)+0+2)
	clrf	((??_ADC_Sample+0)+0+3)
	movf	0+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum),f	;volatile
	movf	1+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	1+(??_ADC_Sample+0)+0,w
	goto	u4555
	goto	u4556
u4555:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u4556:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u4557
	goto	u4558
u4557:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u4558:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u4559
	goto	u4550
u4559:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u4550:

	line	408
;main.c: 408: if (adsum >= admin)
	movf	(ADC_Sample@admin),w	;volatile
	movwf	((??_ADC_Sample+0)+0)
	movf	(ADC_Sample@admin+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	clrf	((??_ADC_Sample+0)+0+2)
	clrf	((??_ADC_Sample+0)+0+3)
	movf	3+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+3),w	;volatile
	skipz
	goto	u4565
	movf	2+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+2),w	;volatile
	skipz
	goto	u4565
	movf	1+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+1),w	;volatile
	skipz
	goto	u4565
	movf	0+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum),w	;volatile
u4565:
	skipc
	goto	u4561
	goto	u4560
u4561:
	goto	l1042
u4560:
	line	409
	
l5410:	
;main.c: 409: adsum -= admin;
	movf	(ADC_Sample@admin),w	;volatile
	movwf	((??_ADC_Sample+0)+0)
	movf	(ADC_Sample@admin+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	clrf	((??_ADC_Sample+0)+0+2)
	clrf	((??_ADC_Sample+0)+0+3)
	movf	0+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum),f	;volatile
	movf	1+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	1+(??_ADC_Sample+0)+0,w
	goto	u4575
	goto	u4576
u4575:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u4576:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u4577
	goto	u4578
u4577:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u4578:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u4579
	goto	u4570
u4579:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u4570:

	goto	l5412
	line	410
	
l1042:	
	line	411
;main.c: 410: else
;main.c: 411: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	413
	
l5412:	
;main.c: 413: adresult = adsum >> 3;
	movf	(ADC_Sample@adsum),w	;volatile
	movwf	(??_ADC_Sample+0)+0
	movf	(ADC_Sample@adsum+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	movf	(ADC_Sample@adsum+2),w	;volatile
	movwf	((??_ADC_Sample+0)+0+2)
	movf	(ADC_Sample@adsum+3),w	;volatile
	movwf	((??_ADC_Sample+0)+0+3)
	movlw	03h
u4585:
	clrc
	rrf	(??_ADC_Sample+0)+3,f
	rrf	(??_ADC_Sample+0)+2,f
	rrf	(??_ADC_Sample+0)+1,f
	rrf	(??_ADC_Sample+0)+0,f
u4580:
	addlw	-1
	skipz
	goto	u4585
	movf	1+(??_ADC_Sample+0)+0,w
	movwf	(_adresult+1)	;volatile
	movf	0+(??_ADC_Sample+0)+0,w
	movwf	(_adresult)	;volatile
	line	415
	
l5414:	
;main.c: 415: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	416
	
l5416:	
;main.c: 416: admin = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	line	417
	
l5418:	
;main.c: 417: admax = 0;
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	418
	
l5420:	
;main.c: 418: return 0xA5;
	movlw	low(0A5h)
	line	420
	
l1035:	
	return
	opt stack 0
GLOBAL	__end_of_ADC_Sample
	__end_of_ADC_Sample:
	signat	_ADC_Sample,8313
	global	___lbmod

;; *************** function ___lbmod *****************
;; Defined at:
;;		line 4 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbmod.c"
;; Parameters:    Size  Location     Type
;;  dividend        1    wreg     unsigned char 
;;  divisor         1    0[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;  dividend        1    2[BANK0 ] unsigned char 
;;  rem             1    4[BANK0 ] unsigned char 
;;  counter         1    3[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       1       0       0
;;      Locals:         0       3       0       0
;;      Temps:          0       1       0       0
;;      Totals:         0       5       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_showWork
;; This function uses a non-reentrant model
;;
psect	text13,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbmod.c"
	line	4
global __ptext13
__ptext13:	;psect for function ___lbmod
psect	text13
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbmod.c"
	line	4
	global	__size_of___lbmod
	__size_of___lbmod	equ	__end_of___lbmod-___lbmod
	
___lbmod:	
;incstack = 0
	opt	stack 2
; Regs used in ___lbmod: [wreg+status,2+status,0]
;___lbmod@dividend stored from wreg
	movwf	(___lbmod@dividend)
	line	9
	
l5648:	
	movlw	low(08h)
	movwf	(___lbmod@counter)
	line	10
	
l5650:	
	clrf	(___lbmod@rem)
	line	12
	
l5652:	
	movf	(___lbmod@dividend),w
	movwf	(??___lbmod+0)+0
	movlw	07h
u4905:
	clrc
	rrf	(??___lbmod+0)+0,f
	addlw	-1
	skipz
	goto	u4905
	clrc
	rlf	(___lbmod@rem),w
	iorwf	0+(??___lbmod+0)+0,w
	movwf	(___lbmod@rem)
	line	13
	
l5654:	
	clrc
	rlf	(___lbmod@dividend),f
	line	14
	
l5656:	
	movf	(___lbmod@divisor),w
	subwf	(___lbmod@rem),w
	skipc
	goto	u4911
	goto	u4910
u4911:
	goto	l5660
u4910:
	line	15
	
l5658:	
	movf	(___lbmod@divisor),w
	subwf	(___lbmod@rem),f
	line	16
	
l5660:	
	decfsz	(___lbmod@counter),f
	goto	u4921
	goto	u4920
u4921:
	goto	l5652
u4920:
	line	17
	
l5662:	
	movf	(___lbmod@rem),w
	line	18
	
l2627:	
	return
	opt stack 0
GLOBAL	__end_of___lbmod
	__end_of___lbmod:
	signat	___lbmod,8313
	global	___lbdiv

;; *************** function ___lbdiv *****************
;; Defined at:
;;		line 4 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbdiv.c"
;; Parameters:    Size  Location     Type
;;  dividend        1    wreg     unsigned char 
;;  divisor         1    0[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;  dividend        1    1[BANK0 ] unsigned char 
;;  quotient        1    3[BANK0 ] unsigned char 
;;  counter         1    2[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       1       0       0
;;      Locals:         0       3       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       4       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_showWork
;; This function uses a non-reentrant model
;;
psect	text14,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbdiv.c"
	line	4
global __ptext14
__ptext14:	;psect for function ___lbdiv
psect	text14
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbdiv.c"
	line	4
	global	__size_of___lbdiv
	__size_of___lbdiv	equ	__end_of___lbdiv-___lbdiv
	
___lbdiv:	
;incstack = 0
	opt	stack 2
; Regs used in ___lbdiv: [wreg+status,2+status,0]
;___lbdiv@dividend stored from wreg
	movwf	(___lbdiv@dividend)
	line	9
	
l5624:	
	clrf	(___lbdiv@quotient)
	line	10
	
l5626:	
	movf	((___lbdiv@divisor)),w
	btfsc	status,2
	goto	u4861
	goto	u4860
u4861:
	goto	l5644
u4860:
	line	11
	
l5628:	
	clrf	(___lbdiv@counter)
	incf	(___lbdiv@counter),f
	line	12
	goto	l5632
	
l2616:	
	line	13
	clrc
	rlf	(___lbdiv@divisor),f
	line	14
	
l5630:	
	incf	(___lbdiv@counter),f
	line	12
	
l5632:	
	btfss	(___lbdiv@divisor),(7)&7
	goto	u4871
	goto	u4870
u4871:
	goto	l2616
u4870:
	line	16
	
l2618:	
	line	17
	clrc
	rlf	(___lbdiv@quotient),f
	line	18
	
l5634:	
	movf	(___lbdiv@divisor),w
	subwf	(___lbdiv@dividend),w
	skipc
	goto	u4881
	goto	u4880
u4881:
	goto	l5640
u4880:
	line	19
	
l5636:	
	movf	(___lbdiv@divisor),w
	subwf	(___lbdiv@dividend),f
	line	20
	
l5638:	
	bsf	(___lbdiv@quotient)+(0/8),(0)&7
	line	22
	
l5640:	
	clrc
	rrf	(___lbdiv@divisor),f
	line	23
	
l5642:	
	decfsz	(___lbdiv@counter),f
	goto	u4891
	goto	u4890
u4891:
	goto	l2618
u4890:
	line	25
	
l5644:	
	movf	(___lbdiv@quotient),w
	line	26
	
l2621:	
	return
	opt stack 0
GLOBAL	__end_of___lbdiv
	__end_of___lbdiv:
	signat	___lbdiv,8313
	global	___awmod

;; *************** function ___awmod *****************
;; Defined at:
;;		line 6 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\awmod.c"
;; Parameters:    Size  Location     Type
;;  divisor         2    0[BANK0 ] int 
;;  dividend        2    2[BANK0 ] int 
;; Auto vars:     Size  Location     Type
;;  sign            1    5[BANK0 ] unsigned char 
;;  counter         1    4[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    0[BANK0 ] int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       4       0       0
;;      Locals:         0       2       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       6       0       0
;;Total ram usage:        6 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_showWork
;; This function uses a non-reentrant model
;;
psect	text15,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\awmod.c"
	line	6
global __ptext15
__ptext15:	;psect for function ___awmod
psect	text15
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\awmod.c"
	line	6
	global	__size_of___awmod
	__size_of___awmod	equ	__end_of___awmod-___awmod
	
___awmod:	
;incstack = 0
	opt	stack 2
; Regs used in ___awmod: [wreg+status,2+status,0]
	line	13
	
l5588:	
	clrf	(___awmod@sign)
	line	14
	
l5590:	
	btfss	(___awmod@dividend+1),7
	goto	u4791
	goto	u4790
u4791:
	goto	l5596
u4790:
	line	15
	
l5592:	
	comf	(___awmod@dividend),f
	comf	(___awmod@dividend+1),f
	incf	(___awmod@dividend),f
	skipnz
	incf	(___awmod@dividend+1),f
	line	16
	
l5594:	
	clrf	(___awmod@sign)
	incf	(___awmod@sign),f
	line	18
	
l5596:	
	btfss	(___awmod@divisor+1),7
	goto	u4801
	goto	u4800
u4801:
	goto	l5600
u4800:
	line	19
	
l5598:	
	comf	(___awmod@divisor),f
	comf	(___awmod@divisor+1),f
	incf	(___awmod@divisor),f
	skipnz
	incf	(___awmod@divisor+1),f
	line	20
	
l5600:	
	movf	((___awmod@divisor)),w
iorwf	((___awmod@divisor+1)),w
	btfsc	status,2
	goto	u4811
	goto	u4810
u4811:
	goto	l5616
u4810:
	line	21
	
l5602:	
	clrf	(___awmod@counter)
	incf	(___awmod@counter),f
	line	22
	goto	l5606
	line	23
	
l5604:	
	clrc
	rlf	(___awmod@divisor),f
	rlf	(___awmod@divisor+1),f
	line	24
	incf	(___awmod@counter),f
	line	22
	
l5606:	
	btfss	(___awmod@divisor+1),(15)&7
	goto	u4821
	goto	u4820
u4821:
	goto	l5604
u4820:
	line	27
	
l5608:	
	movf	(___awmod@divisor+1),w
	subwf	(___awmod@dividend+1),w
	skipz
	goto	u4835
	movf	(___awmod@divisor),w
	subwf	(___awmod@dividend),w
u4835:
	skipc
	goto	u4831
	goto	u4830
u4831:
	goto	l5612
u4830:
	line	28
	
l5610:	
	movf	(___awmod@divisor),w
	subwf	(___awmod@dividend),f
	movf	(___awmod@divisor+1),w
	skipc
	decf	(___awmod@dividend+1),f
	subwf	(___awmod@dividend+1),f
	line	29
	
l5612:	
	clrc
	rrf	(___awmod@divisor+1),f
	rrf	(___awmod@divisor),f
	line	30
	
l5614:	
	decfsz	(___awmod@counter),f
	goto	u4841
	goto	u4840
u4841:
	goto	l5608
u4840:
	line	32
	
l5616:	
	movf	((___awmod@sign)),w
	btfsc	status,2
	goto	u4851
	goto	u4850
u4851:
	goto	l5620
u4850:
	line	33
	
l5618:	
	comf	(___awmod@dividend),f
	comf	(___awmod@dividend+1),f
	incf	(___awmod@dividend),f
	skipnz
	incf	(___awmod@dividend+1),f
	line	34
	
l5620:	
	movf	(___awmod@dividend+1),w
	movwf	(?___awmod+1)
	movf	(___awmod@dividend),w
	movwf	(?___awmod)
	line	35
	
l2501:	
	return
	opt stack 0
GLOBAL	__end_of___awmod
	__end_of___awmod:
	signat	___awmod,8314
	global	___awdiv

;; *************** function ___awdiv *****************
;; Defined at:
;;		line 6 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\awdiv.c"
;; Parameters:    Size  Location     Type
;;  divisor         2    0[BANK0 ] int 
;;  dividend        2    2[BANK0 ] int 
;; Auto vars:     Size  Location     Type
;;  quotient        2    6[BANK0 ] int 
;;  sign            1    5[BANK0 ] unsigned char 
;;  counter         1    4[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    0[BANK0 ] int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       4       0       0
;;      Locals:         0       4       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       8       0       0
;;Total ram usage:        8 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_showWork
;; This function uses a non-reentrant model
;;
psect	text16,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\awdiv.c"
	line	6
global __ptext16
__ptext16:	;psect for function ___awdiv
psect	text16
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\awdiv.c"
	line	6
	global	__size_of___awdiv
	__size_of___awdiv	equ	__end_of___awdiv-___awdiv
	
___awdiv:	
;incstack = 0
	opt	stack 2
; Regs used in ___awdiv: [wreg+status,2+status,0]
	line	14
	
l5544:	
	clrf	(___awdiv@sign)
	line	15
	
l5546:	
	btfss	(___awdiv@divisor+1),7
	goto	u4721
	goto	u4720
u4721:
	goto	l5552
u4720:
	line	16
	
l5548:	
	comf	(___awdiv@divisor),f
	comf	(___awdiv@divisor+1),f
	incf	(___awdiv@divisor),f
	skipnz
	incf	(___awdiv@divisor+1),f
	line	17
	
l5550:	
	clrf	(___awdiv@sign)
	incf	(___awdiv@sign),f
	line	19
	
l5552:	
	btfss	(___awdiv@dividend+1),7
	goto	u4731
	goto	u4730
u4731:
	goto	l5558
u4730:
	line	20
	
l5554:	
	comf	(___awdiv@dividend),f
	comf	(___awdiv@dividend+1),f
	incf	(___awdiv@dividend),f
	skipnz
	incf	(___awdiv@dividend+1),f
	line	21
	
l5556:	
	movlw	low(01h)
	xorwf	(___awdiv@sign),f
	line	23
	
l5558:	
	clrf	(___awdiv@quotient)
	clrf	(___awdiv@quotient+1)
	line	24
	
l5560:	
	movf	((___awdiv@divisor)),w
iorwf	((___awdiv@divisor+1)),w
	btfsc	status,2
	goto	u4741
	goto	u4740
u4741:
	goto	l5580
u4740:
	line	25
	
l5562:	
	clrf	(___awdiv@counter)
	incf	(___awdiv@counter),f
	line	26
	goto	l5566
	line	27
	
l5564:	
	clrc
	rlf	(___awdiv@divisor),f
	rlf	(___awdiv@divisor+1),f
	line	28
	incf	(___awdiv@counter),f
	line	26
	
l5566:	
	btfss	(___awdiv@divisor+1),(15)&7
	goto	u4751
	goto	u4750
u4751:
	goto	l5564
u4750:
	line	31
	
l5568:	
	clrc
	rlf	(___awdiv@quotient),f
	rlf	(___awdiv@quotient+1),f
	line	32
	
l5570:	
	movf	(___awdiv@divisor+1),w
	subwf	(___awdiv@dividend+1),w
	skipz
	goto	u4765
	movf	(___awdiv@divisor),w
	subwf	(___awdiv@dividend),w
u4765:
	skipc
	goto	u4761
	goto	u4760
u4761:
	goto	l5576
u4760:
	line	33
	
l5572:	
	movf	(___awdiv@divisor),w
	subwf	(___awdiv@dividend),f
	movf	(___awdiv@divisor+1),w
	skipc
	decf	(___awdiv@dividend+1),f
	subwf	(___awdiv@dividend+1),f
	line	34
	
l5574:	
	bsf	(___awdiv@quotient)+(0/8),(0)&7
	line	36
	
l5576:	
	clrc
	rrf	(___awdiv@divisor+1),f
	rrf	(___awdiv@divisor),f
	line	37
	
l5578:	
	decfsz	(___awdiv@counter),f
	goto	u4771
	goto	u4770
u4771:
	goto	l5568
u4770:
	line	39
	
l5580:	
	movf	((___awdiv@sign)),w
	btfsc	status,2
	goto	u4781
	goto	u4780
u4781:
	goto	l5584
u4780:
	line	40
	
l5582:	
	comf	(___awdiv@quotient),f
	comf	(___awdiv@quotient+1),f
	incf	(___awdiv@quotient),f
	skipnz
	incf	(___awdiv@quotient+1),f
	line	41
	
l5584:	
	movf	(___awdiv@quotient+1),w
	movwf	(?___awdiv+1)
	movf	(___awdiv@quotient),w
	movwf	(?___awdiv)
	line	42
	
l2488:	
	return
	opt stack 0
GLOBAL	__end_of___awdiv
	__end_of___awdiv:
	signat	___awdiv,8314
	global	_WorkSleep

;; *************** function _WorkSleep *****************
;; Defined at:
;;		line 276 in file "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/100
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    6
;; This function calls:
;;		_Refurbish_Sfr
;;		_SystemEnterSleep
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text17,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	276
global __ptext17
__ptext17:	;psect for function _WorkSleep
psect	text17
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	276
	global	__size_of_WorkSleep
	__size_of_WorkSleep	equ	__end_of_WorkSleep-_WorkSleep
	
_WorkSleep:	
;incstack = 0
	opt	stack 1
; Regs used in _WorkSleep: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	281
	
l6140:	
;main.c: 281: if(B_OnOff)time = 0;
	btfss	(_B_OnOff/8),(_B_OnOff)&7	;volatile
	goto	u5701
	goto	u5700
u5701:
	goto	l6144
u5700:
	
l6142:	
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_time)^080h
	clrf	(_time+1)^080h
	line	283
	
l6144:	
;main.c: 283: if(++time >= 100)
	bsf	status, 5	;RP0=1, select bank1
	incf	(_time)^080h,f
	skipnz
	incf	(_time+1)^080h,f
	movlw	0
	subwf	((_time+1)^080h),w
	movlw	064h
	skipnz
	subwf	((_time)^080h),w
	skipc
	goto	u5711
	goto	u5710
u5711:
	goto	l1024
u5710:
	line	285
	
l6146:	
;main.c: 284: {
;main.c: 285: time = 0;
	clrf	(_time)^080h
	clrf	(_time+1)^080h
	line	286
;main.c: 286: INTCON = 0;
	clrf	(11)	;volatile
	line	287
;main.c: 287: PIE1 = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(14)	;volatile
	line	288
;main.c: 288: PIE2 = 0;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(272)^0100h	;volatile
	line	289
;main.c: 289: PIR1 = 0;
	bcf	status, 6	;RP1=0, select bank0
	clrf	(13)	;volatile
	line	290
;main.c: 290: PIR2 = 0;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(271)^0100h	;volatile
	line	291
;main.c: 291: T2CON = 0;
	bcf	status, 6	;RP1=0, select bank0
	clrf	(19)	;volatile
	line	292
;main.c: 292: ADCON1 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(150)^080h	;volatile
	line	295
;main.c: 295: ADCON0 = 0;
	clrf	(149)^080h	;volatile
	line	298
	
l6148:	
;main.c: 298: TRISA = 0x60;
	movlw	low(060h)
	movwf	(133)^080h	;volatile
	line	299
	
l6150:	
;main.c: 299: PORTA = 0x00;
	clrf	(134)^080h	;volatile
	line	300
;main.c: 300: TRISB = 0x10;
	movlw	low(010h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	301
	
l6152:	
;main.c: 301: PORTB = 0;
	clrf	(6)	;volatile
	line	305
	
l6154:	
;main.c: 305: RAIF = 0;
	bcf	(107/8),(107)&7	;volatile
	line	306
	
l6156:	
;main.c: 306: RAIE = 1;
	bsf	(115/8),(115)&7	;volatile
	line	307
	
l6158:	
;main.c: 307: IOCA5= 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1101/8)^080h,(1101)&7	;volatile
	line	308
	
l6160:	
;main.c: 308: PORTA;
	movf	(134)^080h,w	;volatile
	line	320
	
l6162:	
;main.c: 320: SystemEnterSleep();
	fcall	_SystemEnterSleep
	line	321
	
l6164:	
;main.c: 321: if(RAIF)
	btfss	(107/8),(107)&7	;volatile
	goto	u5721
	goto	u5720
u5721:
	goto	l6170
u5720:
	line	323
	
l6166:	
;main.c: 322: {
;main.c: 323: RAIF = 0;
	bcf	(107/8),(107)&7	;volatile
	line	324
	
l6168:	
;main.c: 324: PORTA;
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w	;volatile
	line	327
	
l6170:	
;main.c: 325: }
;main.c: 327: Refurbish_Sfr();
	fcall	_Refurbish_Sfr
	line	328
	
l6172:	
;main.c: 328: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	329
	
l6174:	
;main.c: 329: ADON = 1;
	bsf	(1192/8)^080h,(1192)&7	;volatile
	line	330
	
l6176:	
;main.c: 330: ADCON1 = 0x00;
	clrf	(150)^080h	;volatile
	line	333
	
l1024:	
	return
	opt stack 0
GLOBAL	__end_of_WorkSleep
	__end_of_WorkSleep:
	signat	_WorkSleep,89
	global	_SystemEnterSleep

;; *************** function _SystemEnterSleep *****************
;; Defined at:
;;		line 1 in file "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  92              2   12[BANK0 ] unsigned int 
;;  93              2   10[BANK0 ] unsigned int 
;;  94              2    8[BANK0 ] unsigned int 
;;  91              1   14[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 300/100
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       7       0       0
;;      Temps:          0       2       0       0
;;      Totals:         0       9       0       0
;;Total ram usage:        9 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_ClearResSum
;;		_GetTouchKeyValue
;;		_KeyClearOne
;; This function is called by:
;;		_WorkSleep
;; This function uses a non-reentrant model
;;
psect	text18,local,class=CODE,delta=2,merge=1,group=1
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
global __ptext18
__ptext18:	;psect for function _SystemEnterSleep
psect	text18
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_SystemEnterSleep
	__size_of_SystemEnterSleep	equ	__end_of_SystemEnterSleep-_SystemEnterSleep
	
_SystemEnterSleep:	
;incstack = 0
	opt	stack 1
; Regs used in _SystemEnterSleep: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	
l5672:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text18
	
l2337:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text18
	
l5674:	
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	clrf	(129)^080h	;volatile
	
l5676:	
	movlw	low(07h)
	bcf	status, 5	;RP0=0, select bank0
	iorwf	(1),f	;volatile
	
l5678:	
	bsf	(1)+(3/8),(3)&7	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text18
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\TouchKeyConst.h"
	line	5
	
l5680:	
	movlw	low(0Ah)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(1)	;volatile
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text18
	
l5682:	
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	clrf	(273)^0100h	;volatile
	
l5684:	
	clrf	(275)^0100h	;volatile
	
l5686:	
	movlw	low(02h)
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
sleep ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text18
	
l5688:	
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	
l5690:	
	movlw	low(079h)
	bsf	status, 6	;RP1=1, select bank2
	movwf	(275)^0100h	;volatile
	
l5692:	
	fcall	_ClearResSum
	
l5694:	
	bsf	(_b_ksleep/8),(_b_ksleep)&7	;volatile
	
l5696:	
	fcall	_GetTouchKeyValue
	
l5698:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(SystemEnterSleep@91)
	
l5700:	
	clrf	(SystemEnterSleep@92)
	incf	(SystemEnterSleep@92),f
	clrf	(SystemEnterSleep@92+1)
	
l5702:	
	btfsc	(88/8),(88)&7	;volatile
	goto	u4941
	goto	u4940
u4941:
	goto	l5708
u4940:
	
l5704:	
	btfsc	(89/8),(89)&7	;volatile
	goto	u4951
	goto	u4950
u4951:
	goto	l5708
u4950:
	
l5706:	
	btfss	(107/8),(107)&7	;volatile
	goto	u4961
	goto	u4960
u4961:
	goto	l5720
u4960:
	
l5708:	
	fcall	_ClearResSum
	
l5710:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyCounter)
	
l5712:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l5714:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	goto	l2341
	
l5720:	
	movf	(SystemEnterSleep@92),w
	andlw	03h
	btfsc	status,2
	goto	u4971
	goto	u4970
u4971:
	goto	l5754
u4970:
	
l5722:	
	clrc
	rlf	(SystemEnterSleep@91),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	movf	indf,w
	movwf	(SystemEnterSleep@93)
	incf	fsr0,f
	movf	indf,w
	movwf	(SystemEnterSleep@93+1)
	movf	((SystemEnterSleep@93+1)),w
	movwf	(SystemEnterSleep@94+1)
	movf	((SystemEnterSleep@93)),w
	movwf	(SystemEnterSleep@94)
	
l5724:	
	movf	((SystemEnterSleep@93)),w
iorwf	((SystemEnterSleep@93+1)),w
	btfsc	status,2
	goto	u4981
	goto	u4980
u4981:
	goto	l5754
u4980:
	
l5726:	
	movf	(SystemEnterSleep@91),w
	addlw	low((((_Table_KeyDown)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	addwf	(SystemEnterSleep@94),f
	skipnc
	incf	(SystemEnterSleep@94+1),f
	
l5728:	
	clrc
	rlf	(SystemEnterSleep@91),w
	addlw	low(_KeyOldValue2|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(??_SystemEnterSleep+0)+0+0
	incf	fsr0,f
	movf	indf,w
	movwf	(??_SystemEnterSleep+0)+0+1
	movf	(SystemEnterSleep@94+1),w
	subwf	1+(??_SystemEnterSleep+0)+0,w
	skipz
	goto	u4995
	movf	(SystemEnterSleep@94),w
	subwf	0+(??_SystemEnterSleep+0)+0,w
u4995:
	skipc
	goto	u4991
	goto	u4990
u4991:
	goto	l5752
u4990:
	
l5730:	
	clrf	(SystemEnterSleep@91)
	
l5732:	
	clrf	(SystemEnterSleep@92)
	incf	(SystemEnterSleep@92),f
	clrf	(SystemEnterSleep@92+1)
	
l5734:	
	movf	(SystemEnterSleep@92),w
	andlw	03h
	btfss	status,2
	goto	u5001
	goto	u5000
u5001:
	goto	l5738
u5000:
	
l5736:	
	movf	(SystemEnterSleep@91),w
	fcall	_KeyClearOne
	
l5738:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(SystemEnterSleep@92),f
	rlf	(SystemEnterSleep@92+1),f
	
l5740:	
	movlw	low(04h)
	incf	(SystemEnterSleep@91),f
	subwf	((SystemEnterSleep@91)),w
	skipc
	goto	u5011
	goto	u5010
u5011:
	goto	l5734
u5010:
	goto	l5708
	
l5752:	
	clrc
	rlf	(SystemEnterSleep@91),w
	addlw	low(_KeyOldValue1|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(??_SystemEnterSleep+0)+0+0
	incf	fsr0,f
	movf	indf,w
	movwf	(??_SystemEnterSleep+0)+0+1
	clrc
	rlf	(SystemEnterSleep@91),w
	addlw	low(_KeyOldValue2|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	0+(??_SystemEnterSleep+0)+0,w
	movwf	indf
	incf	fsr0,f
	movf	1+(??_SystemEnterSleep+0)+0,w
	movwf	indf
	clrc
	rlf	(SystemEnterSleep@91),w
	addlw	low(_KeyOldValue0|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(??_SystemEnterSleep+0)+0+0
	incf	fsr0,f
	movf	indf,w
	movwf	(??_SystemEnterSleep+0)+0+1
	clrc
	rlf	(SystemEnterSleep@91),w
	addlw	low(_KeyOldValue1|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	0+(??_SystemEnterSleep+0)+0,w
	movwf	indf
	incf	fsr0,f
	movf	1+(??_SystemEnterSleep+0)+0,w
	movwf	indf
	clrc
	rlf	(SystemEnterSleep@91),w
	addlw	low(_KeyOldValue0|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	(SystemEnterSleep@93),w
	movwf	indf
	incf	fsr0,f
	movf	(SystemEnterSleep@93+1),w
	movwf	indf
	
l5754:	
	clrc
	rlf	(SystemEnterSleep@92),f
	rlf	(SystemEnterSleep@92+1),f
	
l5756:	
	movlw	low(04h)
	incf	(SystemEnterSleep@91),f
	subwf	((SystemEnterSleep@91)),w
	skipc
	goto	u5021
	goto	u5020
u5021:
	goto	l5720
u5020:
	goto	l2337
	
l2341:	
	return
	opt stack 0
GLOBAL	__end_of_SystemEnterSleep
	__end_of_SystemEnterSleep:
	signat	_SystemEnterSleep,89
	global	_Refurbish_Sfr

;; *************** function _Refurbish_Sfr *****************
;; Defined at:
;;		line 121 in file "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 200/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_WorkSleep
;;		_main
;; This function uses a non-reentrant model
;;
psect	text19,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	121
global __ptext19
__ptext19:	;psect for function _Refurbish_Sfr
psect	text19
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	121
	global	__size_of_Refurbish_Sfr
	__size_of_Refurbish_Sfr	equ	__end_of_Refurbish_Sfr-_Refurbish_Sfr
	
_Refurbish_Sfr:	
;incstack = 0
	opt	stack 3
; Regs used in _Refurbish_Sfr: [wreg+status,2+status,0]
	line	124
	
l5666:	
;main.c: 124: PIE1 = 2;
	movlw	low(02h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(14)	;volatile
	line	125
;main.c: 125: PR2 = 250;
	movlw	low(0FAh)
	movwf	(17)	;volatile
	line	126
;main.c: 126: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	127
	
l5668:	
;main.c: 127: if (4 != T2CON)
		movlw	4
	xorwf	((19)),w	;volatile
	btfsc	status,2
	goto	u4931
	goto	u4930
u4931:
	goto	l987
u4930:
	line	128
	
l5670:	
;main.c: 128: T2CON = 4;
	movlw	low(04h)
	movwf	(19)	;volatile
	line	129
	
l987:	
	return
	opt stack 0
GLOBAL	__end_of_Refurbish_Sfr
	__end_of_Refurbish_Sfr:
	signat	_Refurbish_Sfr,89
	global	_KeyServer

;; *************** function _KeyServer *****************
;; Defined at:
;;		line 135 in file "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text20,local,class=CODE,delta=2,merge=1,group=0
	line	135
global __ptext20
__ptext20:	;psect for function _KeyServer
psect	text20
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	135
	global	__size_of_KeyServer
	__size_of_KeyServer	equ	__end_of_KeyServer-_KeyServer
	
_KeyServer:	
;incstack = 0
	opt	stack 4
; Regs used in _KeyServer: [wreg+status,2+status,0]
	line	138
	
l6062:	
;main.c: 137: static unsigned char KeyOldFlag = 0;
;main.c: 138: if (KeyFlag[0])
	movf	((_KeyFlag)),w	;volatile
	btfsc	status,2
	goto	u5491
	goto	u5490
u5491:
	goto	l6138
u5490:
	line	140
	
l6064:	
;main.c: 139: {
;main.c: 140: time = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_time)^080h
	clrf	(_time+1)^080h
	line	141
	
l6066:	
;main.c: 141: if (KeyFlag[0] != KeyOldFlag)
	bcf	status, 5	;RP0=0, select bank0
	movf	(_KeyFlag),w	;volatile
	xorwf	(KeyServer@KeyOldFlag),w
	skipnz
	goto	u5501
	goto	u5500
u5501:
	goto	l1010
u5500:
	line	144
	
l6068:	
;main.c: 142: {
;main.c: 144: KeyOldFlag ^= KeyFlag[0];
	movf	(_KeyFlag),w	;volatile
	xorwf	(KeyServer@KeyOldFlag),f
	line	145
	
l6070:	
;main.c: 145: if ((KeyOldFlag & 0x1) && (KeyFlag[0] & 0x1))
	btfss	(KeyServer@KeyOldFlag),(0)&7
	goto	u5511
	goto	u5510
u5511:
	goto	l6088
u5510:
	
l6072:	
	btfss	(_KeyFlag),(0)&7	;volatile
	goto	u5521
	goto	u5520
u5521:
	goto	l6088
u5520:
	line	148
	
l6074:	
;main.c: 146: {
;main.c: 148: if(powerFlag > 0)
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u5531
	goto	u5530
u5531:
	goto	l6078
u5530:
	line	150
	
l6076:	
;main.c: 149: {
;main.c: 150: modeStep = 0;
	clrf	(_modeStep)
	line	151
;main.c: 151: workStep = 0;
	clrf	(_workStep)
	line	152
;main.c: 152: powerFlag = 0;
	clrf	(_powerFlag)
	line	153
;main.c: 153: showWorkMinute = 0;
	clrf	(_showWorkMinute)
	line	154
;main.c: 154: showWorkSecond = 0;
	clrf	(_showWorkSecond)
	line	155
;main.c: 155: count60s = 0;
	clrf	(_count60s)
	line	156
;main.c: 156: }
	goto	l6088
	line	157
	
l6078:	
;main.c: 157: else if(lowBatLock == 0)
	movf	((_lowBatLock)),w
	btfss	status,2
	goto	u5541
	goto	u5540
u5541:
	goto	l6088
u5540:
	line	159
	
l6080:	
;main.c: 158: {
;main.c: 159: powerFlag = 1;
	clrf	(_powerFlag)
	incf	(_powerFlag),f
	line	160
;main.c: 160: modeStep = 1;
	clrf	(_modeStep)
	incf	(_modeStep),f
	line	161
;main.c: 161: timeStep = 1;
	clrf	(_timeStep)
	incf	(_timeStep),f
	line	162
	
l6082:	
;main.c: 162: workStep = 0;
	clrf	(_workStep)
	line	163
	
l6084:	
;main.c: 163: showWorkMinute = 10;
	movlw	low(0Ah)
	movwf	(_showWorkMinute)
	line	164
	
l6086:	
;main.c: 164: showWorkSecond = 59;
	movlw	low(03Bh)
	movwf	(_showWorkSecond)
	line	165
;main.c: 165: count60s = 0;
	clrf	(_count60s)
	line	168
	
l6088:	
;main.c: 166: }
;main.c: 167: }
;main.c: 168: if ((KeyOldFlag & 0x2) && (KeyFlag[0] & 0x2) && powerFlag > 0)
	btfss	(KeyServer@KeyOldFlag),(1)&7
	goto	u5551
	goto	u5550
u5551:
	goto	l6102
u5550:
	
l6090:	
	btfss	(_KeyFlag),(1)&7	;volatile
	goto	u5561
	goto	u5560
u5561:
	goto	l6102
u5560:
	
l6092:	
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u5571
	goto	u5570
u5571:
	goto	l6102
u5570:
	line	171
	
l6094:	
;main.c: 169: {
;main.c: 171: if(++modeStep > 3)
	movlw	low(04h)
	incf	(_modeStep),f
	subwf	((_modeStep)),w
	skipc
	goto	u5581
	goto	u5580
u5581:
	goto	l6098
u5580:
	line	173
	
l6096:	
;main.c: 172: {
;main.c: 173: modeStep = 1;
	clrf	(_modeStep)
	incf	(_modeStep),f
	line	175
	
l6098:	
;main.c: 174: }
;main.c: 175: showModeTime = 750;
	movlw	0EEh
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_showModeTime)^080h
	movlw	02h
	movwf	((_showModeTime)^080h)+1
	line	176
	
l6100:	
;main.c: 176: showWorkTime = 0;
	clrf	(_showWorkTime)^080h
	clrf	(_showWorkTime+1)^080h
	line	178
	
l6102:	
;main.c: 177: }
;main.c: 178: if ((KeyOldFlag & 0x4) && (KeyFlag[0] & 0x4) && powerFlag > 0)
	bcf	status, 5	;RP0=0, select bank0
	btfss	(KeyServer@KeyOldFlag),(2)&7
	goto	u5591
	goto	u5590
u5591:
	goto	l6116
u5590:
	
l6104:	
	btfss	(_KeyFlag),(2)&7	;volatile
	goto	u5601
	goto	u5600
u5601:
	goto	l6116
u5600:
	
l6106:	
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u5611
	goto	u5610
u5611:
	goto	l6116
u5610:
	line	181
	
l6108:	
;main.c: 179: {
;main.c: 181: showWorkTime = 750;
	movlw	0EEh
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_showWorkTime)^080h
	movlw	02h
	movwf	((_showWorkTime)^080h)+1
	line	182
	
l6110:	
;main.c: 182: showModeTime = 0;
	clrf	(_showModeTime)^080h
	clrf	(_showModeTime+1)^080h
	line	183
	
l6112:	
;main.c: 183: if(++workStep > 3)
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_workStep),f
	subwf	((_workStep)),w
	skipc
	goto	u5621
	goto	u5620
u5621:
	goto	l6116
u5620:
	line	185
	
l6114:	
;main.c: 184: {
;main.c: 185: workStep = 0;
	clrf	(_workStep)
	line	186
;main.c: 186: showWorkTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_showWorkTime)^080h
	clrf	(_showWorkTime+1)^080h
	line	189
	
l6116:	
;main.c: 187: }
;main.c: 188: }
;main.c: 189: if ((KeyOldFlag & 0x8) && (KeyFlag[0] & 0x8) && powerFlag > 0)
	bcf	status, 5	;RP0=0, select bank0
	btfss	(KeyServer@KeyOldFlag),(3)&7
	goto	u5631
	goto	u5630
u5631:
	goto	l1002
u5630:
	
l6118:	
	btfss	(_KeyFlag),(3)&7	;volatile
	goto	u5641
	goto	u5640
u5641:
	goto	l1002
u5640:
	
l6120:	
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u5651
	goto	u5650
u5651:
	goto	l1002
u5650:
	line	192
	
l6122:	
;main.c: 190: {
;main.c: 192: if(++timeStep > 3)
	movlw	low(04h)
	incf	(_timeStep),f
	subwf	((_timeStep)),w
	skipc
	goto	u5661
	goto	u5660
u5661:
	goto	l6126
u5660:
	line	194
	
l6124:	
;main.c: 193: {
;main.c: 194: timeStep = 1;
	clrf	(_timeStep)
	incf	(_timeStep),f
	line	196
	
l6126:	
;main.c: 195: }
;main.c: 196: if(timeStep == 1)
		decf	((_timeStep)),w
	btfss	status,2
	goto	u5671
	goto	u5670
u5671:
	goto	l6130
u5670:
	line	198
	
l6128:	
;main.c: 197: {
;main.c: 198: showWorkMinute = 10;
	movlw	low(0Ah)
	movwf	(_showWorkMinute)
	line	199
;main.c: 199: showWorkSecond = 59;
	movlw	low(03Bh)
	movwf	(_showWorkSecond)
	line	200
;main.c: 200: }
	goto	l1002
	line	201
	
l6130:	
;main.c: 201: else if(timeStep == 2)
		movlw	2
	xorwf	((_timeStep)),w
	btfss	status,2
	goto	u5681
	goto	u5680
u5681:
	goto	l6134
u5680:
	line	203
	
l6132:	
;main.c: 202: {
;main.c: 203: showWorkMinute = 20;
	movlw	low(014h)
	movwf	(_showWorkMinute)
	line	204
;main.c: 204: showWorkSecond = 59;
	movlw	low(03Bh)
	movwf	(_showWorkSecond)
	line	205
;main.c: 205: }
	goto	l1002
	line	206
	
l6134:	
;main.c: 206: else if(timeStep == 3)
		movlw	3
	xorwf	((_timeStep)),w
	btfss	status,2
	goto	u5691
	goto	u5690
u5691:
	goto	l1002
u5690:
	line	208
	
l6136:	
;main.c: 207: {
;main.c: 208: showWorkMinute = 30;
	movlw	low(01Eh)
	movwf	(_showWorkMinute)
	line	209
;main.c: 209: showWorkSecond = 59;
	movlw	low(03Bh)
	movwf	(_showWorkSecond)
	line	211
	
l1002:	
	line	213
;main.c: 210: }
;main.c: 211: }
;main.c: 213: KeyOldFlag = KeyFlag[0];
	movf	(_KeyFlag),w	;volatile
	movwf	(KeyServer@KeyOldFlag)
	goto	l1010
	line	247
	
l6138:	
;main.c: 249: keyCount = 0;
	clrf	(KeyServer@KeyOldFlag)
	line	251
	
l1010:	
	return
	opt stack 0
GLOBAL	__end_of_KeyServer
	__end_of_KeyServer:
	signat	_KeyServer,89
	global	_Init_System

;; *************** function _Init_System *****************
;; Defined at:
;;		line 84 in file "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : B00/0
;;		On exit  : 300/100
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text21,local,class=CODE,delta=2,merge=1,group=0
	line	84
global __ptext21
__ptext21:	;psect for function _Init_System
psect	text21
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	84
	global	__size_of_Init_System
	__size_of_Init_System	equ	__end_of_Init_System-_Init_System
	
_Init_System:	
;incstack = 0
	opt	stack 4
; Regs used in _Init_System: [wreg+status,2]
	line	86
	
l6032:	
# 86 "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
nop ;# 
	line	87
# 87 "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
clrwdt ;# 
psect	text21
	line	88
	
l6034:	
;main.c: 88: INTCON = 0;
	clrf	(11)	;volatile
	line	89
	
l6036:	
;main.c: 89: OSCCON = 0X72;
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	line	90
	
l6038:	
;main.c: 90: OPTION_REG = 0;
	clrf	(1)	;volatile
	line	95
;main.c: 95: TRISA = 0x60;
	movlw	low(060h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	96
	
l6040:	
;main.c: 96: PORTA = 0x00;
	clrf	(134)^080h	;volatile
	line	97
	
l6042:	
;main.c: 97: TRISB = 0x10;
	movlw	low(010h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	98
;main.c: 98: PORTB = 0;
	clrf	(6)	;volatile
	line	99
	
l6044:	
;main.c: 99: WPUA = 0x40;
	movlw	low(040h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(136)^080h	;volatile
	line	100
	
l6046:	
;main.c: 100: TRISC = 0;
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	clrf	(261)^0100h	;volatile
	line	101
	
l6048:	
;main.c: 101: PORTC = 0;
	clrf	(262)^0100h	;volatile
	line	103
	
l6050:	
;main.c: 103: PIE1 = 2;
	movlw	low(02h)
	bcf	status, 6	;RP1=0, select bank0
	movwf	(14)	;volatile
	line	104
	
l6052:	
;main.c: 104: PR2 = 250;
	movlw	low(0FAh)
	movwf	(17)	;volatile
	line	105
	
l6054:	
;main.c: 105: T2CON = 4;
	movlw	low(04h)
	movwf	(19)	;volatile
	line	107
	
l6056:	
;main.c: 107: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	108
	
l6058:	
;main.c: 108: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	109
	
l6060:	
;main.c: 109: ADON = 1;
	bsf	(1192/8)^080h,(1192)&7	;volatile
	line	110
;main.c: 110: ADCON1 = 0x00;
	clrf	(150)^080h	;volatile
	line	111
	
l983:	
	return
	opt stack 0
GLOBAL	__end_of_Init_System
	__end_of_Init_System:
	signat	_Init_System,89
	global	_CheckTouchKey

;; *************** function _CheckTouchKey *****************
;; Defined at:
;;		line 1 in file "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 0/100
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    6
;; This function calls:
;;		_CheckKeyOldValue
;;		_CheckOnceResult
;;		_CheckValidTime
;;		_ClearResSum
;;		_GetTouchKeyValue
;;		_KeyStopClear
;;		_TurnKeyFlags
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text22,local,class=CODE,delta=2,merge=1,group=1
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
global __ptext22
__ptext22:	;psect for function _CheckTouchKey
psect	text22
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckTouchKey
	__size_of_CheckTouchKey	equ	__end_of_CheckTouchKey-_CheckTouchKey
	
_CheckTouchKey:	
;incstack = 0
	opt	stack 1
; Regs used in _CheckTouchKey: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	
l6360:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text22
	btfsc	(_b_kover/8),(_b_kover)&7	;volatile
	goto	u6181
	goto	u6180
u6181:
	goto	l2325
u6180:
	
l6362:	
	fcall	_GetTouchKeyValue
	
l6364:	
	movlw	low(08h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(_KeyCounter),f
	subwf	((_KeyCounter)),w
	skipc
	goto	u6191
	goto	u6190
u6191:
	goto	l6394
u6190:
	
l6366:	
	clrf	(_KeyCounter)
	
l6368:	
	bsf	(_b_kover/8),(_b_kover)&7	;volatile
	goto	l6394
	
l2325:	
	btfsc	(_b_kover1/8),(_b_kover1)&7	;volatile
	goto	u6201
	goto	u6200
u6201:
	goto	l6388
u6200:
	
l6370:	
	fcall	_CheckOnceResult
	fcall	_TurnKeyFlags
	
l6372:	
	bsf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l6374:	
	btfsc	(_b_kerr/8),(_b_kerr)&7	;volatile
	goto	u6211
	goto	u6210
u6211:
	goto	l6378
u6210:
	
l6376:	
	movlw	low(05h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(_KeyCounter),w
	skipc
	goto	u6221
	goto	u6220
u6221:
	goto	l6386
u6220:
	
l6378:	
	fcall	_KeyStopClear
	
l6380:	
	bcf	(_b_kerr/8),(_b_kerr)&7	;volatile
	
l6382:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l6384:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l6386:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyCounter)
	goto	l6394
	
l6388:	
	fcall	_CheckKeyOldValue
	fcall	_ClearResSum
	
l6390:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l6392:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l6394:	
	fcall	_CheckValidTime
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text22
	
l2333:	
	return
	opt stack 0
GLOBAL	__end_of_CheckTouchKey
	__end_of_CheckTouchKey:
	signat	_CheckTouchKey,89
	global	_TurnKeyFlags

;; *************** function _TurnKeyFlags *****************
;; Defined at:
;;		line 1 in file "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/100
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_KeyClearIn
;; This function is called by:
;;		_CheckTouchKey
;; This function uses a non-reentrant model
;;
psect	text23,local,class=CODE,delta=2,merge=1,group=1
global __ptext23
__ptext23:	;psect for function _TurnKeyFlags
psect	text23
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_TurnKeyFlags
	__size_of_TurnKeyFlags	equ	__end_of_TurnKeyFlags-_TurnKeyFlags
	
_TurnKeyFlags:	
;incstack = 0
	opt	stack 1
; Regs used in _TurnKeyFlags: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l5954:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text23
	
l5956:	
	movf	0+(_KeyData)+01h,w	;volatile
	iorwf	(_KeyData),w	;volatile
	btfsc	status,2
	goto	u5371
	goto	u5370
u5371:
	goto	l5982
u5370:
	
l5958:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(TurnKeyFlags@F84)
	
l5960:	
	movf	(_KeyData),w	;volatile
	xorwf	(_KeyOldData),w	;volatile
	skipz
	goto	u5381
	goto	u5380
u5381:
	goto	l2306
u5380:
	
l5962:	
	movf	0+(_KeyData)+01h,w	;volatile
	xorwf	0+(_KeyOldData)+01h,w	;volatile
	skipz
	goto	u5391
	goto	u5390
u5391:
	goto	l2306
u5390:
	
l5964:	
	movlw	low(02h)
	incf	(TurnKeyFlags@F83),f
	subwf	((TurnKeyFlags@F83)),w
	skipc
	goto	u5401
	goto	u5400
u5401:
	goto	l2311
u5400:
	
l5966:	
	clrf	(TurnKeyFlags@F83)
	
l5968:	
	movf	(_KeyData),w	;volatile
	movwf	(_KeyFlag)	;volatile
	
l5970:	
	movf	0+(_KeyData)+01h,w	;volatile
	movwf	0+(_KeyFlag)+01h	;volatile
	
l5972:	
	btfsc	(_b_kclr/8),(_b_kclr)&7	;volatile
	goto	u5411
	goto	u5410
u5411:
	goto	l2307
u5410:
	
l5974:	
	bsf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l5976:	
	fcall	_KeyClearIn
	goto	l2311
	
l2307:	
	goto	l2311
	
l2306:	
	bcf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l5978:	
	movf	(_KeyData),w	;volatile
	movwf	(_KeyOldData)	;volatile
	movf	0+(_KeyData)+01h,w	;volatile
	movwf	0+(_KeyOldData)+01h	;volatile
	
l5980:	
	clrf	(TurnKeyFlags@F83)
	goto	l2311
	
l5982:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(TurnKeyFlags@F83)
	clrf	(_KeyOldData)	;volatile
	clrf	0+(_KeyOldData)+01h	;volatile
	
l5984:	
	movlw	low(02h)
	incf	(TurnKeyFlags@F84),f
	subwf	((TurnKeyFlags@F84)),w
	skipc
	goto	u5421
	goto	u5420
u5421:
	goto	l2311
u5420:
	
l5986:	
	clrf	(TurnKeyFlags@F84)
	clrf	(_KeyFlag)	;volatile
	clrf	0+(_KeyFlag)+01h	;volatile
	
l5988:	
	bcf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l2311:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text23
	
l2313:	
	return
	opt stack 0
GLOBAL	__end_of_TurnKeyFlags
	__end_of_TurnKeyFlags:
	signat	_TurnKeyFlags,89
	global	_KeyClearIn

;; *************** function _KeyClearIn *****************
;; Defined at:
;;		line 1 in file "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  51              1    2[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       1       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       1       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_KeyClearOne
;;		_KeyIsIn
;; This function is called by:
;;		_TurnKeyFlags
;; This function uses a non-reentrant model
;;
psect	text24,local,class=CODE,delta=2,merge=1,group=1
global __ptext24
__ptext24:	;psect for function _KeyClearIn
psect	text24
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_KeyClearIn
	__size_of_KeyClearIn	equ	__end_of_KeyClearIn-_KeyClearIn
	
_KeyClearIn:	
;incstack = 0
	opt	stack 1
; Regs used in _KeyClearIn: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l5468:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text24
	
l5470:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(KeyClearIn@51)
	
l5476:	
	movf	(KeyClearIn@51),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u4641
	goto	u4640
u4641:
	goto	l5480
u4640:
	
l5478:	
	movf	(KeyClearIn@51),w
	fcall	_KeyClearOne
	
l5480:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(KeyClearIn@51),f
	
l5482:	
	movlw	low(04h)
	subwf	(KeyClearIn@51),w
	skipc
	goto	u4651
	goto	u4650
u4651:
	goto	l5476
u4650:
	
l2219:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text24
	
l2221:	
	return
	opt stack 0
GLOBAL	__end_of_KeyClearIn
	__end_of_KeyClearIn:
	signat	_KeyClearIn,89
	global	_KeyStopClear

;; *************** function _KeyStopClear *****************
;; Defined at:
;;		line 1 in file "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  53              1    1[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/100
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       1       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       1       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_KeyClearOne
;; This function is called by:
;;		_CheckTouchKey
;; This function uses a non-reentrant model
;;
psect	text25,local,class=CODE,delta=2,merge=1,group=1
global __ptext25
__ptext25:	;psect for function _KeyStopClear
psect	text25
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_KeyStopClear
	__size_of_KeyStopClear	equ	__end_of_KeyStopClear-_KeyStopClear
	
_KeyStopClear:	
;incstack = 0
	opt	stack 2
; Regs used in _KeyStopClear: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l5826:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text25
	
l5828:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyFlag)	;volatile
	clrf	0+(_KeyFlag)+01h	;volatile
	clrf	(KeyStopClear@53)
	
l5834:	
	clrc
	rlf	(KeyStopClear@53),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	clrf	indf
	incf	fsr0,f
	clrf	indf
	
l5836:	
	movf	(KeyStopClear@53),w
	fcall	_KeyClearOne
	
l5838:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(KeyStopClear@53),f
	
l5840:	
	movlw	low(04h)
	subwf	(KeyStopClear@53),w
	skipc
	goto	u5141
	goto	u5140
u5141:
	goto	l5834
u5140:
	
l2225:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text25
	
l2226:	
	return
	opt stack 0
GLOBAL	__end_of_KeyStopClear
	__end_of_KeyStopClear:
	signat	_KeyStopClear,89
	global	_GetTouchKeyValue

;; *************** function _GetTouchKeyValue *****************
;; Defined at:
;;		line 1 in file "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  63              2    3[BANK0 ] unsigned int 
;;  64              2    1[BANK0 ] unsigned int 
;;  62              1    5[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 0/200
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       5       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       5       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_ClearResSum
;; This function is called by:
;;		_CheckTouchKey
;;		_SystemEnterSleep
;; This function uses a non-reentrant model
;;
psect	text26,local,class=CODE,delta=2,merge=1,group=1
global __ptext26
__ptext26:	;psect for function _GetTouchKeyValue
psect	text26
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_GetTouchKeyValue
	__size_of_GetTouchKeyValue	equ	__end_of_GetTouchKeyValue-_GetTouchKeyValue
	
_GetTouchKeyValue:	
;incstack = 0
	opt	stack 1
; Regs used in _GetTouchKeyValue: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	
l5502:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text26
	
l5504:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(GetTouchKeyValue@62)
	
l5506:	
	clrf	(GetTouchKeyValue@63)
	incf	(GetTouchKeyValue@63),f
	clrf	(GetTouchKeyValue@63+1)
	
l5508:	
	btfss	(_b_ksleep/8),(_b_ksleep)&7	;volatile
	goto	u4671
	goto	u4670
u4671:
	goto	l5512
u4670:
	
l5510:	
	movf	(GetTouchKeyValue@63),w
	andlw	03h
	btfsc	status,2
	goto	u4681
	goto	u4680
u4681:
	goto	l5540
u4680:
	
l5512:	
	bsf	status, 6	;RP1=1, select bank2
	clrf	(273)^0100h	;volatile
	clrf	(274)^0100h	;volatile
	
l5514:	
	movlw	low(079h)
	movwf	(275)^0100h	;volatile
	
l5516:	
	bcf	status, 6	;RP1=0, select bank0
	bcf	(46/8),(46)&7	;volatile
	
l5518:	
	bcf	(54/8),(54)&7	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
psect	text26
	
l5520:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bsf	(46/8),(46)&7	;volatile
	
l5522:	
	movf	(GetTouchKeyValue@62),w
	addlw	low((((_Table_KeyCap)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	bsf	status, 6	;RP1=1, select bank2
	movwf	(273)^0100h	;volatile
	
l5524:	
	bcf	status, 6	;RP1=0, select bank0
	movf	(GetTouchKeyValue@62),w
	addlw	low((((_Table_KeyChannel)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	bsf	status, 6	;RP1=1, select bank2
	movwf	(274)^0100h	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
psect	text26
	
l5526:	
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	bsf	(273)^0100h+(0/8),(0)&7	;volatile
	
l5528:	
	movlw	0D0h
	bcf	status, 6	;RP1=0, select bank0
	movwf	(GetTouchKeyValue@64)
	movlw	07h
	movwf	((GetTouchKeyValue@64))+1
	goto	l2247
	
l5530:	
	movlw	01h
	bcf	status, 6	;RP1=0, select bank0
	subwf	(GetTouchKeyValue@64),f
	movlw	0
	skipc
	decf	(GetTouchKeyValue@64+1),f
	subwf	(GetTouchKeyValue@64+1),f
	movf	(((GetTouchKeyValue@64))),w
iorwf	(((GetTouchKeyValue@64+1))),w
	btfss	status,2
	goto	u4691
	goto	u4690
u4691:
	goto	l2247
u4690:
	
l5532:	
	movlw	low(0FFh)
	movwf	(_KeyCounter)
	
l5534:	
	fcall	_ClearResSum
	goto	l2250
	
l2247:	
	bsf	status, 6	;RP1=1, select bank2
	btfss	(273)^0100h,(7)&7	;volatile
	goto	u4701
	goto	u4700
u4701:
	goto	l5530
u4700:
	
l5538:	
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(GetTouchKeyValue@62),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bsf	status, 6	;RP1=1, select bank2
	movf	(278)^0100h,w	;volatile
	bcf	status, 7	;select IRP bank1
	addwf	indf,f
	incfsz	fsr0,f
	movf	indf,w
	skipnc
	incf	indf,w
	movwf	btemp+1
	movf	(279)^0100h,w	;volatile
	addwf	btemp+1,w
	movwf	indf
	decf	fsr0,f
	
l5540:	
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(GetTouchKeyValue@63),f
	rlf	(GetTouchKeyValue@63+1),f
	
l5542:	
	movlw	low(04h)
	incf	(GetTouchKeyValue@62),f
	subwf	((GetTouchKeyValue@62)),w
	skipc
	goto	u4711
	goto	u4710
u4711:
	goto	l5508
u4710:
	
l2252:	
	bcf	(_b_ksleep/8),(_b_ksleep)&7	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text26
	
l2250:	
	return
	opt stack 0
GLOBAL	__end_of_GetTouchKeyValue
	__end_of_GetTouchKeyValue:
	signat	_GetTouchKeyValue,89
	global	_ClearResSum

;; *************** function _ClearResSum *****************
;; Defined at:
;;		line 1 in file "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  56              1    0[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0
;; Tracked objects:
;;		On entry : 0/200
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       1       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       1       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_GetTouchKeyValue
;;		_CheckTouchKey
;;		_SystemEnterSleep
;; This function uses a non-reentrant model
;;
psect	text27,local,class=CODE,delta=2,merge=1,group=1
global __ptext27
__ptext27:	;psect for function _ClearResSum
psect	text27
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_ClearResSum
	__size_of_ClearResSum	equ	__end_of_ClearResSum-_ClearResSum
	
_ClearResSum:	
;incstack = 0
	opt	stack 1
; Regs used in _ClearResSum: [wreg-fsr0h+status,2+status,0]
	
l5444:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text27
	
l5446:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(ClearResSum@56)
	
l5448:	
	clrc
	rlf	(ClearResSum@56),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	clrf	indf
	incf	fsr0,f
	clrf	indf
	
l5450:	
	movlw	low(04h)
	incf	(ClearResSum@56),f
	subwf	((ClearResSum@56)),w
	skipc
	goto	u4601
	goto	u4600
u4601:
	goto	l5448
u4600:
	
l2230:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text27
	
l2231:	
	return
	opt stack 0
GLOBAL	__end_of_ClearResSum
	__end_of_ClearResSum:
	signat	_ClearResSum,89
	global	_CheckValidTime

;; *************** function _CheckValidTime *****************
;; Defined at:
;;		line 1 in file "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_CheckTouchKey
;; This function uses a non-reentrant model
;;
psect	text28,local,class=CODE,delta=2,merge=1,group=1
global __ptext28
__ptext28:	;psect for function _CheckValidTime
psect	text28
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckValidTime
	__size_of_CheckValidTime	equ	__end_of_CheckValidTime-_CheckValidTime
	
_CheckValidTime:	
;incstack = 0
	opt	stack 3
; Regs used in _CheckValidTime: [wreg+status,2+status,0]
	
l5990:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text28
	
l5992:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	0+(_KeyFlag)+01h,w	;volatile
	iorwf	(_KeyFlag),w	;volatile
	btfsc	status,2
	goto	u5431
	goto	u5430
u5431:
	goto	l5998
u5430:
	
l5994:	
	bsf	status, 5	;RP0=1, select bank1
	incf	(CheckValidTime@F87)^080h,f
	skipnz
	incf	(CheckValidTime@F87+1)^080h,f
	movlw	03Ah
	subwf	((CheckValidTime@F87+1)^080h),w
	movlw	098h
	skipnz
	subwf	((CheckValidTime@F87)^080h),w
	skipc
	goto	u5441
	goto	u5440
u5441:
	goto	l2318
u5440:
	
l5996:	
	bsf	(_b_kerr/8),(_b_kerr)&7	;volatile
	
l5998:	
	bsf	status, 5	;RP0=1, select bank1
	clrf	(CheckValidTime@F87)^080h
	clrf	(CheckValidTime@F87+1)^080h
	
l2318:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text28
	
l2322:	
	return
	opt stack 0
GLOBAL	__end_of_CheckValidTime
	__end_of_CheckValidTime:
	signat	_CheckValidTime,89
	global	_CheckOnceResult

;; *************** function _CheckOnceResult *****************
;; Defined at:
;;		line 1 in file "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  71              2   13[BANK0 ] unsigned int 
;;  72              2   10[BANK0 ] unsigned int 
;;  73              2    7[BANK0 ] unsigned int 
;;  68              1   15[BANK0 ] unsigned char 
;;  69              1   12[BANK0 ] unsigned char 
;;  70              1    9[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/100
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       9       0       0
;;      Temps:          0       4       0       0
;;      Totals:         0      13       0       0
;;Total ram usage:       13 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_KeyClearOne
;;		_KeyHave
;;		_KeyIsIn
;; This function is called by:
;;		_CheckTouchKey
;; This function uses a non-reentrant model
;;
psect	text29,local,class=CODE,delta=2,merge=1,group=1
global __ptext29
__ptext29:	;psect for function _CheckOnceResult
psect	text29
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckOnceResult
	__size_of_CheckOnceResult	equ	__end_of_CheckOnceResult-_CheckOnceResult
	
_CheckOnceResult:	
;incstack = 0
	opt	stack 2
; Regs used in _CheckOnceResult: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l5842:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text29
	
l5844:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(CheckOnceResult@68)
	clrf	(_KeyData)	;volatile
	clrf	0+(_KeyData)+01h	;volatile
	clrf	(_KeyMaxSub)
	
l5846:	
	movf	(CheckOnceResult@68),w
	andlw	07h
	addlw	low((((_Table_KeyFalg)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(CheckOnceResult@70)
	
l5848:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	movlw	03h
u5155:
	incf	fsr0,f
	clrc
	bcf	status, 7	;select IRP bank1
	rrf	indf,f
	decf	fsr0,f
	rrf	indf,f
u5150:
	addlw	-1
	skipz
	goto	u5155
	
l5850:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckOnceResult@71)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckOnceResult@71+1)
	
l5852:	
	movf	(CheckOnceResult@68),w
	addlw	low((((_Table_KeyDown)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(CheckOnceResult@69)
	
l5854:	
	movf	(CheckOnceResult@69),w
	movwf	(CheckOnceResult@72)
	clrf	(CheckOnceResult@72+1)
	
l5856:	
	movf	(CheckOnceResult@71),w
	addwf	(CheckOnceResult@72),f
	skipnc
	incf	(CheckOnceResult@72+1),f
	movf	(CheckOnceResult@71+1),w
	addwf	(CheckOnceResult@72+1),f
	
l5858:	
	movf	(CheckOnceResult@68),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u5161
	goto	u5160
u5161:
	goto	l5888
u5160:
	
l5860:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyOldValue2|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	movf	indf,w
	movwf	(CheckOnceResult@73)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckOnceResult@73+1)
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(??_CheckOnceResult+0)+0+0
	incf	fsr0,f
	movf	indf,w
	movwf	(??_CheckOnceResult+0)+0+1
	movf	1+(??_CheckOnceResult+0)+0,w
	subwf	(CheckOnceResult@72+1),w
	skipz
	goto	u5175
	movf	0+(??_CheckOnceResult+0)+0,w
	subwf	(CheckOnceResult@72),w
u5175:
	skipnc
	goto	u5171
	goto	u5170
u5171:
	goto	l5864
u5170:
	
l5862:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(??_CheckOnceResult+0)+0+0
	incf	fsr0,f
	movf	indf,w
	movwf	(??_CheckOnceResult+0)+0+1
	movf	(CheckOnceResult@71),w
	subwf	0+(??_CheckOnceResult+0)+0,w
	movwf	(CheckOnceResult@71)
	movf	(CheckOnceResult@71+1),w
	skipc
	incf	(CheckOnceResult@71+1),w
	subwf	1+(??_CheckOnceResult+0)+0,w
	movwf	1+(CheckOnceResult@71)
	goto	l5872
	
l5864:	
	movf	(CheckOnceResult@73+1),w
	subwf	(CheckOnceResult@72+1),w
	skipz
	goto	u5185
	movf	(CheckOnceResult@73),w
	subwf	(CheckOnceResult@72),w
u5185:
	skipnc
	goto	u5181
	goto	u5180
u5181:
	goto	l5910
u5180:
	
l5866:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyOldValue1|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(??_CheckOnceResult+0)+0+0
	incf	fsr0,f
	movf	indf,w
	movwf	(??_CheckOnceResult+0)+0+1
	movf	1+(??_CheckOnceResult+0)+0,w
	subwf	(CheckOnceResult@72+1),w
	skipz
	goto	u5195
	movf	0+(??_CheckOnceResult+0)+0,w
	subwf	(CheckOnceResult@72),w
u5195:
	skipnc
	goto	u5191
	goto	u5190
u5191:
	goto	l5910
u5190:
	
l5868:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	(CheckOnceResult@73),w
	movwf	indf
	incf	fsr0,f
	movf	(CheckOnceResult@73+1),w
	movwf	indf
	
l5870:	
	movf	(CheckOnceResult@71),w
	subwf	(CheckOnceResult@73),w
	movwf	(CheckOnceResult@71)
	movf	(CheckOnceResult@71+1),w
	skipc
	incf	(CheckOnceResult@71+1),w
	subwf	(CheckOnceResult@73+1),w
	movwf	1+(CheckOnceResult@71)
	
l5872:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	
l5874:	
	movf	(0+(CheckOnceResult@71)+01h),w
	btfsc	status,2
	goto	u5201
	goto	u5200
u5201:
	goto	l5878
u5200:
	
l5876:	
	movlw	low(0FFh)
	movwf	(CheckOnceResult@69)
	goto	l2264
	
l5878:	
	movf	(CheckOnceResult@71),w
	movwf	(CheckOnceResult@69)
	
l2264:	
	movf	(CheckOnceResult@69),w
	subwf	(_KeyMaxSub),w
	skipnc
	goto	u5211
	goto	u5210
u5211:
	goto	l5884
u5210:
	
l5880:	
	movf	(CheckOnceResult@69),w
	movwf	(_KeyMaxSub)
	
l5882:	
	movf	(CheckOnceResult@70),w
	movwf	(KeyHave@59)
	clrf	(KeyHave@59+1)
	movf	(CheckOnceResult@68),w
	fcall	_KeyHave
	goto	l5910
	
l5884:	
	incf	(_KeyCounter),f
	goto	l5910
	
l5888:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	movf	indf,w
	movwf	(??_CheckOnceResult+0)+0+0
	incf	fsr0,f
	movf	indf,w
	movwf	(??_CheckOnceResult+0)+0+1
	movf	0+(??_CheckOnceResult+0)+0,w
	addlw	low(01h)
	movwf	(??_CheckOnceResult+2)+0
	movf	1+(??_CheckOnceResult+0)+0,w
	skipnc
	addlw	1
	addlw	high(01h)
	movwf	1+(??_CheckOnceResult+2)+0
	movf	(CheckOnceResult@72+1),w
	subwf	1+(??_CheckOnceResult+2)+0,w
	skipz
	goto	u5225
	movf	(CheckOnceResult@72),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u5225:
	skipnc
	goto	u5221
	goto	u5220
u5221:
	goto	l5894
u5220:
	goto	l5910
	
l5894:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyOldValue2|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(??_CheckOnceResult+0)+0+0
	incf	fsr0,f
	movf	indf,w
	movwf	(??_CheckOnceResult+0)+0+1
	movf	(CheckOnceResult@69),w
	addwf	0+(??_CheckOnceResult+0)+0,w
	movwf	(??_CheckOnceResult+2)+0
	movf	1+(??_CheckOnceResult+0)+0,w
	skipnc
	incf	1+(??_CheckOnceResult+0)+0,w
	movwf	((??_CheckOnceResult+2)+0)+1
	movf	(CheckOnceResult@71+1),w
	subwf	1+(??_CheckOnceResult+2)+0,w
	skipz
	goto	u5235
	movf	(CheckOnceResult@71),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u5235:
	skipc
	goto	u5231
	goto	u5230
u5231:
	goto	l5898
u5230:
	
l5896:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyOldValue1|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(??_CheckOnceResult+0)+0+0
	incf	fsr0,f
	movf	indf,w
	movwf	(??_CheckOnceResult+0)+0+1
	movf	(CheckOnceResult@69),w
	addwf	0+(??_CheckOnceResult+0)+0,w
	movwf	(??_CheckOnceResult+2)+0
	movf	1+(??_CheckOnceResult+0)+0,w
	skipnc
	incf	1+(??_CheckOnceResult+0)+0,w
	movwf	((??_CheckOnceResult+2)+0)+1
	movf	(CheckOnceResult@71+1),w
	subwf	1+(??_CheckOnceResult+2)+0,w
	skipz
	goto	u5245
	movf	(CheckOnceResult@71),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u5245:
	skipnc
	goto	u5241
	goto	u5240
u5241:
	goto	l5902
u5240:
	
l5898:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	incf	indf,f
	movlw	low(09h)
	subwf	(indf),w
	skipc
	goto	u5251
	goto	u5250
u5251:
	goto	l2270
u5250:
	
l5900:	
	movf	(CheckOnceResult@68),w
	fcall	_KeyClearOne
	goto	l5910
	
l5902:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	goto	l5906
	
l2270:	
	
l5906:	
	movf	0+(_KeyData)+01h,w	;volatile
	iorwf	(_KeyData),w	;volatile
	btfss	status,2
	goto	u5261
	goto	u5260
u5261:
	goto	l5910
u5260:
	
l5908:	
	movf	(CheckOnceResult@70),w
	movwf	(KeyHave@59)
	clrf	(KeyHave@59+1)
	movf	(CheckOnceResult@68),w
	fcall	_KeyHave
	
l5910:	
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(CheckOnceResult@68),f
	subwf	((CheckOnceResult@68)),w
	skipc
	goto	u5271
	goto	u5270
u5271:
	goto	l5846
u5270:
	
l2279:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text29
	
l2280:	
	return
	opt stack 0
GLOBAL	__end_of_CheckOnceResult
	__end_of_CheckOnceResult:
	signat	_CheckOnceResult,89
	global	_KeyHave

;; *************** function _KeyHave *****************
;; Defined at:
;;		line 1 in file "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
;; Parameters:    Size  Location     Type
;;  58              1    wreg     unsigned char 
;;  59              2    0[BANK0 ] unsigned int 
;; Auto vars:     Size  Location     Type
;;  58              1    2[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : B00/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       2       0       0
;;      Locals:         0       1       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       3       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_CheckOnceResult
;; This function uses a non-reentrant model
;;
psect	text30,local,class=CODE,delta=2,merge=1,group=1
global __ptext30
__ptext30:	;psect for function _KeyHave
psect	text30
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_KeyHave
	__size_of_KeyHave	equ	__end_of_KeyHave-_KeyHave
	
_KeyHave:	
;incstack = 0
	opt	stack 2
; Regs used in _KeyHave: [wreg+status,2+status,0]
;KeyHave@58 stored from wreg
	movwf	(KeyHave@58)
	
l5484:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text30
	
l5486:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(_KeyCounter),f
	
l5488:	
	clrf	(_KeyData)	;volatile
	
l5490:	
	clrf	0+(_KeyData)+01h	;volatile
	
l5492:	
	btfss	(KeyHave@58),(3)&7
	goto	u4661
	goto	u4660
u4661:
	goto	l5496
u4660:
	
l5494:	
	movf	(KeyHave@59),w
	movwf	0+(_KeyData)+01h	;volatile
	goto	l2237
	
l5496:	
	movf	(KeyHave@59),w
	movwf	(_KeyData)	;volatile
	
l2237:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text30
	
l2240:	
	return
	opt stack 0
GLOBAL	__end_of_KeyHave
	__end_of_KeyHave:
	signat	_KeyHave,8313
	global	_KeyClearOne

;; *************** function _KeyClearOne *****************
;; Defined at:
;;		line 1 in file "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
;; Parameters:    Size  Location     Type
;;  49              1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  49              1    0[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       1       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       1       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_KeyClearIn
;;		_KeyStopClear
;;		_CheckOnceResult
;;		_SystemEnterSleep
;; This function uses a non-reentrant model
;;
psect	text31,local,class=CODE,delta=2,merge=1,group=1
global __ptext31
__ptext31:	;psect for function _KeyClearOne
psect	text31
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_KeyClearOne
	__size_of_KeyClearOne	equ	__end_of_KeyClearOne-_KeyClearOne
	
_KeyClearOne:	
;incstack = 0
	opt	stack 2
; Regs used in _KeyClearOne: [wreg-fsr0h+status,2+status,0]
;KeyClearOne@49 stored from wreg
	movwf	(KeyClearOne@49)
	
l5440:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text31
	
l5442:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(KeyClearOne@49),w
	addlw	low(_KeyOldValue0|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	clrf	indf
	incf	fsr0,f
	clrf	indf
	clrc
	rlf	(KeyClearOne@49),w
	addlw	low(_KeyOldValue1|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	incf	fsr0,f
	clrf	indf
	clrc
	rlf	(KeyClearOne@49),w
	addlw	low(_KeyOldValue2|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	incf	fsr0,f
	clrf	indf
	clrc
	rlf	(KeyClearOne@49),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	incf	fsr0,f
	clrf	indf
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text31
	
l2215:	
	return
	opt stack 0
GLOBAL	__end_of_KeyClearOne
	__end_of_KeyClearOne:
	signat	_KeyClearOne,4217
	global	_CheckKeyOldValue

;; *************** function _CheckKeyOldValue *****************
;; Defined at:
;;		line 1 in file "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  80              2    6[BANK0 ] unsigned int 
;;  79              2    4[BANK0 ] unsigned int 
;;  78              1    8[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/100
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       5       0       0
;;      Temps:          0       2       0       0
;;      Totals:         0       7       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_KeyIsIn
;; This function is called by:
;;		_CheckTouchKey
;; This function uses a non-reentrant model
;;
psect	text32,local,class=CODE,delta=2,merge=1,group=1
global __ptext32
__ptext32:	;psect for function _CheckKeyOldValue
psect	text32
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckKeyOldValue
	__size_of_CheckKeyOldValue	equ	__end_of_CheckKeyOldValue-_CheckKeyOldValue
	
_CheckKeyOldValue:	
;incstack = 0
	opt	stack 2
; Regs used in _CheckKeyOldValue: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l5912:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text32
	
l5914:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(CheckKeyOldValue@78)
	
l5916:	
	movlw	low(04h)
	incf	(CheckKeyOldValue@F77),f
	subwf	((CheckKeyOldValue@F77)),w
	skipnc
	goto	u5281
	goto	u5280
u5281:
	goto	l5920
u5280:
	goto	l2286
	
l5920:	
	clrf	(CheckKeyOldValue@F77)
	
l5922:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	movf	indf,w
	movwf	(CheckKeyOldValue@79)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckKeyOldValue@79+1)
	
l5924:	
	movf	(CheckKeyOldValue@78),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u5291
	goto	u5290
u5291:
	goto	l2288
u5290:
	
l5926:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue0|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	movf	indf,w
	movwf	(CheckKeyOldValue@80)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckKeyOldValue@80+1)
	
l5928:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l5930:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u5301
	goto	u5300
u5301:
	goto	l5934
u5300:
	
l5932:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u5311
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u5311
	goto	u5310
u5311:
	goto	l2288
u5310:
	
l5934:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue1|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckKeyOldValue@80)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckKeyOldValue@80+1)
	
l5936:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l5938:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u5321
	goto	u5320
u5321:
	goto	l5942
u5320:
	
l5940:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u5331
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u5331
	goto	u5330
u5331:
	goto	l2288
u5330:
	
l5942:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue2|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckKeyOldValue@80)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckKeyOldValue@80+1)
	
l5944:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l5946:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u5341
	goto	u5340
u5341:
	goto	l5950
u5340:
	
l5948:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u5351
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u5351
	goto	u5350
u5351:
	goto	l2288
u5350:
	
l5950:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	(CheckKeyOldValue@79),w
	movwf	indf
	incf	fsr0,f
	movf	(CheckKeyOldValue@79+1),w
	movwf	indf
	
l2288:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue1|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	movf	indf,w
	movwf	(??_CheckKeyOldValue+0)+0+0
	incf	fsr0,f
	movf	indf,w
	movwf	(??_CheckKeyOldValue+0)+0+1
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue2|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	0+(??_CheckKeyOldValue+0)+0,w
	movwf	indf
	incf	fsr0,f
	movf	1+(??_CheckKeyOldValue+0)+0,w
	movwf	indf
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue0|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(??_CheckKeyOldValue+0)+0+0
	incf	fsr0,f
	movf	indf,w
	movwf	(??_CheckKeyOldValue+0)+0+1
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue1|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	0+(??_CheckKeyOldValue+0)+0,w
	movwf	indf
	incf	fsr0,f
	movf	1+(??_CheckKeyOldValue+0)+0,w
	movwf	indf
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue0|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	(CheckKeyOldValue@79),w
	movwf	indf
	incf	fsr0,f
	movf	(CheckKeyOldValue@79+1),w
	movwf	indf
	
l5952:	
	movlw	low(04h)
	incf	(CheckKeyOldValue@78),f
	subwf	((CheckKeyOldValue@78)),w
	skipc
	goto	u5361
	goto	u5360
u5361:
	goto	l5922
u5360:
	
l2298:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text32
	
l2286:	
	return
	opt stack 0
GLOBAL	__end_of_CheckKeyOldValue
	__end_of_CheckKeyOldValue:
	signat	_CheckKeyOldValue,89
	global	_KeyIsIn

;; *************** function _KeyIsIn *****************
;; Defined at:
;;		line 1 in file "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
;; Parameters:    Size  Location     Type
;;  45              1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  45              1    1[BANK0 ] unsigned char 
;;  46              1    0[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       2       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       2       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_KeyClearIn
;;		_CheckOnceResult
;;		_CheckKeyOldValue
;; This function uses a non-reentrant model
;;
psect	text33,local,class=CODE,delta=2,merge=1,group=1
global __ptext33
__ptext33:	;psect for function _KeyIsIn
psect	text33
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_KeyIsIn
	__size_of_KeyIsIn	equ	__end_of_KeyIsIn-_KeyIsIn
	
_KeyIsIn:	
;incstack = 0
	opt	stack 1
; Regs used in _KeyIsIn: [wreg-fsr0h+status,2+status,0+pclath]
;KeyIsIn@45 stored from wreg
	movwf	(KeyIsIn@45)
	
l5424:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text33
	
l5426:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(KeyIsIn@45),w
	andlw	07h
	addlw	low((((_Table_KeyFalg)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(KeyIsIn@46)
	
l5428:	
	btfss	(KeyIsIn@45),(3)&7
	goto	u4591
	goto	u4590
u4591:
	goto	l5432
u4590:
	
l5430:	
	movf	0+(_KeyFlag)+01h,w	;volatile
	andwf	(KeyIsIn@46),f
	goto	l5434
	
l5432:	
	movf	(_KeyFlag),w	;volatile
	andwf	(KeyIsIn@46),f
	
l5434:	
	movf	(KeyIsIn@46),w
	
l2212:	
	return
	opt stack 0
GLOBAL	__end_of_KeyIsIn
	__end_of_KeyIsIn:
	signat	_KeyIsIn,4217
	global	_Isr_Timer

;; *************** function _Isr_Timer *****************
;; Defined at:
;;		line 257 in file "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          3       0       0       0
;;      Totals:         3       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		_refreshLed
;; This function is called by:
;;		Interrupt level 1
;; This function uses a non-reentrant model
;;
psect	text34,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	257
global __ptext34
__ptext34:	;psect for function _Isr_Timer
psect	text34
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\main.c"
	line	257
	global	__size_of_Isr_Timer
	__size_of_Isr_Timer	equ	__end_of_Isr_Timer-_Isr_Timer
	
_Isr_Timer:	
;incstack = 0
	opt	stack 1
; Regs used in _Isr_Timer: [wreg-fsr0h+status,2+status,0+pclath+cstack]
psect	intentry,class=CODE,delta=2
global __pintentry
__pintentry:
global interrupt_function
interrupt_function:
	global saved_w
	saved_w	set	btemp+0
	movwf	saved_w
	swapf	status,w
	movwf	(??_Isr_Timer+0)
	movf	fsr0,w
	movwf	(??_Isr_Timer+1)
	movf	pclath,w
	movwf	(??_Isr_Timer+2)
	ljmp	_Isr_Timer
psect	text34
	line	259
	
i1l5288:	
;main.c: 259: if(TMR2IF)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(105/8),(105)&7	;volatile
	goto	u438_21
	goto	u438_20
u438_21:
	goto	i1l5300
u438_20:
	line	261
	
i1l5290:	
;main.c: 260: {
;main.c: 261: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	262
	
i1l5292:	
;main.c: 262: refreshLed();
	fcall	_refreshLed
	line	263
	
i1l5294:	
;main.c: 263: if(++MainTime >= 64)
	movlw	low(040h)
	incf	(_MainTime),f	;volatile
	subwf	((_MainTime)),w	;volatile
	skipc
	goto	u439_21
	goto	u439_20
u439_21:
	goto	i1l1018
u439_20:
	line	265
	
i1l5296:	
;main.c: 264: {
;main.c: 265: MainTime = 0;
	clrf	(_MainTime)	;volatile
	line	266
	
i1l5298:	
;main.c: 266: B_MainLoop = 1;
	bsf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	goto	i1l1018
	line	271
	
i1l5300:	
;main.c: 269: else
;main.c: 270: {
;main.c: 271: PIR1 = 0;
	clrf	(13)	;volatile
	line	274
	
i1l1018:	
	movf	(??_Isr_Timer+2),w
	movwf	pclath
	movf	(??_Isr_Timer+1),w
	movwf	fsr0
	swapf	(??_Isr_Timer+0)^0FFFFFF80h,w
	movwf	status
	swapf	saved_w,f
	swapf	saved_w,w
	retfie
	opt stack 0
GLOBAL	__end_of_Isr_Timer
	__end_of_Isr_Timer:
	signat	_Isr_Timer,89
	global	_refreshLed

;; *************** function _refreshLed *****************
;; Defined at:
;;		line 87 in file "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\number.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    1
;; This function calls:
;;		_ledOpen
;; This function is called by:
;;		_Isr_Timer
;; This function uses a non-reentrant model
;;
psect	text35,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\number.c"
	line	87
global __ptext35
__ptext35:	;psect for function _refreshLed
psect	text35
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\number.c"
	line	87
	global	__size_of_refreshLed
	__size_of_refreshLed	equ	__end_of_refreshLed-_refreshLed
	
_refreshLed:	
;incstack = 0
	opt	stack 1
; Regs used in _refreshLed: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	90
	
i1l4938:	
;number.c: 90: TRISA |= 0x9C;
	movlw	low(09Ch)
	bsf	status, 5	;RP0=1, select bank1
	iorwf	(133)^080h,f	;volatile
	line	91
;number.c: 91: PORTA &= 0x63;
	movlw	low(063h)
	andwf	(134)^080h,f	;volatile
	line	92
	
i1l4940:	
;number.c: 92: TRISB |= 0x80;
	bcf	status, 5	;RP0=0, select bank0
	bsf	(5)+(7/8),(7)&7	;volatile
	line	93
	
i1l4942:	
;number.c: 93: PORTB &= 0x7F;
	bcf	(6)+(7/8),(7)&7	;volatile
	line	94
;number.c: 94: TRISC |= 0x03;
	movlw	low(03h)
	bsf	status, 6	;RP1=1, select bank2
	iorwf	(261)^0100h,f	;volatile
	line	95
;number.c: 95: PORTC &= 0xFC;
	movlw	low(0FCh)
	andwf	(262)^0100h,f	;volatile
	line	96
;number.c: 96: switch(ledCnt)
	goto	i1l5022
	line	98
;number.c: 97: {
;number.c: 98: case 0:
	
i1l2026:	
	line	99
;number.c: 99: if(showNumAShi & 0x01)
	btfss	(_showNumAShi),(0)&7
	goto	u346_21
	goto	u346_20
u346_21:
	goto	i1l5024
u346_20:
	line	101
	
i1l4944:	
;number.c: 100: {
;number.c: 101: ledOpen(1,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l5024
	line	104
;number.c: 104: case 1:
	
i1l2029:	
	line	105
;number.c: 105: if(showNumAShi & 0x02)
	btfss	(_showNumAShi),(1)&7
	goto	u347_21
	goto	u347_20
u347_21:
	goto	i1l5024
u347_20:
	line	107
	
i1l4946:	
;number.c: 106: {
;number.c: 107: ledOpen(2,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l5024
	line	110
;number.c: 110: case 2:
	
i1l2031:	
	line	111
;number.c: 111: if(showNumAShi & 0x04)
	btfss	(_showNumAShi),(2)&7
	goto	u348_21
	goto	u348_20
u348_21:
	goto	i1l5024
u348_20:
	line	113
	
i1l4948:	
;number.c: 112: {
;number.c: 113: ledOpen(1,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l5024
	line	116
;number.c: 116: case 3:
	
i1l2033:	
	line	117
;number.c: 117: if(showNumAShi & 0x08)
	btfss	(_showNumAShi),(3)&7
	goto	u349_21
	goto	u349_20
u349_21:
	goto	i1l5024
u349_20:
	line	119
	
i1l4950:	
;number.c: 118: {
;number.c: 119: ledOpen(3,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l5024
	line	122
;number.c: 122: case 4:
	
i1l2035:	
	line	123
;number.c: 123: if(showNumAShi & 0x10)
	btfss	(_showNumAShi),(4)&7
	goto	u350_21
	goto	u350_20
u350_21:
	goto	i1l5024
u350_20:
	line	125
	
i1l4952:	
;number.c: 124: {
;number.c: 125: ledOpen(1,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l5024
	line	128
;number.c: 128: case 5:
	
i1l2037:	
	line	129
;number.c: 129: if(showNumAShi & 0x20)
	btfss	(_showNumAShi),(5)&7
	goto	u351_21
	goto	u351_20
u351_21:
	goto	i1l5024
u351_20:
	line	131
	
i1l4954:	
;number.c: 130: {
;number.c: 131: ledOpen(4,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l5024
	line	134
;number.c: 134: case 6:
	
i1l2039:	
	line	135
;number.c: 135: if(showNumAShi & 0x40)
	btfss	(_showNumAShi),(6)&7
	goto	u352_21
	goto	u352_20
u352_21:
	goto	i1l5024
u352_20:
	line	137
	
i1l4956:	
;number.c: 136: {
;number.c: 137: ledOpen(1,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l5024
	line	140
;number.c: 140: case 7:
	
i1l2041:	
	line	141
;number.c: 141: if(showNumAge & 0x01)
	btfss	(_showNumAge),(0)&7
	goto	u353_21
	goto	u353_20
u353_21:
	goto	i1l5024
u353_20:
	line	143
	
i1l4958:	
;number.c: 142: {
;number.c: 143: ledOpen(5,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l5024
	line	146
;number.c: 146: case 8:
	
i1l2043:	
	line	147
;number.c: 147: if(showNumAge & 0x02)
	btfss	(_showNumAge),(1)&7
	goto	u354_21
	goto	u354_20
u354_21:
	goto	i1l5024
u354_20:
	line	149
	
i1l4960:	
;number.c: 148: {
;number.c: 149: ledOpen(1,6);
	movlw	low(06h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l5024
	line	152
;number.c: 152: case 9:
	
i1l2045:	
	line	153
;number.c: 153: if(showNumAge & 0x04)
	btfss	(_showNumAge),(2)&7
	goto	u355_21
	goto	u355_20
u355_21:
	goto	i1l5024
u355_20:
	line	155
	
i1l4962:	
;number.c: 154: {
;number.c: 155: ledOpen(6,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l5024
	line	158
;number.c: 158: case 10:
	
i1l2047:	
	line	159
;number.c: 159: if(showNumAge & 0x08)
	btfss	(_showNumAge),(3)&7
	goto	u356_21
	goto	u356_20
u356_21:
	goto	i1l5024
u356_20:
	line	161
	
i1l4964:	
;number.c: 160: {
;number.c: 161: ledOpen(1,7);
	movlw	low(07h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l5024
	line	164
;number.c: 164: case 11:
	
i1l2049:	
	line	165
;number.c: 165: if(showNumAge & 0x10)
	btfss	(_showNumAge),(4)&7
	goto	u357_21
	goto	u357_20
u357_21:
	goto	i1l5024
u357_20:
	line	167
	
i1l4966:	
;number.c: 166: {
;number.c: 167: ledOpen(7,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(07h)
	fcall	_ledOpen
	goto	i1l5024
	line	170
;number.c: 170: case 12:
	
i1l2051:	
	line	171
;number.c: 171: if(showNumAge & 0x20)
	btfss	(_showNumAge),(5)&7
	goto	u358_21
	goto	u358_20
u358_21:
	goto	i1l5024
u358_20:
	line	173
	
i1l4968:	
;number.c: 172: {
;number.c: 173: ledOpen(2,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l5024
	line	176
;number.c: 176: case 13:
	
i1l2053:	
	line	177
;number.c: 177: if(showNumAge & 0x40)
	btfss	(_showNumAge),(6)&7
	goto	u359_21
	goto	u359_20
u359_21:
	goto	i1l5024
u359_20:
	line	179
	
i1l4970:	
;number.c: 178: {
;number.c: 179: ledOpen(3,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l5024
	line	182
;number.c: 182: case 14:
	
i1l2055:	
	line	183
;number.c: 183: if(showNumBShi & 0x01)
	btfss	(_showNumBShi),(0)&7
	goto	u360_21
	goto	u360_20
u360_21:
	goto	i1l5024
u360_20:
	line	185
	
i1l4972:	
;number.c: 184: {
;number.c: 185: ledOpen(2,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l5024
	line	188
;number.c: 188: case 15:
	
i1l2057:	
	line	189
;number.c: 189: if(showNumBShi & 0x02)
	btfss	(_showNumBShi),(1)&7
	goto	u361_21
	goto	u361_20
u361_21:
	goto	i1l5024
u361_20:
	line	191
	
i1l4974:	
;number.c: 190: {
;number.c: 191: ledOpen(4,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l5024
	line	194
;number.c: 194: case 16:
	
i1l2059:	
	line	195
;number.c: 195: if(showNumBShi & 0x04)
	btfss	(_showNumBShi),(2)&7
	goto	u362_21
	goto	u362_20
u362_21:
	goto	i1l5024
u362_20:
	line	197
	
i1l4976:	
;number.c: 196: {
;number.c: 197: ledOpen(2,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l5024
	line	200
;number.c: 200: case 17:
	
i1l2061:	
	line	201
;number.c: 201: if(showNumBShi & 0x08)
	btfss	(_showNumBShi),(3)&7
	goto	u363_21
	goto	u363_20
u363_21:
	goto	i1l5024
u363_20:
	line	203
	
i1l4978:	
;number.c: 202: {
;number.c: 203: ledOpen(5,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l5024
	line	206
;number.c: 206: case 18:
	
i1l2063:	
	line	207
;number.c: 207: if(showNumBShi & 0x10)
	btfss	(_showNumBShi),(4)&7
	goto	u364_21
	goto	u364_20
u364_21:
	goto	i1l5024
u364_20:
	line	209
	
i1l4980:	
;number.c: 208: {
;number.c: 209: ledOpen(2,6);
	movlw	low(06h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l5024
	line	212
;number.c: 212: case 19:
	
i1l2065:	
	line	213
;number.c: 213: if(showNumBShi & 0x20)
	btfss	(_showNumBShi),(5)&7
	goto	u365_21
	goto	u365_20
u365_21:
	goto	i1l5024
u365_20:
	line	215
	
i1l4982:	
;number.c: 214: {
;number.c: 215: ledOpen(6,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l5024
	line	218
;number.c: 218: case 20:
	
i1l2067:	
	line	219
;number.c: 219: if(showNumBShi & 0x40)
	btfss	(_showNumBShi),(6)&7
	goto	u366_21
	goto	u366_20
u366_21:
	goto	i1l5024
u366_20:
	line	221
	
i1l4984:	
;number.c: 220: {
;number.c: 221: ledOpen(2,7);
	movlw	low(07h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l5024
	line	224
;number.c: 224: case 21:
	
i1l2069:	
	line	225
;number.c: 225: if(showNumBge & 0x01)
	btfss	(_showNumBge),(0)&7
	goto	u367_21
	goto	u367_20
u367_21:
	goto	i1l5024
u367_20:
	line	227
	
i1l4986:	
;number.c: 226: {
;number.c: 227: ledOpen(7,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(07h)
	fcall	_ledOpen
	goto	i1l5024
	line	230
;number.c: 230: case 22:
	
i1l2071:	
	line	231
;number.c: 231: if(showNumBge & 0x02)
	btfss	(_showNumBge),(1)&7
	goto	u368_21
	goto	u368_20
u368_21:
	goto	i1l5024
u368_20:
	line	233
	
i1l4988:	
;number.c: 232: {
;number.c: 233: ledOpen(3,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l5024
	line	236
;number.c: 236: case 23:
	
i1l2073:	
	line	237
;number.c: 237: if(showNumBge & 0x04)
	btfss	(_showNumBge),(2)&7
	goto	u369_21
	goto	u369_20
u369_21:
	goto	i1l5024
u369_20:
	line	239
	
i1l4990:	
;number.c: 238: {
;number.c: 239: ledOpen(4,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l5024
	line	242
;number.c: 242: case 24:
	
i1l2075:	
	line	243
;number.c: 243: if(showNumBge & 0x08)
	btfss	(_showNumBge),(3)&7
	goto	u370_21
	goto	u370_20
u370_21:
	goto	i1l5024
u370_20:
	line	245
	
i1l4992:	
;number.c: 244: {
;number.c: 245: ledOpen(3,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l5024
	line	248
;number.c: 248: case 25:
	
i1l2077:	
	line	249
;number.c: 249: if(showNumBge & 0x10)
	btfss	(_showNumBge),(4)&7
	goto	u371_21
	goto	u371_20
u371_21:
	goto	i1l5024
u371_20:
	line	251
	
i1l4994:	
;number.c: 250: {
;number.c: 251: ledOpen(5,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l5024
	line	254
;number.c: 254: case 26:
	
i1l2079:	
	line	255
;number.c: 255: if(showNumBge & 0x20)
	btfss	(_showNumBge),(5)&7
	goto	u372_21
	goto	u372_20
u372_21:
	goto	i1l5024
u372_20:
	line	257
	
i1l4996:	
;number.c: 256: {
;number.c: 257: ledOpen(3,6);
	movlw	low(06h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l5024
	line	260
;number.c: 260: case 27:
	
i1l2081:	
	line	261
;number.c: 261: if(showNumBge & 0x40)
	btfss	(_showNumBge),(6)&7
	goto	u373_21
	goto	u373_20
u373_21:
	goto	i1l5024
u373_20:
	line	263
	
i1l4998:	
;number.c: 262: {
;number.c: 263: ledOpen(6,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l5024
	line	266
;number.c: 266: case 28:
	
i1l2083:	
	line	267
;number.c: 267: if(showNumAShi & 0x80)
	btfss	(_showNumAShi),(7)&7
	goto	u374_21
	goto	u374_20
u374_21:
	goto	i1l5024
u374_20:
	line	269
	
i1l5000:	
;number.c: 268: {
;number.c: 269: ledOpen(3,7);
	movlw	low(07h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l5024
	line	272
;number.c: 272: case 29:
	
i1l2085:	
	line	273
;number.c: 273: if(showNumAShi & 0x80)
	btfss	(_showNumAShi),(7)&7
	goto	u375_21
	goto	u375_20
u375_21:
	goto	i1l5024
u375_20:
	line	275
	
i1l5002:	
;number.c: 274: {
;number.c: 275: ledOpen(7,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(07h)
	fcall	_ledOpen
	goto	i1l5024
	line	278
;number.c: 278: case 30:
	
i1l2087:	
	line	279
;number.c: 279: if(showBatNumStep & 0x01)
	btfss	(_showBatNumStep),(0)&7
	goto	u376_21
	goto	u376_20
u376_21:
	goto	i1l5024
u376_20:
	line	281
	
i1l5004:	
;number.c: 280: {
;number.c: 281: ledOpen(6,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l5024
	line	284
;number.c: 284: case 31:
	
i1l2089:	
	line	285
;number.c: 285: if(showBatNumStep & 0x02)
	btfss	(_showBatNumStep),(1)&7
	goto	u377_21
	goto	u377_20
u377_21:
	goto	i1l5024
u377_20:
	line	287
	
i1l5006:	
;number.c: 286: {
;number.c: 287: ledOpen(4,6);
	movlw	low(06h)
	movwf	(ledOpen@low)
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l5024
	line	290
;number.c: 290: case 32:
	
i1l2091:	
	line	291
;number.c: 291: if(showBatNumStep & 0x04)
	btfss	(_showBatNumStep),(2)&7
	goto	u378_21
	goto	u378_20
u378_21:
	goto	i1l5024
u378_20:
	line	293
	
i1l5008:	
;number.c: 292: {
;number.c: 293: ledOpen(5,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l5024
	line	296
;number.c: 296: case 33:
	
i1l2093:	
	line	297
;number.c: 297: if(showBatNumStep & 0x08)
	btfss	(_showBatNumStep),(3)&7
	goto	u379_21
	goto	u379_20
u379_21:
	goto	i1l5024
u379_20:
	line	299
	
i1l5010:	
;number.c: 298: {
;number.c: 299: ledOpen(4,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l5024
	line	302
;number.c: 302: case 34:
	
i1l2095:	
	line	303
;number.c: 303: if(showBatNumStep & 0x10)
	btfss	(_showBatNumStep),(4)&7
	goto	u380_21
	goto	u380_20
u380_21:
	goto	i1l5024
u380_20:
	line	305
	
i1l5012:	
;number.c: 304: {
;number.c: 305: ledOpen(4,7);
	movlw	low(07h)
	movwf	(ledOpen@low)
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l5024
	line	308
;number.c: 308: case 35:
	
i1l2097:	
	line	309
;number.c: 309: if(showBatNumStep & 0x20)
	btfss	(_showBatNumStep),(5)&7
	goto	u381_21
	goto	u381_20
u381_21:
	goto	i1l5024
u381_20:
	line	311
	
i1l5014:	
;number.c: 310: {
;number.c: 311: ledOpen(7,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(07h)
	fcall	_ledOpen
	goto	i1l5024
	line	314
;number.c: 314: case 36:
	
i1l2099:	
	line	315
;number.c: 315: if(showBatNumStep & 0x40)
	btfss	(_showBatNumStep),(6)&7
	goto	u382_21
	goto	u382_20
u382_21:
	goto	i1l5024
u382_20:
	line	317
	
i1l5016:	
;number.c: 316: {
;number.c: 317: ledOpen(5,6);
	movlw	low(06h)
	movwf	(ledOpen@low)
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l5024
	line	320
;number.c: 320: case 37:
	
i1l2101:	
	line	321
;number.c: 321: if(showBatNumStep & 0x80)
	btfss	(_showBatNumStep),(7)&7
	goto	u383_21
	goto	u383_20
u383_21:
	goto	i1l5024
u383_20:
	line	323
	
i1l5018:	
;number.c: 322: {
;number.c: 323: ledOpen(6,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l5024
	line	96
	
i1l5022:	
	bcf	status, 6	;RP1=0, select bank0
	movf	(_ledCnt),w
	; Switch size 1, requested type "space"
; Number of cases is 38, Range of values is 0 to 37
; switch strategies available:
; Name         Instructions Cycles
; direct_byte           83     7 (fixed)
; simple_byte          115    58 (average)
; jumptable            260     6 (fixed)
;	Chosen strategy is direct_byte

	movwf fsr
	movlw	38
	subwf	fsr,w
skipnc
goto i1l5024
movlw high(i1S6446)
movwf pclath
	clrc
	rlf fsr,w
	addlw low(i1S6446)
	movwf pc
psect	swtext1,local,class=CONST,delta=2
global __pswtext1
__pswtext1:
i1S6446:
	ljmp	i1l2026
	ljmp	i1l2029
	ljmp	i1l2031
	ljmp	i1l2033
	ljmp	i1l2035
	ljmp	i1l2037
	ljmp	i1l2039
	ljmp	i1l2041
	ljmp	i1l2043
	ljmp	i1l2045
	ljmp	i1l2047
	ljmp	i1l2049
	ljmp	i1l2051
	ljmp	i1l2053
	ljmp	i1l2055
	ljmp	i1l2057
	ljmp	i1l2059
	ljmp	i1l2061
	ljmp	i1l2063
	ljmp	i1l2065
	ljmp	i1l2067
	ljmp	i1l2069
	ljmp	i1l2071
	ljmp	i1l2073
	ljmp	i1l2075
	ljmp	i1l2077
	ljmp	i1l2079
	ljmp	i1l2081
	ljmp	i1l2083
	ljmp	i1l2085
	ljmp	i1l2087
	ljmp	i1l2089
	ljmp	i1l2091
	ljmp	i1l2093
	ljmp	i1l2095
	ljmp	i1l2097
	ljmp	i1l2099
	ljmp	i1l2101
psect	text35

	line	329
	
i1l5024:	
;number.c: 329: if(++ledCnt > 37)
	movlw	low(026h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(_ledCnt),f
	subwf	((_ledCnt)),w
	skipc
	goto	u384_21
	goto	u384_20
u384_21:
	goto	i1l2105
u384_20:
	line	331
	
i1l5026:	
;number.c: 330: {
;number.c: 331: ledCnt = 0;
	clrf	(_ledCnt)
	line	333
	
i1l2105:	
	return
	opt stack 0
GLOBAL	__end_of_refreshLed
	__end_of_refreshLed:
	signat	_refreshLed,89
	global	_ledOpen

;; *************** function _ledOpen *****************
;; Defined at:
;;		line 14 in file "C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\number.c"
;; Parameters:    Size  Location     Type
;;  hight           1    wreg     unsigned char 
;;  low             1    0[COMMON] unsigned char 
;; Auto vars:     Size  Location     Type
;;  hight           1    1[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         1       0       0       0
;;      Locals:         1       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         2       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_refreshLed
;; This function uses a non-reentrant model
;;
psect	text36,local,class=CODE,delta=2,merge=1,group=0
	line	14
global __ptext36
__ptext36:	;psect for function _ledOpen
psect	text36
	file	"C:\mcuproject\scm\zdt\E041_8F083_tssop20_\E041_8F083_tssop20_\number.c"
	line	14
	global	__size_of_ledOpen
	__size_of_ledOpen	equ	__end_of_ledOpen-_ledOpen
	
_ledOpen:	
;incstack = 0
	opt	stack 1
; Regs used in _ledOpen: [wreg-fsr0h+status,2+status,0]
;ledOpen@hight stored from wreg
	movwf	(ledOpen@hight)
	line	16
	
i1l4534:	
;number.c: 16: switch(hight)
	goto	i1l4538
	line	18
;number.c: 17: {
;number.c: 18: case 1:
	
i1l2003:	
	line	19
;number.c: 19: TRISA &= 0x7F;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(7/8),(7)&7	;volatile
	line	20
;number.c: 20: RA7 = 1;
	bsf	(1079/8)^080h,(1079)&7	;volatile
	line	21
;number.c: 21: break;
	goto	i1l4542
	line	22
;number.c: 22: case 2:
	
i1l2005:	
	line	23
;number.c: 23: TRISB &= 0x7F;
	bcf	(5)+(7/8),(7)&7	;volatile
	line	24
;number.c: 24: RB7 = 1;
	bsf	(55/8),(55)&7	;volatile
	line	25
;number.c: 25: break;
	goto	i1l4542
	line	26
;number.c: 26: case 3:
	
i1l2006:	
	line	27
;number.c: 27: TRISC &= 0xFE;
	bsf	status, 6	;RP1=1, select bank2
	bcf	(261)^0100h+(0/8),(0)&7	;volatile
	line	28
;number.c: 28: RC0 = 1;
	bsf	(2096/8)^0100h,(2096)&7	;volatile
	line	29
;number.c: 29: break;
	goto	i1l4542
	line	30
;number.c: 30: case 4:
	
i1l2007:	
	line	31
;number.c: 31: TRISC &= 0xFD;
	bsf	status, 6	;RP1=1, select bank2
	bcf	(261)^0100h+(1/8),(1)&7	;volatile
	line	32
;number.c: 32: RC1 = 1;
	bsf	(2097/8)^0100h,(2097)&7	;volatile
	line	33
;number.c: 33: break;
	goto	i1l4542
	line	34
;number.c: 34: case 5:
	
i1l2008:	
	line	35
;number.c: 35: TRISA &= 0xEF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(4/8),(4)&7	;volatile
	line	36
;number.c: 36: RA4 = 1;
	bsf	(1076/8)^080h,(1076)&7	;volatile
	line	37
;number.c: 37: break;
	goto	i1l4542
	line	38
;number.c: 38: case 6:
	
i1l2009:	
	line	39
;number.c: 39: TRISA &= 0xF7;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(3/8),(3)&7	;volatile
	line	40
;number.c: 40: RA3 = 1;
	bsf	(1075/8)^080h,(1075)&7	;volatile
	line	41
;number.c: 41: break;
	goto	i1l4542
	line	42
;number.c: 42: case 7:
	
i1l2010:	
	line	43
;number.c: 43: TRISA &= 0xFB;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(2/8),(2)&7	;volatile
	line	44
;number.c: 44: RA2 = 1;
	bsf	(1074/8)^080h,(1074)&7	;volatile
	line	45
;number.c: 45: break;
	goto	i1l4542
	line	16
	
i1l4538:	
	movf	(ledOpen@hight),w
	; Switch size 1, requested type "space"
; Number of cases is 7, Range of values is 1 to 7
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           22    12 (average)
; direct_byte           24    10 (fixed)
; jumptable            263     9 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	1^0	; case 1
	skipnz
	goto	i1l2003
	xorlw	2^1	; case 2
	skipnz
	goto	i1l2005
	xorlw	3^2	; case 3
	skipnz
	goto	i1l2006
	xorlw	4^3	; case 4
	skipnz
	goto	i1l2007
	xorlw	5^4	; case 5
	skipnz
	goto	i1l2008
	xorlw	6^5	; case 6
	skipnz
	goto	i1l2009
	xorlw	7^6	; case 7
	skipnz
	goto	i1l2010
	goto	i1l4542
	opt asmopt_pop

	line	51
;number.c: 50: {
;number.c: 51: case 1:
	
i1l2013:	
	line	52
;number.c: 52: TRISA &= 0x7F;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bcf	(133)^080h+(7/8),(7)&7	;volatile
	line	53
;number.c: 53: RA7 = 0;
	bcf	(1079/8)^080h,(1079)&7	;volatile
	line	54
;number.c: 54: break;
	goto	i1l2022
	line	55
;number.c: 55: case 2:
	
i1l2015:	
	line	56
;number.c: 56: TRISB &= 0x7F;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bcf	(5)+(7/8),(7)&7	;volatile
	line	57
;number.c: 57: RB7 = 0;
	bcf	(55/8),(55)&7	;volatile
	line	58
;number.c: 58: break;
	goto	i1l2022
	line	59
;number.c: 59: case 3:
	
i1l2016:	
	line	60
;number.c: 60: TRISC &= 0xFE;
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	bcf	(261)^0100h+(0/8),(0)&7	;volatile
	line	61
;number.c: 61: RC0 = 0;
	bcf	(2096/8)^0100h,(2096)&7	;volatile
	line	62
;number.c: 62: break;
	goto	i1l2022
	line	63
;number.c: 63: case 4:
	
i1l2017:	
	line	64
;number.c: 64: TRISC &= 0xFD;
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	bcf	(261)^0100h+(1/8),(1)&7	;volatile
	line	65
;number.c: 65: RC1 = 0;
	bcf	(2097/8)^0100h,(2097)&7	;volatile
	line	66
;number.c: 66: break;
	goto	i1l2022
	line	67
;number.c: 67: case 5:
	
i1l2018:	
	line	68
;number.c: 68: TRISA &= 0xEF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bcf	(133)^080h+(4/8),(4)&7	;volatile
	line	69
;number.c: 69: RA4 = 0;
	bcf	(1076/8)^080h,(1076)&7	;volatile
	line	70
;number.c: 70: break;
	goto	i1l2022
	line	71
;number.c: 71: case 6:
	
i1l2019:	
	line	72
;number.c: 72: TRISA &= 0xF7;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bcf	(133)^080h+(3/8),(3)&7	;volatile
	line	73
;number.c: 73: RA3 = 0;
	bcf	(1075/8)^080h,(1075)&7	;volatile
	line	74
;number.c: 74: break;
	goto	i1l2022
	line	75
;number.c: 75: case 7:
	
i1l2020:	
	line	76
;number.c: 76: TRISA &= 0xFB;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bcf	(133)^080h+(2/8),(2)&7	;volatile
	line	77
;number.c: 77: RA2 = 0;
	bcf	(1074/8)^080h,(1074)&7	;volatile
	line	78
;number.c: 78: break;
	goto	i1l2022
	line	49
	
i1l4542:	
	movf	(ledOpen@low),w
	; Switch size 1, requested type "space"
; Number of cases is 7, Range of values is 1 to 7
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           22    12 (average)
; direct_byte           24    10 (fixed)
; jumptable            263     9 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	1^0	; case 1
	skipnz
	goto	i1l2013
	xorlw	2^1	; case 2
	skipnz
	goto	i1l2015
	xorlw	3^2	; case 3
	skipnz
	goto	i1l2016
	xorlw	4^3	; case 4
	skipnz
	goto	i1l2017
	xorlw	5^4	; case 5
	skipnz
	goto	i1l2018
	xorlw	6^5	; case 6
	skipnz
	goto	i1l2019
	xorlw	7^6	; case 7
	skipnz
	goto	i1l2020
	goto	i1l2022
	opt asmopt_pop

	line	82
	
i1l2022:	
	return
	opt stack 0
GLOBAL	__end_of_ledOpen
	__end_of_ledOpen:
	signat	_ledOpen,8313
global	___latbits
___latbits	equ	1
	global	btemp
	btemp set 07Eh

	DABS	1,126,2	;btemp
	global	wtemp0
	wtemp0 set btemp+0
	end
