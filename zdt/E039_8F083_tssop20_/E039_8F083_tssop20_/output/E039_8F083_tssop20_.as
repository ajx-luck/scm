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
	FNCALL	_workCtr,_checkHotAD
	FNCALL	_workCtr,_setMode
	FNCALL	_checkHotAD,_ADC_Sample
	FNCALL	___lwtoft,___ftpack
	FNCALL	___ftdiv,___ftpack
	FNCALL	_setBatStep,___lwdiv
	FNCALL	_chrgCtr,_showWork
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
	global	_showWorkStep
	global	_showModeStep
	global	_showNumAge
	global	_showNumAShi
psect	idataBANK0,class=CODE,space=0,delta=2,noexec
global __pidataBANK0
__pidataBANK0:
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\number.c"
	line	9

;initializer for _showWorkStep
	retlw	07h
	line	8

;initializer for _showModeStep
	retlw	07h
	line	7

;initializer for _showNumAge
	retlw	07Fh
	line	6

;initializer for _showNumAShi
	retlw	07Fh
	global	_numArray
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
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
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
	retlw	071h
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
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\Touch_Kscan_Library.h"
	line	77
_Table_KeyDown:
	retlw	0Ah
	retlw	0Ah
	retlw	0Ah
	global __end_of_Table_KeyDown
__end_of_Table_KeyDown:
	global	_Table_KeyCap
psect	strings
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\Touch_Kscan_Library.h"
	line	70
_Table_KeyCap:
	retlw	02h
	retlw	02h
	retlw	02h
	global __end_of_Table_KeyCap
__end_of_Table_KeyCap:
	global	_Table_KeyChannel
psect	strings
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\Touch_Kscan_Library.h"
	line	63
_Table_KeyChannel:
	retlw	040h
	retlw	041h
	retlw	042h
	global __end_of_Table_KeyChannel
__end_of_Table_KeyChannel:
	global	_numArray
	global	_Table_KeyFalg
	global	_Table_KeyDown
	global	_Table_KeyCap
	global	_Table_KeyChannel
	global	_KeyData
	global	_power_ad
	global	_showBatStep
	global	_b_ksleep
	global	_b_kerr
	global	_b_kclr
	global	_b_kover1
	global	_b_kover
	global	_B_OnOff
	global	_B_MainLoop
	global	_KeyOldData
	global	_hotData
	global	_count30s
	global	_KeyFlag
	global	TurnKeyFlags@F84
	global	TurnKeyFlags@F83
	global	CheckKeyOldValue@F77
	global	_KeyMaxSub
	global	_KeyCounter
	global	KeyServer@KeyOldFlag
	global	_test_adc
	global	_count60s
	global	_showWorkMinute
	global	_longKeyFlag
	global	_powerFlag
	global	_curBatStep
	global	_ledCnt
	global	_lowBatLock
	global	_chrgFullTime
	global	_chrgFullFlag
	global	_chrgFlag
	global	_count1s
	global	_MainTime
	global	_adresult
	global	_modeStep
	global	_workStep
	global	_KeyReference
	global	_KeyOldValue2
	global	_KeyOldValue1
	global	_KeyOldValue0
	global	_KeyResSum
	global	_KeyUpShake
	global	CheckValidTime@F87
	global	_result
	global	_closeTime
	global	_workTime
	global	_keyCount
	global	_count15s
	global	_lowBatTime
	global	_time
	global	_firstTime
psect	nvBANK0,class=BANK0,space=1,noexec
global __pnvBANK0
__pnvBANK0:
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
	global	_RB3
_RB3	set	51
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
; #config settings
	file	"E039_8F083_tssop20_.as"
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

_power_ad:
       ds      2

_showBatStep:
       ds      1

psect	bssBANK0,class=BANK0,space=1,noexec
global __pbssBANK0
__pbssBANK0:
_KeyOldData:
       ds      2

_hotData:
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

_count60s:
       ds      1

_showWorkMinute:
       ds      1

_longKeyFlag:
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

_count1s:
       ds      1

_MainTime:
       ds      1

_adresult:
       ds      2

_modeStep:
       ds      1

_workStep:
       ds      1

psect	dataBANK0,class=BANK0,space=1,noexec
global __pdataBANK0
__pdataBANK0:
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\number.c"
	line	9
_showWorkStep:
       ds      1

psect	dataBANK0
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\number.c"
	line	8
_showModeStep:
       ds      1

psect	dataBANK0
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\number.c"
	line	7
_showNumAge:
       ds      1

psect	dataBANK0
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\number.c"
	line	6
_showNumAShi:
       ds      1

psect	bssBANK1,class=BANK1,space=1,noexec
global __pbssBANK1
__pbssBANK1:
_KeyReference:
       ds      6

_KeyOldValue2:
       ds      6

_KeyOldValue1:
       ds      6

_KeyOldValue0:
       ds      6

_KeyResSum:
       ds      6

_KeyUpShake:
       ds      3

CheckValidTime@F87:
       ds      2

_result:
       ds      2

_closeTime:
       ds      2

_workTime:
       ds      2

_keyCount:
       ds      2

_count15s:
       ds      2

_lowBatTime:
       ds      2

_time:
       ds      2

	file	"E039_8F083_tssop20_.as"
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
	movlw	low((__pbssBANK1)+031h)
	fcall	clear_ram0
; Clear objects allocated to BANK0
psect cinit,class=CODE,delta=2,merge=1
	movlw	low(__pbssBANK0)
	movwf	fsr
	movlw	low((__pbssBANK0)+01Fh)
	fcall	clear_ram0
; Clear objects allocated to COMMON
psect cinit,class=CODE,delta=2,merge=1
	clrf	((__pbssCOMMON)+0)&07Fh
	clrf	((__pbssCOMMON)+1)&07Fh
	clrf	((__pbssCOMMON)+2)&07Fh
	clrf	((__pbssCOMMON)+3)&07Fh
	clrf	((__pbssCOMMON)+4)&07Fh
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
?_CheckTouchKey:	; 1 bytes @ 0x0
?_Init_System:	; 1 bytes @ 0x0
?_Refurbish_Sfr:	; 1 bytes @ 0x0
?_KeyServer:	; 1 bytes @ 0x0
?_Isr_Timer:	; 1 bytes @ 0x0
?_WorkSleep:	; 1 bytes @ 0x0
?_setBatStep:	; 1 bytes @ 0x0
?_showWork:	; 1 bytes @ 0x0
?_chrgCtr:	; 1 bytes @ 0x0
?_checkHotAD:	; 1 bytes @ 0x0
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
??_showWork:	; 1 bytes @ 0x0
?_setMode:	; 1 bytes @ 0x0
??_KeyIsIn:	; 1 bytes @ 0x0
??_KeyClearOne:	; 1 bytes @ 0x0
??_ClearResSum:	; 1 bytes @ 0x0
?_KeyHave:	; 1 bytes @ 0x0
??_CheckValidTime:	; 1 bytes @ 0x0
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
	global	setMode@maxTime
setMode@maxTime:	; 2 bytes @ 0x0
	global	KeyHave@59
KeyHave@59:	; 2 bytes @ 0x0
	global	___lwdiv@divisor
___lwdiv@divisor:	; 2 bytes @ 0x0
	global	___ftpack@arg
___ftpack@arg:	; 3 bytes @ 0x0
	ds	1
??_ADC_Sample:	; 1 bytes @ 0x1
??_chrgCtr:	; 1 bytes @ 0x1
??_KeyStopClear:	; 1 bytes @ 0x1
??_GetTouchKeyValue:	; 1 bytes @ 0x1
	global	KeyIsIn@45
KeyIsIn@45:	; 1 bytes @ 0x1
	global	KeyStopClear@53
KeyStopClear@53:	; 1 bytes @ 0x1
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
	global	setMode@halfTime
setMode@halfTime:	; 2 bytes @ 0x2
	global	___lwdiv@dividend
___lwdiv@dividend:	; 2 bytes @ 0x2
	ds	1
??_CheckOnceResult:	; 1 bytes @ 0x3
??_TurnKeyFlags:	; 1 bytes @ 0x3
	global	___ftpack@exp
___ftpack@exp:	; 1 bytes @ 0x3
	global	GetTouchKeyValue@63
GetTouchKeyValue@63:	; 2 bytes @ 0x3
	ds	1
??_setMode:	; 1 bytes @ 0x4
??___lwdiv:	; 1 bytes @ 0x4
	global	___ftpack@sign
___ftpack@sign:	; 1 bytes @ 0x4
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
	global	___lwdiv@quotient
___lwdiv@quotient:	; 2 bytes @ 0x5
	ds	1
??_SystemEnterSleep:	; 1 bytes @ 0x6
	global	ADC_Sample@adch
ADC_Sample@adch:	; 1 bytes @ 0x6
	global	CheckKeyOldValue@80
CheckKeyOldValue@80:	; 2 bytes @ 0x6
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
	global	___ftdiv@cntr
___ftdiv@cntr:	; 1 bytes @ 0x14
	ds	1
	global	___ftdiv@f3
___ftdiv@f3:	; 3 bytes @ 0x15
	ds	3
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
;!    Constant    30
;!    Data        4
;!    BSS         85
;!    Persistent  1
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMMON           14      5      11
;!    BANK0            80     43      79
;!    BANK1            80      0      49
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
;!    _checkHotAD->_ADC_Sample
;!    ___lwtoft->___ftpack
;!    ___fttol->___ftdiv
;!    ___ftdiv->___lwtoft
;!    _setBatStep->___lwdiv
;!    _chrgCtr->_showWork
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
;! (0) _main                                                 0     0      0   11750
;!                      _CheckTouchKey
;!                        _Init_System
;!                          _KeyServer
;!                      _Refurbish_Sfr
;!                          _WorkSleep
;!                            _chrgCtr
;!                         _setBatStep
;!                            _workCtr
;! ---------------------------------------------------------------------------------
;! (1) _workCtr                                              4     4      0    6357
;!                                             39 BANK0      4     4      0
;!                         _ADC_Sample
;!                            ___ftdiv
;!                            ___fttol
;!                           ___lwtoft
;!                         _checkHotAD
;!                            _setMode
;! ---------------------------------------------------------------------------------
;! (2) _setMode                                              4     0      4     452
;!                                              0 BANK0      4     0      4
;! ---------------------------------------------------------------------------------
;! (2) _checkHotAD                                           0     0      0     912
;!                         _ADC_Sample
;! ---------------------------------------------------------------------------------
;! (3) _ADC_Sample                                          18    17      1     912
;!                                              0 BANK0     18    17      1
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
;! (1) _chrgCtr                                              0     0      0       0
;!                           _showWork
;! ---------------------------------------------------------------------------------
;! (2) _showWork                                             1     1      0       0
;!                                              0 BANK0      1     1      0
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
;! (5) _Isr_Timer                                            3     3      0    1104
;!                                              2 COMMON     3     3      0
;!                         _refreshLed
;! ---------------------------------------------------------------------------------
;! (6) _refreshLed                                           0     0      0    1104
;!                            _ledOpen
;! ---------------------------------------------------------------------------------
;! (7) _ledOpen                                              2     1      1    1104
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
;!     _checkHotAD
;!       _ADC_Sample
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
;!BANK1               50      0      31       6       61.3%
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
;!DATA                 0      0      8B       9        0.0%
;!ABS                  0      0      8B       8        0.0%
;!NULL                 0      0       0       0        0.0%
;!STACK                0      0       0       2        0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 721 in file "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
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
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	721
global __pmaintext
__pmaintext:	;psect for function _main
psect	maintext
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	721
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
;incstack = 0
	opt	stack 1
; Regs used in _main: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	723
	
l5761:	
;main.c: 724: firstLock = 1;
	fcall	_Init_System
	line	725
	
l5763:	
;main.c: 725: firstTime = 250;
	movlw	low(0FAh)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_firstTime)
	line	729
	
l5765:	
;main.c: 727: {
;main.c: 729: if(B_MainLoop)
	btfss	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	goto	u5351
	goto	u5350
u5351:
	goto	l5765
u5350:
	line	731
	
l5767:	
;main.c: 730: {
;main.c: 731: B_MainLoop = 0;
	bcf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	line	732
# 732 "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
clrwdt ;# 
psect	maintext
	line	733
	
l5769:	
;main.c: 733: CheckTouchKey();
	fcall	_CheckTouchKey
	line	734
	
l5771:	
;main.c: 734: chrgCtr();
	fcall	_chrgCtr
	line	735
	
l5773:	
;main.c: 735: Refurbish_Sfr();
	fcall	_Refurbish_Sfr
	line	736
	
l5775:	
;main.c: 736: KeyServer();
	fcall	_KeyServer
	line	737
	
l5777:	
;main.c: 737: workCtr();
	fcall	_workCtr
	line	738
	
l5779:	
;main.c: 738: setBatStep();
	fcall	_setBatStep
	line	739
	
l5781:	
;main.c: 739: if(firstTime == 0 && chrgFlag == 0 && powerFlag == 0 )
	movf	((_firstTime)),w
	btfss	status,2
	goto	u5361
	goto	u5360
u5361:
	goto	l5791
u5360:
	
l5783:	
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u5371
	goto	u5370
u5371:
	goto	l5791
u5370:
	
l5785:	
	movf	((_powerFlag)),w
	btfss	status,2
	goto	u5381
	goto	u5380
u5381:
	goto	l5791
u5380:
	line	741
	
l5787:	
;main.c: 740: {
;main.c: 741: showNumAShi = 0;
	clrf	(_showNumAShi)
	line	742
;main.c: 742: showNumAge = 0;
	clrf	(_showNumAge)
	line	743
;main.c: 743: showModeStep = 0;
	clrf	(_showModeStep)
	line	744
;main.c: 744: showWorkStep = 0;
	clrf	(_showWorkStep)
	line	745
	
l5789:	
;main.c: 745: WorkSleep();
	fcall	_WorkSleep
	line	746
;main.c: 746: }
	goto	l5765
	line	749
	
l5791:	
;main.c: 747: else
;main.c: 748: {
;main.c: 749: time = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_time)^080h
	clrf	(_time+1)^080h
	goto	l5765
	global	start
	ljmp	start
	opt stack 0
	line	753
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_workCtr

;; *************** function _workCtr *****************
;; Defined at:
;;		line 593 in file "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  power_temp      4   39[BANK0 ] volatile unsigned long 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 200/0
;;		On exit  : 300/100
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
;;		_checkHotAD
;;		_setMode
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1,local,class=CODE,delta=2,merge=1,group=0
	line	593
global __ptext1
__ptext1:	;psect for function _workCtr
psect	text1
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	593
	global	__size_of_workCtr
	__size_of_workCtr	equ	__end_of_workCtr-_workCtr
	
_workCtr:	
;incstack = 0
	opt	stack 2
; Regs used in _workCtr: [wreg+status,2+status,0+pclath+cstack]
	line	595
	
l5633:	
;main.c: 595: test_adc = ADC_Sample(31, 0);
	bcf	status, 5	;RP0=0, select bank0
	clrf	(ADC_Sample@adldo)
	movlw	low(01Fh)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	596
	
l5635:	
;main.c: 596: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u5081
	goto	u5080
u5081:
	goto	l5641
u5080:
	line	600
	
l5637:	
;main.c: 597: {
;main.c: 598: volatile unsigned long power_temp;
;main.c: 600: power_temp = (unsigned long)(((4096UL*1.2*1000))/adresult);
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

	line	601
	
l5639:	
;main.c: 601: power_ad = (unsigned int)(power_temp);
	movf	(workCtr@power_temp+1),w	;volatile
	movwf	(_power_ad+1)	;volatile
	movf	(workCtr@power_temp),w	;volatile
	movwf	(_power_ad)	;volatile
	line	604
	
l5641:	
;main.c: 602: }
;main.c: 604: if(power_ad < 3000)
	movlw	0Bh
	subwf	(_power_ad+1),w	;volatile
	movlw	0B8h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5091
	goto	u5090
u5091:
	goto	l5649
u5090:
	line	606
	
l5643:	
;main.c: 605: {
;main.c: 606: if(++lowBatTime > 1000)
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
	goto	u5101
	goto	u5100
u5101:
	goto	l5651
u5100:
	line	608
	
l5645:	
;main.c: 607: {
;main.c: 608: lowBatTime = 0;
	clrf	(_lowBatTime)^080h
	clrf	(_lowBatTime+1)^080h
	line	609
	
l5647:	
;main.c: 609: lowBatLock = 1;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_lowBatLock)
	incf	(_lowBatLock),f
	line	610
;main.c: 610: modeStep = 0;
	clrf	(_modeStep)
	line	611
;main.c: 611: workStep = 0;
	clrf	(_workStep)
	line	612
;main.c: 612: powerFlag = 0;
	clrf	(_powerFlag)
	line	613
;main.c: 613: showWorkMinute = 0;
	clrf	(_showWorkMinute)
	line	614
;main.c: 614: count60s = 0;
	clrf	(_count60s)
	line	615
;main.c: 615: showBatStep = 0;
	clrf	(_showBatStep)
	goto	l5651
	line	620
	
l5649:	
;main.c: 618: else
;main.c: 619: {
;main.c: 620: lowBatTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_lowBatTime)^080h
	clrf	(_lowBatTime+1)^080h
	line	622
	
l5651:	
;main.c: 621: }
;main.c: 622: if(firstTime > 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_firstTime)),w
	btfsc	status,2
	goto	u5111
	goto	u5110
u5111:
	goto	l5655
u5110:
	line	624
	
l5653:	
;main.c: 623: {
;main.c: 624: firstTime--;
	decf	(_firstTime),f
	line	626
	
l5655:	
;main.c: 625: }
;main.c: 626: if(++count1s >= 250)
	movlw	low(0FAh)
	incf	(_count1s),f
	subwf	((_count1s)),w
	skipc
	goto	u5121
	goto	u5120
u5121:
	goto	l5667
u5120:
	line	628
	
l5657:	
;main.c: 627: {
;main.c: 628: count1s = 0;
	clrf	(_count1s)
	line	629
	
l5659:	
;main.c: 629: if(++count60s >= 60)
	movlw	low(03Ch)
	incf	(_count60s),f
	subwf	((_count60s)),w
	skipc
	goto	u5131
	goto	u5130
u5131:
	goto	l5667
u5130:
	line	631
	
l5661:	
;main.c: 630: {
;main.c: 631: count60s = 0;
	clrf	(_count60s)
	line	632
	
l5663:	
;main.c: 632: if(showWorkMinute > 0)
	movf	((_showWorkMinute)),w
	btfsc	status,2
	goto	u5141
	goto	u5140
u5141:
	goto	l5667
u5140:
	line	634
	
l5665:	
;main.c: 633: {
;main.c: 634: showWorkMinute--;
	decf	(_showWorkMinute),f
	line	638
	
l5667:	
;main.c: 635: }
;main.c: 636: }
;main.c: 637: }
;main.c: 638: if(showWorkMinute == 0)
	movf	((_showWorkMinute)),w
	btfss	status,2
	goto	u5151
	goto	u5150
u5151:
	goto	l5671
u5150:
	line	640
	
l5669:	
;main.c: 639: {
;main.c: 640: modeStep = 0;
	clrf	(_modeStep)
	line	641
;main.c: 641: workStep = 0;
	clrf	(_workStep)
	line	642
;main.c: 642: powerFlag = 0;
	clrf	(_powerFlag)
	line	643
;main.c: 643: showWorkMinute = 0;
	clrf	(_showWorkMinute)
	line	644
;main.c: 644: count60s = 0;
	clrf	(_count60s)
	line	647
	
l5671:	
;main.c: 645: }
;main.c: 647: if(powerFlag > 0 && workStep == 0 && modeStep == 0)
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u5161
	goto	u5160
u5161:
	goto	l5681
u5160:
	
l5673:	
	movf	((_workStep)),w
	btfss	status,2
	goto	u5171
	goto	u5170
u5171:
	goto	l5681
u5170:
	
l5675:	
	movf	((_modeStep)),w
	btfss	status,2
	goto	u5181
	goto	u5180
u5181:
	goto	l5681
u5180:
	line	649
	
l5677:	
;main.c: 648: {
;main.c: 649: if(++closeTime > 1250)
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
	goto	u5191
	goto	u5190
u5191:
	goto	l5683
u5190:
	line	651
	
l5679:	
;main.c: 650: {
;main.c: 651: closeTime = 0;
	clrf	(_closeTime)^080h
	clrf	(_closeTime+1)^080h
	line	652
;main.c: 652: powerFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_powerFlag)
	goto	l5683
	line	657
	
l5681:	
;main.c: 655: else
;main.c: 656: {
;main.c: 657: closeTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_closeTime)^080h
	clrf	(_closeTime+1)^080h
	line	659
	
l5683:	
;main.c: 658: }
;main.c: 659: workTime++;
	bsf	status, 5	;RP0=1, select bank1
	incf	(_workTime)^080h,f
	skipnz
	incf	(_workTime+1)^080h,f
	line	660
	
l5685:	
;main.c: 660: if(workStep == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_workStep)),w
	btfss	status,2
	goto	u5201
	goto	u5200
