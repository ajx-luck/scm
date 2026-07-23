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
	FNCALL	_workCtr,_pwmInit
	FNCALL	_workCtr,_pwmStop
	FNCALL	___lwtoft,___ftpack
	FNCALL	___ftdiv,___ftpack
	FNCALL	_setBatStep,___lwdiv
	FNCALL	_chrgCtr,_showBatLed
	FNCALL	_chrgCtr,_showWork
	FNCALL	_showWork,___lbdiv
	FNCALL	_showWork,___lbmod
	FNCALL	_showBatLed,___lbdiv
	FNCALL	_showBatLed,___lbmod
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
	FNCALL	_Isr_Timer,_ledShow
	FNCALL	_ledShow,_ledOpen
	FNCALL	intlevel1,_Isr_Timer
	global	intlevel1
	FNROOT	intlevel1
	global	_showNumGe
	global	_showNumShi
psect	idataBANK0,class=CODE,space=0,delta=2,noexec
global __pidataBANK0
__pidataBANK0:
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	60

;initializer for _showNumGe
	retlw	07Fh
	line	59

;initializer for _showNumShi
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
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	35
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
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\Touch_Kscan_Library.h"
	line	77
_Table_KeyDown:
	retlw	0Ah
	retlw	0Ah
	retlw	0Ah
	global __end_of_Table_KeyDown
__end_of_Table_KeyDown:
	global	_Table_KeyCap
psect	strings
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\Touch_Kscan_Library.h"
	line	70
_Table_KeyCap:
	retlw	02h
	retlw	02h
	retlw	02h
	global __end_of_Table_KeyCap
__end_of_Table_KeyCap:
	global	_Table_KeyChannel
psect	strings
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\Touch_Kscan_Library.h"
	line	63
_Table_KeyChannel:
	retlw	041h
	retlw	042h
	retlw	043h
	global __end_of_Table_KeyChannel
__end_of_Table_KeyChannel:
	global	_numArray
	global	_Table_KeyFalg
	global	_Table_KeyDown
	global	_Table_KeyCap
	global	_Table_KeyChannel
	global	_KeyData
	global	_showBatStep
	global	_workStep
	global	_b_ksleep
	global	_b_kerr
	global	_b_kclr
	global	_b_kover1
	global	_b_kover
	global	_B_OnOff
	global	_B_MainLoop
	global	_KeyOldData
	global	_power_ad
	global	_showModeTime
	global	_count30s
	global	_time
	global	_KeyFlag
	global	TurnKeyFlags@F84
	global	TurnKeyFlags@F83
	global	CheckKeyOldValue@F77
	global	_KeyMaxSub
	global	_KeyCounter
	global	KeyServer@KeyOldFlag
	global	_test_adc
	global	_cDuty
	global	_maxDuty
	global	_pwmFlag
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
	global	_KeyReference
	global	_KeyOldValue2
	global	_KeyOldValue1
	global	_KeyOldValue0
	global	_KeyResSum
	global	_KeyUpShake
	global	CheckValidTime@F87
	global	_result
	global	_keyCount
	global	_count15s
	global	_lowBatTime
	global	_firstTime
psect	nvBANK0,class=BANK0,space=1,noexec
global __pnvBANK0
__pnvBANK0:
_firstTime:
       ds      1

	global	_PWMCON2
_PWMCON2	set	29
	global	_PWMTH
_PWMTH	set	24
	global	_PWMTL
_PWMTL	set	23
	global	_PWMCON1
_PWMCON1	set	22
	global	_PWMCON0
_PWMCON0	set	21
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
	global	_WPUB
_WPUB	set	8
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
	global	_RB4
_RB4	set	52
	global	_RB5
_RB5	set	53
	global	_RB6
_RB6	set	54
	global	_RB7
_RB7	set	55
	global	_TRISB6
_TRISB6	set	46
	global	_PWMD23H
_PWMD23H	set	158
	global	_PWMD2L
_PWMD2L	set	155
	global	_ADRESH
_ADRESH	set	153
	global	_ADRESL
_ADRESL	set	152
	global	_ADCON1
_ADCON1	set	150
	global	_ADCON0
_ADCON0	set	149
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
	global	_IOCA3
_IOCA3	set	1099
	global	_RA0
_RA0	set	1072
	global	_RA1
_RA1	set	1073
	global	_RA4
_RA4	set	1076
	global	_RA5
_RA5	set	1077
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
	file	"D389_SC8F083_SOP16.as"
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

_workStep:
       ds      1

psect	bssBANK0,class=BANK0,space=1,noexec
global __pbssBANK0
__pbssBANK0:
_KeyOldData:
       ds      2

_power_ad:
       ds      2

_showModeTime:
       ds      2

_count30s:
       ds      2

_time:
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

_cDuty:
       ds      1

_maxDuty:
       ds      1

_pwmFlag:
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

psect	dataBANK0,class=BANK0,space=1,noexec
global __pdataBANK0
__pdataBANK0:
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	60
_showNumGe:
       ds      1

psect	dataBANK0
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	59
_showNumShi:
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

_keyCount:
       ds      2

_count15s:
       ds      2

_lowBatTime:
       ds      2

	file	"D389_SC8F083_SOP16.as"
	line	#
; Initialize objects allocated to BANK0
	global __pidataBANK0
psect cinit,class=CODE,delta=2,merge=1
	fcall	__pidataBANK0+0		;fetch initializer
	movwf	__pdataBANK0+0&07fh		
	fcall	__pidataBANK0+1		;fetch initializer
	movwf	__pdataBANK0+1&07fh		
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
	movlw	low((__pbssBANK1)+02Bh)
	fcall	clear_ram0
; Clear objects allocated to BANK0
psect cinit,class=CODE,delta=2,merge=1
	movlw	low(__pbssBANK0)
	movwf	fsr
	movlw	low((__pbssBANK0)+025h)
	fcall	clear_ram0
; Clear objects allocated to COMMON
psect cinit,class=CODE,delta=2,merge=1
	clrf	((__pbssCOMMON)+0)&07Fh
	clrf	((__pbssCOMMON)+1)&07Fh
	clrf	((__pbssCOMMON)+2)&07Fh
	clrf	((__pbssCOMMON)+3)&07Fh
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
psect	cstackBANK1,class=BANK1,space=1,noexec
global __pcstackBANK1
__pcstackBANK1:
	global	workCtr@power_temp
workCtr@power_temp:	; 4 bytes @ 0x0
	ds	4
psect	cstackCOMMON,class=COMMON,space=1,noexec
global __pcstackCOMMON
__pcstackCOMMON:
?_ledShow:	; 1 bytes @ 0x0
?_SystemEnterSleep:	; 1 bytes @ 0x0
?_CheckTouchKey:	; 1 bytes @ 0x0
?_Init_System:	; 1 bytes @ 0x0
?_Refurbish_Sfr:	; 1 bytes @ 0x0
?_KeyServer:	; 1 bytes @ 0x0
?_Isr_Timer:	; 1 bytes @ 0x0
?_WorkSleep:	; 1 bytes @ 0x0
?_ledOpen:	; 1 bytes @ 0x0
?_showBatLed:	; 1 bytes @ 0x0
?_setBatStep:	; 1 bytes @ 0x0
?_showWork:	; 1 bytes @ 0x0
?_chrgCtr:	; 1 bytes @ 0x0
?_pwmInit:	; 1 bytes @ 0x0
?_pwmStop:	; 1 bytes @ 0x0
?_workCtr:	; 1 bytes @ 0x0
?_main:	; 1 bytes @ 0x0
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
??_ledShow:	; 1 bytes @ 0x2
??_Isr_Timer:	; 1 bytes @ 0x2
	ds	3
psect	cstackBANK0,class=BANK0,space=1,noexec
global __pcstackBANK0
__pcstackBANK0:
??_Init_System:	; 1 bytes @ 0x0
??_Refurbish_Sfr:	; 1 bytes @ 0x0
??_KeyServer:	; 1 bytes @ 0x0
?_ADC_Sample:	; 1 bytes @ 0x0
??_pwmInit:	; 1 bytes @ 0x0
??_pwmStop:	; 1 bytes @ 0x0
??_KeyIsIn:	; 1 bytes @ 0x0
??_KeyClearOne:	; 1 bytes @ 0x0
??_ClearResSum:	; 1 bytes @ 0x0
?_KeyHave:	; 1 bytes @ 0x0
??_CheckValidTime:	; 1 bytes @ 0x0
?___lbdiv:	; 1 bytes @ 0x0
?___lbmod:	; 1 bytes @ 0x0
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
	global	KeyHave@59
KeyHave@59:	; 2 bytes @ 0x0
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
??___lwdiv:	; 1 bytes @ 0x4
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
??_showBatLed:	; 1 bytes @ 0x5
??_showWork:	; 1 bytes @ 0x5
??_chrgCtr:	; 1 bytes @ 0x5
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
	ds	3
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
??_main:	; 1 bytes @ 0x27
;!
;!Data Sizes:
;!    Strings     0
;!    Constant    30
;!    Data        2
;!    BSS         84
;!    Persistent  1
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMMON           14      5      10
;!    BANK0            80     39      79
;!    BANK1            80      4      47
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
;!    _ledShow->_ledOpen
;!
;!Critical Paths under _main in BANK0
;!
;!    _workCtr->___fttol
;!    ___lwtoft->___ftpack
;!    ___fttol->___ftdiv
;!    ___ftdiv->___lwtoft
;!    _setBatStep->___lwdiv
;!    _showWork->___lbmod
;!    _showBatLed->___lbmod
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
;!    _main->_workCtr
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
;! (0) _main                                                 0     0      0   12724
;!                      _CheckTouchKey
;!                        _Init_System
;!                          _KeyServer
;!                      _Refurbish_Sfr
;!                          _WorkSleep
;!                            _chrgCtr
;!                         _setBatStep
;!                            _workCtr
;! ---------------------------------------------------------------------------------
;! (1) _workCtr                                              4     4      0    5865
;!                                              0 BANK1      4     4      0
;!                         _ADC_Sample
;!                            ___ftdiv
;!                            ___fttol
;!                           ___lwtoft
;!                            _pwmInit
;!                            _pwmStop
;! ---------------------------------------------------------------------------------
;! (2) _pwmStop                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _pwmInit                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) ___lwtoft                                             3     0      3    2044
;!                                              8 BANK0      3     0      3
;!                           ___ftpack
;! ---------------------------------------------------------------------------------
;! (2) ___fttol                                             13     9      4     436
;!                                             26 BANK0     13     9      4
;!                            ___ftdiv (ARG)
;!                           ___lwtoft (ARG)
;! ---------------------------------------------------------------------------------
;! (2) ___ftdiv                                             15     9      6    2504
;!                                             11 BANK0     15     9      6
;!                           ___ftpack
;!                           ___lwtoft (ARG)
;! ---------------------------------------------------------------------------------
;! (3) ___ftpack                                             8     3      5    1948
;!                                              0 BANK0      8     3      5
;! ---------------------------------------------------------------------------------
;! (2) _ADC_Sample                                          18    17      1     847
;!                                              0 BANK0     18    17      1
;! ---------------------------------------------------------------------------------
;! (1) _setBatStep                                           2     2      0     538
;!                                              7 BANK0      2     2      0
;!                            ___lwdiv
;! ---------------------------------------------------------------------------------
;! (2) ___lwdiv                                              7     3      4     501
;!                                              0 BANK0      7     3      4
;! ---------------------------------------------------------------------------------
;! (1) _chrgCtr                                              0     0      0    1466
;!                         _showBatLed
;!                           _showWork
;! ---------------------------------------------------------------------------------
;! (2) _showWork                                             0     0      0     733
;!                            ___lbdiv
;!                            ___lbmod
;! ---------------------------------------------------------------------------------
;! (2) _showBatLed                                           0     0      0     733
;!                            ___lbdiv
;!                            ___lbmod
;! ---------------------------------------------------------------------------------
;! (3) ___lbmod                                              5     4      1     362
;!                                              0 BANK0      5     4      1
;! ---------------------------------------------------------------------------------
;! (3) ___lbdiv                                              4     3      1     371
;!                                              0 BANK0      4     3      1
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
;! (1) _KeyServer                                            1     1      0       0
;!                                              0 BANK0      1     1      0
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
;! (5) _Isr_Timer                                            3     3      0     839
;!                                              2 COMMON     3     3      0
;!                            _ledShow
;! ---------------------------------------------------------------------------------
;! (6) _ledShow                                              0     0      0     839
;!                            _ledOpen
;! ---------------------------------------------------------------------------------
;! (7) _ledOpen                                              2     1      1     839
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
;!     _showBatLed
;!       ___lbdiv
;!       ___lbmod
;!     _showWork
;!       ___lbdiv
;!       ___lbmod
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
;!     _pwmInit
;!     _pwmStop
;!
;! _Isr_Timer (ROOT)
;!   _ledShow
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
;!BANK1               50      4      2F       6       58.8%
;!BITBANK1            50      0       0       5        0.0%
;!SFR1                 0      0       0       2        0.0%
;!BITSFR1              0      0       0       2        0.0%
;!BANK0               50     27      4F       4       98.8%
;!BITBANK0            50      0       0       3        0.0%
;!SFR0                 0      0       0       1        0.0%
;!BITSFR0              0      0       0       1        0.0%
;!COMMON               E      5       A       1       71.4%
;!BITCOMMON            E      0       1       0        7.1%
;!CODE                 0      0       0       0        0.0%
;!DATA                 0      0      88       9        0.0%
;!ABS                  0      0      88       8        0.0%
;!NULL                 0      0       0       0        0.0%
;!STACK                0      0       0       2        0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 893 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
;;		On exit  : 300/0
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
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	893
global __pmaintext
__pmaintext:	;psect for function _main
psect	maintext
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	893
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
;incstack = 0
	opt	stack 1
; Regs used in _main: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	895
	
l5079:	
;main.c: 896: firstLock = 1;
	fcall	_Init_System
	line	897
	
l5081:	
;main.c: 897: firstTime = 250;
	movlw	low(0FAh)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_firstTime)
	line	901
	
l5083:	
;main.c: 899: {
;main.c: 901: if(B_MainLoop)
	btfss	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	goto	u5481
	goto	u5480
u5481:
	goto	l5083
u5480:
	line	903
	
l5085:	
;main.c: 902: {
;main.c: 903: B_MainLoop = 0;
	bcf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	line	904
# 904 "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
clrwdt ;# 
psect	maintext
	line	905
	
l5087:	
;main.c: 905: CheckTouchKey();
	fcall	_CheckTouchKey
	line	906
	
l5089:	
;main.c: 906: chrgCtr();
	fcall	_chrgCtr
	line	907
	
l5091:	
;main.c: 907: Refurbish_Sfr();
	fcall	_Refurbish_Sfr
	line	908
	
l5093:	
;main.c: 908: KeyServer();
	fcall	_KeyServer
	line	909
	
l5095:	
;main.c: 909: workCtr();
	fcall	_workCtr
	line	910
	
l5097:	
;main.c: 910: setBatStep();
	fcall	_setBatStep
	line	911
	
l5099:	
;main.c: 911: if(firstTime == 0 && chrgFlag == 0 && workStep == 0 )
	movf	((_firstTime)),w
	btfss	status,2
	goto	u5491
	goto	u5490
u5491:
	goto	l5109
u5490:
	
l5101:	
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u5501
	goto	u5500
u5501:
	goto	l5109
u5500:
	
l5103:	
	movf	((_workStep)),w
	btfss	status,2
	goto	u5511
	goto	u5510
u5511:
	goto	l5109
u5510:
	line	913
	
l5105:	
;main.c: 912: {
;main.c: 913: showNumShi = 0;
	clrf	(_showNumShi)
	line	914
;main.c: 914: showNumGe = 0;
	clrf	(_showNumGe)
	line	915
	
l5107:	
;main.c: 915: WorkSleep();
	fcall	_WorkSleep
	line	916
;main.c: 916: }
	goto	l5083
	line	919
	
l5109:	
;main.c: 917: else
;main.c: 918: {
;main.c: 919: time = 0;
	clrf	(_time)
	clrf	(_time+1)
	goto	l5083
	global	start
	ljmp	start
	opt stack 0
	line	923
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_workCtr

;; *************** function _workCtr *****************
;; Defined at:
;;		line 787 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  power_temp      4    0[BANK1 ] volatile unsigned long 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 200/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       4       0
;;      Temps:          0       0       0       0
;;      Totals:         0       0       4       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_ADC_Sample
;;		___ftdiv
;;		___fttol
;;		___lwtoft
;;		_pwmInit
;;		_pwmStop
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1,local,class=CODE,delta=2,merge=1,group=0
	line	787
global __ptext1
__ptext1:	;psect for function _workCtr
psect	text1
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	787
	global	__size_of_workCtr
	__size_of_workCtr	equ	__end_of_workCtr-_workCtr
	
_workCtr:	
;incstack = 0
	opt	stack 2
; Regs used in _workCtr: [wreg+status,2+status,0+pclath+cstack]
	line	789
	
l4961:	
;main.c: 789: test_adc = ADC_Sample(31, 0);
	bcf	status, 5	;RP0=0, select bank0
	clrf	(ADC_Sample@adldo)
	movlw	low(01Fh)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	790
	
l4963:	
;main.c: 790: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u5261
	goto	u5260
u5261:
	goto	l4969
u5260:
	line	794
	
l4965:	
;main.c: 791: {
;main.c: 792: volatile unsigned long power_temp;
;main.c: 794: power_temp = (unsigned long)(((4096UL*1.2*1000))/adresult);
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
	bsf	status, 5	;RP0=1, select bank1
	movwf	(workCtr@power_temp+3)^080h	;volatile
	bcf	status, 5	;RP0=0, select bank0
	movf	(2+(?___fttol)),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(workCtr@power_temp+2)^080h	;volatile
	bcf	status, 5	;RP0=0, select bank0
	movf	(1+(?___fttol)),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(workCtr@power_temp+1)^080h	;volatile
	bcf	status, 5	;RP0=0, select bank0
	movf	(0+(?___fttol)),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(workCtr@power_temp)^080h	;volatile

	line	795
	
l4967:	
;main.c: 795: power_ad = (unsigned int)(power_temp);
	movf	(workCtr@power_temp+1)^080h,w	;volatile
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_power_ad+1)	;volatile
	bsf	status, 5	;RP0=1, select bank1
	movf	(workCtr@power_temp)^080h,w	;volatile
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_power_ad)	;volatile
	line	798
	
l4969:	
;main.c: 796: }
;main.c: 798: if(power_ad < 3000)
	movlw	0Bh
	subwf	(_power_ad+1),w	;volatile
	movlw	0B8h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5271
	goto	u5270
u5271:
	goto	l4977
u5270:
	line	800
	
l4971:	
;main.c: 799: {
;main.c: 800: if(++lowBatTime > 1000)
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
	goto	u5281
	goto	u5280
u5281:
	goto	l4979
u5280:
	line	802
	
l4973:	
;main.c: 801: {
;main.c: 802: lowBatTime = 0;
	clrf	(_lowBatTime)^080h
	clrf	(_lowBatTime+1)^080h
	line	803
	
l4975:	
;main.c: 803: lowBatLock = 1;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_lowBatLock)
	incf	(_lowBatLock),f
	line	804
;main.c: 804: modeStep = 0;
	clrf	(_modeStep)
	line	805
;main.c: 805: workStep = 0;
	clrf	(_workStep)
	line	806
;main.c: 806: powerFlag = 0;
	clrf	(_powerFlag)
	line	807
;main.c: 807: showWorkMinute = 0;
	clrf	(_showWorkMinute)
	line	808
;main.c: 808: count60s = 0;
	clrf	(_count60s)
	line	809
;main.c: 809: showBatStep = 0;
	clrf	(_showBatStep)
	goto	l4979
	line	814
	
l4977:	
;main.c: 812: else
;main.c: 813: {
;main.c: 814: lowBatTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_lowBatTime)^080h
	clrf	(_lowBatTime+1)^080h
	line	816
	
l4979:	
;main.c: 815: }
;main.c: 816: if(firstTime > 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_firstTime)),w
	btfsc	status,2
	goto	u5291
	goto	u5290
u5291:
	goto	l4983
u5290:
	line	818
	
l4981:	
;main.c: 817: {
;main.c: 818: firstTime--;
	decf	(_firstTime),f
	line	820
	
l4983:	
;main.c: 819: }
;main.c: 820: if(showModeTime > 0)
	movf	((_showModeTime)),w
iorwf	((_showModeTime+1)),w
	btfsc	status,2
	goto	u5301
	goto	u5300
u5301:
	goto	l4987
u5300:
	line	822
	
l4985:	
;main.c: 821: {
;main.c: 822: showModeTime--;
	movlw	01h
	subwf	(_showModeTime),f
	movlw	0
	skipc
	decf	(_showModeTime+1),f
	subwf	(_showModeTime+1),f
	line	824
	
l4987:	
;main.c: 823: }
;main.c: 824: if(++count1s >= 250)
	movlw	low(0FAh)
	incf	(_count1s),f
	subwf	((_count1s)),w
	skipc
	goto	u5311
	goto	u5310
u5311:
	goto	l4999
u5310:
	line	826
	
l4989:	
;main.c: 825: {
;main.c: 826: count1s = 0;
	clrf	(_count1s)
	line	827
	
l4991:	
;main.c: 827: if(++count60s >= 60)
	movlw	low(03Ch)
	incf	(_count60s),f
	subwf	((_count60s)),w
	skipc
	goto	u5321
	goto	u5320
u5321:
	goto	l4999
u5320:
	line	829
	
l4993:	
;main.c: 828: {
;main.c: 829: count60s = 0;
	clrf	(_count60s)
	line	830
	
l4995:	
;main.c: 830: if(showWorkMinute > 0)
	movf	((_showWorkMinute)),w
	btfsc	status,2
	goto	u5331
	goto	u5330
u5331:
	goto	l4999
u5330:
	line	832
	
l4997:	
;main.c: 831: {
;main.c: 832: showWorkMinute--;
	decf	(_showWorkMinute),f
	line	836
	
l4999:	
;main.c: 833: }
;main.c: 834: }
;main.c: 835: }
;main.c: 836: if(showWorkMinute == 0)
	movf	((_showWorkMinute)),w
	btfss	status,2
	goto	u5341
	goto	u5340
u5341:
	goto	l5003
u5340:
	line	838
	
l5001:	
;main.c: 837: {
;main.c: 838: modeStep = 0;
	clrf	(_modeStep)
	line	839
;main.c: 839: workStep = 0;
	clrf	(_workStep)
	line	840
;main.c: 840: powerFlag = 0;
	clrf	(_powerFlag)
	line	841
;main.c: 841: showWorkMinute = 0;
	clrf	(_showWorkMinute)
	line	842
;main.c: 842: count60s = 0;
	clrf	(_count60s)
	line	845
	
l5003:	
;main.c: 843: }
;main.c: 845: if(workStep > 1)
	movlw	low(02h)
	subwf	(_workStep),w
	skipc
	goto	u5351
	goto	u5350
u5351:
	goto	l5009
u5350:
	line	847
	
l5005:	
;main.c: 846: {
;main.c: 847: pwmInit();
	fcall	_pwmInit
	line	848
	
l5007:	
;main.c: 848: PWMD2L = cDuty;
	movf	(_cDuty),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(155)^080h	;volatile
	line	849
;main.c: 849: }
	goto	l5019
	line	850
	
l5009:	
;main.c: 850: else if(workStep == 1 && count1s < 175)
		decf	((_workStep)),w
	btfss	status,2
	goto	u5361
	goto	u5360
u5361:
	goto	l5017
u5360:
	
l5011:	
	movlw	low(0AFh)
	subwf	(_count1s),w
	skipnc
	goto	u5371
	goto	u5370
u5371:
	goto	l5017
u5370:
	goto	l5005
	line	857
	
l5017:	
;main.c: 855: else
;main.c: 856: {
;main.c: 857: pwmStop();
	fcall	_pwmStop
	line	860
	
l5019:	
;main.c: 858: }
;main.c: 860: if(workStep == 1)
		decf	((_workStep)),w
	btfss	status,2
	goto	u5381
	goto	u5380
u5381:
	goto	l5023
u5380:
	line	862
	
l5021:	
;main.c: 861: {
;main.c: 862: maxDuty = 70;
	movlw	low(046h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_maxDuty)
	line	863
;main.c: 863: }
	goto	l5037
	line	864
	
l5023:	
;main.c: 864: else if(workStep == 2)
		movlw	2
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u5391
	goto	u5390
u5391:
	goto	l5027
u5390:
	goto	l5021
	line	868
	
l5027:	
;main.c: 868: else if(workStep == 3)
		movlw	3
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u5401
	goto	u5400
u5401:
	goto	l5031
u5400:
	line	870
	
l5029:	
;main.c: 869: {
;main.c: 870: maxDuty = 85;
	movlw	low(055h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_maxDuty)
	line	871
;main.c: 871: }
	goto	l5037
	line	872
	
l5031:	
;main.c: 872: else if(workStep == 4)
		movlw	4
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u5411
	goto	u5410
u5411:
	goto	l5035
u5410:
	line	874
	
l5033:	
;main.c: 873: {
;main.c: 874: maxDuty = 100;
	movlw	low(064h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_maxDuty)
	line	875
;main.c: 875: }
	goto	l5037
	line	878
	
l5035:	
;main.c: 876: else
;main.c: 877: {
;main.c: 878: maxDuty = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_maxDuty)
	line	880
	
l5037:	
;main.c: 879: }
;main.c: 880: if(cDuty < maxDuty)
	movf	(_maxDuty),w
	subwf	(_cDuty),w
	skipnc
	goto	u5421
	goto	u5420
u5421:
	goto	l5041
u5420:
	line	882
	
l5039:	
;main.c: 881: {
;main.c: 882: cDuty++;
	incf	(_cDuty),f
	line	883
;main.c: 883: }
	goto	l1169
	line	886
	
l5041:	
;main.c: 884: else
;main.c: 885: {
;main.c: 886: cDuty = maxDuty;
	movf	(_maxDuty),w
	movwf	(_cDuty)
	line	888
	
l1169:	
	return
	opt stack 0
GLOBAL	__end_of_workCtr
	__end_of_workCtr:
	signat	_workCtr,89
	global	_pwmStop

;; *************** function _pwmStop *****************
;; Defined at:
;;		line 759 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		status,2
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
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text2,local,class=CODE,delta=2,merge=1,group=0
	line	759
global __ptext2
__ptext2:	;psect for function _pwmStop
psect	text2
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	759
	global	__size_of_pwmStop
	__size_of_pwmStop	equ	__end_of_pwmStop-_pwmStop
	
_pwmStop:	
;incstack = 0
	opt	stack 3
; Regs used in _pwmStop: [status,2]
	line	761
	
l4451:	
;main.c: 761: PWMD2L = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(155)^080h	;volatile
	line	762
	
l4453:	
;main.c: 762: PWMCON0 &= 0xFB;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(21)+(2/8),(2)&7	;volatile
	line	763
	
l4455:	
;main.c: 763: PORTA &= 0xFB;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(134)^080h+(2/8),(2)&7	;volatile
	line	764
;main.c: 764: pwmFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_pwmFlag)
	line	765
	
l1136:	
	return
	opt stack 0
GLOBAL	__end_of_pwmStop
	__end_of_pwmStop:
	signat	_pwmStop,89
	global	_pwmInit

;; *************** function _pwmInit *****************
;; Defined at:
;;		line 743 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text3,local,class=CODE,delta=2,merge=1,group=0
	line	743
global __ptext3
__ptext3:	;psect for function _pwmInit
psect	text3
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	743
	global	__size_of_pwmInit
	__size_of_pwmInit	equ	__end_of_pwmInit-_pwmInit
	
_pwmInit:	
;incstack = 0
	opt	stack 3
; Regs used in _pwmInit: [wreg+status,2+status,0]
	line	745
	
l4435:	
;main.c: 745: if(pwmFlag)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_pwmFlag)),w
	btfsc	status,2
	goto	u4341
	goto	u4340
u4341:
	goto	l4439
u4340:
	goto	l1133
	line	749
	
l4439:	
;main.c: 748: }
;main.c: 749: PWMTH = 0x00;
	clrf	(24)	;volatile
	line	750
	
l4441:	
;main.c: 750: PWMTL = 100;
	movlw	low(064h)
	movwf	(23)	;volatile
	line	751
	
l4443:	
;main.c: 751: PWMD23H = 0x00;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(158)^080h	;volatile
	line	752
;main.c: 752: PWMD2L = maxDuty;
	bcf	status, 5	;RP0=0, select bank0
	movf	(_maxDuty),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(155)^080h	;volatile
	line	753