u5201:
	goto	l5689
u5200:
	line	662
	
l5687:	
;main.c: 661: {
;main.c: 662: RA1 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1073/8)^080h,(1073)&7	;volatile
	line	663
;main.c: 663: }
	goto	l5701
	line	664
	
l5689:	
;main.c: 664: else if(workStep == 1)
		decf	((_workStep)),w
	btfss	status,2
	goto	u5211
	goto	u5210
u5211:
	goto	l5693
u5210:
	line	666
	
l5691:	
;main.c: 665: {
;main.c: 666: setMode(850,425);
	movlw	052h
	movwf	(setMode@maxTime)
	movlw	03h
	movwf	((setMode@maxTime))+1
	movlw	0A9h
	movwf	(setMode@halfTime)
	movlw	01h
	movwf	((setMode@halfTime))+1
	fcall	_setMode
	line	667
;main.c: 667: }
	goto	l5701
	line	668
	
l5693:	
;main.c: 668: else if(workStep == 2)
		movlw	2
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u5221
	goto	u5220
u5221:
	goto	l5697
u5220:
	line	670
	
l5695:	
;main.c: 669: {
;main.c: 670: setMode(850,642);
	movlw	052h
	movwf	(setMode@maxTime)
	movlw	03h
	movwf	((setMode@maxTime))+1
	movlw	082h
	movwf	(setMode@halfTime)
	movlw	02h
	movwf	((setMode@halfTime))+1
	fcall	_setMode
	line	671
;main.c: 671: }
	goto	l5701
	line	672
	
l5697:	
;main.c: 672: else if(workStep == 3)
		movlw	3
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u5231
	goto	u5230
u5231:
	goto	l1111
u5230:
	line	674
	
l5699:	
;main.c: 673: {
;main.c: 674: setMode(640,425);
	movlw	080h
	movwf	(setMode@maxTime)
	movlw	02h
	movwf	((setMode@maxTime))+1
	movlw	0A9h
	movwf	(setMode@halfTime)
	movlw	01h
	movwf	((setMode@halfTime))+1
	fcall	_setMode
	goto	l5701
	line	676
	
l1111:	
	
l5701:	
;main.c: 675: }
;main.c: 676: if(modeStep == 1)
	bcf	status, 5	;RP0=0, select bank0
		decf	((_modeStep)),w
	btfss	status,2
	goto	u5241
	goto	u5240
u5241:
	goto	l5709
u5240:
	line	678
	
l5703:	
;main.c: 677: {
;main.c: 678: checkHotAD();
	fcall	_checkHotAD
	line	679
	
l5705:	
;main.c: 679: if(hotData < 664)
	movlw	02h
	subwf	(_hotData+1),w
	movlw	098h
	skipnz
	subwf	(_hotData),w
	skipnc
	goto	u5251
	goto	u5250
u5251:
	goto	l1116
u5250:
	line	681
	
l5707:	
;main.c: 680: {
;main.c: 681: RA0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1072/8)^080h,(1072)&7	;volatile
	line	682
;main.c: 682: }
	goto	l1127
	line	683
	
l1116:	
	line	685
;main.c: 683: else
;main.c: 684: {
;main.c: 685: RA0 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1072/8)^080h,(1072)&7	;volatile
	goto	l1127
	line	688
	
l5709:	
;main.c: 688: else if(modeStep == 2)
		movlw	2
	xorwf	((_modeStep)),w
	btfss	status,2
	goto	u5261
	goto	u5260
u5261:
	goto	l5717
u5260:
	line	690
	