;main.c: 753: PWMCON1 = 0xC0;
	movlw	low(0C0h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(22)	;volatile
	line	754
	
l4445:	
;main.c: 754: PWMCON2 = 0x00;
	clrf	(29)	;volatile
	line	755
	
l4447:	
;main.c: 755: PWMCON0 |= 0x24;
	movlw	low(024h)
	iorwf	(21),f	;volatile
	line	756
	
l4449:	
;main.c: 756: pwmFlag = 1;
	clrf	(_pwmFlag)
	incf	(_pwmFlag),f
	line	757
	
l1133:	
	return
	opt stack 0
GLOBAL	__end_of_pwmInit
	__end_of_pwmInit:
	signat	_pwmInit,89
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
psect	text4,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwtoft.c"
	line	28
global __ptext4
__ptext4:	;psect for function ___lwtoft
psect	text4
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwtoft.c"
	line	28
	global	__size_of___lwtoft
	__size_of___lwtoft	equ	__end_of___lwtoft-___lwtoft
	
___lwtoft:	
;incstack = 0
	opt	stack 2
; Regs used in ___lwtoft: [wreg+status,2+status,0+pclath+cstack]
	line	30
	
l4739:	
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
	
l1763:	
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
psect	text5,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\fttol.c"
	line	44
global __ptext5
__ptext5:	;psect for function ___fttol
psect	text5
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\fttol.c"
	line	44
	global	__size_of___fttol
	__size_of___fttol	equ	__end_of___fttol-___fttol
	
___fttol:	
;incstack = 0
	opt	stack 3
; Regs used in ___fttol: [wreg+status,2+status,0]
	line	49
	
l4673:	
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
	goto	u4701
	goto	u4700
u4701:
	goto	l4677
u4700:
	line	50
	
l4675:	
	clrf	(?___fttol)
	clrf	(?___fttol+1)
	clrf	(?___fttol+2)
	clrf	(?___fttol+3)
	goto	l1654
	line	51
	
l4677:	
	movf	(___fttol@f1),w
	movwf	((??___fttol+0)+0)
	movf	(___fttol@f1+1),w
	movwf	((??___fttol+0)+0+1)
	movf	(___fttol@f1+2),w
	movwf	((??___fttol+0)+0+2)
	movlw	017h
u4715:
	clrc
	rrf	(??___fttol+0)+2,f
	rrf	(??___fttol+0)+1,f
	rrf	(??___fttol+0)+0,f
u4710:
	addlw	-1
	skipz
	goto	u4715
	movf	0+(??___fttol+0)+0,w
	movwf	(___fttol@sign1)
	line	52
	
l4679:	
	bsf	(___fttol@f1)+(15/8),(15)&7
	line	53
	
l4681:	
	movlw	0FFh
	andwf	(___fttol@f1),f
	movlw	0FFh
	andwf	(___fttol@f1+1),f
	movlw	0
	andwf	(___fttol@f1+2),f
	line	54
	
l4683:	
	movf	(___fttol@f1),w
	movwf	(___fttol@lval)
	movf	(___fttol@f1+1),w
	movwf	((___fttol@lval))+1
	movf	(___fttol@f1+2),w
	movwf	((___fttol@lval))+2
	clrf	((___fttol@lval))+3
	line	55
	
l4685:	
	movlw	08Eh
	subwf	(___fttol@exp1),f
	line	56
	
l4687:	
	btfss	(___fttol@exp1),7
	goto	u4721
	goto	u4720
u4721:
	goto	l4697
u4720:
	line	57
	
l4689:	
	movf	(___fttol@exp1),w
	xorlw	80h
	addlw	-((-15)^80h)
	skipnc
	goto	u4731
	goto	u4730
u4731:
	goto	l4693
u4730:
	goto	l4675
	line	60
	
l4693:	
	clrc
	rrf	(___fttol@lval+3),f
	rrf	(___fttol@lval+2),f
	rrf	(___fttol@lval+1),f
	rrf	(___fttol@lval),f
	line	61
	
l4695:	
	incfsz	(___fttol@exp1),f
	goto	u4741
	goto	u4740
u4741:
	goto	l4693
u4740:
	goto	l4705
	line	63
	
l4697:	
	movlw	low(018h)
	subwf	(___fttol@exp1),w
	skipc
	goto	u4751
	goto	u4750
u4751:
	goto	l4703
u4750:
	goto	l4675
	line	66
	
l4701:	
	clrc
	rlf	(___fttol@lval),f
	rlf	(___fttol@lval+1),f
	rlf	(___fttol@lval+2),f
	rlf	(___fttol@lval+3),f
	line	67
	decf	(___fttol@exp1),f
	line	65
	
l4703:	
	movf	((___fttol@exp1)),w
	btfss	status,2
	goto	u4761
	goto	u4760
u4761:
	goto	l4701
u4760:
	line	70
	
l4705:	
	movf	((___fttol@sign1)),w
	btfsc	status,2
	goto	u4771
	goto	u4770
u4771:
	goto	l4709
u4770:
	line	71
	
l4707:	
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
	
l4709:	
	movf	(___fttol@lval+3),w
	movwf	(?___fttol+3)
	movf	(___fttol@lval+2),w
	movwf	(?___fttol+2)
	movf	(___fttol@lval+1),w
	movwf	(?___fttol+1)
	movf	(___fttol@lval),w
	movwf	(?___fttol)

	line	73
	
l1654:	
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
psect	text6,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\ftdiv.c"
	line	56
global __ptext6
__ptext6:	;psect for function ___ftdiv
psect	text6
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\ftdiv.c"
	line	56
	global	__size_of___ftdiv
	__size_of___ftdiv	equ	__end_of___ftdiv-___ftdiv
	
___ftdiv:	
;incstack = 0
	opt	stack 2
; Regs used in ___ftdiv: [wreg+status,2+status,0+pclath+cstack]
	line	63
	
l4633:	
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
	goto	u4661
	goto	u4660
u4661:
	goto	l4637
u4660:
	line	64
	
l4635:	
	clrf	(?___ftdiv)
	clrf	(?___ftdiv+1)
	clrf	(?___ftdiv+2)
	goto	l1618
	line	65
	
l4637:	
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
	goto	u4671
	goto	u4670
u4671:
	goto	l1619
u4670:
	line	66
	
l4639:	
	clrf	(?___ftdiv)
	clrf	(?___ftdiv+1)
	clrf	(?___ftdiv+2)
	goto	l1618
	
l1619:	
	line	67
	clrf	(___ftdiv@f3)
	clrf	(___ftdiv@f3+1)
	clrf	(___ftdiv@f3+2)
	line	68
	
l4641:	
	movlw	low(089h)
	addwf	(___ftdiv@sign),w
	movwf	(??___ftdiv+0)+0
	movf	0+(??___ftdiv+0)+0,w
	subwf	(___ftdiv@exp),f
	line	69
	
l4643:	
	movf	0+(___ftdiv@f1)+02h,w
	movwf	(___ftdiv@sign)
	line	70
	
l4645:	
	movf	0+(___ftdiv@f2)+02h,w
	xorwf	(___ftdiv@sign),f
	line	71
	
l4647:	
	movlw	low(080h)
	andwf	(___ftdiv@sign),f
	line	72
	
l4649:	
	bsf	(___ftdiv@f1)+(15/8),(15)&7
	line	73
	
l4651:	
	movlw	0FFh
	andwf	(___ftdiv@f1),f
	movlw	0FFh
	andwf	(___ftdiv@f1+1),f
	movlw	0
	andwf	(___ftdiv@f1+2),f
	line	74
	
l4653:	
	bsf	(___ftdiv@f2)+(15/8),(15)&7
	line	75
	
l4655:	
	movlw	0FFh
	andwf	(___ftdiv@f2),f
	movlw	0FFh
	andwf	(___ftdiv@f2+1),f
	movlw	0
	andwf	(___ftdiv@f2+2),f
	line	76
	
l4657:	
	movlw	low(018h)
	movwf	(___ftdiv@cntr)
	line	78
	
l4659:	
	clrc
	rlf	(___ftdiv@f3),f
	rlf	(___ftdiv@f3+1),f
	rlf	(___ftdiv@f3+2),f
	line	79
	movf	(___ftdiv@f2+2),w
	subwf	(___ftdiv@f1+2),w
	skipz
	goto	u4685
	movf	(___ftdiv@f2+1),w
	subwf	(___ftdiv@f1+1),w
	skipz
	goto	u4685
	movf	(___ftdiv@f2),w
	subwf	(___ftdiv@f1),w
u4685:
	skipc
	goto	u4681
	goto	u4680
u4681:
	goto	l4665
u4680:
	line	80
	
l4661:	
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
	
l4663:	
	bsf	(___ftdiv@f3)+(0/8),(0)&7
	line	83
	
l4665:	
	clrc
	rlf	(___ftdiv@f1),f
	rlf	(___ftdiv@f1+1),f
	rlf	(___ftdiv@f1+2),f
	line	84
	
l4667:	
	decfsz	(___ftdiv@cntr),f
	goto	u4691
	goto	u4690
u4691:
	goto	l4659
u4690:
	line	85
	
l4669:	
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
	
l1618:	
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
psect	text7,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\float.c"
	line	62
global __ptext7
__ptext7:	;psect for function ___ftpack
psect	text7
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\float.c"
	line	62
	global	__size_of___ftpack
	__size_of___ftpack	equ	__end_of___ftpack-___ftpack
	
___ftpack:	
;incstack = 0
	opt	stack 2
; Regs used in ___ftpack: [wreg+status,2+status,0]
	line	64
	
l4181:	
	movf	((___ftpack@exp)),w
	btfsc	status,2
	goto	u3901
	goto	u3900
u3901:
	goto	l1565
u3900:
	
l4183:	
	movf	(___ftpack@arg+2),w
	iorwf	(___ftpack@arg+1),w
	iorwf	(___ftpack@arg),w
	skipz
	goto	u3911
	goto	u3910
u3911:
	goto	l4187
u3910:
	
l1565:	
	line	65
	clrf	(?___ftpack)
	clrf	(?___ftpack+1)
	clrf	(?___ftpack+2)
	goto	l1566
	line	67
	
l4185:	
	incf	(___ftpack@exp),f
	line	68
	clrc
	rrf	(___ftpack@arg+2),f
	rrf	(___ftpack@arg+1),f
	rrf	(___ftpack@arg),f
	line	66
	
l4187:	
	movlw	low highword(0FE0000h)
	andwf	(___ftpack@arg+2),w
	btfss	status,2
	goto	u3921
	goto	u3920
u3921:
	goto	l4185
u3920:
	goto	l4191
	line	71
	
l4189:	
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
	
l4191:	
	movlw	low highword(0FF0000h)
	andwf	(___ftpack@arg+2),w
	btfss	status,2
	goto	u3931
	goto	u3930
u3931:
	goto	l4189
u3930:
	goto	l4195
	line	76
	
l4193:	
	decf	(___ftpack@exp),f
	line	77
	clrc
	rlf	(___ftpack@arg),f
	rlf	(___ftpack@arg+1),f
	rlf	(___ftpack@arg+2),f
	line	75
	
l4195:	
	btfsc	(___ftpack@arg+1),(15)&7
	goto	u3941
	goto	u3940
u3941:
	goto	l1577
u3940:
	
l4197:	
	movlw	low(02h)
	subwf	(___ftpack@exp),w
	skipnc
	goto	u3951
	goto	u3950
u3951:
	goto	l4193
u3950:
	
l1577:	
	line	79
	btfsc	(___ftpack@exp),(0)&7
	goto	u3961
	goto	u3960
u3961:
	goto	l1578
u3960:
	line	80
	
l4199:	
	bcf	(___ftpack@arg)+(15/8),(15)&7
	
l1578:	
	line	81
	clrc
	rrf	(___ftpack@exp),f
	line	82
	
l4201:	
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
	goto	u3971
	goto	u3970
u3971:
	goto	l1579
u3970:
	line	84
	
l4203:	
	bsf	(___ftpack@arg)+(23/8),(23)&7
	
l1579:	
	line	85
	line	86
	
l1566:	
	return
	opt stack 0
GLOBAL	__end_of___ftpack
	__end_of___ftpack:
	signat	___ftpack,12411
	global	_ADC_Sample

;; *************** function _ADC_Sample *****************
;; Defined at:
;;		line 313 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text8,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	313
global __ptext8
__ptext8:	;psect for function _ADC_Sample
psect	text8
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	313
	global	__size_of_ADC_Sample
	__size_of_ADC_Sample	equ	__end_of_ADC_Sample-_ADC_Sample
	
_ADC_Sample:	
;incstack = 0
	opt	stack 3
; Regs used in _ADC_Sample: [wreg+status,2+status,0]
;ADC_Sample@adch stored from wreg
	movwf	(ADC_Sample@adch)
	line	315
	
l4339:	
;main.c: 315: volatile unsigned long adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	316
	
l4341:	
;main.c: 316: volatile unsigned int admin = 0, admax = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	317
;main.c: 317: volatile unsigned int ad_temp = 0;
	clrf	(ADC_Sample@ad_temp)	;volatile
	clrf	(ADC_Sample@ad_temp+1)	;volatile
	line	319
	
l4343:	
;main.c: 319: if ((!LDO_EN) && (adldo & 0x04) )
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1202/8)^080h,(1202)&7	;volatile
	goto	u4151
	goto	u4150
u4151:
	goto	l4349
u4150:
	
l4345:	
	bcf	status, 5	;RP0=0, select bank0
	btfss	(ADC_Sample@adldo),(2)&7
	goto	u4161
	goto	u4160
u4161:
	goto	l4349
u4160:
	line	322
	
l4347:	
;main.c: 320: {
;main.c: 322: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	line	323
;main.c: 323: _delay((unsigned long)((100)*(8000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	66
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
movwf	((??_ADC_Sample+0)+0),f
	u5527:
decfsz	(??_ADC_Sample+0)+0,f
	goto	u5527
opt asmopt_pop

	line	324
;main.c: 324: }
	goto	l4351
	line	326
	
l4349:	
;main.c: 325: else
;main.c: 326: ADCON1 = adldo;
	bcf	status, 5	;RP0=0, select bank0
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	line	328
	
l4351:	
;main.c: 328: if(adch & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(ADC_Sample@adch),(4)&7
	goto	u4171
	goto	u4170
u4171:
	goto	l4357
u4170:
	line	330
	
l4353:	
;main.c: 329: {
;main.c: 330: CHS4 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1206/8)^080h,(1206)&7	;volatile
	line	331
	
l4355:	
;main.c: 331: adch &= 0x0f;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(ADC_Sample@adch),f
	line	333
	
l4357:	
	line	334
	
l4359:	
;main.c: 334: for (i = 0; i < 10; i++)
	clrf	(ADC_Sample@i)
	line	336
	
l4365:	
;main.c: 335: {
;main.c: 336: ADCON0 = (unsigned char)(0X41 | (adch << 2));
	movf	(ADC_Sample@adch),w
	movwf	(??_ADC_Sample+0)+0
	movlw	(02h)-1
u4185:
	clrc
	rlf	(??_ADC_Sample+0)+0,f
	addlw	-1
	skipz
	goto	u4185
	clrc
	rlf	(??_ADC_Sample+0)+0,w
	iorlw	041h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	337
# 337 "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
nop ;# 
	line	338
# 338 "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
nop ;# 
	line	339
# 339 "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
nop ;# 
	line	340
# 340 "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
nop ;# 
psect	text8
	line	341
	
l4367:	
;main.c: 341: GODONE = 1;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bsf	(1193/8)^080h,(1193)&7	;volatile
	line	343
	
l4369:	
;main.c: 343: unsigned char j = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(ADC_Sample@j)
	line	344
;main.c: 344: while (GODONE)
	goto	l1007
	
l1008:	
	line	346
;main.c: 345: {
;main.c: 346: _delay((unsigned long)((2)*(8000000/4000000.0)));
		opt asmopt_push
	opt asmopt_off
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	opt asmopt_pop

	line	348
;main.c: 348: if (0 == (--j))
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	decfsz	(ADC_Sample@j),f
	goto	u4191
	goto	u4190
u4191:
	goto	l1007
u4190:
	line	349
	
l4371:	
;main.c: 349: return 0;
	movlw	low(0)
	goto	l1010
	line	350
	
l1007:	
	line	344
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1193/8)^080h,(1193)&7	;volatile
	goto	u4201
	goto	u4200
u4201:
	goto	l1008
u4200:
	line	352
	
l4375:	
;main.c: 350: }
;main.c: 352: ad_temp = (unsigned int)((ADRESH << 4) + (ADRESL >> 4));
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
	
l4377:	
	bsf	status, 5	;RP0=1, select bank1
	swapf	(152)^080h,w	;volatile
	andlw	(0ffh shr 4) & 0ffh
	bcf	status, 5	;RP0=0, select bank0
	addwf	(ADC_Sample@ad_temp),f	;volatile
	skipnc
	incf	(ADC_Sample@ad_temp+1),f	;volatile
	line	354
	
l4379:	
;main.c: 354: if (0 == admax)
	movf	((ADC_Sample@admax)),w	;volatile
iorwf	((ADC_Sample@admax+1)),w	;volatile
	btfss	status,2
	goto	u4211
	goto	u4210
u4211:
	goto	l4383
u4210:
	line	356
	
l4381:	
;main.c: 355: {
;main.c: 356: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	line	357
;main.c: 357: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	358
;main.c: 358: }
	goto	l1013
	line	359
	
l4383:	
;main.c: 359: else if (ad_temp > admax)
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	subwf	(ADC_Sample@admax+1),w	;volatile
	skipz
	goto	u4225
	movf	(ADC_Sample@ad_temp),w	;volatile
	subwf	(ADC_Sample@admax),w	;volatile
u4225:
	skipnc
	goto	u4221
	goto	u4220
u4221:
	goto	l4387
u4220:
	line	360
	
l4385:	
;main.c: 360: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	goto	l1013
	line	361
	
l4387:	
;main.c: 361: else if (ad_temp < admin)
	movf	(ADC_Sample@admin+1),w	;volatile
	subwf	(ADC_Sample@ad_temp+1),w	;volatile
	skipz
	goto	u4235
	movf	(ADC_Sample@admin),w	;volatile
	subwf	(ADC_Sample@ad_temp),w	;volatile
u4235:
	skipnc
	goto	u4231
	goto	u4230
u4231:
	goto	l1013
u4230:
	line	362
	
l4389:	
;main.c: 362: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	364
	
l1013:	
;main.c: 364: adsum += ad_temp;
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
	goto	u4241
	addwf	(ADC_Sample@adsum+1),f	;volatile
u4241:
	movf	2+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u4242
	addwf	(ADC_Sample@adsum+2),f	;volatile
u4242:
	movf	3+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u4243
	addwf	(ADC_Sample@adsum+3),f	;volatile
u4243:

	line	334
	
l4391:	
	incf	(ADC_Sample@i),f
	
l4393:	
	movlw	low(0Ah)
	subwf	(ADC_Sample@i),w
	skipc
	goto	u4251
	goto	u4250
u4251:
	goto	l4365
u4250:
	line	366
	
l4395:	
;main.c: 365: }
;main.c: 366: adsum -= admax;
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
	goto	u4265
	goto	u4266
u4265:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u4266:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u4267
	goto	u4268
u4267:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u4268:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u4269
	goto	u4260
u4269:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u4260:

	line	367
;main.c: 367: if (adsum >= admin)
	movf	(ADC_Sample@admin),w	;volatile
	movwf	((??_ADC_Sample+0)+0)
	movf	(ADC_Sample@admin+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	clrf	((??_ADC_Sample+0)+0+2)
	clrf	((??_ADC_Sample+0)+0+3)
	movf	3+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+3),w	;volatile
	skipz
	goto	u4275
	movf	2+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+2),w	;volatile
	skipz
	goto	u4275
	movf	1+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+1),w	;volatile
	skipz
	goto	u4275
	movf	0+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum),w	;volatile
u4275:
	skipc
	goto	u4271
	goto	u4270
u4271:
	goto	l1017
u4270:
	line	368
	
l4397:	
;main.c: 368: adsum -= admin;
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
	goto	u4285
	goto	u4286
u4285:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u4286:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u4287
	goto	u4288
u4287:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u4288:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u4289
	goto	u4280
u4289:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u4280:

	goto	l4399
	line	369
	
l1017:	
	line	370
;main.c: 369: else
;main.c: 370: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	372
	
l4399:	
;main.c: 372: adresult = adsum >> 3;
	movf	(ADC_Sample@adsum),w	;volatile
	movwf	(??_ADC_Sample+0)+0
	movf	(ADC_Sample@adsum+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	movf	(ADC_Sample@adsum+2),w	;volatile
	movwf	((??_ADC_Sample+0)+0+2)
	movf	(ADC_Sample@adsum+3),w	;volatile
	movwf	((??_ADC_Sample+0)+0+3)
	movlw	03h
u4295:
	clrc
	rrf	(??_ADC_Sample+0)+3,f
	rrf	(??_ADC_Sample+0)+2,f
	rrf	(??_ADC_Sample+0)+1,f
	rrf	(??_ADC_Sample+0)+0,f
u4290:
	addlw	-1
	skipz
	goto	u4295
	movf	1+(??_ADC_Sample+0)+0,w
	movwf	(_adresult+1)	;volatile
	movf	0+(??_ADC_Sample+0)+0,w
	movwf	(_adresult)	;volatile
	line	374
	
l4401:	
;main.c: 374: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	375
	
l4403:	
;main.c: 375: admin = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	line	376
	
l4405:	
;main.c: 376: admax = 0;
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	377
	
l4407:	
;main.c: 377: return 0xA5;
	movlw	low(0A5h)
	line	379
	
l1010:	
	return
	opt stack 0
GLOBAL	__end_of_ADC_Sample
	__end_of_ADC_Sample:
	signat	_ADC_Sample,8313
	global	_setBatStep

;; *************** function _setBatStep *****************
;; Defined at:
;;		line 574 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
psect	text9,local,class=CODE,delta=2,merge=1,group=0
	line	574
global __ptext9
__ptext9:	;psect for function _setBatStep
psect	text9
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	574
	global	__size_of_setBatStep
	__size_of_setBatStep	equ	__end_of_setBatStep-_setBatStep
	
_setBatStep:	
;incstack = 0
	opt	stack 3
; Regs used in _setBatStep: [wreg+status,2+status,0+pclath+cstack]
	line	576
	
l4867:	
;main.c: 576: if(lowBatLock == 1)
		decf	((_lowBatLock)),w
	btfss	status,2
	goto	u5021
	goto	u5020
u5021:
	goto	l4871
u5020:
	line	578
	
l4869:	
;main.c: 577: {
;main.c: 578: showBatStep = 0;
	clrf	(_showBatStep)
	line	579
;main.c: 579: curBatStep = 0;
	clrf	(_curBatStep)
	line	580
;main.c: 580: }
	goto	l1109
	line	581
	
l4871:	
;main.c: 581: else if(power_ad < 3000)
	movlw	0Bh
	subwf	(_power_ad+1),w	;volatile
	movlw	0B8h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5031
	goto	u5030
u5031:
	goto	l4881
u5030:
	line	583
	
l4873:	
;main.c: 582: {
;main.c: 583: if(count1s == 0)
	movf	((_count1s)),w
	btfss	status,2
	goto	u5041
	goto	u5040
u5041:
	goto	l1089
u5040:
	line	585
	
l4875:	
;main.c: 584: {
;main.c: 585: if(showBatStep > 1)
	movlw	low(02h)
	subwf	(_showBatStep),w
	skipc
	goto	u5051
	goto	u5050
u5051:
	goto	l1090
u5050:
	line	587
	
l4877:	
;main.c: 586: {
;main.c: 587: if(chrgFlag == 0)
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u5061
	goto	u5060
u5061:
	goto	l1092
u5060:
	line	588
	
l4879:	
;main.c: 588: showBatStep--;
	decf	(_showBatStep),f
	goto	l1092
	line	590
	
l1090:	
	line	592
;main.c: 590: else
;main.c: 591: {
;main.c: 592: showBatStep = 1;
	clrf	(_showBatStep)
	incf	(_showBatStep),f
	line	593
	
l1092:	
	line	594
;main.c: 593: }
;main.c: 594: curBatStep = 1;
	clrf	(_curBatStep)
	incf	(_curBatStep),f
	line	595
	
l1089:	
	line	596
;main.c: 595: }
;main.c: 596: curBatStep = 1;
	clrf	(_curBatStep)
	incf	(_curBatStep),f
	line	597
;main.c: 597: }
	goto	l1109
	line	600
	
l4881:	
;main.c: 598: else
;main.c: 599: {
;main.c: 600: if(power_ad < 3600)
	movlw	0Eh
	subwf	(_power_ad+1),w	;volatile
	movlw	010h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5071
	goto	u5070
u5071:
	goto	l4885
u5070:
	line	602
	
l4883:	
;main.c: 601: {
;main.c: 602: curBatStep = (power_ad - 3000)/30;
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
	line	603
;main.c: 603: }
	goto	l4887
	line	606
	
l4885:	
;main.c: 604: else
;main.c: 605: {
;main.c: 606: curBatStep = 20 + ((power_ad - 3600)/6);
	movlw	06h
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
	line	608
	
l4887:	
;main.c: 607: }
;main.c: 608: if(curBatStep > 99)
	movlw	low(064h)
	subwf	(_curBatStep),w
	skipc
	goto	u5081
	goto	u5080
u5081:
	goto	l4891
u5080:
	line	610
	
l4889:	
;main.c: 609: {
;main.c: 610: curBatStep = 99;
	movlw	low(063h)
	movwf	(_curBatStep)
	line	613
	
l4891:	
;main.c: 611: }
;main.c: 613: if(chrgFlag)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u5091
	goto	u5090
u5091:
	goto	l4917
u5090:
	line	615
	
l4893:	
;main.c: 614: {
;main.c: 615: if(chrgFullFlag && showBatStep < 99)
	movf	((_chrgFullFlag)),w
	btfsc	status,2
	goto	u5101
	goto	u5100
u5101:
	goto	l4903
u5100:
	
l4895:	
	movlw	low(063h)
	subwf	(_showBatStep),w
	skipnc
	goto	u5111
	goto	u5110
u5111:
	goto	l4903
u5110:
	line	617
	
l4897:	
;main.c: 616: {
;main.c: 617: if(++count15s >= 7500)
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
	goto	u5121
	goto	u5120
u5121:
	goto	l4905
u5120:
	line	619
	
l4899:	
;main.c: 618: {
;main.c: 619: count15s = 0;
	clrf	(_count15s)^080h
	clrf	(_count15s+1)^080h
	line	620
	
l4901:	
;main.c: 620: showBatStep++;
	incf	(_showBatStep),f
	goto	l4905
	line	625
	
l4903:	
;main.c: 623: else
;main.c: 624: {
;main.c: 625: count15s = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_count15s)^080h
	clrf	(_count15s+1)^080h
	line	627
	
l4905:	
;main.c: 626: }
;main.c: 627: if(curBatStep > showBatStep)
	bcf	status, 5	;RP0=0, select bank0
	movf	(_curBatStep),w
	subwf	(_showBatStep),w
	skipnc
	goto	u5131
	goto	u5130
u5131:
	goto	l4915
u5130:
	line	629
	
l4907:	
;main.c: 628: {
;main.c: 629: if(++count30s >= 7500 && showBatStep < 99)
	incf	(_count30s),f
	skipnz
	incf	(_count30s+1),f
	movlw	01Dh
	subwf	((_count30s+1)),w
	movlw	04Ch
	skipnz
	subwf	((_count30s)),w
	skipc
	goto	u5141
	goto	u5140
u5141:
	goto	l1093
u5140:
	
l4909:	
	movlw	low(063h)
	subwf	(_showBatStep),w
	skipnc
	goto	u5151
	goto	u5150
u5151:
	goto	l1093
u5150:
	line	631
	
l4911:	
;main.c: 630: {
;main.c: 631: count30s = 0;
	clrf	(_count30s)
	clrf	(_count30s+1)
	line	632
	
l4913:	
;main.c: 632: showBatStep++;
	incf	(_showBatStep),f
	goto	l1109
	line	638
	
l4915:	
;main.c: 636: else
;main.c: 637: {
;main.c: 638: count30s = 0;
	clrf	(_count30s)
	clrf	(_count30s+1)
	goto	l1109
	line	643
	
l4917:	
;main.c: 641: else
;main.c: 642: {
;main.c: 643: unsigned int tempSubBatTime = 6000;
	movlw	070h
	movwf	(setBatStep@tempSubBatTime)
	movlw	017h
	movwf	((setBatStep@tempSubBatTime))+1
	line	644
;main.c: 644: if(showBatStep < 40)
	movlw	low(028h)
	subwf	(_showBatStep),w
	skipnc
	goto	u5161
	goto	u5160
u5161:
	goto	l1105
u5160:
	line	646
	
l4919:	
;main.c: 645: {
;main.c: 646: tempSubBatTime = 4000;
	movlw	0A0h
	movwf	(setBatStep@tempSubBatTime)
	movlw	0Fh
	movwf	((setBatStep@tempSubBatTime))+1
	line	647
	
l1105:	
	line	648
;main.c: 647: }
;main.c: 648: if(curBatStep < showBatStep && showBatStep > 1)
	movf	(_showBatStep),w
	subwf	(_curBatStep),w
	skipnc
	goto	u5171
	goto	u5170
u5171:
	goto	l4915
u5170:
	
l4921:	
	movlw	low(02h)
	subwf	(_showBatStep),w
	skipc
	goto	u5181
	goto	u5180
u5181:
	goto	l4915
u5180:
	line	650
	
l4923:	
;main.c: 649: {
;main.c: 650: if(++count30s >= tempSubBatTime && showBatStep > 1)
	incf	(_count30s),f
	skipnz
	incf	(_count30s+1),f
	movf	(setBatStep@tempSubBatTime+1),w
	subwf	((_count30s+1)),w
	skipz
	goto	u5195
	movf	(setBatStep@tempSubBatTime),w
	subwf	((_count30s)),w
u5195:
	skipc
	goto	u5191
	goto	u5190
u5191:
	goto	l1093
u5190:
	
l4925:	
	movlw	low(02h)
	subwf	(_showBatStep),w
	skipc
	goto	u5201
	goto	u5200
u5201:
	goto	l1093
u5200:
	line	652
	
l4927:	
;main.c: 651: {
;main.c: 652: count30s = 0;
	clrf	(_count30s)
	clrf	(_count30s+1)
	line	653
	
l4929:	
;main.c: 653: showBatStep--;
	decf	(_showBatStep),f
	goto	l1109
	line	662
	
l1093:	
	line	663
	
l1109:	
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
	
l4713:	
	clrf	(___lwdiv@quotient)
	clrf	(___lwdiv@quotient+1)
	line	15
	
l4715:	
	movf	((___lwdiv@divisor)),w
iorwf	((___lwdiv@divisor+1)),w
	btfsc	status,2
	goto	u4781
	goto	u4780
u4781:
	goto	l4735
u4780:
	line	16
	
l4717:	
	clrf	(___lwdiv@counter)
	incf	(___lwdiv@counter),f
	line	17
	goto	l4721
	line	18
	
l4719:	
	clrc
	rlf	(___lwdiv@divisor),f
	rlf	(___lwdiv@divisor+1),f
	line	19
	incf	(___lwdiv@counter),f
	line	17
	
l4721:	
	btfss	(___lwdiv@divisor+1),(15)&7
	goto	u4791
	goto	u4790
u4791:
	goto	l4719
u4790:
	line	22
	
l4723:	
	clrc
	rlf	(___lwdiv@quotient),f
	rlf	(___lwdiv@quotient+1),f
	line	23
	
l4725:	
	movf	(___lwdiv@divisor+1),w
	subwf	(___lwdiv@dividend+1),w
	skipz
	goto	u4805
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),w
u4805:
	skipc
	goto	u4801
	goto	u4800
u4801:
	goto	l4731
u4800:
	line	24
	
l4727:	
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),f
	movf	(___lwdiv@divisor+1),w
	skipc
	decf	(___lwdiv@dividend+1),f
	subwf	(___lwdiv@dividend+1),f
	line	25
	
l4729:	
	bsf	(___lwdiv@quotient)+(0/8),(0)&7
	line	27
	
l4731:	
	clrc
	rrf	(___lwdiv@divisor+1),f
	rrf	(___lwdiv@divisor),f
	line	28
	
l4733:	
	decfsz	(___lwdiv@counter),f
	goto	u4811
	goto	u4810
u4811:
	goto	l4723
u4810:
	line	30
	
l4735:	
	movf	(___lwdiv@quotient+1),w
	movwf	(?___lwdiv+1)
	movf	(___lwdiv@quotient),w
	movwf	(?___lwdiv)
	line	31
	
l1748:	
	return
	opt stack 0
GLOBAL	__end_of___lwdiv
	__end_of___lwdiv:
	signat	___lwdiv,8314
	global	_chrgCtr

;; *************** function _chrgCtr *****************
;; Defined at:
;;		line 693 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_showBatLed
;;		_showWork
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text11,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	693
global __ptext11
__ptext11:	;psect for function _chrgCtr
psect	text11
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	693
	global	__size_of_chrgCtr
	__size_of_chrgCtr	equ	__end_of_chrgCtr-_chrgCtr
	
_chrgCtr:	
;incstack = 0
	opt	stack 2
; Regs used in _chrgCtr: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	695
	
l4933:	
;main.c: 695: if(PORTA & 0x08)
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	btfss	(134)^080h,(3)&7	;volatile
	goto	u5211
	goto	u5210
u5211:
	goto	l4951
u5210:
	line	697
	
l4935:	
;main.c: 698: firstLock = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgFlag)
	incf	(_chrgFlag),f
	line	699
	
l4937:	
;main.c: 699: lowBatLock = 0;
	clrf	(_lowBatLock)
	line	700
;main.c: 700: modeStep = 0;
	clrf	(_modeStep)
	line	701
;main.c: 701: workStep = 0;
	clrf	(_workStep)
	line	702
;main.c: 702: powerFlag = 0;
	clrf	(_powerFlag)
	line	703
;main.c: 703: showWorkMinute = 0;
	clrf	(_showWorkMinute)
	line	704
;main.c: 704: count60s = 0;
	clrf	(_count60s)
	line	705
	
l4939:	
;main.c: 705: showBatLed();
	fcall	_showBatLed
	line	706
	
l4941:	
;main.c: 706: if(PORTB & 0x01)
	btfss	(6),(0)&7	;volatile
	goto	u5221
	goto	u5220
u5221:
	goto	l4949
u5220:
	line	708
	
l4943:	
;main.c: 707: {
;main.c: 708: if(++chrgFullTime > 200)
	movlw	low(0C9h)
	incf	(_chrgFullTime),f
	subwf	((_chrgFullTime)),w
	skipc
	goto	u5231
	goto	u5230
u5231:
	goto	l1129
u5230:
	line	710
	
l4945:	
;main.c: 709: {
;main.c: 710: chrgFullTime = 0;
	clrf	(_chrgFullTime)
	line	711
	
l4947:	
;main.c: 711: chrgFullFlag = 1;
	clrf	(_chrgFullFlag)
	incf	(_chrgFullFlag),f
	goto	l1129
	line	716
	
l4949:	
;main.c: 714: else
;main.c: 715: {
;main.c: 716: chrgFullTime = 0;
	clrf	(_chrgFullTime)
	goto	l1129
	line	722
	
l4951:	
;main.c: 720: else
;main.c: 721: {
;main.c: 722: chrgFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgFlag)
	line	723
;main.c: 723: chrgFullTime = 0;
	clrf	(_chrgFullTime)
	line	724
;main.c: 724: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	line	726
	
l4953:	
;main.c: 726: if(firstTime == 0)
	movf	((_firstTime)),w
	btfss	status,2
	goto	u5241
	goto	u5240
u5241:
	goto	l4957
u5240:
	line	728
	
l4955:	
;main.c: 727: {
;main.c: 728: showWork();
	fcall	_showWork
	line	729
;main.c: 729: }
	goto	l1129
	line	732
	
l4957:	
;main.c: 730: else
;main.c: 731: {
;main.c: 732: if(showBatStep < curBatStep)
	movf	(_curBatStep),w
	subwf	(_showBatStep),w
	skipnc
	goto	u5251
	goto	u5250
u5251:
	goto	l1128
u5250:
	line	734
	
l4959:	
;main.c: 733: {
;main.c: 734: showBatStep = curBatStep;
	movf	(_curBatStep),w
	movwf	(_showBatStep)
	line	735
	
l1128:	
	line	736
;main.c: 735: }
;main.c: 736: showNumShi = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumShi)
	line	737
;main.c: 737: showNumGe = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumGe)
	line	740
	
l1129:	
	return
	opt stack 0
GLOBAL	__end_of_chrgCtr
	__end_of_chrgCtr:
	signat	_chrgCtr,89
	global	_showWork

;; *************** function _showWork *****************
;; Defined at:
;;		line 666 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
;; Hardware stack levels required when called:    4
;; This function calls:
;;		___lbdiv
;;		___lbmod
;; This function is called by:
;;		_chrgCtr
;; This function uses a non-reentrant model
;;
psect	text12,local,class=CODE,delta=2,merge=1,group=0
	line	666
global __ptext12
__ptext12:	;psect for function _showWork
psect	text12
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	666
	global	__size_of_showWork
	__size_of_showWork	equ	__end_of_showWork-_showWork
	
_showWork:	
;incstack = 0
	opt	stack 2
; Regs used in _showWork: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	668
	
l4417:	
;main.c: 668: if(powerFlag == 1)
		decf	((_powerFlag)),w
	btfss	status,2
	goto	u4311
	goto	u4310
u4311:
	goto	l4423
u4310:
	line	670
	
l4419:	
;main.c: 669: {
;main.c: 670: showNumShi = numArray[10];
	movlw	low((((_numArray+0Ah)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumShi)
	line	671
	
l4421:	
;main.c: 671: showNumGe = numArray[workStep];
	movf	(_workStep),w
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumGe)
	line	672
;main.c: 672: }
	goto	l1118
	line	673
	
l4423:	
;main.c: 673: else if(powerFlag == 2)
		movlw	2
	xorwf	((_powerFlag)),w
	btfss	status,2
	goto	u4321
	goto	u4320
u4321:
	goto	l4433
u4320:
	line	675
	
l4425:	
;main.c: 674: {
;main.c: 675: if(showModeTime > 0)
	movf	((_showModeTime)),w
iorwf	((_showModeTime+1)),w
	btfsc	status,2
	goto	u4331
	goto	u4330
u4331:
	goto	l4431
u4330:
	line	677
	
l4427:	
;main.c: 676: {
;main.c: 677: showNumShi = numArray[11];
	movlw	low((((_numArray+0Bh)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumShi)
	line	678
	
l4429:	
;main.c: 678: showNumGe = numArray[modeStep];
	movf	(_modeStep),w
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumGe)
	line	679
;main.c: 679: }
	goto	l1118
	line	682
	
l4431:	
;main.c: 680: else
;main.c: 681: {
;main.c: 682: showNumShi = numArray[showWorkMinute/10];
	movlw	low(0Ah)
	movwf	(___lbdiv@divisor)
	movf	(_showWorkMinute),w
	fcall	___lbdiv
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumShi)
	line	683
;main.c: 683: showNumGe = numArray[showWorkMinute%10];
	movlw	low(0Ah)
	movwf	(___lbmod@divisor)
	movf	(_showWorkMinute),w
	fcall	___lbmod
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumGe)
	goto	l1118
	line	688
	
l4433:	
;main.c: 686: else
;main.c: 687: {
;main.c: 688: showNumShi = 0;
	clrf	(_showNumShi)
	line	689
;main.c: 689: showNumGe = 0;
	clrf	(_showNumGe)
	line	691
	
l1118:	
	return
	opt stack 0
GLOBAL	__end_of_showWork
	__end_of_showWork:
	signat	_showWork,89
	global	_showBatLed

;; *************** function _showBatLed *****************
;; Defined at:
;;		line 560 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
;; Hardware stack levels required when called:    4
;; This function calls:
;;		___lbdiv
;;		___lbmod
;; This function is called by:
;;		_chrgCtr
;; This function uses a non-reentrant model
;;
psect	text13,local,class=CODE,delta=2,merge=1,group=0
	line	560
global __ptext13
__ptext13:	;psect for function _showBatLed
psect	text13
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	560
	global	__size_of_showBatLed
	__size_of_showBatLed	equ	__end_of_showBatLed-_showBatLed
	
_showBatLed:	
;incstack = 0
	opt	stack 2
; Regs used in _showBatLed: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	562
	
l4411:	
;main.c: 562: if(showBatStep >= 99)
	movlw	low(063h)
	subwf	(_showBatStep),w
	skipc
	goto	u4301
	goto	u4300
u4301:
	goto	l4415
u4300:
	line	564
	
l4413:	
;main.c: 563: {
;main.c: 564: showNumShi = numArray[9];
	movlw	low((((_numArray+09h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumShi)
	line	565
;main.c: 565: showNumGe = numArray[9];
	movlw	low((((_numArray+09h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumGe)
	line	566
;main.c: 566: }
	goto	l1083
	line	569
	
l4415:	
;main.c: 567: else
;main.c: 568: {
;main.c: 569: showNumShi = numArray[showBatStep/10];
	movlw	low(0Ah)
	movwf	(___lbdiv@divisor)
	movf	(_showBatStep),w
	fcall	___lbdiv
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumShi)
	line	570
;main.c: 570: showNumGe = numArray[showBatStep%10];
	movlw	low(0Ah)
	movwf	(___lbmod@divisor)
	movf	(_showBatStep),w
	fcall	___lbmod
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumGe)
	line	572
	
l1083:	
	return
	opt stack 0
GLOBAL	__end_of_showBatLed
	__end_of_showBatLed:
	signat	_showBatLed,89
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
;;		_showBatLed
;;		_showWork
;; This function uses a non-reentrant model
;;
psect	text14,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbmod.c"
	line	4
global __ptext14
__ptext14:	;psect for function ___lbmod
psect	text14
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
	
l4229:	
	movlw	low(08h)
	movwf	(___lbmod@counter)
	line	10
	
l4231:	
	clrf	(___lbmod@rem)
	line	12
	
l4233:	
	movf	(___lbmod@dividend),w
	movwf	(??___lbmod+0)+0
	movlw	07h
u4025:
	clrc
	rrf	(??___lbmod+0)+0,f
	addlw	-1
	skipz
	goto	u4025
	clrc
	rlf	(___lbmod@rem),w
	iorwf	0+(??___lbmod+0)+0,w
	movwf	(___lbmod@rem)
	line	13
	
l4235:	
	clrc
	rlf	(___lbmod@dividend),f
	line	14
	
l4237:	
	movf	(___lbmod@divisor),w
	subwf	(___lbmod@rem),w
	skipc
	goto	u4031
	goto	u4030
u4031:
	goto	l4241
u4030:
	line	15
	
l4239:	
	movf	(___lbmod@divisor),w
	subwf	(___lbmod@rem),f
	line	16
	
l4241:	
	decfsz	(___lbmod@counter),f
	goto	u4041
	goto	u4040
u4041:
	goto	l4233
u4040:
	line	17
	
l4243:	
	movf	(___lbmod@rem),w
	line	18
	
l1680:	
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
;;		_showBatLed
;;		_showWork
;; This function uses a non-reentrant model
;;
psect	text15,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbdiv.c"
	line	4
global __ptext15
__ptext15:	;psect for function ___lbdiv
psect	text15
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
	
l4205:	
	clrf	(___lbdiv@quotient)
	line	10
	
l4207:	
	movf	((___lbdiv@divisor)),w
	btfsc	status,2
	goto	u3981
	goto	u3980
u3981:
	goto	l4225
u3980:
	line	11
	
l4209:	
	clrf	(___lbdiv@counter)
	incf	(___lbdiv@counter),f
	line	12
	goto	l4213
	
l1669:	
	line	13
	clrc
	rlf	(___lbdiv@divisor),f
	line	14
	
l4211:	
	incf	(___lbdiv@counter),f
	line	12
	
l4213:	
	btfss	(___lbdiv@divisor),(7)&7
	goto	u3991
	goto	u3990
u3991:
	goto	l1669
u3990:
	line	16
	
l1671:	
	line	17
	clrc
	rlf	(___lbdiv@quotient),f
	line	18
	
l4215:	
	movf	(___lbdiv@divisor),w
	subwf	(___lbdiv@dividend),w
	skipc
	goto	u4001
	goto	u4000
u4001:
	goto	l4221
u4000:
	line	19
	
l4217:	
	movf	(___lbdiv@divisor),w
	subwf	(___lbdiv@dividend),f
	line	20
	
l4219:	
	bsf	(___lbdiv@quotient)+(0/8),(0)&7
	line	22
	
l4221:	
	clrc
	rrf	(___lbdiv@divisor),f
	line	23
	
l4223:	
	decfsz	(___lbdiv@counter),f
	goto	u4011
	goto	u4010
u4011:
	goto	l1671
u4010:
	line	25
	
l4225:	
	movf	(___lbdiv@quotient),w
	line	26
	
l1674:	
	return
	opt stack 0
GLOBAL	__end_of___lbdiv
	__end_of___lbdiv:
	signat	___lbdiv,8313
	global	_WorkSleep

;; *************** function _WorkSleep *****************
;; Defined at:
;;		line 235 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
;;		On exit  : 200/0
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
psect	text16,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	235
global __ptext16
__ptext16:	;psect for function _WorkSleep
psect	text16
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	235
	global	__size_of_WorkSleep
	__size_of_WorkSleep	equ	__end_of_WorkSleep-_WorkSleep
	
_WorkSleep:	
;incstack = 0
	opt	stack 1
; Regs used in _WorkSleep: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	240
	
l4829:	
;main.c: 240: if(B_OnOff)time = 0;
	btfss	(_B_OnOff/8),(_B_OnOff)&7	;volatile
	goto	u4991
	goto	u4990
u4991:
	goto	l4833
u4990:
	
l4831:	
	clrf	(_time)
	clrf	(_time+1)
	line	242
	
l4833:	
;main.c: 242: if(++time >= 1000)
	incf	(_time),f
	skipnz
	incf	(_time+1),f
	movlw	03h
	subwf	((_time+1)),w
	movlw	0E8h
	skipnz
	subwf	((_time)),w
	skipc
	goto	u5001
	goto	u5000
u5001:
	goto	l999
u5000:
	line	244
	
l4835:	
;main.c: 243: {
;main.c: 244: time = 0;
	clrf	(_time)
	clrf	(_time+1)
	line	245
;main.c: 245: INTCON = 0;
	clrf	(11)	;volatile
	line	246
;main.c: 246: PIE1 = 0;
	clrf	(14)	;volatile
	line	247
;main.c: 247: PIE2 = 0;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(272)^0100h	;volatile
	line	248
;main.c: 248: PIR1 = 0;
	bcf	status, 6	;RP1=0, select bank0
	clrf	(13)	;volatile
	line	249
;main.c: 249: PIR2 = 0;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(271)^0100h	;volatile
	line	250
;main.c: 250: T2CON = 0;
	bcf	status, 6	;RP1=0, select bank0
	clrf	(19)	;volatile
	line	251
;main.c: 251: ADCON1 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(150)^080h	;volatile
	line	254
;main.c: 254: ADCON0 = 0;
	clrf	(149)^080h	;volatile
	line	257
	
l4837:	
;main.c: 257: TRISA = 0x08;
	movlw	low(08h)
	movwf	(133)^080h	;volatile
	line	258
	
l4839:	
;main.c: 258: PORTA = 0x03;
	movlw	low(03h)
	movwf	(134)^080h	;volatile
	line	259
	
l4841:	
;main.c: 259: TRISB = 0x0F;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	260
	
l4843:	
;main.c: 260: PORTB = 0;
	clrf	(6)	;volatile
	line	264
	
l4845:	
;main.c: 264: RAIF = 0;
	bcf	(107/8),(107)&7	;volatile
	line	265
	
l4847:	
;main.c: 265: RAIE = 1;
	bsf	(115/8),(115)&7	;volatile
	line	266
	
l4849:	
;main.c: 266: IOCA3= 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1099/8)^080h,(1099)&7	;volatile
	line	267
;main.c: 267: PORTA;
	movf	(134)^080h,w	;volatile
	line	279
	
l4851:	
;main.c: 279: SystemEnterSleep();
	fcall	_SystemEnterSleep
	line	280
	
l4853:	
;main.c: 280: if(RAIF)
	btfss	(107/8),(107)&7	;volatile
	goto	u5011
	goto	u5010
u5011:
	goto	l4859
u5010:
	line	282
	
l4855:	
;main.c: 281: {
;main.c: 282: RAIF = 0;
	bcf	(107/8),(107)&7	;volatile
	line	283
	
l4857:	
;main.c: 283: PORTA;
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w	;volatile
	line	286
	
l4859:	
;main.c: 284: }
;main.c: 286: Refurbish_Sfr();
	fcall	_Refurbish_Sfr
	line	287
	
l4861:	
;main.c: 287: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	288
	
l4863:	
;main.c: 288: ADON = 1;
	bsf	(1192/8)^080h,(1192)&7	;volatile
	line	289
	
l4865:	
;main.c: 289: ADCON1 = 0x00;
	clrf	(150)^080h	;volatile
	line	292
	
l999:	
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
psect	text17,local,class=CODE,delta=2,merge=1,group=1
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
global __ptext17
__ptext17:	;psect for function _SystemEnterSleep
psect	text17
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_SystemEnterSleep
	__size_of_SystemEnterSleep	equ	__end_of_SystemEnterSleep-_SystemEnterSleep
	
_SystemEnterSleep:	
;incstack = 0
	opt	stack 1
; Regs used in _SystemEnterSleep: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	
l4253:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text17
	
l1390:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text17
	
l4255:	
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	clrf	(129)^080h	;volatile
	
l4257:	
	movlw	low(07h)
	bcf	status, 5	;RP0=0, select bank0
	iorwf	(1),f	;volatile
	
l4259:	
	bsf	(1)+(3/8),(3)&7	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text17
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\TouchKeyConst.h"
	line	5
	
l4261:	
	movlw	low(0Ah)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(1)	;volatile
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text17
	
l4263:	
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	clrf	(273)^0100h	;volatile
	
l4265:	
	clrf	(275)^0100h	;volatile
	
l4267:	
	movlw	low(02h)
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
sleep ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text17
	
l4269:	
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	
l4271:	
	movlw	low(079h)
	bsf	status, 6	;RP1=1, select bank2
	movwf	(275)^0100h	;volatile
	
l4273:	
	fcall	_ClearResSum
	
l4275:	
	bsf	(_b_ksleep/8),(_b_ksleep)&7	;volatile
	
l4277:	
	fcall	_GetTouchKeyValue
	
l4279:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(SystemEnterSleep@91)
	
l4281:	
	clrf	(SystemEnterSleep@92)
	incf	(SystemEnterSleep@92),f
	clrf	(SystemEnterSleep@92+1)
	
l4283:	
	btfsc	(88/8),(88)&7	;volatile
	goto	u4061
	goto	u4060
u4061:
	goto	l4289
u4060:
	
l4285:	
	btfsc	(89/8),(89)&7	;volatile
	goto	u4071
	goto	u4070
u4071:
	goto	l4289
u4070:
	
l4287:	
	btfss	(107/8),(107)&7	;volatile
	goto	u4081
	goto	u4080
u4081:
	goto	l4301
u4080:
	
l4289:	
	fcall	_ClearResSum
	
l4291:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyCounter)
	
l4293:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l4295:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	goto	l1394
	
l4301:	
	movf	(SystemEnterSleep@92),w
	andlw	03h
	btfsc	status,2
	goto	u4091
	goto	u4090
u4091:
	goto	l4335
u4090:
	
l4303:	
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
	
l4305:	
	movf	((SystemEnterSleep@93)),w
iorwf	((SystemEnterSleep@93+1)),w
	btfsc	status,2
	goto	u4101
	goto	u4100
u4101:
	goto	l4335
u4100:
	
l4307:	
	movf	(SystemEnterSleep@91),w
	addlw	low((((_Table_KeyDown)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	addwf	(SystemEnterSleep@94),f
	skipnc
	incf	(SystemEnterSleep@94+1),f
	
l4309:	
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
	goto	l4333
u4110:
	
l4311:	
	clrf	(SystemEnterSleep@91)
	
l4313:	
	clrf	(SystemEnterSleep@92)
	incf	(SystemEnterSleep@92),f
	clrf	(SystemEnterSleep@92+1)
	
l4315:	
	movf	(SystemEnterSleep@92),w
	andlw	03h
	btfss	status,2
	goto	u4121
	goto	u4120
u4121:
	goto	l4319
u4120:
	
l4317:	
	movf	(SystemEnterSleep@91),w
	fcall	_KeyClearOne
	
l4319:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(SystemEnterSleep@92),f
	rlf	(SystemEnterSleep@92+1),f
	
l4321:	
	movlw	low(03h)
	incf	(SystemEnterSleep@91),f
	subwf	((SystemEnterSleep@91)),w
	skipc
	goto	u4131
	goto	u4130
u4131:
	goto	l4315
u4130:
	goto	l4289
	
l4333:	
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
	
l4335:	
	clrc
	rlf	(SystemEnterSleep@92),f
	rlf	(SystemEnterSleep@92+1),f
	
l4337:	
	movlw	low(03h)
	incf	(SystemEnterSleep@91),f
	subwf	((SystemEnterSleep@91)),w
	skipc
	goto	u4141
	goto	u4140
u4141:
	goto	l4301
u4140:
	goto	l1390
	
l1394:	
	return
	opt stack 0
GLOBAL	__end_of_SystemEnterSleep
	__end_of_SystemEnterSleep:
	signat	_SystemEnterSleep,89
	global	_Refurbish_Sfr

;; *************** function _Refurbish_Sfr *****************
;; Defined at:
;;		line 127 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
psect	text18,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	127
global __ptext18
__ptext18:	;psect for function _Refurbish_Sfr
psect	text18
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	127
	global	__size_of_Refurbish_Sfr
	__size_of_Refurbish_Sfr	equ	__end_of_Refurbish_Sfr-_Refurbish_Sfr
	
_Refurbish_Sfr:	
;incstack = 0
	opt	stack 3
; Regs used in _Refurbish_Sfr: [wreg+status,2+status,0]
	line	130
	
l4247:	
;main.c: 130: PIE1 = 2;
	movlw	low(02h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(14)	;volatile
	line	131
;main.c: 131: PR2 = 250;
	movlw	low(0FAh)
	movwf	(17)	;volatile
	line	132
;main.c: 132: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	133
	
l4249:	
;main.c: 133: if (4 != T2CON)
		movlw	4
	xorwf	((19)),w	;volatile
	btfsc	status,2
	goto	u4051
	goto	u4050
u4051:
	goto	l967
u4050:
	line	134
	
l4251:	
;main.c: 134: T2CON = 4;
	movlw	low(04h)
	movwf	(19)	;volatile
	line	135
	
l967:	
	return
	opt stack 0
GLOBAL	__end_of_Refurbish_Sfr
	__end_of_Refurbish_Sfr:
	signat	_Refurbish_Sfr,89
	global	_KeyServer

;; *************** function _KeyServer *****************
;; Defined at:
;;		line 141 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
;;      Temps:          0       1       0       0
;;      Totals:         0       1       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text19,local,class=CODE,delta=2,merge=1,group=0
	line	141
global __ptext19
__ptext19:	;psect for function _KeyServer
psect	text19
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	141
	global	__size_of_KeyServer
	__size_of_KeyServer	equ	__end_of_KeyServer-_KeyServer
	
_KeyServer:	
;incstack = 0
	opt	stack 4
; Regs used in _KeyServer: [wreg+status,2+status,0]
	line	144
	
l4769:	
;main.c: 143: static unsigned char KeyOldFlag = 0;
;main.c: 144: if (KeyFlag[0])
	movf	((_KeyFlag)),w	;volatile
	btfsc	status,2
	goto	u4821
	goto	u4820
u4821:
	goto	l4827
u4820:
	line	146
	
l4771:	
;main.c: 145: {
;main.c: 146: time = 0;
	clrf	(_time)
	clrf	(_time+1)
	line	147
	
l4773:	
;main.c: 147: if (KeyFlag[0] != KeyOldFlag)
	movf	(_KeyFlag),w	;volatile
	xorwf	(KeyServer@KeyOldFlag),w
	skipnz
	goto	u4831
	goto	u4830
u4831:
	goto	l4805
u4830:
	line	150
	
l4775:	
;main.c: 148: {
;main.c: 150: KeyOldFlag ^= KeyFlag[0];
	movf	(_KeyFlag),w	;volatile
	xorwf	(KeyServer@KeyOldFlag),f
	line	151
	
l4777:	
;main.c: 151: if ((KeyOldFlag & 0x2) && (KeyFlag[0] & 0x2) && powerFlag > 0)
	btfss	(KeyServer@KeyOldFlag),(1)&7
	goto	u4841
	goto	u4840
u4841:
	goto	l974
u4840:
	
l4779:	
	btfss	(_KeyFlag),(1)&7	;volatile
	goto	u4851
	goto	u4850
u4851:
	goto	l974
u4850:
	
l4781:	
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u4861
	goto	u4860
u4861:
	goto	l974
u4860:
	line	154
	
l4783:	
;main.c: 152: {
;main.c: 154: if(++workStep > 4)
	movlw	low(05h)
	incf	(_workStep),f
	subwf	((_workStep)),w
	skipc
	goto	u4871
	goto	u4870
u4871:
	goto	l975
u4870:
	line	156
	
l4785:	
;main.c: 155: {
;main.c: 156: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	line	157
	
l975:	
	line	158
;main.c: 157: }
;main.c: 158: powerFlag = 1;
	clrf	(_powerFlag)
	incf	(_powerFlag),f
	line	159
	
l974:	
	line	160
;main.c: 159: }
;main.c: 160: if ((KeyOldFlag & 0x4) && (KeyFlag[0] & 0x4) && powerFlag > 0)
	btfss	(KeyServer@KeyOldFlag),(2)&7
	goto	u4881
	goto	u4880
u4881:
	goto	l4803
u4880:
	
l4787:	
	btfss	(_KeyFlag),(2)&7	;volatile
	goto	u4891
	goto	u4890
u4891:
	goto	l4803
u4890:
	
l4789:	
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u4901
	goto	u4900
u4901:
	goto	l4803
u4900:
	line	163
	
l4791:	
;main.c: 161: {
;main.c: 163: if(++modeStep > 4)
	movlw	low(05h)
	incf	(_modeStep),f
	subwf	((_modeStep)),w
	skipc
	goto	u4911
	goto	u4910
u4911:
	goto	l4795
u4910:
	line	165
	
l4793:	
;main.c: 164: {
;main.c: 165: modeStep = 1;
	clrf	(_modeStep)
	incf	(_modeStep),f
	line	167
	
l4795:	
;main.c: 166: }
;main.c: 167: showModeTime = 500;
	movlw	0F4h
	movwf	(_showModeTime)
	movlw	01h
	movwf	((_showModeTime))+1
	line	168
	
l4797:	
;main.c: 168: showWorkMinute = 4*modeStep;
	movf	(_modeStep),w
	movwf	(??_KeyServer+0)+0
	movlw	(02h)-1
u4925:
	clrc
	rlf	(??_KeyServer+0)+0,f
	addlw	-1
	skipz
	goto	u4925
	clrc
	rlf	(??_KeyServer+0)+0,w
	movwf	(_showWorkMinute)
	line	169
	
l4799:	
;main.c: 169: count60s = 0;
	clrf	(_count60s)
	line	170
	
l4801:	
;main.c: 170: powerFlag = 2;
	movlw	low(02h)
	movwf	(_powerFlag)
	line	174
	
l4803:	
;main.c: 171: }
;main.c: 174: KeyOldFlag = KeyFlag[0];
	movf	(_KeyFlag),w	;volatile
	movwf	(KeyServer@KeyOldFlag)
	line	176
	
l4805:	
;main.c: 175: }
;main.c: 176: if(KeyOldFlag & 0x1)
	btfss	(KeyServer@KeyOldFlag),(0)&7
	goto	u4931
	goto	u4930
u4931:
	goto	l985
u4930:
	line	178
	
l4807:	
;main.c: 177: {
;main.c: 178: if(++keyCount >= 200)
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
	goto	u4941
	goto	u4940
u4941:
	goto	l985
u4940:
	line	180
	
l4809:	
;main.c: 179: {
;main.c: 180: keyCount = 0;
	clrf	(_keyCount)^080h
	clrf	(_keyCount+1)^080h
	line	181
	
l4811:	
;main.c: 181: if(longKeyFlag == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_longKeyFlag)),w
	btfss	status,2
	goto	u4951
	goto	u4950
u4951:
	goto	l985
u4950:
	line	183
	
l4813:	
;main.c: 182: {
;main.c: 183: longKeyFlag = 1;
	clrf	(_longKeyFlag)
	incf	(_longKeyFlag),f
	line	184
	
l4815:	
;main.c: 184: if(powerFlag > 0)
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u4961
	goto	u4960
u4961:
	goto	l4819
u4960:
	line	186
	
l4817:	
;main.c: 185: {
;main.c: 186: modeStep = 0;
	clrf	(_modeStep)
	line	187
;main.c: 187: workStep = 0;
	clrf	(_workStep)
	line	188
;main.c: 188: powerFlag = 0;
	clrf	(_powerFlag)
	line	189
;main.c: 189: showWorkMinute = 0;
	clrf	(_showWorkMinute)
	line	190
;main.c: 190: count60s = 0;
	clrf	(_count60s)
	line	191
;main.c: 191: }
	goto	l985
	line	192
	
l4819:	
;main.c: 192: else if(lowBatLock == 0)
	movf	((_lowBatLock)),w
	btfss	status,2
	goto	u4971
	goto	u4970
u4971:
	goto	l979
u4970:
	line	194
	
l4821:	
;main.c: 193: {
;main.c: 194: powerFlag = 1;
	clrf	(_powerFlag)
	incf	(_powerFlag),f
	line	195
;main.c: 195: modeStep = 1;
	clrf	(_modeStep)
	incf	(_modeStep),f
	line	196
;main.c: 196: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	line	197
	
l4823:	
;main.c: 197: showWorkMinute = 4*modeStep;
	movf	(_modeStep),w
	movwf	(??_KeyServer+0)+0
	movlw	(02h)-1
u4985:
	clrc
	rlf	(??_KeyServer+0)+0,f
	addlw	-1
	skipz
	goto	u4985
	clrc
	rlf	(??_KeyServer+0)+0,w
	movwf	(_showWorkMinute)
	line	198
	
l4825:	
;main.c: 198: count60s = 0;
	clrf	(_count60s)
	goto	l985
	line	201
	
l979:	
	goto	l985
	line	206
	
l4827:	
;main.c: 204: else
;main.c: 205: {
;main.c: 206: KeyOldFlag = 0;
	clrf	(KeyServer@KeyOldFlag)
	line	207
;main.c: 207: longKeyFlag = 0;
	clrf	(_longKeyFlag)
	line	208
;main.c: 208: keyCount = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_keyCount)^080h
	clrf	(_keyCount+1)^080h
	line	210
	
l985:	
	return
	opt stack 0
GLOBAL	__end_of_KeyServer
	__end_of_KeyServer:
	signat	_KeyServer,89
	global	_Init_System

;; *************** function _Init_System *****************
;; Defined at:
;;		line 90 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
psect	text20,local,class=CODE,delta=2,merge=1,group=0
	line	90
global __ptext20
__ptext20:	;psect for function _Init_System
psect	text20
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	90
	global	__size_of_Init_System
	__size_of_Init_System	equ	__end_of_Init_System-_Init_System
	
_Init_System:	
;incstack = 0
	opt	stack 4
; Regs used in _Init_System: [wreg+status,2]
	line	92
	
l4743:	
# 92 "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
nop ;# 
	line	93
# 93 "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
clrwdt ;# 
psect	text20
	line	94
	
l4745:	
;main.c: 94: INTCON = 0;
	clrf	(11)	;volatile
	line	95
	
l4747:	
;main.c: 95: OSCCON = 0X72;
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	line	96
	
l4749:	
;main.c: 96: OPTION_REG = 0;
	clrf	(1)	;volatile
	line	101
;main.c: 101: TRISA = 0x08;
	movlw	low(08h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	102
;main.c: 102: PORTA = 0x03;
	movlw	low(03h)
	movwf	(134)^080h	;volatile
	line	103
;main.c: 103: TRISB = 0x0F;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	104
	
l4751:	
;main.c: 104: PORTB = 0;
	clrf	(6)	;volatile
	line	105
	
l4753:	
;main.c: 105: WPUB = 0x01;
	movlw	low(01h)
	movwf	(8)	;volatile
	line	106
;main.c: 106: TRISC = 0;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(261)^0100h	;volatile
	line	107
;main.c: 107: PORTC = 0;
	clrf	(262)^0100h	;volatile
	line	109
	
l4755:	
;main.c: 109: PIE1 = 2;
	movlw	low(02h)
	bcf	status, 6	;RP1=0, select bank0
	movwf	(14)	;volatile
	line	110
	
l4757:	
;main.c: 110: PR2 = 250;
	movlw	low(0FAh)
	movwf	(17)	;volatile
	line	111
	
l4759:	
;main.c: 111: T2CON = 4;
	movlw	low(04h)
	movwf	(19)	;volatile
	line	113
	
l4761:	
;main.c: 113: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	114
	
l4763:	
;main.c: 114: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	115
	
l4765:	
;main.c: 115: ADON = 1;
	bsf	(1192/8)^080h,(1192)&7	;volatile
	line	116
	
l4767:	
;main.c: 116: ADCON1 = 0x00;
	clrf	(150)^080h	;volatile
	line	117
	
l963:	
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
psect	text21,local,class=CODE,delta=2,merge=1,group=1
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
global __ptext21
__ptext21:	;psect for function _CheckTouchKey
psect	text21
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckTouchKey
	__size_of_CheckTouchKey	equ	__end_of_CheckTouchKey-_CheckTouchKey
	
_CheckTouchKey:	
;incstack = 0
	opt	stack 1
; Regs used in _CheckTouchKey: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	
l5043:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text21
	btfsc	(_b_kover/8),(_b_kover)&7	;volatile
	goto	u5431
	goto	u5430
u5431:
	goto	l1378
u5430:
	
l5045:	
	fcall	_GetTouchKeyValue
	
l5047:	
	movlw	low(08h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(_KeyCounter),f
	subwf	((_KeyCounter)),w
	skipc
	goto	u5441
	goto	u5440
u5441:
	goto	l5077
u5440:
	
l5049:	
	clrf	(_KeyCounter)
	
l5051:	
	bsf	(_b_kover/8),(_b_kover)&7	;volatile
	goto	l5077
	
l1378:	
	btfsc	(_b_kover1/8),(_b_kover1)&7	;volatile
	goto	u5451
	goto	u5450
u5451:
	goto	l5071
u5450:
	
l5053:	
	fcall	_CheckOnceResult
	fcall	_TurnKeyFlags
	
l5055:	
	bsf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l5057:	
	btfsc	(_b_kerr/8),(_b_kerr)&7	;volatile
	goto	u5461
	goto	u5460
u5461:
	goto	l5061
u5460:
	
l5059:	
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(_KeyCounter),w
	skipc
	goto	u5471
	goto	u5470
u5471:
	goto	l5069
u5470:
	
l5061:	
	fcall	_KeyStopClear
	
l5063:	
	bcf	(_b_kerr/8),(_b_kerr)&7	;volatile
	
l5065:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l5067:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l5069:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyCounter)
	goto	l5077
	
l5071:	
	fcall	_CheckKeyOldValue
	fcall	_ClearResSum
	
l5073:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l5075:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l5077:	
	fcall	_CheckValidTime
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text21
	
l1386:	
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
psect	text22,local,class=CODE,delta=2,merge=1,group=1
global __ptext22
__ptext22:	;psect for function _TurnKeyFlags
psect	text22
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_TurnKeyFlags
	__size_of_TurnKeyFlags	equ	__end_of_TurnKeyFlags-_TurnKeyFlags
	
_TurnKeyFlags:	
;incstack = 0
	opt	stack 1
; Regs used in _TurnKeyFlags: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l4585:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text22
	
l4587:	
	movf	0+(_KeyData)+01h,w	;volatile
	iorwf	(_KeyData),w	;volatile
	btfsc	status,2
	goto	u4581
	goto	u4580
u4581:
	goto	l4613
u4580:
	
l4589:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(TurnKeyFlags@F84)
	
l4591:	
	movf	(_KeyData),w	;volatile
	xorwf	(_KeyOldData),w	;volatile
	skipz
	goto	u4591
	goto	u4590
u4591:
	goto	l1359
u4590:
	
l4593:	
	movf	0+(_KeyData)+01h,w	;volatile
	xorwf	0+(_KeyOldData)+01h,w	;volatile
	skipz
	goto	u4601
	goto	u4600
u4601:
	goto	l1359
u4600:
	
l4595:	
	movlw	low(02h)
	incf	(TurnKeyFlags@F83),f
	subwf	((TurnKeyFlags@F83)),w
	skipc
	goto	u4611
	goto	u4610
u4611:
	goto	l1364
u4610:
	
l4597:	
	clrf	(TurnKeyFlags@F83)
	
l4599:	
	movf	(_KeyData),w	;volatile
	movwf	(_KeyFlag)	;volatile
	
l4601:	
	movf	0+(_KeyData)+01h,w	;volatile
	movwf	0+(_KeyFlag)+01h	;volatile
	
l4603:	
	btfsc	(_b_kclr/8),(_b_kclr)&7	;volatile
	goto	u4621
	goto	u4620
u4621:
	goto	l1360
u4620:
	
l4605:	
	bsf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l4607:	
	fcall	_KeyClearIn
	goto	l1364
	
l1360:	
	goto	l1364
	
l1359:	
	bcf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l4609:	
	movf	(_KeyData),w	;volatile
	movwf	(_KeyOldData)	;volatile
	movf	0+(_KeyData)+01h,w	;volatile
	movwf	0+(_KeyOldData)+01h	;volatile
	
l4611:	
	clrf	(TurnKeyFlags@F83)
	goto	l1364
	
l4613:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(TurnKeyFlags@F83)
	clrf	(_KeyOldData)	;volatile
	clrf	0+(_KeyOldData)+01h	;volatile
	
l4615:	
	movlw	low(02h)
	incf	(TurnKeyFlags@F84),f
	subwf	((TurnKeyFlags@F84)),w
	skipc
	goto	u4631
	goto	u4630
u4631:
	goto	l1364
u4630:
	
l4617:	
	clrf	(TurnKeyFlags@F84)
	clrf	(_KeyFlag)	;volatile
	clrf	0+(_KeyFlag)+01h	;volatile
	
l4619:	
	bcf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l1364:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text22
	
l1366:	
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
psect	text23,local,class=CODE,delta=2,merge=1,group=1
global __ptext23
__ptext23:	;psect for function _KeyClearIn
psect	text23
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_KeyClearIn
	__size_of_KeyClearIn	equ	__end_of_KeyClearIn-_KeyClearIn
	
_KeyClearIn:	
;incstack = 0
	opt	stack 1
; Regs used in _KeyClearIn: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l4105:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text23
	
l4107:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(KeyClearIn@51)
	
l4113:	
	movf	(KeyClearIn@51),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u3821
	goto	u3820
u3821:
	goto	l4117
u3820:
	
l4115:	
	movf	(KeyClearIn@51),w
	fcall	_KeyClearOne
	
l4117:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(KeyClearIn@51),f
	
l4119:	
	movlw	low(03h)
	subwf	(KeyClearIn@51),w
	skipc
	goto	u3831
	goto	u3830
u3831:
	goto	l4113
u3830:
	
l1272:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text23
	
l1274:	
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
psect	text24,local,class=CODE,delta=2,merge=1,group=1
global __ptext24
__ptext24:	;psect for function _KeyStopClear
psect	text24
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_KeyStopClear
	__size_of_KeyStopClear	equ	__end_of_KeyStopClear-_KeyStopClear
	
_KeyStopClear:	
;incstack = 0
	opt	stack 2
; Regs used in _KeyStopClear: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l4457:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text24
	
l4459:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyFlag)	;volatile
	clrf	0+(_KeyFlag)+01h	;volatile
	clrf	(KeyStopClear@53)
	
l4465:	
	clrc
	rlf	(KeyStopClear@53),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	clrf	indf
	incf	fsr0,f
	clrf	indf
	
l4467:	
	movf	(KeyStopClear@53),w
	fcall	_KeyClearOne
	
l4469:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(KeyStopClear@53),f
	
l4471:	
	movlw	low(03h)
	subwf	(KeyStopClear@53),w
	skipc
	goto	u4351
	goto	u4350
u4351:
	goto	l4465
u4350:
	
l1278:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text24
	
l1279:	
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
psect	text25,local,class=CODE,delta=2,merge=1,group=1
global __ptext25
__ptext25:	;psect for function _GetTouchKeyValue
psect	text25
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_GetTouchKeyValue
	__size_of_GetTouchKeyValue	equ	__end_of_GetTouchKeyValue-_GetTouchKeyValue
	
_GetTouchKeyValue:	
;incstack = 0
	opt	stack 1
; Regs used in _GetTouchKeyValue: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	
l4139:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text25
	
l4141:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(GetTouchKeyValue@62)
	
l4143:	
	clrf	(GetTouchKeyValue@63)
	incf	(GetTouchKeyValue@63),f
	clrf	(GetTouchKeyValue@63+1)
	
l4145:	
	btfss	(_b_ksleep/8),(_b_ksleep)&7	;volatile
	goto	u3851
	goto	u3850
u3851:
	goto	l4149
u3850:
	
l4147:	
	movf	(GetTouchKeyValue@63),w
	andlw	03h
	btfsc	status,2
	goto	u3861
	goto	u3860
u3861:
	goto	l4177
u3860:
	
l4149:	
	bsf	status, 6	;RP1=1, select bank2
	clrf	(273)^0100h	;volatile
	clrf	(274)^0100h	;volatile
	
l4151:	
	movlw	low(079h)
	movwf	(275)^0100h	;volatile
	
l4153:	
	bcf	status, 6	;RP1=0, select bank0
	bcf	(46/8),(46)&7	;volatile
	
l4155:	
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
psect	text25
	
l4157:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bsf	(46/8),(46)&7	;volatile
	
l4159:	
	movf	(GetTouchKeyValue@62),w
	addlw	low((((_Table_KeyCap)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	bsf	status, 6	;RP1=1, select bank2
	movwf	(273)^0100h	;volatile
	
l4161:	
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
psect	text25
	
l4163:	
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	bsf	(273)^0100h+(0/8),(0)&7	;volatile
	
l4165:	
	movlw	0D0h
	bcf	status, 6	;RP1=0, select bank0
	movwf	(GetTouchKeyValue@64)
	movlw	07h
	movwf	((GetTouchKeyValue@64))+1
	goto	l1300
	
l4167:	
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
	goto	u3871
	goto	u3870
u3871:
	goto	l1300
u3870:
	
l4169:	
	movlw	low(0FFh)
	movwf	(_KeyCounter)
	
l4171:	
	fcall	_ClearResSum
	goto	l1303
	
l1300:	
	bsf	status, 6	;RP1=1, select bank2
	btfss	(273)^0100h,(7)&7	;volatile
	goto	u3881
	goto	u3880
u3881:
	goto	l4167
u3880:
	
l4175:	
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
	
l4177:	
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(GetTouchKeyValue@63),f
	rlf	(GetTouchKeyValue@63+1),f
	
l4179:	
	movlw	low(03h)
	incf	(GetTouchKeyValue@62),f
	subwf	((GetTouchKeyValue@62)),w
	skipc
	goto	u3891
	goto	u3890
u3891:
	goto	l4145
u3890:
	
l1305:	
	bcf	(_b_ksleep/8),(_b_ksleep)&7	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text25
	
l1303:	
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
psect	text26,local,class=CODE,delta=2,merge=1,group=1
global __ptext26
__ptext26:	;psect for function _ClearResSum
psect	text26
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_ClearResSum
	__size_of_ClearResSum	equ	__end_of_ClearResSum-_ClearResSum
	
_ClearResSum:	
;incstack = 0
	opt	stack 1
; Regs used in _ClearResSum: [wreg-fsr0h+status,2+status,0]
	
l4097:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text26
	
l4099:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(ClearResSum@56)
	
l4101:	
	clrc
	rlf	(ClearResSum@56),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	clrf	indf
	incf	fsr0,f
	clrf	indf
	
l4103:	
	movlw	low(03h)
	incf	(ClearResSum@56),f
	subwf	((ClearResSum@56)),w
	skipc
	goto	u3811
	goto	u3810
u3811:
	goto	l4101
u3810:
	
l1283:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text26
	
l1284:	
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
psect	text27,local,class=CODE,delta=2,merge=1,group=1
global __ptext27
__ptext27:	;psect for function _CheckValidTime
psect	text27
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckValidTime
	__size_of_CheckValidTime	equ	__end_of_CheckValidTime-_CheckValidTime
	
_CheckValidTime:	
;incstack = 0
	opt	stack 3
; Regs used in _CheckValidTime: [wreg+status,2+status,0]
	
l4621:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text27
	
l4623:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	0+(_KeyFlag)+01h,w	;volatile
	iorwf	(_KeyFlag),w	;volatile
	btfsc	status,2
	goto	u4641
	goto	u4640
u4641:
	goto	l4629
u4640:
	
l4625:	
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
	goto	u4651
	goto	u4650
u4651:
	goto	l1371
u4650:
	
l4627:	
	bsf	(_b_kerr/8),(_b_kerr)&7	;volatile
	
l4629:	
	bsf	status, 5	;RP0=1, select bank1
	clrf	(CheckValidTime@F87)^080h
	clrf	(CheckValidTime@F87+1)^080h
	
l1371:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text27
	
l1375:	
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
psect	text28,local,class=CODE,delta=2,merge=1,group=1
global __ptext28
__ptext28:	;psect for function _CheckOnceResult
psect	text28
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckOnceResult
	__size_of_CheckOnceResult	equ	__end_of_CheckOnceResult-_CheckOnceResult
	
_CheckOnceResult:	
;incstack = 0
	opt	stack 2
; Regs used in _CheckOnceResult: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l4473:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text28
	
l4475:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(CheckOnceResult@68)
	clrf	(_KeyData)	;volatile
	clrf	0+(_KeyData)+01h	;volatile
	clrf	(_KeyMaxSub)
	
l4477:	
	movf	(CheckOnceResult@68),w
	andlw	07h
	addlw	low((((_Table_KeyFalg)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(CheckOnceResult@70)
	
l4479:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	movlw	03h
u4365:
	incf	fsr0,f
	clrc
	bcf	status, 7	;select IRP bank1
	rrf	indf,f
	decf	fsr0,f
	rrf	indf,f
u4360:
	addlw	-1
	skipz
	goto	u4365
	
l4481:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckOnceResult@71)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckOnceResult@71+1)
	
l4483:	
	movf	(CheckOnceResult@68),w
	addlw	low((((_Table_KeyDown)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(CheckOnceResult@69)
	
l4485:	
	movf	(CheckOnceResult@69),w
	movwf	(CheckOnceResult@72)
	clrf	(CheckOnceResult@72+1)
	
l4487:	
	movf	(CheckOnceResult@71),w
	addwf	(CheckOnceResult@72),f
	skipnc
	incf	(CheckOnceResult@72+1),f
	movf	(CheckOnceResult@71+1),w
	addwf	(CheckOnceResult@72+1),f
	
l4489:	
	movf	(CheckOnceResult@68),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u4371
	goto	u4370
u4371:
	goto	l4519
u4370:
	
l4491:	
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
	goto	u4385
	movf	0+(??_CheckOnceResult+0)+0,w
	subwf	(CheckOnceResult@72),w
u4385:
	skipnc
	goto	u4381
	goto	u4380
u4381:
	goto	l4495
u4380:
	
l4493:	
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
	goto	l4503
	
l4495:	
	movf	(CheckOnceResult@73+1),w
	subwf	(CheckOnceResult@72+1),w
	skipz
	goto	u4395
	movf	(CheckOnceResult@73),w
	subwf	(CheckOnceResult@72),w
u4395:
	skipnc
	goto	u4391
	goto	u4390
u4391:
	goto	l4541
u4390:
	
l4497:	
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
	goto	u4405
	movf	0+(??_CheckOnceResult+0)+0,w
	subwf	(CheckOnceResult@72),w
u4405:
	skipnc
	goto	u4401
	goto	u4400
u4401:
	goto	l4541
u4400:
	
l4499:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	(CheckOnceResult@73),w
	movwf	indf
	incf	fsr0,f
	movf	(CheckOnceResult@73+1),w
	movwf	indf
	
l4501:	
	movf	(CheckOnceResult@71),w
	subwf	(CheckOnceResult@73),w
	movwf	(CheckOnceResult@71)
	movf	(CheckOnceResult@71+1),w
	skipc
	incf	(CheckOnceResult@71+1),w
	subwf	(CheckOnceResult@73+1),w
	movwf	1+(CheckOnceResult@71)
	
l4503:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	
l4505:	
	movf	(0+(CheckOnceResult@71)+01h),w
	btfsc	status,2
	goto	u4411
	goto	u4410
u4411:
	goto	l4509
u4410:
	
l4507:	
	movlw	low(0FFh)
	movwf	(CheckOnceResult@69)
	goto	l1317
	
l4509:	
	movf	(CheckOnceResult@71),w
	movwf	(CheckOnceResult@69)
	
l1317:	
	movf	(CheckOnceResult@69),w
	subwf	(_KeyMaxSub),w
	skipnc
	goto	u4421
	goto	u4420
u4421:
	goto	l4515
u4420:
	
l4511:	
	movf	(CheckOnceResult@69),w
	movwf	(_KeyMaxSub)
	
l4513:	
	movf	(CheckOnceResult@70),w
	movwf	(KeyHave@59)
	clrf	(KeyHave@59+1)
	movf	(CheckOnceResult@68),w
	fcall	_KeyHave
	goto	l4541
	
l4515:	
	incf	(_KeyCounter),f
	goto	l4541
	
l4519:	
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
	goto	u4435
	movf	(CheckOnceResult@72),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u4435:
	skipnc
	goto	u4431
	goto	u4430
u4431:
	goto	l4525
u4430:
	goto	l4541
	
l4525:	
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
	goto	u4445
	movf	(CheckOnceResult@71),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u4445:
	skipc
	goto	u4441
	goto	u4440
u4441:
	goto	l4529
u4440:
	
l4527:	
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
	goto	u4455
	movf	(CheckOnceResult@71),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u4455:
	skipnc
	goto	u4451
	goto	u4450
u4451:
	goto	l4533
u4450:
	
l4529:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	incf	indf,f
	movlw	low(09h)
	subwf	(indf),w
	skipc
	goto	u4461
	goto	u4460
u4461:
	goto	l1323
u4460:
	
l4531:	
	movf	(CheckOnceResult@68),w
	fcall	_KeyClearOne
	goto	l4541
	
l4533:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	goto	l4537
	
l1323:	
	
l4537:	
	movf	0+(_KeyData)+01h,w	;volatile
	iorwf	(_KeyData),w	;volatile
	btfss	status,2
	goto	u4471
	goto	u4470
u4471:
	goto	l4541
u4470:
	
l4539:	
	movf	(CheckOnceResult@70),w
	movwf	(KeyHave@59)
	clrf	(KeyHave@59+1)
	movf	(CheckOnceResult@68),w
	fcall	_KeyHave
	
l4541:	
	movlw	low(03h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(CheckOnceResult@68),f
	subwf	((CheckOnceResult@68)),w
	skipc
	goto	u4481
	goto	u4480
u4481:
	goto	l4477
u4480:
	
l1332:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text28
	
l1333:	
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
psect	text29,local,class=CODE,delta=2,merge=1,group=1
global __ptext29
__ptext29:	;psect for function _KeyHave
psect	text29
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
	
l4121:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text29
	
l4123:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(_KeyCounter),f
	
l4125:	
	clrf	(_KeyData)	;volatile
	
l4127:	
	clrf	0+(_KeyData)+01h	;volatile
	
l4129:	
	btfss	(KeyHave@58),(3)&7
	goto	u3841
	goto	u3840
u3841:
	goto	l4133
u3840:
	
l4131:	
	movf	(KeyHave@59),w
	movwf	0+(_KeyData)+01h	;volatile
	goto	l1290
	
l4133:	
	movf	(KeyHave@59),w
	movwf	(_KeyData)	;volatile
	
l1290:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text29
	
l1293:	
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
psect	text30,local,class=CODE,delta=2,merge=1,group=1
global __ptext30
__ptext30:	;psect for function _KeyClearOne
psect	text30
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
	
l4093:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text30
	
l4095:	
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
psect	text30
	
l1268:	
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
psect	text31,local,class=CODE,delta=2,merge=1,group=1
global __ptext31
__ptext31:	;psect for function _CheckKeyOldValue
psect	text31
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckKeyOldValue
	__size_of_CheckKeyOldValue	equ	__end_of_CheckKeyOldValue-_CheckKeyOldValue
	
_CheckKeyOldValue:	
;incstack = 0
	opt	stack 2
; Regs used in _CheckKeyOldValue: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l4543:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text31
	
l4545:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(CheckKeyOldValue@78)
	
l4547:	
	movlw	low(04h)
	incf	(CheckKeyOldValue@F77),f
	subwf	((CheckKeyOldValue@F77)),w
	skipnc
	goto	u4491
	goto	u4490
u4491:
	goto	l4551
u4490:
	goto	l1339
	
l4551:	
	clrf	(CheckKeyOldValue@F77)
	
l4553:	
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
	
l4555:	
	movf	(CheckKeyOldValue@78),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u4501
	goto	u4500
u4501:
	goto	l1341
u4500:
	
l4557:	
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
	
l4559:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l4561:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u4511
	goto	u4510
u4511:
	goto	l4565
u4510:
	
l4563:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u4521
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u4521
	goto	u4520
u4521:
	goto	l1341
u4520:
	
l4565:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue1|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckKeyOldValue@80)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckKeyOldValue@80+1)
	
l4567:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l4569:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u4531
	goto	u4530
u4531:
	goto	l4573
u4530:
	
l4571:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u4541
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u4541
	goto	u4540
u4541:
	goto	l1341
u4540:
	
l4573:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue2|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckKeyOldValue@80)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckKeyOldValue@80+1)
	
l4575:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l4577:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u4551
	goto	u4550
u4551:
	goto	l4581
u4550:
	
l4579:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u4561
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u4561
	goto	u4560
u4561:
	goto	l1341
u4560:
	
l4581:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	(CheckKeyOldValue@79),w
	movwf	indf
	incf	fsr0,f
	movf	(CheckKeyOldValue@79+1),w
	movwf	indf
	
l1341:	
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
	
l4583:	
	movlw	low(03h)
	incf	(CheckKeyOldValue@78),f
	subwf	((CheckKeyOldValue@78)),w
	skipc
	goto	u4571
	goto	u4570
u4571:
	goto	l4553
u4570:
	
l1351:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text31
	
l1339:	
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
psect	text32,local,class=CODE,delta=2,merge=1,group=1
global __ptext32
__ptext32:	;psect for function _KeyIsIn
psect	text32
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
	
l4077:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text32
	
l4079:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(KeyIsIn@45),w
	andlw	07h
	addlw	low((((_Table_KeyFalg)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(KeyIsIn@46)
	
l4081:	
	btfss	(KeyIsIn@45),(3)&7
	goto	u3801
	goto	u3800
u3801:
	goto	l4085
u3800:
	
l4083:	
	movf	0+(_KeyFlag)+01h,w	;volatile
	andwf	(KeyIsIn@46),f
	goto	l4087
	
l4085:	
	movf	(_KeyFlag),w	;volatile
	andwf	(KeyIsIn@46),f
	
l4087:	
	movf	(KeyIsIn@46),w
	
l1265:	
	return
	opt stack 0
GLOBAL	__end_of_KeyIsIn
	__end_of_KeyIsIn:
	signat	_KeyIsIn,4217
	global	_Isr_Timer

;; *************** function _Isr_Timer *****************
;; Defined at:
;;		line 216 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
;;		_ledShow
;; This function is called by:
;;		Interrupt level 1
;; This function uses a non-reentrant model
;;
psect	text33,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	216
global __ptext33
__ptext33:	;psect for function _Isr_Timer
psect	text33
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	216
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
psect	text33
	line	218
	
i1l4011:	
;main.c: 218: if(TMR2IF)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(105/8),(105)&7	;volatile
	goto	u374_21
	goto	u374_20
u374_21:
	goto	i1l4023
u374_20:
	line	220
	
i1l4013:	
;main.c: 219: {
;main.c: 220: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	221
	
i1l4015:	
;main.c: 221: ledShow();
	fcall	_ledShow
	line	222
	
i1l4017:	
;main.c: 222: if(++MainTime >= 64)
	movlw	low(040h)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_MainTime),f	;volatile
	subwf	((_MainTime)),w	;volatile
	skipc
	goto	u375_21
	goto	u375_20
u375_21:
	goto	i1l993
u375_20:
	line	224
	
i1l4019:	
;main.c: 223: {
;main.c: 224: MainTime = 0;
	clrf	(_MainTime)	;volatile
	line	225
	
i1l4021:	
;main.c: 225: B_MainLoop = 1;
	bsf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	goto	i1l993
	line	230
	
i1l4023:	
;main.c: 228: else
;main.c: 229: {
;main.c: 230: PIR1 = 0;
	clrf	(13)	;volatile
	line	233
	
i1l993:	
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
	global	_ledShow

;; *************** function _ledShow *****************
;; Defined at:
;;		line 437 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
;;		On exit  : 200/0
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
psect	text34,local,class=CODE,delta=2,merge=1,group=0
	line	437
global __ptext34
__ptext34:	;psect for function _ledShow
psect	text34
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	437
	global	__size_of_ledShow
	__size_of_ledShow	equ	__end_of_ledShow-_ledShow
	
_ledShow:	
;incstack = 0
	opt	stack 1
; Regs used in _ledShow: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	440
	
i1l3699:	
;main.c: 440: if(++ledCnt > 16)
	movlw	low(011h)
	incf	(_ledCnt),f
	subwf	((_ledCnt)),w
	skipc
	goto	u307_21
	goto	u307_20
u307_21:
	goto	i1l3703
u307_20:
	line	442
	
i1l3701:	
;main.c: 441: {
;main.c: 442: ledCnt = 0;
	clrf	(_ledCnt)
	line	445
	
i1l3703:	
;main.c: 444: }
;main.c: 445: PORTA &= 0xCF;
	movlw	low(0CFh)
	bsf	status, 5	;RP0=1, select bank1
	andwf	(134)^080h,f	;volatile
	line	446
	
i1l3705:	
;main.c: 446: PORTB &= 0x4F;
	movlw	low(04Fh)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(6),f	;volatile
	line	447
	
i1l3707:	
;main.c: 447: TRISA |= 0x30;
	movlw	low(030h)
	bsf	status, 5	;RP0=1, select bank1
	iorwf	(133)^080h,f	;volatile
	line	448
	
i1l3709:	
;main.c: 448: TRISB |= 0xB0;
	movlw	low(0B0h)
	bcf	status, 5	;RP0=0, select bank0
	iorwf	(5),f	;volatile
	line	449
	
i1l3711:	
;main.c: 449: PORTA |= 0x03;
	movlw	low(03h)
	bsf	status, 5	;RP0=1, select bank1
	iorwf	(134)^080h,f	;volatile
	line	450
;main.c: 450: switch(ledCnt)
	goto	i1l3755
	line	452
;main.c: 451: {
;main.c: 452: case 0:
	
i1l1042:	
	line	453
;main.c: 453: if(showNumShi & 0x01)
	btfss	(_showNumShi),(0)&7
	goto	u308_21
	goto	u308_20
u308_21:
	goto	i1l1078
u308_20:
	line	455
	
i1l3713:	
;main.c: 454: {
;main.c: 455: ledOpen(3,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l1078
	line	458
;main.c: 458: case 1:
	
i1l1045:	
	line	459
;main.c: 459: if(showNumShi & 0x02)
	btfss	(_showNumShi),(1)&7
	goto	u309_21
	goto	u309_20
u309_21:
	goto	i1l1078
u309_20:
	line	461
	
i1l3715:	
;main.c: 460: {
;main.c: 461: ledOpen(2,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l1078
	line	464
;main.c: 464: case 2:
	
i1l1047:	
	line	465
;main.c: 465: if(showNumShi & 0x04)
	btfss	(_showNumShi),(2)&7
	goto	u310_21
	goto	u310_20
u310_21:
	goto	i1l1078
u310_20:
	line	467
	
i1l3717:	
;main.c: 466: {
;main.c: 467: ledOpen(3,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l1078
	line	470
;main.c: 470: case 3:
	
i1l1049:	
	line	471
;main.c: 471: if(showNumShi & 0x08)
	btfss	(_showNumShi),(3)&7
	goto	u311_21
	goto	u311_20
u311_21:
	goto	i1l1078
u311_20:
	line	473
	
i1l3719:	
;main.c: 472: {
;main.c: 473: ledOpen(2,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l1078
	line	476
;main.c: 476: case 4:
	
i1l1051:	
	line	477
;main.c: 477: if(showNumShi & 0x10)
	btfss	(_showNumShi),(4)&7
	goto	u312_21
	goto	u312_20
u312_21:
	goto	i1l1078
u312_20:
	line	479
	
i1l3721:	
;main.c: 478: {
;main.c: 479: ledOpen(2,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l1078
	line	482
;main.c: 482: case 5:
	
i1l1053:	
	line	483
;main.c: 483: if(showNumShi & 0x20)
	btfss	(_showNumShi),(5)&7
	goto	u313_21
	goto	u313_20
u313_21:
	goto	i1l1078
u313_20:
	line	485
	
i1l3723:	
;main.c: 484: {
;main.c: 485: ledOpen(3,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l1078
	line	488
;main.c: 488: case 6:
	
i1l1055:	
	line	489
;main.c: 489: if(showNumShi & 0x40)
	btfss	(_showNumShi),(6)&7
	goto	u314_21
	goto	u314_20
u314_21:
	goto	i1l1078
u314_20:
	line	491
	
i1l3725:	
;main.c: 490: {
;main.c: 491: ledOpen(4,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l1078
	line	494
;main.c: 494: case 7:
	
i1l1057:	
	line	495
;main.c: 495: if(showNumGe & 0x01)
	btfss	(_showNumGe),(0)&7
	goto	u315_21
	goto	u315_20
u315_21:
	goto	i1l1078
u315_20:
	line	497
	
i1l3727:	
;main.c: 496: {
;main.c: 497: ledOpen(2,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l1078
	line	500
;main.c: 500: case 8:
	
i1l1059:	
	line	501
;main.c: 501: if(showNumGe & 0x02)
	btfss	(_showNumGe),(1)&7
	goto	u316_21
	goto	u316_20
u316_21:
	goto	i1l1078
u316_20:
	line	503
	
i1l3729:	
;main.c: 502: {
;main.c: 503: ledOpen(1,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l1078
	line	506
;main.c: 506: case 9:
	
i1l1061:	
	line	507
;main.c: 507: if(showNumGe & 0x04)
	btfss	(_showNumGe),(2)&7
	goto	u317_21
	goto	u317_20
u317_21:
	goto	i1l1078
u317_20:
	line	509
	
i1l3731:	
;main.c: 508: {
;main.c: 509: ledOpen(3,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l1078
	line	512
;main.c: 512: case 10:
	
i1l1063:	
	line	513
;main.c: 513: if(showNumGe & 0x08)
	btfss	(_showNumGe),(3)&7
	goto	u318_21
	goto	u318_20
u318_21:
	goto	i1l1078
u318_20:
	line	515
	
i1l3733:	
;main.c: 514: {
;main.c: 515: ledOpen(1,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l1078
	line	518
;main.c: 518: case 11:
	
i1l1065:	
	line	519
;main.c: 519: if(showNumGe & 0x10)
	btfss	(_showNumGe),(4)&7
	goto	u319_21
	goto	u319_20
u319_21:
	goto	i1l1078
u319_20:
	line	521
	
i1l3735:	
;main.c: 520: {
;main.c: 521: ledOpen(4,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l1078
	line	524
;main.c: 524: case 12:
	
i1l1067:	
	line	525
;main.c: 525: if(showNumGe & 0x20)
	btfss	(_showNumGe),(5)&7
	goto	u320_21
	goto	u320_20
u320_21:
	goto	i1l1078
u320_20:
	line	527
	
i1l3737:	
;main.c: 526: {
;main.c: 527: ledOpen(1,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l1078
	line	530
;main.c: 530: case 13:
	
i1l1069:	
	line	531
;main.c: 531: if(showNumGe & 0x40)
	btfss	(_showNumGe),(6)&7
	goto	u321_21
	goto	u321_20
u321_21:
	goto	i1l1078
u321_20:
	line	533
	
i1l3739:	
;main.c: 532: {
;main.c: 533: ledOpen(1,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l1078
	line	537
	
i1l3741:	
;main.c: 537: if(powerFlag > 0)
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u322_21
	goto	u322_20
u322_21:
	goto	i1l1078
u322_20:
	line	539
	
i1l3743:	
;main.c: 538: {
;main.c: 539: ledOpen(5,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l1078
	line	543
	
i1l3745:	
;main.c: 543: if(powerFlag > 0)
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u323_21
	goto	u323_20
u323_21:
	goto	i1l1078
u323_20:
	line	545
	
i1l3747:	
;main.c: 544: {
;main.c: 545: RA1 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1073/8)^080h,(1073)&7	;volatile
	goto	i1l1078
	line	549
	
i1l3749:	
;main.c: 549: if(powerFlag > 0)
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u324_21
	goto	u324_20
u324_21:
	goto	i1l1078
u324_20:
	line	551
	
i1l3751:	
;main.c: 550: {
;main.c: 551: RA0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1072/8)^080h,(1072)&7	;volatile
	goto	i1l1078
	line	450
	
i1l3755:	
	bcf	status, 5	;RP0=0, select bank0
	movf	(_ledCnt),w
	; Switch size 1, requested type "space"
; Number of cases is 17, Range of values is 0 to 16
; switch strategies available:
; Name         Instructions Cycles
; direct_byte           41     7 (fixed)
; simple_byte           52    27 (average)
; jumptable            260     6 (fixed)
;	Chosen strategy is direct_byte

	movwf fsr
	movlw	17
	subwf	fsr,w
skipnc
goto i1l1078
movlw high(i1S5131)
movwf pclath
	clrc
	rlf fsr,w
	addlw low(i1S5131)
	movwf pc
psect	swtext1,local,class=CONST,delta=2
global __pswtext1
__pswtext1:
i1S5131:
	ljmp	i1l1042
	ljmp	i1l1045
	ljmp	i1l1047
	ljmp	i1l1049
	ljmp	i1l1051
	ljmp	i1l1053
	ljmp	i1l1055
	ljmp	i1l1057
	ljmp	i1l1059
	ljmp	i1l1061
	ljmp	i1l1063
	ljmp	i1l1065
	ljmp	i1l1067
	ljmp	i1l1069
	ljmp	i1l3741
	ljmp	i1l3745
	ljmp	i1l3749
psect	text34

	line	558
	
i1l1078:	
	return
	opt stack 0
GLOBAL	__end_of_ledShow
	__end_of_ledShow:
	signat	_ledShow,89
	global	_ledOpen

;; *************** function _ledOpen *****************
;; Defined at:
;;		line 381 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
;;		_ledShow
;; This function uses a non-reentrant model
;;
psect	text35,local,class=CODE,delta=2,merge=1,group=0
	line	381
global __ptext35
__ptext35:	;psect for function _ledOpen
psect	text35
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	381
	global	__size_of_ledOpen
	__size_of_ledOpen	equ	__end_of_ledOpen-_ledOpen
	
_ledOpen:	
;incstack = 0
	opt	stack 1
; Regs used in _ledOpen: [wreg-fsr0h+status,2+status,0]
;ledOpen@hight stored from wreg
	movwf	(ledOpen@hight)
	line	384
	
i1l3271:	
;main.c: 384: switch(hight)
	goto	i1l3275
	line	386
;main.c: 385: {
;main.c: 386: case 1:
	
i1l1022:	
	line	387
;main.c: 387: TRISB &= 0xEF;
	bcf	(5)+(4/8),(4)&7	;volatile
	line	388
;main.c: 388: RB4 = 1;
	bsf	(52/8),(52)&7	;volatile
	line	389
;main.c: 389: break;
	goto	i1l3279
	line	390
;main.c: 390: case 2:
	
i1l1024:	
	line	391
;main.c: 391: TRISB &= 0xDF;
	bcf	(5)+(5/8),(5)&7	;volatile
	line	392
;main.c: 392: RB5 = 1;
	bsf	(53/8),(53)&7	;volatile
	line	393
;main.c: 393: break;
	goto	i1l3279
	line	394
;main.c: 394: case 3:
	
i1l1025:	
	line	395
;main.c: 395: TRISA &= 0xEF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(4/8),(4)&7	;volatile
	line	396
;main.c: 396: RA4 = 1;
	bsf	(1076/8)^080h,(1076)&7	;volatile
	line	397
;main.c: 397: break;
	goto	i1l3279
	line	398
;main.c: 398: case 4:
	
i1l1026:	
	line	399
;main.c: 399: TRISA &= 0xDF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(5/8),(5)&7	;volatile
	line	400
;main.c: 400: RA5 = 1;
	bsf	(1077/8)^080h,(1077)&7	;volatile
	line	401
;main.c: 401: break;
	goto	i1l3279
	line	402
;main.c: 402: case 5:
	
i1l1027:	
	line	403
;main.c: 403: TRISB &= 0x7F;
	bcf	(5)+(7/8),(7)&7	;volatile
	line	404
;main.c: 404: RB7 = 1;
	bsf	(55/8),(55)&7	;volatile
	line	405
;main.c: 405: break;
	goto	i1l3279
	line	384
	
i1l3275:	
	movf	(ledOpen@hight),w
	; Switch size 1, requested type "space"
; Number of cases is 5, Range of values is 1 to 5
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           16     9 (average)
; direct_byte           20    10 (fixed)
; jumptable            263     9 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	1^0	; case 1
	skipnz
	goto	i1l1022
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1024
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1025
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1026
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1027
	goto	i1l3279
	opt asmopt_pop

	line	411
;main.c: 410: {
;main.c: 411: case 1:
	
i1l1030:	
	line	412
;main.c: 412: TRISB &= 0xEF;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(5)+(4/8),(4)&7	;volatile
	line	413
;main.c: 413: RB4 = 0;
	bcf	(52/8),(52)&7	;volatile
	line	414
;main.c: 414: break;
	goto	i1l1037
	line	415
;main.c: 415: case 2:
	
i1l1032:	
	line	416
;main.c: 416: TRISB &= 0xDF;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(5)+(5/8),(5)&7	;volatile
	line	417
;main.c: 417: RB5 = 0;
	bcf	(53/8),(53)&7	;volatile
	line	418
;main.c: 418: break;
	goto	i1l1037
	line	419
;main.c: 419: case 3:
	
i1l1033:	
	line	420
;main.c: 420: TRISA &= 0xEF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(4/8),(4)&7	;volatile
	line	421
;main.c: 421: RA4 = 0;
	bcf	(1076/8)^080h,(1076)&7	;volatile
	line	422
;main.c: 422: break;
	goto	i1l1037
	line	423
;main.c: 423: case 4:
	
i1l1034:	
	line	424
;main.c: 424: TRISA &= 0xDF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(5/8),(5)&7	;volatile
	line	425
;main.c: 425: RA5 = 0;
	bcf	(1077/8)^080h,(1077)&7	;volatile
	line	426
;main.c: 426: break;
	goto	i1l1037
	line	427
;main.c: 427: case 5:
	
i1l1035:	
	line	428
;main.c: 428: TRISB &= 0x7F;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(5)+(7/8),(7)&7	;volatile
	line	429
;main.c: 429: RB7 = 0;
	bcf	(55/8),(55)&7	;volatile
	line	430
;main.c: 430: break;
	goto	i1l1037
	line	409
	
i1l3279:	
	movf	(ledOpen@low),w
	; Switch size 1, requested type "space"
; Number of cases is 5, Range of values is 1 to 5
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           16     9 (average)
; direct_byte           20    10 (fixed)
; jumptable            263     9 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	1^0	; case 1
	skipnz
	goto	i1l1030
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1032
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1033
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1034
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1035
	goto	i1l1037
	opt asmopt_pop

	line	435
	
i1l1037:	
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