l5711:	
;main.c: 689: {
;main.c: 690: checkHotAD();
	fcall	_checkHotAD
	line	691
	
l5713:	
;main.c: 691: if(hotData < 566)
	movlw	02h
	subwf	(_hotData+1),w
	movlw	036h
	skipnz
	subwf	(_hotData),w
	skipnc
	goto	u5271
	goto	u5270
u5271:
	goto	l1116
u5270:
	goto	l5707
	line	700
	
l5717:	
;main.c: 700: else if(modeStep == 3)
		movlw	3
	xorwf	((_modeStep)),w
	btfss	status,2
	goto	u5281
	goto	u5280
u5281:
	goto	l5707
u5280:
	line	702
	
l5719:	
;main.c: 701: {
;main.c: 702: checkHotAD();
	fcall	_checkHotAD
	line	703
	
l5721:	
;main.c: 703: if(hotData < 482)
	movlw	01h
	subwf	(_hotData+1),w
	movlw	0E2h
	skipnz
	subwf	(_hotData),w
	skipnc
	goto	u5291
	goto	u5290
u5291:
	goto	l1116
u5290:
	goto	l5707
	line	716
	
l1127:	
	return
	opt stack 0
GLOBAL	__end_of_workCtr
	__end_of_workCtr:
	signat	_workCtr,89
	global	_setMode

;; *************** function _setMode *****************
;; Defined at:
;;		line 565 in file "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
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
	line	565
global __ptext2
__ptext2:	;psect for function _setMode
psect	text2
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	565
	global	__size_of_setMode
	__size_of_setMode	equ	__end_of_setMode-_setMode
	
_setMode:	
;incstack = 0
	opt	stack 3
; Regs used in _setMode: [wreg+status,2]
	line	567
	
l5193:	
;main.c: 567: if(workTime < maxTime)
	movf	(setMode@maxTime+1),w
	bsf	status, 5	;RP0=1, select bank1
	subwf	(_workTime+1)^080h,w
	skipz
	goto	u4265
	bcf	status, 5	;RP0=0, select bank0
	movf	(setMode@maxTime),w
	bsf	status, 5	;RP0=1, select bank1
	subwf	(_workTime)^080h,w
u4265:
	skipnc
	goto	u4261
	goto	u4260
u4261:
	goto	l5199
u4260:
	line	569
	
l5195:	
;main.c: 568: {
;main.c: 569: if(workTime < halfTime)
	bcf	status, 5	;RP0=0, select bank0
	movf	(setMode@halfTime+1),w
	bsf	status, 5	;RP0=1, select bank1
	subwf	(_workTime+1)^080h,w
	skipz
	goto	u4275
	bcf	status, 5	;RP0=0, select bank0
	movf	(setMode@halfTime),w
	bsf	status, 5	;RP0=1, select bank1
	subwf	(_workTime)^080h,w
u4275:
	skipnc
	goto	u4271
	goto	u4270
u4271:
	goto	l1086
u4270:
	line	571
	
l5197:	
;main.c: 570: {
;main.c: 571: RA1 = 1;
	bsf	(1073/8)^080h,(1073)&7	;volatile
	line	572
;main.c: 572: }
	goto	l1089
	line	573
	
l1086:	
	line	575
;main.c: 573: else
;main.c: 574: {
;main.c: 575: RA1 = 0;
	bcf	(1073/8)^080h,(1073)&7	;volatile
	goto	l1089
	line	580
	
l5199:	
;main.c: 578: else
;main.c: 579: {
;main.c: 580: workTime = 0;
	clrf	(_workTime)^080h
	clrf	(_workTime+1)^080h
	line	582
	
l1089:	
	return
	opt stack 0
GLOBAL	__end_of_setMode
	__end_of_setMode:
	signat	_setMode,8313
	global	_checkHotAD

;; *************** function _checkHotAD *****************
;; Defined at:
;;		line 584 in file "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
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
;;      Locals:         0       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_ADC_Sample
;; This function is called by:
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text3,local,class=CODE,delta=2,merge=1,group=0
	line	584
global __ptext3
__ptext3:	;psect for function _checkHotAD
psect	text3
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	584
	global	__size_of_checkHotAD
	__size_of_checkHotAD	equ	__end_of_checkHotAD-_checkHotAD
	
_checkHotAD:	
;incstack = 0
	opt	stack 2
; Regs used in _checkHotAD: [wreg+status,2+status,0+pclath+cstack]
	line	586
	
l5201:	
;main.c: 586: test_adc = ADC_Sample(12, 0);
	clrf	(ADC_Sample@adldo)
	movlw	low(0Ch)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	587
	
l5203:	
;main.c: 587: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u4281
	goto	u4280
u4281:
	goto	l1093
u4280:
	line	589
	
l5205:	
;main.c: 588: {
;main.c: 589: hotData = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_hotData+1)
	movf	(_adresult),w	;volatile
	movwf	(_hotData)
	line	591
	
l1093:	
	return
	opt stack 0
GLOBAL	__end_of_checkHotAD
	__end_of_checkHotAD:
	signat	_checkHotAD,89
	global	_ADC_Sample

;; *************** function _ADC_Sample *****************
;; Defined at:
;;		line 295 in file "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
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
psect	text4,local,class=CODE,delta=2,merge=1,group=0
	line	295
global __ptext4
__ptext4:	;psect for function _ADC_Sample
psect	text4
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	295
	global	__size_of_ADC_Sample
	__size_of_ADC_Sample	equ	__end_of_ADC_Sample-_ADC_Sample
	
_ADC_Sample:	
;incstack = 0
	opt	stack 2
; Regs used in _ADC_Sample: [wreg+status,2+status,0]
;ADC_Sample@adch stored from wreg
	movwf	(ADC_Sample@adch)
	line	297
	
l4913:	
;main.c: 297: volatile unsigned long adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	298
	
l4915:	
;main.c: 298: volatile unsigned int admin = 0, admax = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	299
;main.c: 299: volatile unsigned int ad_temp = 0;
	clrf	(ADC_Sample@ad_temp)	;volatile
	clrf	(ADC_Sample@ad_temp+1)	;volatile
	line	301
	
l4917:	
;main.c: 301: if ((!LDO_EN) && (adldo & 0x04) )
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1202/8)^080h,(1202)&7	;volatile
	goto	u3821
	goto	u3820
u3821:
	goto	l4923
u3820:
	
l4919:	
	bcf	status, 5	;RP0=0, select bank0
	btfss	(ADC_Sample@adldo),(2)&7
	goto	u3831
	goto	u3830
u3831:
	goto	l4923
u3830:
	line	304
	
l4921:	
;main.c: 302: {
;main.c: 304: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	line	305
;main.c: 305: _delay((unsigned long)((100)*(8000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	66
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
movwf	((??_ADC_Sample+0)+0),f
	u5397:
decfsz	(??_ADC_Sample+0)+0,f
	goto	u5397
opt asmopt_pop

	line	306
;main.c: 306: }
	goto	l4925
	line	308
	
l4923:	
;main.c: 307: else
;main.c: 308: ADCON1 = adldo;
	bcf	status, 5	;RP0=0, select bank0
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	line	310
	
l4925:	
;main.c: 310: if(adch & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(ADC_Sample@adch),(4)&7
	goto	u3841
	goto	u3840
u3841:
	goto	l4931
u3840:
	line	312
	
l4927:	
;main.c: 311: {
;main.c: 312: CHS4 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1206/8)^080h,(1206)&7	;volatile
	line	313
	
l4929:	
;main.c: 313: adch &= 0x0f;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(ADC_Sample@adch),f
	line	315
	
l4931:	
	line	316
	
l4933:	
;main.c: 316: for (i = 0; i < 10; i++)
	clrf	(ADC_Sample@i)
	line	318
	
l4939:	
;main.c: 317: {
;main.c: 318: ADCON0 = (unsigned char)(0X41 | (adch << 2));
	movf	(ADC_Sample@adch),w
	movwf	(??_ADC_Sample+0)+0
	movlw	(02h)-1
u3855:
	clrc
	rlf	(??_ADC_Sample+0)+0,f
	addlw	-1
	skipz
	goto	u3855
	clrc
	rlf	(??_ADC_Sample+0)+0,w
	iorlw	041h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	319
# 319 "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
nop ;# 
	line	320
# 320 "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
nop ;# 
	line	321
# 321 "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
nop ;# 
	line	322
# 322 "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
nop ;# 
psect	text4
	line	323
	
l4941:	
;main.c: 323: GODONE = 1;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bsf	(1193/8)^080h,(1193)&7	;volatile
	line	325
	
l4943:	
;main.c: 325: unsigned char j = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(ADC_Sample@j)
	line	326
;main.c: 326: while (GODONE)
	goto	l1013
	
l1014:	
	line	328
;main.c: 327: {
;main.c: 328: _delay((unsigned long)((2)*(8000000/4000000.0)));
		opt asmopt_push
	opt asmopt_off
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	opt asmopt_pop

	line	330
;main.c: 330: if (0 == (--j))
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	decfsz	(ADC_Sample@j),f
	goto	u3861
	goto	u3860
u3861:
	goto	l1013
u3860:
	line	331
	
l4945:	
;main.c: 331: return 0;
	movlw	low(0)
	goto	l1016
	line	332
	
l1013:	
	line	326
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1193/8)^080h,(1193)&7	;volatile
	goto	u3871
	goto	u3870
u3871:
	goto	l1014
u3870:
	line	334
	
l4949:	
;main.c: 332: }
;main.c: 334: ad_temp = (unsigned int)((ADRESH << 4) + (ADRESL >> 4));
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
	
l4951:	
	bsf	status, 5	;RP0=1, select bank1
	swapf	(152)^080h,w	;volatile
	andlw	(0ffh shr 4) & 0ffh
	bcf	status, 5	;RP0=0, select bank0
	addwf	(ADC_Sample@ad_temp),f	;volatile
	skipnc
	incf	(ADC_Sample@ad_temp+1),f	;volatile
	line	336
	
l4953:	
;main.c: 336: if (0 == admax)
	movf	((ADC_Sample@admax)),w	;volatile
iorwf	((ADC_Sample@admax+1)),w	;volatile
	btfss	status,2
	goto	u3881
	goto	u3880
u3881:
	goto	l4957
u3880:
	line	338
	
l4955:	
;main.c: 337: {
;main.c: 338: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	line	339
;main.c: 339: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	340
;main.c: 340: }
	goto	l1019
	line	341
	
l4957:	
;main.c: 341: else if (ad_temp > admax)
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	subwf	(ADC_Sample@admax+1),w	;volatile
	skipz
	goto	u3895
	movf	(ADC_Sample@ad_temp),w	;volatile
	subwf	(ADC_Sample@admax),w	;volatile
u3895:
	skipnc
	goto	u3891
	goto	u3890
u3891:
	goto	l4961
u3890:
	line	342
	
l4959:	
;main.c: 342: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	goto	l1019
	line	343
	
l4961:	
;main.c: 343: else if (ad_temp < admin)
	movf	(ADC_Sample@admin+1),w	;volatile
	subwf	(ADC_Sample@ad_temp+1),w	;volatile
	skipz
	goto	u3905
	movf	(ADC_Sample@admin),w	;volatile
	subwf	(ADC_Sample@ad_temp),w	;volatile
u3905:
	skipnc
	goto	u3901
	goto	u3900
u3901:
	goto	l1019
u3900:
	line	344
	
l4963:	
;main.c: 344: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	346
	
l1019:	
;main.c: 346: adsum += ad_temp;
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
	goto	u3911
	addwf	(ADC_Sample@adsum+1),f	;volatile
u3911:
	movf	2+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u3912
	addwf	(ADC_Sample@adsum+2),f	;volatile
u3912:
	movf	3+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u3913
	addwf	(ADC_Sample@adsum+3),f	;volatile
u3913:

	line	316
	
l4965:	
	incf	(ADC_Sample@i),f
	
l4967:	
	movlw	low(0Ah)
	subwf	(ADC_Sample@i),w
	skipc
	goto	u3921
	goto	u3920
u3921:
	goto	l4939
u3920:
	line	348
	
l4969:	
;main.c: 347: }
;main.c: 348: adsum -= admax;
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
	goto	u3935
	goto	u3936
u3935:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u3936:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u3937
	goto	u3938
u3937:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u3938:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u3939
	goto	u3930
u3939:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u3930:

	line	349
;main.c: 349: if (adsum >= admin)
	movf	(ADC_Sample@admin),w	;volatile
	movwf	((??_ADC_Sample+0)+0)
	movf	(ADC_Sample@admin+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	clrf	((??_ADC_Sample+0)+0+2)
	clrf	((??_ADC_Sample+0)+0+3)
	movf	3+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+3),w	;volatile
	skipz
	goto	u3945
	movf	2+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+2),w	;volatile
	skipz
	goto	u3945
	movf	1+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+1),w	;volatile
	skipz
	goto	u3945
	movf	0+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum),w	;volatile
u3945:
	skipc
	goto	u3941
	goto	u3940
u3941:
	goto	l1023
u3940:
	line	350
	
l4971:	
;main.c: 350: adsum -= admin;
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
	goto	u3955
	goto	u3956
u3955:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u3956:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u3957
	goto	u3958
u3957:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u3958:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u3959
	goto	u3950
u3959:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u3950:

	goto	l4973
	line	351
	
l1023:	
	line	352
;main.c: 351: else
;main.c: 352: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	354
	
l4973:	
;main.c: 354: adresult = adsum >> 3;
	movf	(ADC_Sample@adsum),w	;volatile
	movwf	(??_ADC_Sample+0)+0
	movf	(ADC_Sample@adsum+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	movf	(ADC_Sample@adsum+2),w	;volatile
	movwf	((??_ADC_Sample+0)+0+2)
	movf	(ADC_Sample@adsum+3),w	;volatile
	movwf	((??_ADC_Sample+0)+0+3)
	movlw	03h
u3965:
	clrc
	rrf	(??_ADC_Sample+0)+3,f
	rrf	(??_ADC_Sample+0)+2,f
	rrf	(??_ADC_Sample+0)+1,f
	rrf	(??_ADC_Sample+0)+0,f
u3960:
	addlw	-1
	skipz
	goto	u3965
	movf	1+(??_ADC_Sample+0)+0,w
	movwf	(_adresult+1)	;volatile
	movf	0+(??_ADC_Sample+0)+0,w
	movwf	(_adresult)	;volatile
	line	356
	
l4975:	
;main.c: 356: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	357
	
l4977:	
;main.c: 357: admin = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	line	358
	
l4979:	
;main.c: 358: admax = 0;
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	359
	
l4981:	
;main.c: 359: return 0xA5;
	movlw	low(0A5h)
	line	361
	
l1016:	
	return
	opt stack 0
GLOBAL	__end_of_ADC_Sample
	__end_of_ADC_Sample:
	signat	_ADC_Sample,8313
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
psect	text5,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwtoft.c"
	line	28
global __ptext5
__ptext5:	;psect for function ___lwtoft
psect	text5
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwtoft.c"
	line	28
	global	__size_of___lwtoft
	__size_of___lwtoft	equ	__end_of___lwtoft-___lwtoft
	
___lwtoft:	
;incstack = 0
	opt	stack 2
; Regs used in ___lwtoft: [wreg+status,2+status,0+pclath+cstack]
	line	30
	
l5409:	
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
	
l2645:	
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
psect	text6,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\fttol.c"
	line	44
global __ptext6
__ptext6:	;psect for function ___fttol
psect	text6
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\fttol.c"
	line	44
	global	__size_of___fttol
	__size_of___fttol	equ	__end_of___fttol-___fttol
	
___fttol:	
;incstack = 0
	opt	stack 3
; Regs used in ___fttol: [wreg+status,2+status,0]
	line	49
	
l4347:	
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
	goto	u2701
	goto	u2700
u2701:
	goto	l4351
u2700:
	line	50
	
l4349:	
	clrf	(?___fttol)
	clrf	(?___fttol+1)
	clrf	(?___fttol+2)
	clrf	(?___fttol+3)
	goto	l2536
	line	51
	
l4351:	
	movf	(___fttol@f1),w
	movwf	((??___fttol+0)+0)
	movf	(___fttol@f1+1),w
	movwf	((??___fttol+0)+0+1)
	movf	(___fttol@f1+2),w
	movwf	((??___fttol+0)+0+2)
	movlw	017h
u2715:
	clrc
	rrf	(??___fttol+0)+2,f
	rrf	(??___fttol+0)+1,f
	rrf	(??___fttol+0)+0,f
u2710:
	addlw	-1
	skipz
	goto	u2715
	movf	0+(??___fttol+0)+0,w
	movwf	(___fttol@sign1)
	line	52
	
l4353:	
	bsf	(___fttol@f1)+(15/8),(15)&7
	line	53
	
l4355:	
	movlw	0FFh
	andwf	(___fttol@f1),f
	movlw	0FFh
	andwf	(___fttol@f1+1),f
	movlw	0
	andwf	(___fttol@f1+2),f
	line	54
	
l4357:	
	movf	(___fttol@f1),w
	movwf	(___fttol@lval)
	movf	(___fttol@f1+1),w
	movwf	((___fttol@lval))+1
	movf	(___fttol@f1+2),w
	movwf	((___fttol@lval))+2
	clrf	((___fttol@lval))+3
	line	55
	
l4359:	
	movlw	08Eh
	subwf	(___fttol@exp1),f
	line	56
	
l4361:	
	btfss	(___fttol@exp1),7
	goto	u2721
	goto	u2720
u2721:
	goto	l4371
u2720:
	line	57
	
l4363:	
	movf	(___fttol@exp1),w
	xorlw	80h
	addlw	-((-15)^80h)
	skipnc
	goto	u2731
	goto	u2730
u2731:
	goto	l4367
u2730:
	goto	l4349
	line	60
	
l4367:	
	clrc
	rrf	(___fttol@lval+3),f
	rrf	(___fttol@lval+2),f
	rrf	(___fttol@lval+1),f
	rrf	(___fttol@lval),f
	line	61
	
l4369:	
	incfsz	(___fttol@exp1),f
	goto	u2741
	goto	u2740
u2741:
	goto	l4367
u2740:
	goto	l4379
	line	63
	
l4371:	
	movlw	low(018h)
	subwf	(___fttol@exp1),w
	skipc
	goto	u2751
	goto	u2750
u2751:
	goto	l4377
u2750:
	goto	l4349
	line	66
	
l4375:	
	clrc
	rlf	(___fttol@lval),f
	rlf	(___fttol@lval+1),f
	rlf	(___fttol@lval+2),f
	rlf	(___fttol@lval+3),f
	line	67
	decf	(___fttol@exp1),f
	line	65
	
l4377:	
	movf	((___fttol@exp1)),w
	btfss	status,2
	goto	u2761
	goto	u2760
u2761:
	goto	l4375
u2760:
	line	70
	
l4379:	
	movf	((___fttol@sign1)),w
	btfsc	status,2
	goto	u2771
	goto	u2770
u2771:
	goto	l4383
u2770:
	line	71
	
l4381:	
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
	
l4383:	
	movf	(___fttol@lval+3),w
	movwf	(?___fttol+3)
	movf	(___fttol@lval+2),w
	movwf	(?___fttol+2)
	movf	(___fttol@lval+1),w
	movwf	(?___fttol+1)
	movf	(___fttol@lval),w
	movwf	(?___fttol)

	line	73
	
l2536:	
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
psect	text7,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\ftdiv.c"
	line	56
global __ptext7
__ptext7:	;psect for function ___ftdiv
psect	text7
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\ftdiv.c"
	line	56
	global	__size_of___ftdiv
	__size_of___ftdiv	equ	__end_of___ftdiv-___ftdiv
	
___ftdiv:	
;incstack = 0
	opt	stack 2
; Regs used in ___ftdiv: [wreg+status,2+status,0+pclath+cstack]
	line	63
	
l4307:	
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
	goto	u2661
	goto	u2660
u2661:
	goto	l4311
u2660:
	line	64
	
l4309:	
	clrf	(?___ftdiv)
	clrf	(?___ftdiv+1)
	clrf	(?___ftdiv+2)
	goto	l2500
	line	65
	
l4311:	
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
	goto	u2671
	goto	u2670
u2671:
	goto	l2501
u2670:
	line	66
	
l4313:	
	clrf	(?___ftdiv)
	clrf	(?___ftdiv+1)
	clrf	(?___ftdiv+2)
	goto	l2500
	
l2501:	
	line	67
	clrf	(___ftdiv@f3)
	clrf	(___ftdiv@f3+1)
	clrf	(___ftdiv@f3+2)
	line	68
	
l4315:	
	movlw	low(089h)
	addwf	(___ftdiv@sign),w
	movwf	(??___ftdiv+0)+0
	movf	0+(??___ftdiv+0)+0,w
	subwf	(___ftdiv@exp),f
	line	69
	
l4317:	
	movf	0+(___ftdiv@f1)+02h,w
	movwf	(___ftdiv@sign)
	line	70
	
l4319:	
	movf	0+(___ftdiv@f2)+02h,w
	xorwf	(___ftdiv@sign),f
	line	71
	
l4321:	
	movlw	low(080h)
	andwf	(___ftdiv@sign),f
	line	72
	
l4323:	
	bsf	(___ftdiv@f1)+(15/8),(15)&7
	line	73
	
l4325:	
	movlw	0FFh
	andwf	(___ftdiv@f1),f
	movlw	0FFh
	andwf	(___ftdiv@f1+1),f
	movlw	0
	andwf	(___ftdiv@f1+2),f
	line	74
	
l4327:	
	bsf	(___ftdiv@f2)+(15/8),(15)&7
	line	75
	
l4329:	
	movlw	0FFh
	andwf	(___ftdiv@f2),f
	movlw	0FFh
	andwf	(___ftdiv@f2+1),f
	movlw	0
	andwf	(___ftdiv@f2+2),f
	line	76
	
l4331:	
	movlw	low(018h)
	movwf	(___ftdiv@cntr)
	line	78
	
l4333:	
	clrc
	rlf	(___ftdiv@f3),f
	rlf	(___ftdiv@f3+1),f
	rlf	(___ftdiv@f3+2),f
	line	79
	movf	(___ftdiv@f2+2),w
	subwf	(___ftdiv@f1+2),w
	skipz
	goto	u2685
	movf	(___ftdiv@f2+1),w
	subwf	(___ftdiv@f1+1),w
	skipz
	goto	u2685
	movf	(___ftdiv@f2),w
	subwf	(___ftdiv@f1),w
u2685:
	skipc
	goto	u2681
	goto	u2680
u2681:
	goto	l4339
u2680:
	line	80
	
l4335:	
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
	
l4337:	
	bsf	(___ftdiv@f3)+(0/8),(0)&7
	line	83
	
l4339:	
	clrc
	rlf	(___ftdiv@f1),f
	rlf	(___ftdiv@f1+1),f
	rlf	(___ftdiv@f1+2),f
	line	84
	
l4341:	
	decfsz	(___ftdiv@cntr),f
	goto	u2691
	goto	u2690
u2691:
	goto	l4333
u2690:
	line	85
	
l4343:	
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
	
l2500:	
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
psect	text8,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\float.c"
	line	62
global __ptext8
__ptext8:	;psect for function ___ftpack
psect	text8
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\float.c"
	line	62
	global	__size_of___ftpack
	__size_of___ftpack	equ	__end_of___ftpack-___ftpack
	
___ftpack:	
;incstack = 0
	opt	stack 2
; Regs used in ___ftpack: [wreg+status,2+status,0]
	line	64
	
l3951:	
	movf	((___ftpack@exp)),w
	btfsc	status,2
	goto	u2031
	goto	u2030
u2031:
	goto	l2447
u2030:
	
l3953:	
	movf	(___ftpack@arg+2),w
	iorwf	(___ftpack@arg+1),w
	iorwf	(___ftpack@arg),w
	skipz
	goto	u2041
	goto	u2040
u2041:
	goto	l3957
u2040:
	
l2447:	
	line	65
	clrf	(?___ftpack)
	clrf	(?___ftpack+1)
	clrf	(?___ftpack+2)
	goto	l2448
	line	67
	
l3955:	
	incf	(___ftpack@exp),f
	line	68
	clrc
	rrf	(___ftpack@arg+2),f
	rrf	(___ftpack@arg+1),f
	rrf	(___ftpack@arg),f
	line	66
	
l3957:	
	movlw	low highword(0FE0000h)
	andwf	(___ftpack@arg+2),w
	btfss	status,2
	goto	u2051
	goto	u2050
u2051:
	goto	l3955
u2050:
	goto	l3961
	line	71
	
l3959:	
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
	
l3961:	
	movlw	low highword(0FF0000h)
	andwf	(___ftpack@arg+2),w
	btfss	status,2
	goto	u2061
	goto	u2060
u2061:
	goto	l3959
u2060:
	goto	l3965
	line	76
	
l3963:	
	decf	(___ftpack@exp),f
	line	77
	clrc
	rlf	(___ftpack@arg),f
	rlf	(___ftpack@arg+1),f
	rlf	(___ftpack@arg+2),f
	line	75
	
l3965:	
	btfsc	(___ftpack@arg+1),(15)&7
	goto	u2071
	goto	u2070
u2071:
	goto	l2459
u2070:
	
l3967:	
	movlw	low(02h)
	subwf	(___ftpack@exp),w
	skipnc
	goto	u2081
	goto	u2080
u2081:
	goto	l3963
u2080:
	
l2459:	
	line	79
	btfsc	(___ftpack@exp),(0)&7
	goto	u2091
	goto	u2090
u2091:
	goto	l2460
u2090:
	line	80
	
l3969:	
	bcf	(___ftpack@arg)+(15/8),(15)&7
	
l2460:	
	line	81
	clrc
	rrf	(___ftpack@exp),f
	line	82
	
l3971:	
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
	goto	u2101
	goto	u2100
u2101:
	goto	l2461
u2100:
	line	84
	
l3973:	
	bsf	(___ftpack@arg)+(23/8),(23)&7
	
l2461:	
	line	85
	line	86
	
l2448:	
	return
	opt stack 0
GLOBAL	__end_of___ftpack
	__end_of___ftpack:
	signat	___ftpack,12411
	global	_setBatStep

;; *************** function _setBatStep *****************
;; Defined at:
;;		line 365 in file "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  tempSubBatTi    2    7[BANK0 ] unsigned int 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 300/100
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
psect	text9,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	365
global __ptext9
__ptext9:	;psect for function _setBatStep
psect	text9
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	365
	global	__size_of_setBatStep
	__size_of_setBatStep	equ	__end_of_setBatStep-_setBatStep
	
_setBatStep:	
;incstack = 0
	opt	stack 3
; Regs used in _setBatStep: [wreg+status,2+status,0+pclath+cstack]
	line	367
	
l5535:	
;main.c: 367: if(lowBatLock == 1)
	bcf	status, 5	;RP0=0, select bank0
		decf	((_lowBatLock)),w
	btfss	status,2
	goto	u4821
	goto	u4820
u4821:
	goto	l5539
u4820:
	line	369
	
l5537:	
;main.c: 368: {
;main.c: 369: showBatStep = 0;
	clrf	(_showBatStep)
	line	370
;main.c: 370: curBatStep = 0;
	clrf	(_curBatStep)
	line	371
;main.c: 371: }
	goto	l1050
	line	372
	
l5539:	
;main.c: 372: else if(power_ad < 3000)
	movlw	0Bh
	subwf	(_power_ad+1),w	;volatile
	movlw	0B8h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u4831
	goto	u4830
u4831:
	goto	l5549
u4830:
	line	374
	
l5541:	
;main.c: 373: {
;main.c: 374: if(count1s == 0)
	movf	((_count1s)),w
	btfss	status,2
	goto	u4841
	goto	u4840
u4841:
	goto	l1030
u4840:
	line	376
	
l5543:	
;main.c: 375: {
;main.c: 376: if(showBatStep > 1)
	movlw	low(02h)
	subwf	(_showBatStep),w
	skipc
	goto	u4851
	goto	u4850
u4851:
	goto	l1031
u4850:
	line	378
	
l5545:	
;main.c: 377: {
;main.c: 378: if(chrgFlag == 0)
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u4861
	goto	u4860
u4861:
	goto	l1033
u4860:
	line	379
	
l5547:	
;main.c: 379: showBatStep--;
	decf	(_showBatStep),f
	goto	l1033
	line	381
	
l1031:	
	line	383
;main.c: 381: else
;main.c: 382: {
;main.c: 383: showBatStep = 1;
	clrf	(_showBatStep)
	incf	(_showBatStep),f
	line	384
	
l1033:	
	line	385
;main.c: 384: }
;main.c: 385: curBatStep = 1;
	clrf	(_curBatStep)
	incf	(_curBatStep),f
	line	386
	
l1030:	
	line	387
;main.c: 386: }
;main.c: 387: curBatStep = 1;
	clrf	(_curBatStep)
	incf	(_curBatStep),f
	line	388
;main.c: 388: }
	goto	l1050
	line	391
	
l5549:	
;main.c: 389: else
;main.c: 390: {
;main.c: 391: if(power_ad < 3600)
	movlw	0Eh
	subwf	(_power_ad+1),w	;volatile
	movlw	010h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u4871
	goto	u4870
u4871:
	goto	l5553
u4870:
	line	393
	
l5551:	
;main.c: 392: {
;main.c: 393: curBatStep = (power_ad - 3000)/30;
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
	line	394
;main.c: 394: }
	goto	l5555
	line	397
	
l5553:	
;main.c: 395: else
;main.c: 396: {
;main.c: 397: curBatStep = 20 + ((power_ad - 3600)/5);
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
	line	399
	
l5555:	
;main.c: 398: }
;main.c: 399: if(curBatStep > 99)
	movlw	low(064h)
	subwf	(_curBatStep),w
	skipc
	goto	u4881
	goto	u4880
u4881:
	goto	l5559
u4880:
	line	401
	
l5557:	
;main.c: 400: {
;main.c: 401: curBatStep = 99;
	movlw	low(063h)
	movwf	(_curBatStep)
	line	404
	
l5559:	
;main.c: 402: }
;main.c: 404: if(chrgFlag)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u4891
	goto	u4890
u4891:
	goto	l5585
u4890:
	line	406
	
l5561:	
;main.c: 405: {
;main.c: 406: if(chrgFullFlag && showBatStep < 99)
	movf	((_chrgFullFlag)),w
	btfsc	status,2
	goto	u4901
	goto	u4900
u4901:
	goto	l5571
u4900:
	
l5563:	
	movlw	low(063h)
	subwf	(_showBatStep),w
	skipnc
	goto	u4911
	goto	u4910
u4911:
	goto	l5571
u4910:
	line	408
	
l5565:	
;main.c: 407: {
;main.c: 408: if(++count15s >= 7500)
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
	goto	u4921
	goto	u4920
u4921:
	goto	l5573
u4920:
	line	410
	
l5567:	
;main.c: 409: {
;main.c: 410: count15s = 0;
	clrf	(_count15s)^080h
	clrf	(_count15s+1)^080h
	line	411
	
l5569:	
;main.c: 411: showBatStep++;
	incf	(_showBatStep),f
	goto	l5573
	line	416
	
l5571:	
;main.c: 414: else
;main.c: 415: {
;main.c: 416: count15s = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_count15s)^080h
	clrf	(_count15s+1)^080h
	line	418
	
l5573:	
;main.c: 417: }
;main.c: 418: if(curBatStep > showBatStep)
	bcf	status, 5	;RP0=0, select bank0
	movf	(_curBatStep),w
	subwf	(_showBatStep),w
	skipnc
	goto	u4931
	goto	u4930
u4931:
	goto	l5583
u4930:
	line	420
	
l5575:	
;main.c: 419: {
;main.c: 420: if(++count30s >= 15000 && showBatStep < 99)
	incf	(_count30s),f
	skipnz
	incf	(_count30s+1),f
	movlw	03Ah
	subwf	((_count30s+1)),w
	movlw	098h
	skipnz
	subwf	((_count30s)),w
	skipc
	goto	u4941
	goto	u4940
u4941:
	goto	l1034
u4940:
	
l5577:	
	movlw	low(063h)
	subwf	(_showBatStep),w
	skipnc
	goto	u4951
	goto	u4950
u4951:
	goto	l1034
u4950:
	line	422
	
l5579:	
;main.c: 421: {
;main.c: 422: count30s = 0;
	clrf	(_count30s)
	clrf	(_count30s+1)
	line	423
	
l5581:	
;main.c: 423: showBatStep++;
	incf	(_showBatStep),f
	goto	l1050
	line	429
	
l5583:	
;main.c: 427: else
;main.c: 428: {
;main.c: 429: count30s = 0;
	clrf	(_count30s)
	clrf	(_count30s+1)
	goto	l1050
	line	434
	
l5585:	
;main.c: 432: else
;main.c: 433: {
;main.c: 434: unsigned int tempSubBatTime = 15000;
	movlw	098h
	movwf	(setBatStep@tempSubBatTime)
	movlw	03Ah
	movwf	((setBatStep@tempSubBatTime))+1
	line	435
;main.c: 435: if(showBatStep < 40)
	movlw	low(028h)
	subwf	(_showBatStep),w
	skipnc
	goto	u4961
	goto	u4960
u4961:
	goto	l1046
u4960:
	line	437
	
l5587:	
;main.c: 436: {
;main.c: 437: tempSubBatTime = 8000;
	movlw	040h
	movwf	(setBatStep@tempSubBatTime)
	movlw	01Fh
	movwf	((setBatStep@tempSubBatTime))+1
	line	438
	
l1046:	
	line	439
;main.c: 438: }
;main.c: 439: if(curBatStep < showBatStep && showBatStep > 1)
	movf	(_showBatStep),w
	subwf	(_curBatStep),w
	skipnc
	goto	u4971
	goto	u4970
u4971:
	goto	l5583
u4970:
	
l5589:	
	movlw	low(02h)
	subwf	(_showBatStep),w
	skipc
	goto	u4981
	goto	u4980
u4981:
	goto	l5583
u4980:
	line	441
	
l5591:	
;main.c: 440: {
;main.c: 441: if(++count30s >= tempSubBatTime && showBatStep > 1)
	incf	(_count30s),f
	skipnz
	incf	(_count30s+1),f
	movf	(setBatStep@tempSubBatTime+1),w
	subwf	((_count30s+1)),w
	skipz
	goto	u4995
	movf	(setBatStep@tempSubBatTime),w
	subwf	((_count30s)),w
u4995:
	skipc
	goto	u4991
	goto	u4990
u4991:
	goto	l1034
u4990:
	
l5593:	
	movlw	low(02h)
	subwf	(_showBatStep),w
	skipc
	goto	u5001
	goto	u5000
u5001:
	goto	l1034
u5000:
	line	443
	
l5595:	
;main.c: 442: {
;main.c: 443: count30s = 0;
	clrf	(_count30s)
	clrf	(_count30s+1)
	line	444
	
l5597:	
;main.c: 444: showBatStep--;
	decf	(_showBatStep),f
	goto	l1050
	line	453
	
l1034:	
	line	454
	
l1050:	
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
psect	text10,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwdiv.c"
	line	6
global __ptext10
__ptext10:	;psect for function ___lwdiv
psect	text10
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwdiv.c"
	line	6
	global	__size_of___lwdiv
	__size_of___lwdiv	equ	__end_of___lwdiv-___lwdiv
	
___lwdiv:	
;incstack = 0
	opt	stack 3
; Regs used in ___lwdiv: [wreg+status,2+status,0]
	line	14
	
l5383:	
	clrf	(___lwdiv@quotient)
	clrf	(___lwdiv@quotient+1)
	line	15
	
l5385:	
	movf	((___lwdiv@divisor)),w
iorwf	((___lwdiv@divisor+1)),w
	btfsc	status,2
	goto	u4601
	goto	u4600
u4601:
	goto	l5405
u4600:
	line	16
	
l5387:	
	clrf	(___lwdiv@counter)
	incf	(___lwdiv@counter),f
	line	17
	goto	l5391
	line	18
	
l5389:	
	clrc
	rlf	(___lwdiv@divisor),f
	rlf	(___lwdiv@divisor+1),f
	line	19
	incf	(___lwdiv@counter),f
	line	17
	
l5391:	
	btfss	(___lwdiv@divisor+1),(15)&7
	goto	u4611
	goto	u4610
u4611:
	goto	l5389
u4610:
	line	22
	
l5393:	
	clrc
	rlf	(___lwdiv@quotient),f
	rlf	(___lwdiv@quotient+1),f
	line	23
	
l5395:	
	movf	(___lwdiv@divisor+1),w
	subwf	(___lwdiv@dividend+1),w
	skipz
	goto	u4625
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),w
u4625:
	skipc
	goto	u4621
	goto	u4620
u4621:
	goto	l5401
u4620:
	line	24
	
l5397:	
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),f
	movf	(___lwdiv@divisor+1),w
	skipc
	decf	(___lwdiv@dividend+1),f
	subwf	(___lwdiv@dividend+1),f
	line	25
	
l5399:	
	bsf	(___lwdiv@quotient)+(0/8),(0)&7
	line	27
	
l5401:	
	clrc
	rrf	(___lwdiv@divisor+1),f
	rrf	(___lwdiv@divisor),f
	line	28
	
l5403:	
	decfsz	(___lwdiv@counter),f
	goto	u4631
	goto	u4630
u4631:
	goto	l5393
u4630:
	line	30
	
l5405:	
	movf	(___lwdiv@quotient+1),w
	movwf	(?___lwdiv+1)
	movf	(___lwdiv@quotient),w
	movwf	(?___lwdiv)
	line	31
	
l2630:	
	return
	opt stack 0
GLOBAL	__end_of___lwdiv
	__end_of___lwdiv:
	signat	___lwdiv,8314
	global	_chrgCtr

;; *************** function _chrgCtr *****************
;; Defined at:
;;		line 512 in file "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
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
;;      Temps:          0       0       0       0
;;      Totals:         0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_showWork
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text11,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	512
global __ptext11
__ptext11:	;psect for function _chrgCtr
psect	text11
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	512
	global	__size_of_chrgCtr
	__size_of_chrgCtr	equ	__end_of_chrgCtr-_chrgCtr
	
_chrgCtr:	
;incstack = 0
	opt	stack 3
; Regs used in _chrgCtr: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	514
	
l5601:	
;main.c: 514: if(PORTA & 0x20)
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	btfss	(134)^080h,(5)&7	;volatile
	goto	u5011
	goto	u5010
u5011:
	goto	l5621
u5010:
	line	516
	
l5603:	
;main.c: 517: firstLock = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgFlag)
	incf	(_chrgFlag),f
	line	518
	
l5605:	
;main.c: 518: lowBatLock = 0;
	clrf	(_lowBatLock)
	line	520
	
l5607:	
;main.c: 520: if(PORTA & 0x40)
	bsf	status, 5	;RP0=1, select bank1
	btfss	(134)^080h,(6)&7	;volatile
	goto	u5021
	goto	u5020
u5021:
	goto	l5615
u5020:
	line	522
	
l5609:	
;main.c: 521: {
;main.c: 522: if(++chrgFullTime > 200)
	movlw	low(0C9h)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_chrgFullTime),f
	subwf	((_chrgFullTime)),w
	skipc
	goto	u5031
	goto	u5030
u5031:
	goto	l5617
u5030:
	line	524
	
l5611:	
;main.c: 523: {
;main.c: 524: chrgFullTime = 0;
	clrf	(_chrgFullTime)
	line	525
	
l5613:	
;main.c: 525: chrgFullFlag = 1;
	clrf	(_chrgFullFlag)
	incf	(_chrgFullFlag),f
	goto	l5617
	line	530
	
l5615:	
;main.c: 528: else
;main.c: 529: {
;main.c: 530: chrgFullTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgFullTime)
	line	532
	
l5617:	
;main.c: 531: }
;main.c: 532: if(chrgFullFlag || count1s < 125)
	movf	((_chrgFullFlag)),w
	btfss	status,2
	goto	u5041
	goto	u5040
u5041:
	goto	l1076
u5040:
	
l5619:	
	movlw	low(07Dh)
	subwf	(_count1s),w
	skipnc
	goto	u5051
	goto	u5050
u5051:
	goto	l1074
u5050:
	
l1076:	
	line	534
;main.c: 533: {
;main.c: 534: RA2 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1074/8)^080h,(1074)&7	;volatile
	line	535
;main.c: 535: }
	goto	l5625
	line	536
	
l1074:	
	line	538
;main.c: 536: else
;main.c: 537: {
;main.c: 538: RA2 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1074/8)^080h,(1074)&7	;volatile
	goto	l5625
	line	543
	
l5621:	
;main.c: 541: else
;main.c: 542: {
;main.c: 543: chrgFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgFlag)
	line	544
;main.c: 544: chrgFullTime = 0;
	clrf	(_chrgFullTime)
	line	545
;main.c: 545: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	goto	l1074
	line	549
	
l5625:	
;main.c: 548: }
;main.c: 549: if(firstTime == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_firstTime)),w
	btfss	status,2
	goto	u5061
	goto	u5060
u5061:
	goto	l5629
u5060:
	line	551
	
l5627:	
;main.c: 550: {
;main.c: 551: showWork();
	fcall	_showWork
	line	552
;main.c: 552: }
	goto	l1082
	line	555
	
l5629:	
;main.c: 553: else
;main.c: 554: {
;main.c: 555: if(showBatStep < curBatStep)
	movf	(_curBatStep),w
	subwf	(_showBatStep),w
	skipnc
	goto	u5071
	goto	u5070
u5071:
	goto	l1081
u5070:
	line	557
	
l5631:	
;main.c: 556: {
;main.c: 557: showBatStep = curBatStep;
	movf	(_curBatStep),w
	movwf	(_showBatStep)
	line	558
	
l1081:	
	line	559
;main.c: 558: }
;main.c: 559: showNumAShi = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumAShi)
	line	560
;main.c: 560: showNumAge = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumAge)
	line	562
	
l1082:	
	return
	opt stack 0
GLOBAL	__end_of_chrgCtr
	__end_of_chrgCtr:
	signat	_chrgCtr,89
	global	_showWork

;; *************** function _showWork *****************
;; Defined at:
;;		line 457 in file "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       1       0       0
;;      Totals:         0       1       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_chrgCtr
;; This function uses a non-reentrant model
;;
psect	text12,local,class=CODE,delta=2,merge=1,group=0
	line	457
global __ptext12
__ptext12:	;psect for function _showWork
psect	text12
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	457
	global	__size_of_showWork
	__size_of_showWork	equ	__end_of_showWork-_showWork
	
_showWork:	
;incstack = 0
	opt	stack 3
; Regs used in _showWork: [wreg-fsr0h+status,2+status,0+pclath]
	line	459
	
l5153:	
;main.c: 459: if(powerFlag > 0)
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u4151
	goto	u4150
u4151:
	goto	l5183
u4150:
	line	461
	
l5155:	
;main.c: 460: {
;main.c: 461: if(modeStep > 0)
	movf	((_modeStep)),w
	btfsc	status,2
	goto	u4161
	goto	u4160
u4161:
	goto	l5171
u4160:
	line	463
	
l5157:	
;main.c: 462: {
;main.c: 463: if(modeStep == 1)
		decf	((_modeStep)),w
	btfss	status,2
	goto	u4171
	goto	u4170
u4171:
	goto	l5161
u4170:
	line	465
	
l5159:	
;main.c: 464: {
;main.c: 465: showNumAShi = numArray[4];
	movlw	low((((_numArray+04h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	466
;main.c: 466: showNumAge = numArray[8];
	movlw	low((((_numArray+08h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	467
;main.c: 467: }
	goto	l5169
	line	468
	
l5161:	
;main.c: 468: else if(modeStep == 2)
		movlw	2
	xorwf	((_modeStep)),w
	btfss	status,2
	goto	u4181
	goto	u4180
u4181:
	goto	l5165
u4180:
	line	470
	
l5163:	
;main.c: 469: {
;main.c: 470: showNumAShi = numArray[5];
	movlw	low((((_numArray+05h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	471
;main.c: 471: showNumAge = numArray[3];
	movlw	low((((_numArray+03h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	472
;main.c: 472: }
	goto	l5169
	line	473
	
l5165:	
;main.c: 473: else if(modeStep == 3)
		movlw	3
	xorwf	((_modeStep)),w
	btfss	status,2
	goto	u4191
	goto	u4190
u4191:
	goto	l5169
u4190:
	line	475
	
l5167:	
;main.c: 474: {
;main.c: 475: showNumAShi = numArray[5];
	movlw	low((((_numArray+05h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	476
;main.c: 476: showNumAge = numArray[8];
	movlw	low((((_numArray+08h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	478
	
l5169:	
;main.c: 477: }
;main.c: 478: showModeStep = 0x01 << (modeStep-1);
	movlw	low(01h)
	movwf	(??_showWork+0)+0
	movf	(_modeStep),w
	addlw	-1
	addlw	1
	goto	u4204
u4205:
	clrc
	rlf	(??_showWork+0)+0,f
u4204:
	addlw	-1
	skipz
	goto	u4205
	movf	0+(??_showWork+0)+0,w
	movwf	(_showModeStep)
	line	479
;main.c: 479: }
	goto	l5179
	line	480
	
l5171:	
;main.c: 480: else if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u4211
	goto	u4210
u4211:
	goto	l5177
u4210:
	line	482
	
l5173:	
;main.c: 481: {
;main.c: 482: showNumAShi = numArray[11];
	movlw	low((((_numArray+0Bh)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	483
	
l5175:	
;main.c: 483: showNumAge = numArray[workStep];
	movf	(_workStep),w
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	484
;main.c: 484: }
	goto	l5179
	line	487
	
l5177:	
;main.c: 485: else
;main.c: 486: {
;main.c: 487: showNumAShi = numArray[0];
	movlw	low((_numArray-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	488
;main.c: 488: showNumAge = numArray[10];
	movlw	low((((_numArray+0Ah)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	490
	
l5179:	
;main.c: 489: }
;main.c: 490: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u4221
	goto	u4220
u4221:
	goto	l5185
u4220:
	line	492
	
l5181:	
;main.c: 491: {
;main.c: 492: showWorkStep = 0x01 << (workStep - 1);
	movlw	low(01h)
	movwf	(??_showWork+0)+0
	movf	(_workStep),w
	addlw	-1
	addlw	1
	goto	u4234
u4235:
	clrc
	rlf	(??_showWork+0)+0,f
u4234:
	addlw	-1
	skipz
	goto	u4235
	movf	0+(??_showWork+0)+0,w
	movwf	(_showWorkStep)
	goto	l5185
	line	497
	
l5183:	
;main.c: 495: else
;main.c: 496: {
;main.c: 497: showNumAShi = 0;
	clrf	(_showNumAShi)
	line	498
;main.c: 498: showNumAge = 0;
	clrf	(_showNumAge)
	line	499
;main.c: 499: showModeStep = 0;
	clrf	(_showModeStep)
	line	500
;main.c: 500: showWorkStep = 0;
	clrf	(_showWorkStep)
	line	502
	
l5185:	
;main.c: 501: }
;main.c: 502: if(modeStep == 0)
	movf	((_modeStep)),w
	btfss	status,2
	goto	u4241
	goto	u4240
u4241:
	goto	l5189
u4240:
	line	504
	
l5187:	
;main.c: 503: {
;main.c: 504: showModeStep = 0;
	clrf	(_showModeStep)
	line	506
	
l5189:	
;main.c: 505: }
;main.c: 506: if(workStep == 0)
	movf	((_workStep)),w
	btfss	status,2
	goto	u4251
	goto	u4250
u4251:
	goto	l1067
u4250:
	line	508
	
l5191:	
;main.c: 507: {
;main.c: 508: showWorkStep = 0;
	clrf	(_showWorkStep)
	line	510
	
l1067:	
	return
	opt stack 0
GLOBAL	__end_of_showWork
	__end_of_showWork:
	signat	_showWork,89
	global	_WorkSleep

;; *************** function _WorkSleep *****************
;; Defined at:
;;		line 217 in file "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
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
psect	text13,local,class=CODE,delta=2,merge=1,group=0
	line	217
global __ptext13
__ptext13:	;psect for function _WorkSleep
psect	text13
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	217
	global	__size_of_WorkSleep
	__size_of_WorkSleep	equ	__end_of_WorkSleep-_WorkSleep
	
_WorkSleep:	
;incstack = 0
	opt	stack 1
; Regs used in _WorkSleep: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	222
	
l5497:	
;main.c: 222: if(B_OnOff)time = 0;
	btfss	(_B_OnOff/8),(_B_OnOff)&7	;volatile
	goto	u4791
	goto	u4790
u4791:
	goto	l5501
u4790:
	
l5499:	
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_time)^080h
	clrf	(_time+1)^080h
	line	224
	
l5501:	
;main.c: 224: if(++time >= 100)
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
	goto	u4801
	goto	u4800
u4801:
	goto	l1005
u4800:
	line	226
	
l5503:	
;main.c: 225: {
;main.c: 226: time = 0;
	clrf	(_time)^080h
	clrf	(_time+1)^080h
	line	227
;main.c: 227: INTCON = 0;
	clrf	(11)	;volatile
	line	228
;main.c: 228: PIE1 = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(14)	;volatile
	line	229
;main.c: 229: PIE2 = 0;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(272)^0100h	;volatile
	line	230
;main.c: 230: PIR1 = 0;
	bcf	status, 6	;RP1=0, select bank0
	clrf	(13)	;volatile
	line	231
;main.c: 231: PIR2 = 0;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(271)^0100h	;volatile
	line	232
;main.c: 232: T2CON = 0;
	bcf	status, 6	;RP1=0, select bank0
	clrf	(19)	;volatile
	line	233
;main.c: 233: ADCON1 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(150)^080h	;volatile
	line	236
;main.c: 236: ADCON0 = 0;
	clrf	(149)^080h	;volatile
	line	239
	
l5505:	
;main.c: 239: TRISA = 0x60;
	movlw	low(060h)
	movwf	(133)^080h	;volatile
	line	240
	
l5507:	
;main.c: 240: PORTA = 0x00;
	clrf	(134)^080h	;volatile
	line	241
;main.c: 241: TRISB = 0x10;
	movlw	low(010h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	242
	
l5509:	
;main.c: 242: PORTB = 0;
	clrf	(6)	;volatile
	line	246
	
l5511:	
;main.c: 246: RAIF = 0;
	bcf	(107/8),(107)&7	;volatile
	line	247
	
l5513:	
;main.c: 247: RAIE = 1;
	bsf	(115/8),(115)&7	;volatile
	line	248
	
l5515:	
;main.c: 248: IOCA5= 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1101/8)^080h,(1101)&7	;volatile
	line	249
	
l5517:	
;main.c: 249: PORTA;
	movf	(134)^080h,w	;volatile
	line	261
	
l5519:	
;main.c: 261: SystemEnterSleep();
	fcall	_SystemEnterSleep
	line	262
	
l5521:	
;main.c: 262: if(RAIF)
	btfss	(107/8),(107)&7	;volatile
	goto	u4811
	goto	u4810
u4811:
	goto	l5527
u4810:
	line	264
	
l5523:	
;main.c: 263: {
;main.c: 264: RAIF = 0;
	bcf	(107/8),(107)&7	;volatile
	line	265
	
l5525:	
;main.c: 265: PORTA;
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w	;volatile
	line	268
	
l5527:	
;main.c: 266: }
;main.c: 268: Refurbish_Sfr();
	fcall	_Refurbish_Sfr
	line	269
	
l5529:	
;main.c: 269: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	270
	
l5531:	
;main.c: 270: ADON = 1;
	bsf	(1192/8)^080h,(1192)&7	;volatile
	line	271
	
l5533:	
;main.c: 271: ADCON1 = 0x00;
	clrf	(150)^080h	;volatile
	line	274
	
l1005:	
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
psect	text14,local,class=CODE,delta=2,merge=1,group=1
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
global __ptext14
__ptext14:	;psect for function _SystemEnterSleep
psect	text14
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_SystemEnterSleep
	__size_of_SystemEnterSleep	equ	__end_of_SystemEnterSleep-_SystemEnterSleep
	
_SystemEnterSleep:	
;incstack = 0
	opt	stack 1
; Regs used in _SystemEnterSleep: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	
l5067:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text14
	
l2272:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text14
	
l5069:	
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	clrf	(129)^080h	;volatile
	
l5071:	
	movlw	low(07h)
	bcf	status, 5	;RP0=0, select bank0
	iorwf	(1),f	;volatile
	
l5073:	
	bsf	(1)+(3/8),(3)&7	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text14
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\TouchKeyConst.h"
	line	5
	
l5075:	
	movlw	low(0Ah)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(1)	;volatile
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text14
	
l5077:	
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	clrf	(273)^0100h	;volatile
	
l5079:	
	clrf	(275)^0100h	;volatile
	
l5081:	
	movlw	low(02h)
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
sleep ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text14
	
l5083:	
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	
l5085:	
	movlw	low(079h)
	bsf	status, 6	;RP1=1, select bank2
	movwf	(275)^0100h	;volatile
	
l5087:	
	fcall	_ClearResSum
	
l5089:	
	bsf	(_b_ksleep/8),(_b_ksleep)&7	;volatile
	
l5091:	
	fcall	_GetTouchKeyValue
	
l5093:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(SystemEnterSleep@91)
	
l5095:	
	clrf	(SystemEnterSleep@92)
	incf	(SystemEnterSleep@92),f
	clrf	(SystemEnterSleep@92+1)
	
l5097:	
	btfsc	(88/8),(88)&7	;volatile
	goto	u4061
	goto	u4060
u4061:
	goto	l5103
u4060:
	
l5099:	
	btfsc	(89/8),(89)&7	;volatile
	goto	u4071
	goto	u4070
u4071:
	goto	l5103
u4070:
	
l5101:	
	btfss	(107/8),(107)&7	;volatile
	goto	u4081
	goto	u4080
u4081:
	goto	l5115
u4080:
	
l5103:	
	fcall	_ClearResSum
	
l5105:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyCounter)
	
l5107:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l5109:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	goto	l2276
	
l5115:	
	movf	(SystemEnterSleep@92),w
	andlw	03h
	btfsc	status,2
	goto	u4091
	goto	u4090
u4091:
	goto	l5149
u4090:
	
l5117:	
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
	
l5119:	
	movf	((SystemEnterSleep@93)),w
iorwf	((SystemEnterSleep@93+1)),w
	btfsc	status,2
	goto	u4101
	goto	u4100
u4101:
	goto	l5149
u4100:
	
l5121:	
	movf	(SystemEnterSleep@91),w
	addlw	low((((_Table_KeyDown)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	addwf	(SystemEnterSleep@94),f
	skipnc
	incf	(SystemEnterSleep@94+1),f
	
l5123:	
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
	goto	u4115
	movf	(SystemEnterSleep@94),w
	subwf	0+(??_SystemEnterSleep+0)+0,w
u4115:
	skipc
	goto	u4111
	goto	u4110
u4111:
	goto	l5147
u4110:
	
l5125:	
	clrf	(SystemEnterSleep@91)
	
l5127:	
	clrf	(SystemEnterSleep@92)
	incf	(SystemEnterSleep@92),f
	clrf	(SystemEnterSleep@92+1)
	
l5129:	
	movf	(SystemEnterSleep@92),w
	andlw	03h
	btfss	status,2
	goto	u4121
	goto	u4120
u4121:
	goto	l5133
u4120:
	
l5131:	
	movf	(SystemEnterSleep@91),w
	fcall	_KeyClearOne
	
l5133:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(SystemEnterSleep@92),f
	rlf	(SystemEnterSleep@92+1),f
	
l5135:	
	movlw	low(03h)
	incf	(SystemEnterSleep@91),f
	subwf	((SystemEnterSleep@91)),w
	skipc
	goto	u4131
	goto	u4130
u4131:
	goto	l5129
u4130:
	goto	l5103
	
l5147:	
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
	
l5149:	
	clrc
	rlf	(SystemEnterSleep@92),f
	rlf	(SystemEnterSleep@92+1),f
	
l5151:	
	movlw	low(03h)
	incf	(SystemEnterSleep@91),f
	subwf	((SystemEnterSleep@91)),w
	skipc
	goto	u4141
	goto	u4140
u4141:
	goto	l5115
u4140:
	goto	l2272
	
l2276:	
	return
	opt stack 0
GLOBAL	__end_of_SystemEnterSleep
	__end_of_SystemEnterSleep:
	signat	_SystemEnterSleep,89
	global	_Refurbish_Sfr

;; *************** function _Refurbish_Sfr *****************
;; Defined at:
;;		line 114 in file "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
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
psect	text15,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	114
global __ptext15
__ptext15:	;psect for function _Refurbish_Sfr
psect	text15
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	114
	global	__size_of_Refurbish_Sfr
	__size_of_Refurbish_Sfr	equ	__end_of_Refurbish_Sfr-_Refurbish_Sfr
	
_Refurbish_Sfr:	
;incstack = 0
	opt	stack 3
; Regs used in _Refurbish_Sfr: [wreg+status,2+status,0]
	line	117
	
l5061:	
;main.c: 117: PIE1 = 2;
	movlw	low(02h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(14)	;volatile
	line	118
;main.c: 118: PR2 = 250;
	movlw	low(0FAh)
	movwf	(17)	;volatile
	line	119
;main.c: 119: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	120
	
l5063:	
;main.c: 120: if (4 != T2CON)
		movlw	4
	xorwf	((19)),w	;volatile
	btfsc	status,2
	goto	u4051
	goto	u4050
u4051:
	goto	l973
u4050:
	line	121
	
l5065:	
;main.c: 121: T2CON = 4;
	movlw	low(04h)
	movwf	(19)	;volatile
	line	122
	
l973:	
	return
	opt stack 0
GLOBAL	__end_of_Refurbish_Sfr
	__end_of_Refurbish_Sfr:
	signat	_Refurbish_Sfr,89
	global	_KeyServer

;; *************** function _KeyServer *****************
;; Defined at:
;;		line 128 in file "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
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
;;		On exit  : 200/0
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
psect	text16,local,class=CODE,delta=2,merge=1,group=0
	line	128
global __ptext16
__ptext16:	;psect for function _KeyServer
psect	text16
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	128
	global	__size_of_KeyServer
	__size_of_KeyServer	equ	__end_of_KeyServer-_KeyServer
	
_KeyServer:	
;incstack = 0
	opt	stack 4
; Regs used in _KeyServer: [wreg+status,2+status,0]
	line	131
	
l5443:	
;main.c: 130: static unsigned char KeyOldFlag = 0;
;main.c: 131: if (KeyFlag[0])
	movf	((_KeyFlag)),w	;volatile
	btfsc	status,2
	goto	u4641
	goto	u4640
u4641:
	goto	l5495
u4640:
	line	133
	
l5445:	
;main.c: 132: {
;main.c: 133: time = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_time)^080h
	clrf	(_time+1)^080h
	line	134
	
l5447:	
;main.c: 134: if (KeyFlag[0] != KeyOldFlag)
	bcf	status, 5	;RP0=0, select bank0
	movf	(_KeyFlag),w	;volatile
	xorwf	(KeyServer@KeyOldFlag),w
	skipnz
	goto	u4651
	goto	u4650
u4651:
	goto	l5473
u4650:
	line	137
	
l5449:	
;main.c: 135: {
;main.c: 137: KeyOldFlag ^= KeyFlag[0];
	movf	(_KeyFlag),w	;volatile
	xorwf	(KeyServer@KeyOldFlag),f
	line	138
	
l5451:	
;main.c: 138: if ((KeyOldFlag & 0x1) && (KeyFlag[0] & 0x1) && powerFlag > 0)
	btfss	(KeyServer@KeyOldFlag),(0)&7
	goto	u4661
	goto	u4660
u4661:
	goto	l5461
u4660:
	
l5453:	
	btfss	(_KeyFlag),(0)&7	;volatile
	goto	u4671
	goto	u4670
u4671:
	goto	l5461
u4670:
	
l5455:	
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u4681
	goto	u4680
u4681:
	goto	l5461
u4680:
	line	141
	
l5457:	
;main.c: 139: {
;main.c: 141: if(++workStep > 3)
	movlw	low(04h)
	incf	(_workStep),f
	subwf	((_workStep)),w
	skipc
	goto	u4691
	goto	u4690
u4691:
	goto	l5461
u4690:
	line	143
	
l5459:	
;main.c: 142: {
;main.c: 143: workStep = 0;
	clrf	(_workStep)
	line	146
	
l5461:	
;main.c: 144: }
;main.c: 145: }
;main.c: 146: if ((KeyOldFlag & 0x4) && (KeyFlag[0] & 0x4) && powerFlag > 0)
	btfss	(KeyServer@KeyOldFlag),(2)&7
	goto	u4701
	goto	u4700
u4701:
	goto	l5471
u4700:
	
l5463:	
	btfss	(_KeyFlag),(2)&7	;volatile
	goto	u4711
	goto	u4710
u4711:
	goto	l5471
u4710:
	
l5465:	
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u4721
	goto	u4720
u4721:
	goto	l5471
u4720:
	line	149
	
l5467:	
;main.c: 147: {
;main.c: 149: if(++modeStep > 3)
	movlw	low(04h)
	incf	(_modeStep),f
	subwf	((_modeStep)),w
	skipc
	goto	u4731
	goto	u4730
u4731:
	goto	l5471
u4730:
	line	151
	
l5469:	
;main.c: 150: {
;main.c: 151: modeStep = 0;
	clrf	(_modeStep)
	line	156
	
l5471:	
;main.c: 152: }
;main.c: 153: }
;main.c: 156: KeyOldFlag = KeyFlag[0];
	movf	(_KeyFlag),w	;volatile
	movwf	(KeyServer@KeyOldFlag)
	line	158
	
l5473:	
;main.c: 157: }
;main.c: 158: if(KeyOldFlag & 0x2)
	btfss	(KeyServer@KeyOldFlag),(1)&7
	goto	u4741
	goto	u4740
u4741:
	goto	l991
u4740:
	line	160
	
l5475:	
;main.c: 159: {
;main.c: 160: if(++keyCount >= 200)
	bsf	status, 5	;RP0=1, select bank1
	incf	(_keyCount)^080h,f
	skipnz
	incf	(_keyCount+1)^080h,f
	movlw	0
	subwf	((_keyCount+1)^080h),w
	movlw	0C8h
	skipnz
	subwf	((_keyCount)^080h),w
	skipc
	goto	u4751
	goto	u4750
u4751:
	goto	l991
u4750:
	line	162
	
l5477:	
;main.c: 161: {
;main.c: 162: keyCount = 0;
	clrf	(_keyCount)^080h
	clrf	(_keyCount+1)^080h
	line	163
	
l5479:	
;main.c: 163: if(longKeyFlag == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_longKeyFlag)),w
	btfss	status,2
	goto	u4761
	goto	u4760
u4761:
	goto	l991
u4760:
	line	165
	
l5481:	
;main.c: 164: {
;main.c: 165: longKeyFlag = 1;
	clrf	(_longKeyFlag)
	incf	(_longKeyFlag),f
	line	166
	
l5483:	
;main.c: 166: if(powerFlag > 0)
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u4771
	goto	u4770
u4771:
	goto	l5487
u4770:
	line	168
	
l5485:	
;main.c: 167: {
;main.c: 168: modeStep = 0;
	clrf	(_modeStep)
	line	169
;main.c: 169: workStep = 0;
	clrf	(_workStep)
	line	170
;main.c: 170: powerFlag = 0;
	clrf	(_powerFlag)
	line	171
;main.c: 171: showWorkMinute = 0;
	clrf	(_showWorkMinute)
	line	172
;main.c: 172: count60s = 0;
	clrf	(_count60s)
	line	173
;main.c: 173: }
	goto	l991
	line	174
	
l5487:	
;main.c: 174: else if(lowBatLock == 0)
	movf	((_lowBatLock)),w
	btfss	status,2
	goto	u4781
	goto	u4780
u4781:
	goto	l985
u4780:
	line	176
	
l5489:	
;main.c: 175: {
;main.c: 176: powerFlag = 1;
	clrf	(_powerFlag)
	incf	(_powerFlag),f
	line	177
;main.c: 177: modeStep = 1;
	clrf	(_modeStep)
	incf	(_modeStep),f
	line	178
;main.c: 178: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	line	179
	
l5491:	
;main.c: 179: showWorkMinute = 20;
	movlw	low(014h)
	movwf	(_showWorkMinute)
	line	180
	
l5493:	
;main.c: 180: count60s = 0;
	clrf	(_count60s)
	goto	l991
	line	183
	
l985:	
	goto	l991
	line	188
	
l5495:	
;main.c: 186: else
;main.c: 187: {
;main.c: 188: KeyOldFlag = 0;
	clrf	(KeyServer@KeyOldFlag)
	line	189
;main.c: 189: longKeyFlag = 0;
	clrf	(_longKeyFlag)
	line	190
;main.c: 190: keyCount = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_keyCount)^080h
	clrf	(_keyCount+1)^080h
	line	192
	
l991:	
	return
	opt stack 0
GLOBAL	__end_of_KeyServer
	__end_of_KeyServer:
	signat	_KeyServer,89
	global	_Init_System

;; *************** function _Init_System *****************
;; Defined at:
;;		line 77 in file "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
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
psect	text17,local,class=CODE,delta=2,merge=1,group=0
	line	77
global __ptext17
__ptext17:	;psect for function _Init_System
psect	text17
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	77
	global	__size_of_Init_System
	__size_of_Init_System	equ	__end_of_Init_System-_Init_System
	
_Init_System:	
;incstack = 0
	opt	stack 4
; Regs used in _Init_System: [wreg+status,2]
	line	79
	
l5413:	
# 79 "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
nop ;# 
	line	80
# 80 "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
clrwdt ;# 
psect	text17
	line	81
	
l5415:	
;main.c: 81: INTCON = 0;
	clrf	(11)	;volatile
	line	82
	
l5417:	
;main.c: 82: OSCCON = 0X72;
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	line	83
	
l5419:	
;main.c: 83: OPTION_REG = 0;
	clrf	(1)	;volatile
	line	88
;main.c: 88: TRISA = 0x60;
	movlw	low(060h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	89
	
l5421:	
;main.c: 89: PORTA = 0x00;
	clrf	(134)^080h	;volatile
	line	90
	
l5423:	
;main.c: 90: TRISB = 0x10;
	movlw	low(010h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	91
;main.c: 91: PORTB = 0;
	clrf	(6)	;volatile
	line	92
	
l5425:	
;main.c: 92: WPUA = 0x40;
	movlw	low(040h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(136)^080h	;volatile
	line	93
	
l5427:	
;main.c: 93: TRISC = 0;
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	clrf	(261)^0100h	;volatile
	line	94
	
l5429:	
;main.c: 94: PORTC = 0;
	clrf	(262)^0100h	;volatile
	line	96
	
l5431:	
;main.c: 96: PIE1 = 2;
	movlw	low(02h)
	bcf	status, 6	;RP1=0, select bank0
	movwf	(14)	;volatile
	line	97
	
l5433:	
;main.c: 97: PR2 = 250;
	movlw	low(0FAh)
	movwf	(17)	;volatile
	line	98
	
l5435:	
;main.c: 98: T2CON = 4;
	movlw	low(04h)
	movwf	(19)	;volatile
	line	100
	
l5437:	
;main.c: 100: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	101
	
l5439:	
;main.c: 101: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	102
	
l5441:	
;main.c: 102: ADON = 1;
	bsf	(1192/8)^080h,(1192)&7	;volatile
	line	103
;main.c: 103: ADCON1 = 0x00;
	clrf	(150)^080h	;volatile
	line	104
	
l969:	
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
psect	text18,local,class=CODE,delta=2,merge=1,group=1
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
global __ptext18
__ptext18:	;psect for function _CheckTouchKey
psect	text18
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckTouchKey
	__size_of_CheckTouchKey	equ	__end_of_CheckTouchKey-_CheckTouchKey
	
_CheckTouchKey:	
;incstack = 0
	opt	stack 1
; Regs used in _CheckTouchKey: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	
l5725:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text18
	btfsc	(_b_kover/8),(_b_kover)&7	;volatile
	goto	u5301
	goto	u5300
u5301:
	goto	l2260
u5300:
	
l5727:	
	fcall	_GetTouchKeyValue
	
l5729:	
	movlw	low(08h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(_KeyCounter),f
	subwf	((_KeyCounter)),w
	skipc
	goto	u5311
	goto	u5310
u5311:
	goto	l5759
u5310:
	
l5731:	
	clrf	(_KeyCounter)
	
l5733:	
	bsf	(_b_kover/8),(_b_kover)&7	;volatile
	goto	l5759
	
l2260:	
	btfsc	(_b_kover1/8),(_b_kover1)&7	;volatile
	goto	u5321
	goto	u5320
u5321:
	goto	l5753
u5320:
	
l5735:	
	fcall	_CheckOnceResult
	fcall	_TurnKeyFlags
	
l5737:	
	bsf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l5739:	
	btfsc	(_b_kerr/8),(_b_kerr)&7	;volatile
	goto	u5331
	goto	u5330
u5331:
	goto	l5743
u5330:
	
l5741:	
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(_KeyCounter),w
	skipc
	goto	u5341
	goto	u5340
u5341:
	goto	l5751
u5340:
	
l5743:	
	fcall	_KeyStopClear
	
l5745:	
	bcf	(_b_kerr/8),(_b_kerr)&7	;volatile
	
l5747:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l5749:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l5751:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyCounter)
	goto	l5759
	
l5753:	
	fcall	_CheckKeyOldValue
	fcall	_ClearResSum
	
l5755:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l5757:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l5759:	
	fcall	_CheckValidTime
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text18
	
l2268:	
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
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_KeyClearIn
;; This function is called by:
;;		_CheckTouchKey
;; This function uses a non-reentrant model
;;
psect	text19,local,class=CODE,delta=2,merge=1,group=1
global __ptext19
__ptext19:	;psect for function _TurnKeyFlags
psect	text19
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_TurnKeyFlags
	__size_of_TurnKeyFlags	equ	__end_of_TurnKeyFlags-_TurnKeyFlags
	
_TurnKeyFlags:	
;incstack = 0
	opt	stack 1
; Regs used in _TurnKeyFlags: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l5335:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text19
	
l5337:	
	movf	0+(_KeyData)+01h,w	;volatile
	iorwf	(_KeyData),w	;volatile
	btfsc	status,2
	goto	u4521
	goto	u4520
u4521:
	goto	l5363
u4520:
	
l5339:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(TurnKeyFlags@F84)
	
l5341:	
	movf	(_KeyData),w	;volatile
	xorwf	(_KeyOldData),w	;volatile
	skipz
	goto	u4531
	goto	u4530
u4531:
	goto	l2241
u4530:
	
l5343:	
	movf	0+(_KeyData)+01h,w	;volatile
	xorwf	0+(_KeyOldData)+01h,w	;volatile
	skipz
	goto	u4541
	goto	u4540
u4541:
	goto	l2241
u4540:
	
l5345:	
	movlw	low(02h)
	incf	(TurnKeyFlags@F83),f
	subwf	((TurnKeyFlags@F83)),w
	skipc
	goto	u4551
	goto	u4550
u4551:
	goto	l2246
u4550:
	
l5347:	
	clrf	(TurnKeyFlags@F83)
	
l5349:	
	movf	(_KeyData),w	;volatile
	movwf	(_KeyFlag)	;volatile
	
l5351:	
	movf	0+(_KeyData)+01h,w	;volatile
	movwf	0+(_KeyFlag)+01h	;volatile
	
l5353:	
	btfsc	(_b_kclr/8),(_b_kclr)&7	;volatile
	goto	u4561
	goto	u4560
u4561:
	goto	l2242
u4560:
	
l5355:	
	bsf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l5357:	
	fcall	_KeyClearIn
	goto	l2246
	
l2242:	
	goto	l2246
	
l2241:	
	bcf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l5359:	
	movf	(_KeyData),w	;volatile
	movwf	(_KeyOldData)	;volatile
	movf	0+(_KeyData)+01h,w	;volatile
	movwf	0+(_KeyOldData)+01h	;volatile
	
l5361:	
	clrf	(TurnKeyFlags@F83)
	goto	l2246
	
l5363:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(TurnKeyFlags@F83)
	clrf	(_KeyOldData)	;volatile
	clrf	0+(_KeyOldData)+01h	;volatile
	
l5365:	
	movlw	low(02h)
	incf	(TurnKeyFlags@F84),f
	subwf	((TurnKeyFlags@F84)),w
	skipc
	goto	u4571
	goto	u4570
u4571:
	goto	l2246
u4570:
	
l5367:	
	clrf	(TurnKeyFlags@F84)
	clrf	(_KeyFlag)	;volatile
	clrf	0+(_KeyFlag)+01h	;volatile
	
l5369:	
	bcf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l2246:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text19
	
l2248:	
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
psect	text20,local,class=CODE,delta=2,merge=1,group=1
global __ptext20
__ptext20:	;psect for function _KeyClearIn
psect	text20
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_KeyClearIn
	__size_of_KeyClearIn	equ	__end_of_KeyClearIn-_KeyClearIn
	
_KeyClearIn:	
;incstack = 0
	opt	stack 1
; Regs used in _KeyClearIn: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l4985:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text20
	
l4987:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(KeyClearIn@51)
	
l4993:	
	movf	(KeyClearIn@51),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u3971
	goto	u3970
u3971:
	goto	l4997
u3970:
	
l4995:	
	movf	(KeyClearIn@51),w
	fcall	_KeyClearOne
	
l4997:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(KeyClearIn@51),f
	
l4999:	
	movlw	low(03h)
	subwf	(KeyClearIn@51),w
	skipc
	goto	u3981
	goto	u3980
u3981:
	goto	l4993
u3980:
	
l2154:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text20
	
l2156:	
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
;;		On entry : 0/0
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
psect	text21,local,class=CODE,delta=2,merge=1,group=1
global __ptext21
__ptext21:	;psect for function _KeyStopClear
psect	text21
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_KeyStopClear
	__size_of_KeyStopClear	equ	__end_of_KeyStopClear-_KeyStopClear
	
_KeyStopClear:	
;incstack = 0
	opt	stack 2
; Regs used in _KeyStopClear: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l5207:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text21
	
l5209:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyFlag)	;volatile
	clrf	0+(_KeyFlag)+01h	;volatile
	clrf	(KeyStopClear@53)
	
l5215:	
	clrc
	rlf	(KeyStopClear@53),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	clrf	indf
	incf	fsr0,f
	clrf	indf
	
l5217:	
	movf	(KeyStopClear@53),w
	fcall	_KeyClearOne
	
l5219:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(KeyStopClear@53),f
	
l5221:	
	movlw	low(03h)
	subwf	(KeyStopClear@53),w
	skipc
	goto	u4291
	goto	u4290
u4291:
	goto	l5215
u4290:
	
l2160:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text21
	
l2161:	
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
psect	text22,local,class=CODE,delta=2,merge=1,group=1
global __ptext22
__ptext22:	;psect for function _GetTouchKeyValue
psect	text22
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_GetTouchKeyValue
	__size_of_GetTouchKeyValue	equ	__end_of_GetTouchKeyValue-_GetTouchKeyValue
	
_GetTouchKeyValue:	
;incstack = 0
	opt	stack 1
; Regs used in _GetTouchKeyValue: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	
l5019:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text22
	
l5021:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(GetTouchKeyValue@62)
	
l5023:	
	clrf	(GetTouchKeyValue@63)
	incf	(GetTouchKeyValue@63),f
	clrf	(GetTouchKeyValue@63+1)
	
l5025:	
	btfss	(_b_ksleep/8),(_b_ksleep)&7	;volatile
	goto	u4001
	goto	u4000
u4001:
	goto	l5029
u4000:
	
l5027:	
	movf	(GetTouchKeyValue@63),w
	andlw	03h
	btfsc	status,2
	goto	u4011
	goto	u4010
u4011:
	goto	l5057
u4010:
	
l5029:	
	bsf	status, 6	;RP1=1, select bank2
	clrf	(273)^0100h	;volatile
	clrf	(274)^0100h	;volatile
	
l5031:	
	movlw	low(079h)
	movwf	(275)^0100h	;volatile
	
l5033:	
	bcf	status, 6	;RP1=0, select bank0
	bcf	(46/8),(46)&7	;volatile
	
l5035:	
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
psect	text22
	
l5037:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bsf	(46/8),(46)&7	;volatile
	
l5039:	
	movf	(GetTouchKeyValue@62),w
	addlw	low((((_Table_KeyCap)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	bsf	status, 6	;RP1=1, select bank2
	movwf	(273)^0100h	;volatile
	
l5041:	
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
psect	text22
	
l5043:	
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	bsf	(273)^0100h+(0/8),(0)&7	;volatile
	
l5045:	
	movlw	0D0h
	bcf	status, 6	;RP1=0, select bank0
	movwf	(GetTouchKeyValue@64)
	movlw	07h
	movwf	((GetTouchKeyValue@64))+1
	goto	l2182
	
l5047:	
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
	goto	u4021
	goto	u4020
u4021:
	goto	l2182
u4020:
	
l5049:	
	movlw	low(0FFh)
	movwf	(_KeyCounter)
	
l5051:	
	fcall	_ClearResSum
	goto	l2185
	
l2182:	
	bsf	status, 6	;RP1=1, select bank2
	btfss	(273)^0100h,(7)&7	;volatile
	goto	u4031
	goto	u4030
u4031:
	goto	l5047
u4030:
	
l5055:	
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
	
l5057:	
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(GetTouchKeyValue@63),f
	rlf	(GetTouchKeyValue@63+1),f
	
l5059:	
	movlw	low(03h)
	incf	(GetTouchKeyValue@62),f
	subwf	((GetTouchKeyValue@62)),w
	skipc
	goto	u4041
	goto	u4040
u4041:
	goto	l5025
u4040:
	
l2187:	
	bcf	(_b_ksleep/8),(_b_ksleep)&7	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text22
	
l2185:	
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
psect	text23,local,class=CODE,delta=2,merge=1,group=1
global __ptext23
__ptext23:	;psect for function _ClearResSum
psect	text23
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_ClearResSum
	__size_of_ClearResSum	equ	__end_of_ClearResSum-_ClearResSum
	
_ClearResSum:	
;incstack = 0
	opt	stack 1
; Regs used in _ClearResSum: [wreg-fsr0h+status,2+status,0]
	
l4905:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text23
	
l4907:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(ClearResSum@56)
	
l4909:	
	clrc
	rlf	(ClearResSum@56),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	clrf	indf
	incf	fsr0,f
	clrf	indf
	
l4911:	
	movlw	low(03h)
	incf	(ClearResSum@56),f
	subwf	((ClearResSum@56)),w
	skipc
	goto	u3811
	goto	u3810
u3811:
	goto	l4909
u3810:
	
l2165:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text23
	
l2166:	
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
psect	text24,local,class=CODE,delta=2,merge=1,group=1
global __ptext24
__ptext24:	;psect for function _CheckValidTime
psect	text24
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckValidTime
	__size_of_CheckValidTime	equ	__end_of_CheckValidTime-_CheckValidTime
	
_CheckValidTime:	
;incstack = 0
	opt	stack 3
; Regs used in _CheckValidTime: [wreg+status,2+status,0]
	
l5371:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text24
	
l5373:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	0+(_KeyFlag)+01h,w	;volatile
	iorwf	(_KeyFlag),w	;volatile
	btfsc	status,2
	goto	u4581
	goto	u4580
u4581:
	goto	l5379
u4580:
	
l5375:	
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
	goto	u4591
	goto	u4590
u4591:
	goto	l2253
u4590:
	
l5377:	
	bsf	(_b_kerr/8),(_b_kerr)&7	;volatile
	
l5379:	
	bsf	status, 5	;RP0=1, select bank1
	clrf	(CheckValidTime@F87)^080h
	clrf	(CheckValidTime@F87+1)^080h
	
l2253:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text24
	
l2257:	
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
;;		On entry : 0/0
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
psect	text25,local,class=CODE,delta=2,merge=1,group=1
global __ptext25
__ptext25:	;psect for function _CheckOnceResult
psect	text25
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckOnceResult
	__size_of_CheckOnceResult	equ	__end_of_CheckOnceResult-_CheckOnceResult
	
_CheckOnceResult:	
;incstack = 0
	opt	stack 2
; Regs used in _CheckOnceResult: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l5223:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text25
	
l5225:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(CheckOnceResult@68)
	clrf	(_KeyData)	;volatile
	clrf	0+(_KeyData)+01h	;volatile
	clrf	(_KeyMaxSub)
	
l5227:	
	movf	(CheckOnceResult@68),w
	andlw	07h
	addlw	low((((_Table_KeyFalg)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(CheckOnceResult@70)
	
l5229:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	movlw	03h
u4305:
	incf	fsr0,f
	clrc
	bcf	status, 7	;select IRP bank1
	rrf	indf,f
	decf	fsr0,f
	rrf	indf,f
u4300:
	addlw	-1
	skipz
	goto	u4305
	
l5231:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckOnceResult@71)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckOnceResult@71+1)
	
l5233:	
	movf	(CheckOnceResult@68),w
	addlw	low((((_Table_KeyDown)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(CheckOnceResult@69)
	
l5235:	
	movf	(CheckOnceResult@69),w
	movwf	(CheckOnceResult@72)
	clrf	(CheckOnceResult@72+1)
	
l5237:	
	movf	(CheckOnceResult@71),w
	addwf	(CheckOnceResult@72),f
	skipnc
	incf	(CheckOnceResult@72+1),f
	movf	(CheckOnceResult@71+1),w
	addwf	(CheckOnceResult@72+1),f
	
l5239:	
	movf	(CheckOnceResult@68),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u4311
	goto	u4310
u4311:
	goto	l5269
u4310:
	
l5241:	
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
	goto	u4325
	movf	0+(??_CheckOnceResult+0)+0,w
	subwf	(CheckOnceResult@72),w
u4325:
	skipnc
	goto	u4321
	goto	u4320
u4321:
	goto	l5245
u4320:
	
l5243:	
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
	goto	l5253
	
l5245:	
	movf	(CheckOnceResult@73+1),w
	subwf	(CheckOnceResult@72+1),w
	skipz
	goto	u4335
	movf	(CheckOnceResult@73),w
	subwf	(CheckOnceResult@72),w
u4335:
	skipnc
	goto	u4331
	goto	u4330
u4331:
	goto	l5291
u4330:
	
l5247:	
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
	goto	u4345
	movf	0+(??_CheckOnceResult+0)+0,w
	subwf	(CheckOnceResult@72),w
u4345:
	skipnc
	goto	u4341
	goto	u4340
u4341:
	goto	l5291
u4340:
	
l5249:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	(CheckOnceResult@73),w
	movwf	indf
	incf	fsr0,f
	movf	(CheckOnceResult@73+1),w
	movwf	indf
	
l5251:	
	movf	(CheckOnceResult@71),w
	subwf	(CheckOnceResult@73),w
	movwf	(CheckOnceResult@71)
	movf	(CheckOnceResult@71+1),w
	skipc
	incf	(CheckOnceResult@71+1),w
	subwf	(CheckOnceResult@73+1),w
	movwf	1+(CheckOnceResult@71)
	
l5253:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	
l5255:	
	movf	(0+(CheckOnceResult@71)+01h),w
	btfsc	status,2
	goto	u4351
	goto	u4350
u4351:
	goto	l5259
u4350:
	
l5257:	
	movlw	low(0FFh)
	movwf	(CheckOnceResult@69)
	goto	l2199
	
l5259:	
	movf	(CheckOnceResult@71),w
	movwf	(CheckOnceResult@69)
	
l2199:	
	movf	(CheckOnceResult@69),w
	subwf	(_KeyMaxSub),w
	skipnc
	goto	u4361
	goto	u4360
u4361:
	goto	l5265
u4360:
	
l5261:	
	movf	(CheckOnceResult@69),w
	movwf	(_KeyMaxSub)
	
l5263:	
	movf	(CheckOnceResult@70),w
	movwf	(KeyHave@59)
	clrf	(KeyHave@59+1)
	movf	(CheckOnceResult@68),w
	fcall	_KeyHave
	goto	l5291
	
l5265:	
	incf	(_KeyCounter),f
	goto	l5291
	
l5269:	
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
	goto	u4375
	movf	(CheckOnceResult@72),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u4375:
	skipnc
	goto	u4371
	goto	u4370
u4371:
	goto	l5275
u4370:
	goto	l5291
	
l5275:	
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
	goto	u4385
	movf	(CheckOnceResult@71),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u4385:
	skipc
	goto	u4381
	goto	u4380
u4381:
	goto	l5279
u4380:
	
l5277:	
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
	goto	u4395
	movf	(CheckOnceResult@71),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u4395:
	skipnc
	goto	u4391
	goto	u4390
u4391:
	goto	l5283
u4390:
	
l5279:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	incf	indf,f
	movlw	low(09h)
	subwf	(indf),w
	skipc
	goto	u4401
	goto	u4400
u4401:
	goto	l2205
u4400:
	
l5281:	
	movf	(CheckOnceResult@68),w
	fcall	_KeyClearOne
	goto	l5291
	
l5283:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	goto	l5287
	
l2205:	
	
l5287:	
	movf	0+(_KeyData)+01h,w	;volatile
	iorwf	(_KeyData),w	;volatile
	btfss	status,2
	goto	u4411
	goto	u4410
u4411:
	goto	l5291
u4410:
	
l5289:	
	movf	(CheckOnceResult@70),w
	movwf	(KeyHave@59)
	clrf	(KeyHave@59+1)
	movf	(CheckOnceResult@68),w
	fcall	_KeyHave
	
l5291:	
	movlw	low(03h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(CheckOnceResult@68),f
	subwf	((CheckOnceResult@68)),w
	skipc
	goto	u4421
	goto	u4420
u4421:
	goto	l5227
u4420:
	
l2214:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text25
	
l2215:	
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
psect	text26,local,class=CODE,delta=2,merge=1,group=1
global __ptext26
__ptext26:	;psect for function _KeyHave
psect	text26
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
	
l5001:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text26
	
l5003:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(_KeyCounter),f
	
l5005:	
	clrf	(_KeyData)	;volatile
	
l5007:	
	clrf	0+(_KeyData)+01h	;volatile
	
l5009:	
	btfss	(KeyHave@58),(3)&7
	goto	u3991
	goto	u3990
u3991:
	goto	l5013
u3990:
	
l5011:	
	movf	(KeyHave@59),w
	movwf	0+(_KeyData)+01h	;volatile
	goto	l2172
	
l5013:	
	movf	(KeyHave@59),w
	movwf	(_KeyData)	;volatile
	
l2172:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text26
	
l2175:	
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
psect	text27,local,class=CODE,delta=2,merge=1,group=1
global __ptext27
__ptext27:	;psect for function _KeyClearOne
psect	text27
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
	
l4901:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text27
	
l4903:	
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
psect	text27
	
l2150:	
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
;;		On entry : 0/0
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
psect	text28,local,class=CODE,delta=2,merge=1,group=1
global __ptext28
__ptext28:	;psect for function _CheckKeyOldValue
psect	text28
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckKeyOldValue
	__size_of_CheckKeyOldValue	equ	__end_of_CheckKeyOldValue-_CheckKeyOldValue
	
_CheckKeyOldValue:	
;incstack = 0
	opt	stack 2
; Regs used in _CheckKeyOldValue: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l5293:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text28
	
l5295:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(CheckKeyOldValue@78)
	
l5297:	
	movlw	low(04h)
	incf	(CheckKeyOldValue@F77),f
	subwf	((CheckKeyOldValue@F77)),w
	skipnc
	goto	u4431
	goto	u4430
u4431:
	goto	l5301
u4430:
	goto	l2221
	
l5301:	
	clrf	(CheckKeyOldValue@F77)
	
l5303:	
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
	
l5305:	
	movf	(CheckKeyOldValue@78),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u4441
	goto	u4440
u4441:
	goto	l2223
u4440:
	
l5307:	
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
	
l5309:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l5311:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u4451
	goto	u4450
u4451:
	goto	l5315
u4450:
	
l5313:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u4461
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u4461
	goto	u4460
u4461:
	goto	l2223
u4460:
	
l5315:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue1|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckKeyOldValue@80)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckKeyOldValue@80+1)
	
l5317:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l5319:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u4471
	goto	u4470
u4471:
	goto	l5323
u4470:
	
l5321:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u4481
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u4481
	goto	u4480
u4481:
	goto	l2223
u4480:
	
l5323:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue2|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckKeyOldValue@80)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckKeyOldValue@80+1)
	
l5325:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l5327:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u4491
	goto	u4490
u4491:
	goto	l5331
u4490:
	
l5329:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u4501
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u4501
	goto	u4500
u4501:
	goto	l2223
u4500:
	
l5331:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	(CheckKeyOldValue@79),w
	movwf	indf
	incf	fsr0,f
	movf	(CheckKeyOldValue@79+1),w
	movwf	indf
	
l2223:	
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
	
l5333:	
	movlw	low(03h)
	incf	(CheckKeyOldValue@78),f
	subwf	((CheckKeyOldValue@78)),w
	skipc
	goto	u4511
	goto	u4510
u4511:
	goto	l5303
u4510:
	
l2233:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text28
	
l2221:	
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
psect	text29,local,class=CODE,delta=2,merge=1,group=1
global __ptext29
__ptext29:	;psect for function _KeyIsIn
psect	text29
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
	
l4885:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text29
	
l4887:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(KeyIsIn@45),w
	andlw	07h
	addlw	low((((_Table_KeyFalg)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(KeyIsIn@46)
	
l4889:	
	btfss	(KeyIsIn@45),(3)&7
	goto	u3801
	goto	u3800
u3801:
	goto	l4893
u3800:
	
l4891:	
	movf	0+(_KeyFlag)+01h,w	;volatile
	andwf	(KeyIsIn@46),f
	goto	l4895
	
l4893:	
	movf	(_KeyFlag),w	;volatile
	andwf	(KeyIsIn@46),f
	
l4895:	
	movf	(KeyIsIn@46),w
	
l2147:	
	return
	opt stack 0
GLOBAL	__end_of_KeyIsIn
	__end_of_KeyIsIn:
	signat	_KeyIsIn,4217
	global	_Isr_Timer

;; *************** function _Isr_Timer *****************
;; Defined at:
;;		line 198 in file "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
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
psect	text30,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	198
global __ptext30
__ptext30:	;psect for function _Isr_Timer
psect	text30
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\main.c"
	line	198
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
psect	text30
	line	200
	
i1l4819:	
;main.c: 200: if(TMR2IF)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(105/8),(105)&7	;volatile
	goto	u374_21
	goto	u374_20
u374_21:
	goto	i1l4831
u374_20:
	line	202
	
i1l4821:	
;main.c: 201: {
;main.c: 202: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	203
	
i1l4823:	
;main.c: 203: refreshLed();
	fcall	_refreshLed
	line	204
	
i1l4825:	
;main.c: 204: if(++MainTime >= 64)
	movlw	low(040h)
	incf	(_MainTime),f	;volatile
	subwf	((_MainTime)),w	;volatile
	skipc
	goto	u375_21
	goto	u375_20
u375_21:
	goto	i1l999
u375_20:
	line	206
	
i1l4827:	
;main.c: 205: {
;main.c: 206: MainTime = 0;
	clrf	(_MainTime)	;volatile
	line	207
	
i1l4829:	
;main.c: 207: B_MainLoop = 1;
	bsf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	goto	i1l999
	line	212
	
i1l4831:	
;main.c: 210: else
;main.c: 211: {
;main.c: 212: PIR1 = 0;
	clrf	(13)	;volatile
	line	215
	
i1l999:	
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
;;		line 76 in file "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\number.c"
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
psect	text31,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\number.c"
	line	76
global __ptext31
__ptext31:	;psect for function _refreshLed
psect	text31
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\number.c"
	line	76
	global	__size_of_refreshLed
	__size_of_refreshLed	equ	__end_of_refreshLed-_refreshLed
	
_refreshLed:	
;incstack = 0
	opt	stack 1
; Regs used in _refreshLed: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	79
	
i1l4501:	
;number.c: 79: TRISA |= 0x98;
	movlw	low(098h)
	bsf	status, 5	;RP0=1, select bank1
	iorwf	(133)^080h,f	;volatile
	line	80
;number.c: 80: PORTA &= 0x67;
	movlw	low(067h)
	andwf	(134)^080h,f	;volatile
	line	81
;number.c: 81: TRISB |= 0xA8;
	movlw	low(0A8h)
	bcf	status, 5	;RP0=0, select bank0
	iorwf	(5),f	;volatile
	line	82
;number.c: 82: PORTB &= 0x57;
	movlw	low(057h)
	andwf	(6),f	;volatile
	line	83
;number.c: 83: switch(ledCnt)
	goto	i1l4545
	line	85
;number.c: 84: {
;number.c: 85: case 0:
	
i1l1997:	
	line	86
;number.c: 86: if(showNumAShi & 0x01)
	btfss	(_showNumAShi),(0)&7
	goto	u297_21
	goto	u297_20
u297_21:
	goto	i1l4547
u297_20:
	line	88
	
i1l4503:	
;number.c: 87: {
;number.c: 88: ledOpen(2,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4547
	line	91
;number.c: 91: case 1:
	
i1l2000:	
	line	92
;number.c: 92: if(showNumAShi & 0x02)
	btfss	(_showNumAShi),(1)&7
	goto	u298_21
	goto	u298_20
u298_21:
	goto	i1l4547
u298_20:
	line	94
	
i1l4505:	
;number.c: 93: {
;number.c: 94: ledOpen(1,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l4547
	line	97
;number.c: 97: case 2:
	
i1l2002:	
	line	98
;number.c: 98: if(showNumAShi & 0x04)
	btfss	(_showNumAShi),(2)&7
	goto	u299_21
	goto	u299_20
u299_21:
	goto	i1l4547
u299_20:
	line	100
	
i1l4507:	
;number.c: 99: {
;number.c: 100: ledOpen(2,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4547
	line	103
;number.c: 103: case 3:
	
i1l2004:	
	line	104
;number.c: 104: if(showNumAShi & 0x08)
	btfss	(_showNumAShi),(3)&7
	goto	u300_21
	goto	u300_20
u300_21:
	goto	i1l4547
u300_20:
	line	106
	
i1l4509:	
;number.c: 105: {
;number.c: 106: ledOpen(3,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l4547
	line	109
;number.c: 109: case 4:
	
i1l2006:	
	line	110
;number.c: 110: if(showNumAShi & 0x10)
	btfss	(_showNumAShi),(4)&7
	goto	u301_21
	goto	u301_20
u301_21:
	goto	i1l4547
u301_20:
	line	112
	
i1l4511:	
;number.c: 111: {
;number.c: 112: ledOpen(2,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4547
	line	115
;number.c: 115: case 5:
	
i1l2008:	
	line	116
;number.c: 116: if(showNumAShi & 0x20)
	btfss	(_showNumAShi),(5)&7
	goto	u302_21
	goto	u302_20
u302_21:
	goto	i1l4547
u302_20:
	line	118
	
i1l4513:	
;number.c: 117: {
;number.c: 118: ledOpen(4,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l4547
	line	121
;number.c: 121: case 6:
	
i1l2010:	
	line	122
;number.c: 122: if(showNumAShi & 0x40)
	btfss	(_showNumAShi),(6)&7
	goto	u303_21
	goto	u303_20
u303_21:
	goto	i1l4547
u303_20:
	line	124
	
i1l4515:	
;number.c: 123: {
;number.c: 124: ledOpen(2,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4547
	line	127
;number.c: 127: case 7:
	
i1l2012:	
	line	128
;number.c: 128: if(showNumAge & 0x01)
	btfss	(_showNumAge),(0)&7
	goto	u304_21
	goto	u304_20
u304_21:
	goto	i1l4547
u304_20:
	line	130
	
i1l4517:	
;number.c: 129: {
;number.c: 130: ledOpen(1,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l4547
	line	133
;number.c: 133: case 8:
	
i1l2014:	
	line	134
;number.c: 134: if(showNumAge & 0x02)
	btfss	(_showNumAge),(1)&7
	goto	u305_21
	goto	u305_20
u305_21:
	goto	i1l4547
u305_20:
	line	136
	
i1l4519:	
;number.c: 135: {
;number.c: 136: ledOpen(3,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l4547
	line	139
;number.c: 139: case 9:
	
i1l2016:	
	line	140
;number.c: 140: if(showNumAge & 0x04)
	btfss	(_showNumAge),(2)&7
	goto	u306_21
	goto	u306_20
u306_21:
	goto	i1l4547
u306_20:
	line	142
	
i1l4521:	
;number.c: 141: {
;number.c: 142: ledOpen(1,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l4547
	line	145
;number.c: 145: case 10:
	
i1l2018:	
	line	146
;number.c: 146: if(showNumAge & 0x08)
	btfss	(_showNumAge),(3)&7
	goto	u307_21
	goto	u307_20
u307_21:
	goto	i1l4547
u307_20:
	line	148
	
i1l4523:	
;number.c: 147: {
;number.c: 148: ledOpen(4,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l4547
	line	151
;number.c: 151: case 11:
	
i1l2020:	
	line	152
;number.c: 152: if(showNumAge & 0x10)
	btfss	(_showNumAge),(4)&7
	goto	u308_21
	goto	u308_20
u308_21:
	goto	i1l4547
u308_20:
	line	154
	
i1l4525:	
;number.c: 153: {
;number.c: 154: ledOpen(1,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l4547
	line	157
;number.c: 157: case 12:
	
i1l2022:	
	line	158
;number.c: 158: if(showNumAge & 0x20)
	btfss	(_showNumAge),(5)&7
	goto	u309_21
	goto	u309_20
u309_21:
	goto	i1l4547
u309_20:
	line	160
	
i1l4527:	
;number.c: 159: {
;number.c: 160: ledOpen(5,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l4547
	line	163
;number.c: 163: case 13:
	
i1l2024:	
	line	164
;number.c: 164: if(showNumAge & 0x40)
	btfss	(_showNumAge),(6)&7
	goto	u310_21
	goto	u310_20
u310_21:
	goto	i1l4547
u310_20:
	line	166
	
i1l4529:	
;number.c: 165: {
;number.c: 166: ledOpen(3,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l4547
	line	169
;number.c: 169: case 14:
	
i1l2026:	
	line	170
;number.c: 170: if(showModeStep & 0x01)
	btfss	(_showModeStep),(0)&7
	goto	u311_21
	goto	u311_20
u311_21:
	goto	i1l4547
u311_20:
	line	172
	
i1l4531:	
;number.c: 171: {
;number.c: 172: ledOpen(6,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l4547
	line	175
;number.c: 175: case 15:
	
i1l2028:	
	line	176
;number.c: 176: if(showModeStep & 0x02)
	btfss	(_showModeStep),(1)&7
	goto	u312_21
	goto	u312_20
u312_21:
	goto	i1l4547
u312_20:
	line	178
	
i1l4533:	
;number.c: 177: {
;number.c: 178: ledOpen(5,6);
	movlw	low(06h)
	movwf	(ledOpen@low)
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l4547
	line	181
;number.c: 181: case 16:
	
i1l2030:	
	line	182
;number.c: 182: if(showModeStep & 0x04)
	btfss	(_showModeStep),(2)&7
	goto	u313_21
	goto	u313_20
u313_21:
	goto	i1l4547
u313_20:
	line	184
	
i1l4535:	
;number.c: 183: {
;number.c: 184: ledOpen(6,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l4547
	line	187
;number.c: 187: case 17:
	
i1l2032:	
	line	188
;number.c: 188: if(showWorkStep & 0x01)
	btfss	(_showWorkStep),(0)&7
	goto	u314_21
	goto	u314_20
u314_21:
	goto	i1l4547
u314_20:
	line	190
	
i1l4537:	
;number.c: 189: {
;number.c: 190: ledOpen(4,6);
	movlw	low(06h)
	movwf	(ledOpen@low)
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l4547
	line	193
;number.c: 193: case 18:
	
i1l2034:	
	line	194
;number.c: 194: if(showWorkStep & 0x02)
	btfss	(_showWorkStep),(1)&7
	goto	u315_21
	goto	u315_20
u315_21:
	goto	i1l4547
u315_20:
	line	196
	
i1l4539:	
;number.c: 195: {
;number.c: 196: ledOpen(6,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l4547
	line	199
;number.c: 199: case 19:
	
i1l2036:	
	line	200
;number.c: 200: if(showWorkStep & 0x04)
	btfss	(_showWorkStep),(2)&7
	goto	u316_21
	goto	u316_20
u316_21:
	goto	i1l4547
u316_20:
	line	202
	
i1l4541:	
;number.c: 201: {
;number.c: 202: ledOpen(3,6);
	movlw	low(06h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l4547
	line	83
	
i1l4545:	
	movf	(_ledCnt),w
	; Switch size 1, requested type "space"
; Number of cases is 20, Range of values is 0 to 19
; switch strategies available:
; Name         Instructions Cycles
; direct_byte           47     7 (fixed)
; simple_byte           61    31 (average)
; jumptable            260     6 (fixed)
;	Chosen strategy is direct_byte

	movwf fsr
	movlw	20
	subwf	fsr,w
skipnc
goto i1l4547
movlw high(i1S5813)
movwf pclath
	clrc
	rlf fsr,w
	addlw low(i1S5813)
	movwf pc
psect	swtext1,local,class=CONST,delta=2
global __pswtext1
__pswtext1:
i1S5813:
	ljmp	i1l1997
	ljmp	i1l2000
	ljmp	i1l2002
	ljmp	i1l2004
	ljmp	i1l2006
	ljmp	i1l2008
	ljmp	i1l2010
	ljmp	i1l2012
	ljmp	i1l2014
	ljmp	i1l2016
	ljmp	i1l2018
	ljmp	i1l2020
	ljmp	i1l2022
	ljmp	i1l2024
	ljmp	i1l2026
	ljmp	i1l2028
	ljmp	i1l2030
	ljmp	i1l2032
	ljmp	i1l2034
	ljmp	i1l2036
psect	text31

	line	208
	
i1l4547:	
;number.c: 208: if(++ledCnt > 19)
	movlw	low(014h)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_ledCnt),f
	subwf	((_ledCnt)),w
	skipc
	goto	u317_21
	goto	u317_20
u317_21:
	goto	i1l2040
u317_20:
	line	210
	
i1l4549:	
;number.c: 209: {
;number.c: 210: ledCnt = 0;
	clrf	(_ledCnt)
	line	212
	
i1l2040:	
	return
	opt stack 0
GLOBAL	__end_of_refreshLed
	__end_of_refreshLed:
	signat	_refreshLed,89
	global	_ledOpen

;; *************** function _ledOpen *****************
;; Defined at:
;;		line 11 in file "C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\number.c"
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
;;		On exit  : 200/0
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
psect	text32,local,class=CODE,delta=2,merge=1,group=0
	line	11
global __ptext32
__ptext32:	;psect for function _ledOpen
psect	text32
	file	"C:\mcuproject\scm\zdt\E039_8F083_tssop20_\E039_8F083_tssop20_\number.c"
	line	11
	global	__size_of_ledOpen
	__size_of_ledOpen	equ	__end_of_ledOpen-_ledOpen
	
_ledOpen:	
;incstack = 0
	opt	stack 1
; Regs used in _ledOpen: [wreg-fsr0h+status,2+status,0]
;ledOpen@hight stored from wreg
	movwf	(ledOpen@hight)
	line	13
	
i1l4121:	
;number.c: 13: switch(hight)
	goto	i1l4125
	line	15
;number.c: 14: {
;number.c: 15: case 1:
	
i1l1976:	
	line	16
;number.c: 16: TRISA &= 0x7F;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(7/8),(7)&7	;volatile
	line	17
;number.c: 17: RA7 = 1;
	bsf	(1079/8)^080h,(1079)&7	;volatile
	line	18
;number.c: 18: break;
	goto	i1l4129
	line	19
;number.c: 19: case 2:
	
i1l1978:	
	line	20
;number.c: 20: TRISB &= 0x7F;
	bcf	(5)+(7/8),(7)&7	;volatile
	line	21
;number.c: 21: RB7 = 1;
	bsf	(55/8),(55)&7	;volatile
	line	22
;number.c: 22: break;
	goto	i1l4129
	line	23
;number.c: 23: case 3:
	
i1l1979:	
	line	24
;number.c: 24: TRISB &= 0xF7;
	bcf	(5)+(3/8),(3)&7	;volatile
	line	25
;number.c: 25: RB3 = 1;
	bsf	(51/8),(51)&7	;volatile
	line	26
;number.c: 26: break;
	goto	i1l4129
	line	27
;number.c: 27: case 4:
	
i1l1980:	
	line	28
;number.c: 28: TRISB &= 0xDF;
	bcf	(5)+(5/8),(5)&7	;volatile
	line	29
;number.c: 29: RB5 = 1;
	bsf	(53/8),(53)&7	;volatile
	line	30
;number.c: 30: break;
	goto	i1l4129
	line	31
;number.c: 31: case 5:
	
i1l1981:	
	line	32
;number.c: 32: TRISA &= 0xEF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(4/8),(4)&7	;volatile
	line	33
;number.c: 33: RA4 = 1;
	bsf	(1076/8)^080h,(1076)&7	;volatile
	line	34
;number.c: 34: break;
	goto	i1l4129
	line	35
;number.c: 35: case 6:
	
i1l1982:	
	line	36
;number.c: 36: TRISA &= 0xF7;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(3/8),(3)&7	;volatile
	line	37
;number.c: 37: RA3 = 1;
	bsf	(1075/8)^080h,(1075)&7	;volatile
	line	38
;number.c: 38: break;
	goto	i1l4129
	line	13
	
i1l4125:	
	movf	(ledOpen@hight),w
	; Switch size 1, requested type "space"
; Number of cases is 6, Range of values is 1 to 6
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           19    10 (average)
; direct_byte           22    10 (fixed)
; jumptable            263     9 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	1^0	; case 1
	skipnz
	goto	i1l1976
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1978
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1979
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1980
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1981
	xorlw	6^5	; case 6
	skipnz
	goto	i1l1982
	goto	i1l4129
	opt asmopt_pop

	line	44
;number.c: 43: {
;number.c: 44: case 1:
	
i1l1985:	
	line	45
;number.c: 45: TRISA &= 0x7F;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(7/8),(7)&7	;volatile
	line	46
;number.c: 46: RA7 = 0;
	bcf	(1079/8)^080h,(1079)&7	;volatile
	line	47
;number.c: 47: break;
	goto	i1l1993
	line	48
;number.c: 48: case 2:
	
i1l1987:	
	line	49
;number.c: 49: TRISB &= 0x7F;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(5)+(7/8),(7)&7	;volatile
	line	50
;number.c: 50: RB7 = 0;
	bcf	(55/8),(55)&7	;volatile
	line	51
;number.c: 51: break;
	goto	i1l1993
	line	52
;number.c: 52: case 3:
	
i1l1988:	
	line	53
;number.c: 53: TRISB &= 0xF7;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(5)+(3/8),(3)&7	;volatile
	line	54
;number.c: 54: RB3 = 0;
	bcf	(51/8),(51)&7	;volatile
	line	55
;number.c: 55: break;
	goto	i1l1993
	line	56
;number.c: 56: case 4:
	
i1l1989:	
	line	57
;number.c: 57: TRISB &= 0xDF;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(5)+(5/8),(5)&7	;volatile
	line	58
;number.c: 58: RB5 = 0;
	bcf	(53/8),(53)&7	;volatile
	line	59
;number.c: 59: break;
	goto	i1l1993
	line	60
;number.c: 60: case 5:
	
i1l1990:	
	line	61
;number.c: 61: TRISA &= 0xEF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(4/8),(4)&7	;volatile
	line	62
;number.c: 62: RA4 = 0;
	bcf	(1076/8)^080h,(1076)&7	;volatile
	line	63
;number.c: 63: break;
	goto	i1l1993
	line	64
;number.c: 64: case 6:
	
i1l1991:	
	line	65
;number.c: 65: TRISA &= 0xF7;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(3/8),(3)&7	;volatile
	line	66
;number.c: 66: RA3 = 0;
	bcf	(1075/8)^080h,(1075)&7	;volatile
	line	67
;number.c: 67: break;
	goto	i1l1993
	line	42
	
i1l4129:	
	movf	(ledOpen@low),w
	; Switch size 1, requested type "space"
; Number of cases is 6, Range of values is 1 to 6
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           19    10 (average)
; direct_byte           22    10 (fixed)
; jumptable            263     9 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	1^0	; case 1
	skipnz
	goto	i1l1985
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1987
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1988
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1989
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1990
	xorlw	6^5	; case 6
	skipnz
	goto	i1l1991
	goto	i1l1993
	opt asmopt_pop

	line	71
	
i1l1993:	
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
