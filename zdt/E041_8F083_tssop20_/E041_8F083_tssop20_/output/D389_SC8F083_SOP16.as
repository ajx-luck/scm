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
	global	_powerFlag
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
	global	_lowBatTime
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

_powerFlag:
       ds      1

_showBatStep:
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

_lowBatTime:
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
	movlw	low((__pbssBANK1)+029h)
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
??_showWork:	; 1 bytes @ 0x0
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
;!    BSS         82
;!    Persistent  1
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMMON           14      5      10
;!    BANK0            80     39      79
;!    BANK1            80      4      45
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
;! (0) _main                                                 0     0      0   11861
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
;! (1) _chrgCtr                                              0     0      0     603
;!                         _showBatLed
;!                           _showWork
;! ---------------------------------------------------------------------------------
;! (2) _showWork                                             0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _showBatLed                                           0     0      0     603
;!                            ___lbdiv
;!                            ___lbmod
;! ---------------------------------------------------------------------------------
;! (3) ___lbmod                                              5     4      1     297
;!                                              0 BANK0      5     4      1
;! ---------------------------------------------------------------------------------
;! (3) ___lbdiv                                              4     3      1     306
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
;!BANK1               50      4      2D       6       56.3%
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
;!DATA                 0      0      86       9        0.0%
;!ABS                  0      0      86       8        0.0%
;!NULL                 0      0       0       0        0.0%
;!STACK                0      0       0       2        0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 879 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
	line	879
global __pmaintext
__pmaintext:	;psect for function _main
psect	maintext
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	879
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
;incstack = 0
	opt	stack 1
; Regs used in _main: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	881
	
l5044:	
;main.c: 882: firstLock = 1;
	fcall	_Init_System
	line	883
	
l5046:	
;main.c: 883: firstTime = 250;
	movlw	low(0FAh)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_firstTime)
	line	887
	
l5048:	
;main.c: 885: {
;main.c: 887: if(B_MainLoop)
	btfss	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	goto	u5421
	goto	u5420
u5421:
	goto	l5048
u5420:
	line	889
	
l5050:	
;main.c: 888: {
;main.c: 889: B_MainLoop = 0;
	bcf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	line	890
# 890 "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
clrwdt ;# 
psect	maintext
	line	891
	
l5052:	
;main.c: 891: CheckTouchKey();
	fcall	_CheckTouchKey
	line	892
	
l5054:	
;main.c: 892: chrgCtr();
	fcall	_chrgCtr
	line	893
	
l5056:	
;main.c: 893: Refurbish_Sfr();
	fcall	_Refurbish_Sfr
	line	894
	
l5058:	
;main.c: 894: KeyServer();
	fcall	_KeyServer
	line	895
	
l5060:	
;main.c: 895: workCtr();
	fcall	_workCtr
	line	896
	
l5062:	
;main.c: 896: setBatStep();
	fcall	_setBatStep
	line	897
	
l5064:	
;main.c: 897: if(firstTime == 0 && chrgFlag == 0 && workStep == 0 )
	movf	((_firstTime)),w
	btfss	status,2
	goto	u5431
	goto	u5430
u5431:
	goto	l5074
u5430:
	
l5066:	
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u5441
	goto	u5440
u5441:
	goto	l5074
u5440:
	
l5068:	
	movf	((_workStep)),w
	btfss	status,2
	goto	u5451
	goto	u5450
u5451:
	goto	l5074
u5450:
	line	899
	
l5070:	
;main.c: 898: {
;main.c: 899: showNumShi = 0;
	clrf	(_showNumShi)
	line	900
;main.c: 900: showNumGe = 0;
	clrf	(_showNumGe)
	line	901
	
l5072:	
;main.c: 901: WorkSleep();
	fcall	_WorkSleep
	line	902
;main.c: 902: }
	goto	l5048
	line	905
	
l5074:	
;main.c: 903: else
;main.c: 904: {
;main.c: 905: time = 0;
	clrf	(_time)
	clrf	(_time+1)
	goto	l5048
	global	start
	ljmp	start
	opt stack 0
	line	909
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_workCtr

;; *************** function _workCtr *****************
;; Defined at:
;;		line 777 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
	line	777
global __ptext1
__ptext1:	;psect for function _workCtr
psect	text1
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	777
	global	__size_of_workCtr
	__size_of_workCtr	equ	__end_of_workCtr-_workCtr
	
_workCtr:	
;incstack = 0
	opt	stack 2
; Regs used in _workCtr: [wreg+status,2+status,0+pclath+cstack]
	line	779
	
l4930:	
;main.c: 779: test_adc = ADC_Sample(31, 0);
	bcf	status, 5	;RP0=0, select bank0
	clrf	(ADC_Sample@adldo)
	movlw	low(01Fh)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	780
	
l4932:	
;main.c: 780: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u5211
	goto	u5210
u5211:
	goto	l4938
u5210:
	line	784
	
l4934:	
;main.c: 781: {
;main.c: 782: volatile unsigned long power_temp;
;main.c: 784: power_temp = (unsigned long)(((4096UL*1.2*1000))/adresult);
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

	line	785
	
l4936:	
;main.c: 785: power_ad = (unsigned int)(power_temp);
	movf	(workCtr@power_temp+1)^080h,w	;volatile
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_power_ad+1)	;volatile
	bsf	status, 5	;RP0=1, select bank1
	movf	(workCtr@power_temp)^080h,w	;volatile
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_power_ad)	;volatile
	line	788
	
l4938:	
;main.c: 786: }
;main.c: 788: if(power_ad < 3000)
	movlw	0Bh
	subwf	(_power_ad+1),w	;volatile
	movlw	0B8h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5221
	goto	u5220
u5221:
	goto	l4946
u5220:
	line	790
	
l4940:	
;main.c: 789: {
;main.c: 790: if(++lowBatTime > 1000)
	incf	(_lowBatTime),f
	skipnz
	incf	(_lowBatTime+1),f
	movlw	03h
	subwf	((_lowBatTime+1)),w
	movlw	0E9h
	skipnz
	subwf	((_lowBatTime)),w
	skipc
	goto	u5231
	goto	u5230
u5231:
	goto	l4948
u5230:
	line	792
	
l4942:	
;main.c: 791: {
;main.c: 792: lowBatTime = 0;
	clrf	(_lowBatTime)
	clrf	(_lowBatTime+1)
	line	793
	
l4944:	
;main.c: 793: lowBatLock = 1;
	clrf	(_lowBatLock)
	incf	(_lowBatLock),f
	line	794
;main.c: 794: modeStep = 0;
	clrf	(_modeStep)
	line	795
;main.c: 795: workStep = 0;
	clrf	(_workStep)
	line	796
;main.c: 796: powerFlag = 0;
	clrf	(_powerFlag)
	line	797
;main.c: 797: showWorkMinute = 0;
	clrf	(_showWorkMinute)
	line	798
;main.c: 798: count60s = 0;
	clrf	(_count60s)
	line	799
;main.c: 799: showBatStep = 0;
	clrf	(_showBatStep)
	goto	l4948
	line	804
	
l4946:	
;main.c: 802: else
;main.c: 803: {
;main.c: 804: lowBatTime = 0;
	clrf	(_lowBatTime)
	clrf	(_lowBatTime+1)
	line	806
	
l4948:	
;main.c: 805: }
;main.c: 806: if(firstTime > 0)
	movf	((_firstTime)),w
	btfsc	status,2
	goto	u5241
	goto	u5240
u5241:
	goto	l4952
u5240:
	line	808
	
l4950:	
;main.c: 807: {
;main.c: 808: firstTime--;
	decf	(_firstTime),f
	line	810
	
l4952:	
;main.c: 809: }
;main.c: 810: if(++count1s >= 250)
	movlw	low(0FAh)
	incf	(_count1s),f
	subwf	((_count1s)),w
	skipc
	goto	u5251
	goto	u5250
u5251:
	goto	l4964
u5250:
	line	812
	
l4954:	
;main.c: 811: {
;main.c: 812: count1s = 0;
	clrf	(_count1s)
	line	813
	
l4956:	
;main.c: 813: if(++count60s >= 60)
	movlw	low(03Ch)
	incf	(_count60s),f
	subwf	((_count60s)),w
	skipc
	goto	u5261
	goto	u5260
u5261:
	goto	l4964
u5260:
	line	815
	
l4958:	
;main.c: 814: {
;main.c: 815: count60s = 0;
	clrf	(_count60s)
	line	816
	
l4960:	
;main.c: 816: if(showWorkMinute > 0)
	movf	((_showWorkMinute)),w
	btfsc	status,2
	goto	u5271
	goto	u5270
u5271:
	goto	l4964
u5270:
	line	818
	
l4962:	
;main.c: 817: {
;main.c: 818: showWorkMinute--;
	decf	(_showWorkMinute),f
	line	822
	
l4964:	
;main.c: 819: }
;main.c: 820: }
;main.c: 821: }
;main.c: 822: if(showWorkMinute == 0)
	movf	((_showWorkMinute)),w
	btfss	status,2
	goto	u5281
	goto	u5280
u5281:
	goto	l4968
u5280:
	line	824
	
l4966:	
;main.c: 823: {
;main.c: 824: modeStep = 0;
	clrf	(_modeStep)
	line	825
;main.c: 825: workStep = 0;
	clrf	(_workStep)
	line	826
;main.c: 826: powerFlag = 0;
	clrf	(_powerFlag)
	line	827
;main.c: 827: showWorkMinute = 0;
	clrf	(_showWorkMinute)
	line	828
;main.c: 828: count60s = 0;
	clrf	(_count60s)
	line	831
	
l4968:	
;main.c: 829: }
;main.c: 831: if(workStep > 1)
	movlw	low(02h)
	subwf	(_workStep),w
	skipc
	goto	u5291
	goto	u5290
u5291:
	goto	l4974
u5290:
	line	833
	
l4970:	
;main.c: 832: {
;main.c: 833: pwmInit();
	fcall	_pwmInit
	line	834
	
l4972:	
;main.c: 834: PWMD2L = cDuty;
	movf	(_cDuty),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(155)^080h	;volatile
	line	835
;main.c: 835: }
	goto	l4984
	line	836
	
l4974:	
;main.c: 836: else if(workStep == 1 && count1s < 175)
		decf	((_workStep)),w
	btfss	status,2
	goto	u5301
	goto	u5300
u5301:
	goto	l4982
u5300:
	
l4976:	
	movlw	low(0AFh)
	subwf	(_count1s),w
	skipnc
	goto	u5311
	goto	u5310
u5311:
	goto	l4982
u5310:
	goto	l4970
	line	843
	
l4982:	
;main.c: 841: else
;main.c: 842: {
;main.c: 843: pwmStop();
	fcall	_pwmStop
	line	846
	
l4984:	
;main.c: 844: }
;main.c: 846: if(workStep == 1)
	bcf	status, 5	;RP0=0, select bank0
		decf	((_workStep)),w
	btfss	status,2
	goto	u5321
	goto	u5320
u5321:
	goto	l4988
u5320:
	line	848
	
l4986:	
;main.c: 847: {
;main.c: 848: maxDuty = 70;
	movlw	low(046h)
	movwf	(_maxDuty)
	line	849
;main.c: 849: }
	goto	l5002
	line	850
	
l4988:	
;main.c: 850: else if(workStep == 2)
		movlw	2
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u5331
	goto	u5330
u5331:
	goto	l4992
u5330:
	goto	l4986
	line	854
	
l4992:	
;main.c: 854: else if(workStep == 3)
		movlw	3
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u5341
	goto	u5340
u5341:
	goto	l4996
u5340:
	line	856
	
l4994:	
;main.c: 855: {
;main.c: 856: maxDuty = 85;
	movlw	low(055h)
	movwf	(_maxDuty)
	line	857
;main.c: 857: }
	goto	l5002
	line	858
	
l4996:	
;main.c: 858: else if(workStep == 4)
		movlw	4
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u5351
	goto	u5350
u5351:
	goto	l5000
u5350:
	line	860
	
l4998:	
;main.c: 859: {
;main.c: 860: maxDuty = 100;
	movlw	low(064h)
	movwf	(_maxDuty)
	line	861
;main.c: 861: }
	goto	l5002
	line	864
	
l5000:	
;main.c: 862: else
;main.c: 863: {
;main.c: 864: maxDuty = 0;
	clrf	(_maxDuty)
	line	866
	
l5002:	
;main.c: 865: }
;main.c: 866: if(cDuty < maxDuty)
	movf	(_maxDuty),w
	subwf	(_cDuty),w
	skipnc
	goto	u5361
	goto	u5360
u5361:
	goto	l5006
u5360:
	line	868
	
l5004:	
;main.c: 867: {
;main.c: 868: cDuty++;
	incf	(_cDuty),f
	line	869
;main.c: 869: }
	goto	l1164
	line	872
	
l5006:	
;main.c: 870: else
;main.c: 871: {
;main.c: 872: cDuty = maxDuty;
	movf	(_maxDuty),w
	movwf	(_cDuty)
	line	874
	
l1164:	
	return
	opt stack 0
GLOBAL	__end_of_workCtr
	__end_of_workCtr:
	signat	_workCtr,89
	global	_pwmStop

;; *************** function _pwmStop *****************
;; Defined at:
;;		line 749 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
	line	749
global __ptext2
__ptext2:	;psect for function _pwmStop
psect	text2
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	749
	global	__size_of_pwmStop
	__size_of_pwmStop	equ	__end_of_pwmStop-_pwmStop
	
_pwmStop:	
;incstack = 0
	opt	stack 3
; Regs used in _pwmStop: [status,2]
	line	751
	
l4422:	
;main.c: 751: PWMD2L = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(155)^080h	;volatile
	line	752
	
l4424:	
;main.c: 752: PWMCON0 &= 0xFB;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(21)+(2/8),(2)&7	;volatile
	line	753
	
l4426:	
;main.c: 753: PORTA &= 0xFB;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(134)^080h+(2/8),(2)&7	;volatile
	line	754
;main.c: 754: pwmFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_pwmFlag)
	line	755
	
l1132:	
	return
	opt stack 0
GLOBAL	__end_of_pwmStop
	__end_of_pwmStop:
	signat	_pwmStop,89
	global	_pwmInit

;; *************** function _pwmInit *****************
;; Defined at:
;;		line 733 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
	line	733
global __ptext3
__ptext3:	;psect for function _pwmInit
psect	text3
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	733
	global	__size_of_pwmInit
	__size_of_pwmInit	equ	__end_of_pwmInit-_pwmInit
	
_pwmInit:	
;incstack = 0
	opt	stack 3
; Regs used in _pwmInit: [wreg+status,2+status,0]
	line	735
	
l4406:	
;main.c: 735: if(pwmFlag)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_pwmFlag)),w
	btfsc	status,2
	goto	u4291
	goto	u4290
u4291:
	goto	l4410
u4290:
	goto	l1129
	line	739
	
l4410:	
;main.c: 738: }
;main.c: 739: PWMTH = 0x00;
	clrf	(24)	;volatile
	line	740
	
l4412:	
;main.c: 740: PWMTL = 100;
	movlw	low(064h)
	movwf	(23)	;volatile
	line	741
	
l4414:	
;main.c: 741: PWMD23H = 0x00;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(158)^080h	;volatile
	line	742
;main.c: 742: PWMD2L = maxDuty;
	bcf	status, 5	;RP0=0, select bank0
	movf	(_maxDuty),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(155)^080h	;volatile
	line	743
;main.c: 743: PWMCON1 = 0xC0;
	movlw	low(0C0h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(22)	;volatile
	line	744
	
l4416:	
;main.c: 744: PWMCON2 = 0x00;
	clrf	(29)	;volatile
	line	745
	
l4418:	
;main.c: 745: PWMCON0 |= 0x24;
	movlw	low(024h)
	iorwf	(21),f	;volatile
	line	746
	
l4420:	
;main.c: 746: pwmFlag = 1;
	clrf	(_pwmFlag)
	incf	(_pwmFlag),f
	line	747
	
l1129:	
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
	
l4710:	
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
	
l1758:	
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
	
l4644:	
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
	goto	u4651
	goto	u4650
u4651:
	goto	l4648
u4650:
	line	50
	
l4646:	
	clrf	(?___fttol)
	clrf	(?___fttol+1)
	clrf	(?___fttol+2)
	clrf	(?___fttol+3)
	goto	l1649
	line	51
	
l4648:	
	movf	(___fttol@f1),w
	movwf	((??___fttol+0)+0)
	movf	(___fttol@f1+1),w
	movwf	((??___fttol+0)+0+1)
	movf	(___fttol@f1+2),w
	movwf	((??___fttol+0)+0+2)
	movlw	017h
u4665:
	clrc
	rrf	(??___fttol+0)+2,f
	rrf	(??___fttol+0)+1,f
	rrf	(??___fttol+0)+0,f
u4660:
	addlw	-1
	skipz
	goto	u4665
	movf	0+(??___fttol+0)+0,w
	movwf	(___fttol@sign1)
	line	52
	
l4650:	
	bsf	(___fttol@f1)+(15/8),(15)&7
	line	53
	
l4652:	
	movlw	0FFh
	andwf	(___fttol@f1),f
	movlw	0FFh
	andwf	(___fttol@f1+1),f
	movlw	0
	andwf	(___fttol@f1+2),f
	line	54
	
l4654:	
	movf	(___fttol@f1),w
	movwf	(___fttol@lval)
	movf	(___fttol@f1+1),w
	movwf	((___fttol@lval))+1
	movf	(___fttol@f1+2),w
	movwf	((___fttol@lval))+2
	clrf	((___fttol@lval))+3
	line	55
	
l4656:	
	movlw	08Eh
	subwf	(___fttol@exp1),f
	line	56
	
l4658:	
	btfss	(___fttol@exp1),7
	goto	u4671
	goto	u4670
u4671:
	goto	l4668
u4670:
	line	57
	
l4660:	
	movf	(___fttol@exp1),w
	xorlw	80h
	addlw	-((-15)^80h)
	skipnc
	goto	u4681
	goto	u4680
u4681:
	goto	l4664
u4680:
	goto	l4646
	line	60
	
l4664:	
	clrc
	rrf	(___fttol@lval+3),f
	rrf	(___fttol@lval+2),f
	rrf	(___fttol@lval+1),f
	rrf	(___fttol@lval),f
	line	61
	
l4666:	
	incfsz	(___fttol@exp1),f
	goto	u4691
	goto	u4690
u4691:
	goto	l4664
u4690:
	goto	l4676
	line	63
	
l4668:	
	movlw	low(018h)
	subwf	(___fttol@exp1),w
	skipc
	goto	u4701
	goto	u4700
u4701:
	goto	l4674
u4700:
	goto	l4646
	line	66
	
l4672:	
	clrc
	rlf	(___fttol@lval),f
	rlf	(___fttol@lval+1),f
	rlf	(___fttol@lval+2),f
	rlf	(___fttol@lval+3),f
	line	67
	decf	(___fttol@exp1),f
	line	65
	
l4674:	
	movf	((___fttol@exp1)),w
	btfss	status,2
	goto	u4711
	goto	u4710
u4711:
	goto	l4672
u4710:
	line	70
	
l4676:	
	movf	((___fttol@sign1)),w
	btfsc	status,2
	goto	u4721
	goto	u4720
u4721:
	goto	l4680
u4720:
	line	71
	
l4678:	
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
	
l4680:	
	movf	(___fttol@lval+3),w
	movwf	(?___fttol+3)
	movf	(___fttol@lval+2),w
	movwf	(?___fttol+2)
	movf	(___fttol@lval+1),w
	movwf	(?___fttol+1)
	movf	(___fttol@lval),w
	movwf	(?___fttol)

	line	73
	
l1649:	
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
	
l4604:	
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
	goto	u4611
	goto	u4610
u4611:
	goto	l4608
u4610:
	line	64
	
l4606:	
	clrf	(?___ftdiv)
	clrf	(?___ftdiv+1)
	clrf	(?___ftdiv+2)
	goto	l1613
	line	65
	
l4608:	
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
	goto	u4621
	goto	u4620
u4621:
	goto	l1614
u4620:
	line	66
	
l4610:	
	clrf	(?___ftdiv)
	clrf	(?___ftdiv+1)
	clrf	(?___ftdiv+2)
	goto	l1613
	
l1614:	
	line	67
	clrf	(___ftdiv@f3)
	clrf	(___ftdiv@f3+1)
	clrf	(___ftdiv@f3+2)
	line	68
	
l4612:	
	movlw	low(089h)
	addwf	(___ftdiv@sign),w
	movwf	(??___ftdiv+0)+0
	movf	0+(??___ftdiv+0)+0,w
	subwf	(___ftdiv@exp),f
	line	69
	
l4614:	
	movf	0+(___ftdiv@f1)+02h,w
	movwf	(___ftdiv@sign)
	line	70
	
l4616:	
	movf	0+(___ftdiv@f2)+02h,w
	xorwf	(___ftdiv@sign),f
	line	71
	
l4618:	
	movlw	low(080h)
	andwf	(___ftdiv@sign),f
	line	72
	
l4620:	
	bsf	(___ftdiv@f1)+(15/8),(15)&7
	line	73
	
l4622:	
	movlw	0FFh
	andwf	(___ftdiv@f1),f
	movlw	0FFh
	andwf	(___ftdiv@f1+1),f
	movlw	0
	andwf	(___ftdiv@f1+2),f
	line	74
	
l4624:	
	bsf	(___ftdiv@f2)+(15/8),(15)&7
	line	75
	
l4626:	
	movlw	0FFh
	andwf	(___ftdiv@f2),f
	movlw	0FFh
	andwf	(___ftdiv@f2+1),f
	movlw	0
	andwf	(___ftdiv@f2+2),f
	line	76
	
l4628:	
	movlw	low(018h)
	movwf	(___ftdiv@cntr)
	line	78
	
l4630:	
	clrc
	rlf	(___ftdiv@f3),f
	rlf	(___ftdiv@f3+1),f
	rlf	(___ftdiv@f3+2),f
	line	79
	movf	(___ftdiv@f2+2),w
	subwf	(___ftdiv@f1+2),w
	skipz
	goto	u4635
	movf	(___ftdiv@f2+1),w
	subwf	(___ftdiv@f1+1),w
	skipz
	goto	u4635
	movf	(___ftdiv@f2),w
	subwf	(___ftdiv@f1),w
u4635:
	skipc
	goto	u4631
	goto	u4630
u4631:
	goto	l4636
u4630:
	line	80
	
l4632:	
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
	
l4634:	
	bsf	(___ftdiv@f3)+(0/8),(0)&7
	line	83
	
l4636:	
	clrc
	rlf	(___ftdiv@f1),f
	rlf	(___ftdiv@f1+1),f
	rlf	(___ftdiv@f1+2),f
	line	84
	
l4638:	
	decfsz	(___ftdiv@cntr),f
	goto	u4641
	goto	u4640
u4641:
	goto	l4630
u4640:
	line	85
	
l4640:	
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
	
l1613:	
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
	
l4156:	
	movf	((___ftpack@exp)),w
	btfsc	status,2
	goto	u3861
	goto	u3860
u3861:
	goto	l1560
u3860:
	
l4158:	
	movf	(___ftpack@arg+2),w
	iorwf	(___ftpack@arg+1),w
	iorwf	(___ftpack@arg),w
	skipz
	goto	u3871
	goto	u3870
u3871:
	goto	l4162
u3870:
	
l1560:	
	line	65
	clrf	(?___ftpack)
	clrf	(?___ftpack+1)
	clrf	(?___ftpack+2)
	goto	l1561
	line	67
	
l4160:	
	incf	(___ftpack@exp),f
	line	68
	clrc
	rrf	(___ftpack@arg+2),f
	rrf	(___ftpack@arg+1),f
	rrf	(___ftpack@arg),f
	line	66
	
l4162:	
	movlw	low highword(0FE0000h)
	andwf	(___ftpack@arg+2),w
	btfss	status,2
	goto	u3881
	goto	u3880
u3881:
	goto	l4160
u3880:
	goto	l4166
	line	71
	
l4164:	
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
	
l4166:	
	movlw	low highword(0FF0000h)
	andwf	(___ftpack@arg+2),w
	btfss	status,2
	goto	u3891
	goto	u3890
u3891:
	goto	l4164
u3890:
	goto	l4170
	line	76
	
l4168:	
	decf	(___ftpack@exp),f
	line	77
	clrc
	rlf	(___ftpack@arg),f
	rlf	(___ftpack@arg+1),f
	rlf	(___ftpack@arg+2),f
	line	75
	
l4170:	
	btfsc	(___ftpack@arg+1),(15)&7
	goto	u3901
	goto	u3900
u3901:
	goto	l1572
u3900:
	
l4172:	
	movlw	low(02h)
	subwf	(___ftpack@exp),w
	skipnc
	goto	u3911
	goto	u3910
u3911:
	goto	l4168
u3910:
	
l1572:	
	line	79
	btfsc	(___ftpack@exp),(0)&7
	goto	u3921
	goto	u3920
u3921:
	goto	l1573
u3920:
	line	80
	
l4174:	
	bcf	(___ftpack@arg)+(15/8),(15)&7
	
l1573:	
	line	81
	clrc
	rrf	(___ftpack@exp),f
	line	82
	
l4176:	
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
	goto	u3931
	goto	u3930
u3931:
	goto	l1574
u3930:
	line	84
	
l4178:	
	bsf	(___ftpack@arg)+(23/8),(23)&7
	
l1574:	
	line	85
	line	86
	
l1561:	
	return
	opt stack 0
GLOBAL	__end_of___ftpack
	__end_of___ftpack:
	signat	___ftpack,12411
	global	_ADC_Sample

;; *************** function _ADC_Sample *****************
;; Defined at:
;;		line 311 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
	line	311
global __ptext8
__ptext8:	;psect for function _ADC_Sample
psect	text8
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	311
	global	__size_of_ADC_Sample
	__size_of_ADC_Sample	equ	__end_of_ADC_Sample-_ADC_Sample
	
_ADC_Sample:	
;incstack = 0
	opt	stack 3
; Regs used in _ADC_Sample: [wreg+status,2+status,0]
;ADC_Sample@adch stored from wreg
	movwf	(ADC_Sample@adch)
	line	313
	
l4314:	
;main.c: 313: volatile unsigned long adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	314
	
l4316:	
;main.c: 314: volatile unsigned int admin = 0, admax = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	315
;main.c: 315: volatile unsigned int ad_temp = 0;
	clrf	(ADC_Sample@ad_temp)	;volatile
	clrf	(ADC_Sample@ad_temp+1)	;volatile
	line	317
	
l4318:	
;main.c: 317: if ((!LDO_EN) && (adldo & 0x04) )
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1202/8)^080h,(1202)&7	;volatile
	goto	u4111
	goto	u4110
u4111:
	goto	l4324
u4110:
	
l4320:	
	bcf	status, 5	;RP0=0, select bank0
	btfss	(ADC_Sample@adldo),(2)&7
	goto	u4121
	goto	u4120
u4121:
	goto	l4324
u4120:
	line	320
	
l4322:	
;main.c: 318: {
;main.c: 320: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	line	321
;main.c: 321: _delay((unsigned long)((100)*(8000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	66
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
movwf	((??_ADC_Sample+0)+0),f
	u5467:
decfsz	(??_ADC_Sample+0)+0,f
	goto	u5467
opt asmopt_pop

	line	322
;main.c: 322: }
	goto	l4326
	line	324
	
l4324:	
;main.c: 323: else
;main.c: 324: ADCON1 = adldo;
	bcf	status, 5	;RP0=0, select bank0
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	line	326
	
l4326:	
;main.c: 326: if(adch & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(ADC_Sample@adch),(4)&7
	goto	u4131
	goto	u4130
u4131:
	goto	l4332
u4130:
	line	328
	
l4328:	
;main.c: 327: {
;main.c: 328: CHS4 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1206/8)^080h,(1206)&7	;volatile
	line	329
	
l4330:	
;main.c: 329: adch &= 0x0f;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(ADC_Sample@adch),f
	line	331
	
l4332:	
	line	332
	
l4334:	
;main.c: 332: for (i = 0; i < 10; i++)
	clrf	(ADC_Sample@i)
	line	334
	
l4340:	
;main.c: 333: {
;main.c: 334: ADCON0 = (unsigned char)(0X41 | (adch << 2));
	movf	(ADC_Sample@adch),w
	movwf	(??_ADC_Sample+0)+0
	movlw	(02h)-1
u4145:
	clrc
	rlf	(??_ADC_Sample+0)+0,f
	addlw	-1
	skipz
	goto	u4145
	clrc
	rlf	(??_ADC_Sample+0)+0,w
	iorlw	041h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	335
# 335 "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
nop ;# 
	line	336
# 336 "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
nop ;# 
	line	337
# 337 "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
nop ;# 
	line	338
# 338 "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
nop ;# 
psect	text8
	line	339
	
l4342:	
;main.c: 339: GODONE = 1;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bsf	(1193/8)^080h,(1193)&7	;volatile
	line	341
	
l4344:	
;main.c: 341: unsigned char j = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(ADC_Sample@j)
	line	342
;main.c: 342: while (GODONE)
	goto	l1005
	
l1006:	
	line	344
;main.c: 343: {
;main.c: 344: _delay((unsigned long)((2)*(8000000/4000000.0)));
		opt asmopt_push
	opt asmopt_off
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	opt asmopt_pop

	line	346
;main.c: 346: if (0 == (--j))
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	decfsz	(ADC_Sample@j),f
	goto	u4151
	goto	u4150
u4151:
	goto	l1005
u4150:
	line	347
	
l4346:	
;main.c: 347: return 0;
	movlw	low(0)
	goto	l1008
	line	348
	
l1005:	
	line	342
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1193/8)^080h,(1193)&7	;volatile
	goto	u4161
	goto	u4160
u4161:
	goto	l1006
u4160:
	line	350
	
l4350:	
;main.c: 348: }
;main.c: 350: ad_temp = (unsigned int)((ADRESH << 4) + (ADRESL >> 4));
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
	
l4352:	
	bsf	status, 5	;RP0=1, select bank1
	swapf	(152)^080h,w	;volatile
	andlw	(0ffh shr 4) & 0ffh
	bcf	status, 5	;RP0=0, select bank0
	addwf	(ADC_Sample@ad_temp),f	;volatile
	skipnc
	incf	(ADC_Sample@ad_temp+1),f	;volatile
	line	352
	
l4354:	
;main.c: 352: if (0 == admax)
	movf	((ADC_Sample@admax)),w	;volatile
iorwf	((ADC_Sample@admax+1)),w	;volatile
	btfss	status,2
	goto	u4171
	goto	u4170
u4171:
	goto	l4358
u4170:
	line	354
	
l4356:	
;main.c: 353: {
;main.c: 354: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	line	355
;main.c: 355: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	356
;main.c: 356: }
	goto	l1011
	line	357
	
l4358:	
;main.c: 357: else if (ad_temp > admax)
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	subwf	(ADC_Sample@admax+1),w	;volatile
	skipz
	goto	u4185
	movf	(ADC_Sample@ad_temp),w	;volatile
	subwf	(ADC_Sample@admax),w	;volatile
u4185:
	skipnc
	goto	u4181
	goto	u4180
u4181:
	goto	l4362
u4180:
	line	358
	
l4360:	
;main.c: 358: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	goto	l1011
	line	359
	
l4362:	
;main.c: 359: else if (ad_temp < admin)
	movf	(ADC_Sample@admin+1),w	;volatile
	subwf	(ADC_Sample@ad_temp+1),w	;volatile
	skipz
	goto	u4195
	movf	(ADC_Sample@admin),w	;volatile
	subwf	(ADC_Sample@ad_temp),w	;volatile
u4195:
	skipnc
	goto	u4191
	goto	u4190
u4191:
	goto	l1011
u4190:
	line	360
	
l4364:	
;main.c: 360: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	362
	
l1011:	
;main.c: 362: adsum += ad_temp;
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
	goto	u4201
	addwf	(ADC_Sample@adsum+1),f	;volatile
u4201:
	movf	2+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u4202
	addwf	(ADC_Sample@adsum+2),f	;volatile
u4202:
	movf	3+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u4203
	addwf	(ADC_Sample@adsum+3),f	;volatile
u4203:

	line	332
	
l4366:	
	incf	(ADC_Sample@i),f
	
l4368:	
	movlw	low(0Ah)
	subwf	(ADC_Sample@i),w
	skipc
	goto	u4211
	goto	u4210
u4211:
	goto	l4340
u4210:
	line	364
	
l4370:	
;main.c: 363: }
;main.c: 364: adsum -= admax;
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
	goto	u4225
	goto	u4226
u4225:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u4226:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u4227
	goto	u4228
u4227:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u4228:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u4229
	goto	u4220
u4229:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u4220:

	line	365
;main.c: 365: if (adsum >= admin)
	movf	(ADC_Sample@admin),w	;volatile
	movwf	((??_ADC_Sample+0)+0)
	movf	(ADC_Sample@admin+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	clrf	((??_ADC_Sample+0)+0+2)
	clrf	((??_ADC_Sample+0)+0+3)
	movf	3+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+3),w	;volatile
	skipz
	goto	u4235
	movf	2+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+2),w	;volatile
	skipz
	goto	u4235
	movf	1+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+1),w	;volatile
	skipz
	goto	u4235
	movf	0+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum),w	;volatile
u4235:
	skipc
	goto	u4231
	goto	u4230
u4231:
	goto	l1015
u4230:
	line	366
	
l4372:	
;main.c: 366: adsum -= admin;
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
	goto	u4245
	goto	u4246
u4245:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u4246:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u4247
	goto	u4248
u4247:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u4248:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u4249
	goto	u4240
u4249:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u4240:

	goto	l4374
	line	367
	
l1015:	
	line	368
;main.c: 367: else
;main.c: 368: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	370
	
l4374:	
;main.c: 370: adresult = adsum >> 3;
	movf	(ADC_Sample@adsum),w	;volatile
	movwf	(??_ADC_Sample+0)+0
	movf	(ADC_Sample@adsum+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	movf	(ADC_Sample@adsum+2),w	;volatile
	movwf	((??_ADC_Sample+0)+0+2)
	movf	(ADC_Sample@adsum+3),w	;volatile
	movwf	((??_ADC_Sample+0)+0+3)
	movlw	03h
u4255:
	clrc
	rrf	(??_ADC_Sample+0)+3,f
	rrf	(??_ADC_Sample+0)+2,f
	rrf	(??_ADC_Sample+0)+1,f
	rrf	(??_ADC_Sample+0)+0,f
u4250:
	addlw	-1
	skipz
	goto	u4255
	movf	1+(??_ADC_Sample+0)+0,w
	movwf	(_adresult+1)	;volatile
	movf	0+(??_ADC_Sample+0)+0,w
	movwf	(_adresult)	;volatile
	line	372
	
l4376:	
;main.c: 372: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	373
	
l4378:	
;main.c: 373: admin = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	line	374
	
l4380:	
;main.c: 374: admax = 0;
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	375
	
l4382:	
;main.c: 375: return 0xA5;
	movlw	low(0A5h)
	line	377
	
l1008:	
	return
	opt stack 0
GLOBAL	__end_of_ADC_Sample
	__end_of_ADC_Sample:
	signat	_ADC_Sample,8313
	global	_setBatStep

;; *************** function _setBatStep *****************
;; Defined at:
;;		line 572 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
	line	572
global __ptext9
__ptext9:	;psect for function _setBatStep
psect	text9
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	572
	global	__size_of_setBatStep
	__size_of_setBatStep	equ	__end_of_setBatStep-_setBatStep
	
_setBatStep:	
;incstack = 0
	opt	stack 3
; Regs used in _setBatStep: [wreg+status,2+status,0+pclath+cstack]
	line	574
	
l4836:	
;main.c: 574: if(lowBatLock == 1)
		decf	((_lowBatLock)),w
	btfss	status,2
	goto	u4971
	goto	u4970
u4971:
	goto	l4840
u4970:
	line	576
	
l4838:	
;main.c: 575: {
;main.c: 576: showBatStep = 0;
	clrf	(_showBatStep)
	line	577
;main.c: 577: curBatStep = 0;
	clrf	(_curBatStep)
	line	578
;main.c: 578: }
	goto	l1107
	line	579
	
l4840:	
;main.c: 579: else if(power_ad < 3000)
	movlw	0Bh
	subwf	(_power_ad+1),w	;volatile
	movlw	0B8h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u4981
	goto	u4980
u4981:
	goto	l4850
u4980:
	line	581
	
l4842:	
;main.c: 580: {
;main.c: 581: if(count1s == 0)
	movf	((_count1s)),w
	btfss	status,2
	goto	u4991
	goto	u4990
u4991:
	goto	l1087
u4990:
	line	583
	
l4844:	
;main.c: 582: {
;main.c: 583: if(showBatStep > 1)
	movlw	low(02h)
	subwf	(_showBatStep),w
	skipc
	goto	u5001
	goto	u5000
u5001:
	goto	l1088
u5000:
	line	585
	
l4846:	
;main.c: 584: {
;main.c: 585: if(chrgFlag == 0)
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u5011
	goto	u5010
u5011:
	goto	l1090
u5010:
	line	586
	
l4848:	
;main.c: 586: showBatStep--;
	decf	(_showBatStep),f
	goto	l1090
	line	588
	
l1088:	
	line	590
;main.c: 588: else
;main.c: 589: {
;main.c: 590: showBatStep = 1;
	clrf	(_showBatStep)
	incf	(_showBatStep),f
	line	591
	
l1090:	
	line	592
;main.c: 591: }
;main.c: 592: curBatStep = 1;
	clrf	(_curBatStep)
	incf	(_curBatStep),f
	line	593
	
l1087:	
	line	594
;main.c: 593: }
;main.c: 594: curBatStep = 1;
	clrf	(_curBatStep)
	incf	(_curBatStep),f
	line	595
;main.c: 595: }
	goto	l1107
	line	598
	
l4850:	
;main.c: 596: else
;main.c: 597: {
;main.c: 598: if(power_ad < 3600)
	movlw	0Eh
	subwf	(_power_ad+1),w	;volatile
	movlw	010h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5021
	goto	u5020
u5021:
	goto	l4854
u5020:
	line	600
	
l4852:	
;main.c: 599: {
;main.c: 600: curBatStep = (power_ad - 3000)/30;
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
	line	601
;main.c: 601: }
	goto	l4856
	line	604
	
l4854:	
;main.c: 602: else
;main.c: 603: {
;main.c: 604: curBatStep = 20 + ((power_ad - 3600)/5);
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
	line	606
	
l4856:	
;main.c: 605: }
;main.c: 606: if(curBatStep > 99)
	movlw	low(064h)
	subwf	(_curBatStep),w
	skipc
	goto	u5031
	goto	u5030
u5031:
	goto	l4860
u5030:
	line	608
	
l4858:	
;main.c: 607: {
;main.c: 608: curBatStep = 99;
	movlw	low(063h)
	movwf	(_curBatStep)
	line	611
	
l4860:	
;main.c: 609: }
;main.c: 611: if(chrgFlag)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u5041
	goto	u5040
u5041:
	goto	l4886
u5040:
	line	613
	
l4862:	
;main.c: 612: {
;main.c: 613: if(chrgFullFlag && showBatStep < 99)
	movf	((_chrgFullFlag)),w
	btfsc	status,2
	goto	u5051
	goto	u5050
u5051:
	goto	l4872
u5050:
	
l4864:	
	movlw	low(063h)
	subwf	(_showBatStep),w
	skipnc
	goto	u5061
	goto	u5060
u5061:
	goto	l4872
u5060:
	line	615
	
l4866:	
;main.c: 614: {
;main.c: 615: if(++count15s >= 7500)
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
	goto	u5071
	goto	u5070
u5071:
	goto	l4874
u5070:
	line	617
	
l4868:	
;main.c: 616: {
;main.c: 617: count15s = 0;
	clrf	(_count15s)^080h
	clrf	(_count15s+1)^080h
	line	618
	
l4870:	
;main.c: 618: showBatStep++;
	incf	(_showBatStep),f
	goto	l4874
	line	623
	
l4872:	
;main.c: 621: else
;main.c: 622: {
;main.c: 623: count15s = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_count15s)^080h
	clrf	(_count15s+1)^080h
	line	625
	
l4874:	
;main.c: 624: }
;main.c: 625: if(curBatStep > showBatStep)
	bcf	status, 5	;RP0=0, select bank0
	movf	(_curBatStep),w
	subwf	(_showBatStep),w
	skipnc
	goto	u5081
	goto	u5080
u5081:
	goto	l4884
u5080:
	line	627
	
l4876:	
;main.c: 626: {
;main.c: 627: if(++count30s >= 15000 && showBatStep < 99)
	incf	(_count30s),f
	skipnz
	incf	(_count30s+1),f
	movlw	03Ah
	subwf	((_count30s+1)),w
	movlw	098h
	skipnz
	subwf	((_count30s)),w
	skipc
	goto	u5091
	goto	u5090
u5091:
	goto	l1091
u5090:
	
l4878:	
	movlw	low(063h)
	subwf	(_showBatStep),w
	skipnc
	goto	u5101
	goto	u5100
u5101:
	goto	l1091
u5100:
	line	629
	
l4880:	
;main.c: 628: {
;main.c: 629: count30s = 0;
	clrf	(_count30s)
	clrf	(_count30s+1)
	line	630
	
l4882:	
;main.c: 630: showBatStep++;
	incf	(_showBatStep),f
	goto	l1107
	line	636
	
l4884:	
;main.c: 634: else
;main.c: 635: {
;main.c: 636: count30s = 0;
	clrf	(_count30s)
	clrf	(_count30s+1)
	goto	l1107
	line	641
	
l4886:	
;main.c: 639: else
;main.c: 640: {
;main.c: 641: unsigned int tempSubBatTime = 15000;
	movlw	098h
	movwf	(setBatStep@tempSubBatTime)
	movlw	03Ah
	movwf	((setBatStep@tempSubBatTime))+1
	line	642
;main.c: 642: if(showBatStep < 40)
	movlw	low(028h)
	subwf	(_showBatStep),w
	skipnc
	goto	u5111
	goto	u5110
u5111:
	goto	l1103
u5110:
	line	644
	
l4888:	
;main.c: 643: {
;main.c: 644: tempSubBatTime = 8000;
	movlw	040h
	movwf	(setBatStep@tempSubBatTime)
	movlw	01Fh
	movwf	((setBatStep@tempSubBatTime))+1
	line	645
	
l1103:	
	line	646
;main.c: 645: }
;main.c: 646: if(curBatStep < showBatStep && showBatStep > 1)
	movf	(_showBatStep),w
	subwf	(_curBatStep),w
	skipnc
	goto	u5121
	goto	u5120
u5121:
	goto	l4884
u5120:
	
l4890:	
	movlw	low(02h)
	subwf	(_showBatStep),w
	skipc
	goto	u5131
	goto	u5130
u5131:
	goto	l4884
u5130:
	line	648
	
l4892:	
;main.c: 647: {
;main.c: 648: if(++count30s >= tempSubBatTime && showBatStep > 1)
	incf	(_count30s),f
	skipnz
	incf	(_count30s+1),f
	movf	(setBatStep@tempSubBatTime+1),w
	subwf	((_count30s+1)),w
	skipz
	goto	u5145
	movf	(setBatStep@tempSubBatTime),w
	subwf	((_count30s)),w
u5145:
	skipc
	goto	u5141
	goto	u5140
u5141:
	goto	l1091
u5140:
	
l4894:	
	movlw	low(02h)
	subwf	(_showBatStep),w
	skipc
	goto	u5151
	goto	u5150
u5151:
	goto	l1091
u5150:
	line	650
	
l4896:	
;main.c: 649: {
;main.c: 650: count30s = 0;
	clrf	(_count30s)
	clrf	(_count30s+1)
	line	651
	
l4898:	
;main.c: 651: showBatStep--;
	decf	(_showBatStep),f
	goto	l1107
	line	660
	
l1091:	
	line	661
	
l1107:	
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
	
l4684:	
	clrf	(___lwdiv@quotient)
	clrf	(___lwdiv@quotient+1)
	line	15
	
l4686:	
	movf	((___lwdiv@divisor)),w
iorwf	((___lwdiv@divisor+1)),w
	btfsc	status,2
	goto	u4731
	goto	u4730
u4731:
	goto	l4706
u4730:
	line	16
	
l4688:	
	clrf	(___lwdiv@counter)
	incf	(___lwdiv@counter),f
	line	17
	goto	l4692
	line	18
	
l4690:	
	clrc
	rlf	(___lwdiv@divisor),f
	rlf	(___lwdiv@divisor+1),f
	line	19
	incf	(___lwdiv@counter),f
	line	17
	
l4692:	
	btfss	(___lwdiv@divisor+1),(15)&7
	goto	u4741
	goto	u4740
u4741:
	goto	l4690
u4740:
	line	22
	
l4694:	
	clrc
	rlf	(___lwdiv@quotient),f
	rlf	(___lwdiv@quotient+1),f
	line	23
	
l4696:	
	movf	(___lwdiv@divisor+1),w
	subwf	(___lwdiv@dividend+1),w
	skipz
	goto	u4755
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),w
u4755:
	skipc
	goto	u4751
	goto	u4750
u4751:
	goto	l4702
u4750:
	line	24
	
l4698:	
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),f
	movf	(___lwdiv@divisor+1),w
	skipc
	decf	(___lwdiv@dividend+1),f
	subwf	(___lwdiv@dividend+1),f
	line	25
	
l4700:	
	bsf	(___lwdiv@quotient)+(0/8),(0)&7
	line	27
	
l4702:	
	clrc
	rrf	(___lwdiv@divisor+1),f
	rrf	(___lwdiv@divisor),f
	line	28
	
l4704:	
	decfsz	(___lwdiv@counter),f
	goto	u4761
	goto	u4760
u4761:
	goto	l4694
u4760:
	line	30
	
l4706:	
	movf	(___lwdiv@quotient+1),w
	movwf	(?___lwdiv+1)
	movf	(___lwdiv@quotient),w
	movwf	(?___lwdiv)
	line	31
	
l1743:	
	return
	opt stack 0
GLOBAL	__end_of___lwdiv
	__end_of___lwdiv:
	signat	___lwdiv,8314
	global	_chrgCtr

;; *************** function _chrgCtr *****************
;; Defined at:
;;		line 683 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
	line	683
global __ptext11
__ptext11:	;psect for function _chrgCtr
psect	text11
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	683
	global	__size_of_chrgCtr
	__size_of_chrgCtr	equ	__end_of_chrgCtr-_chrgCtr
	
_chrgCtr:	
;incstack = 0
	opt	stack 2
; Regs used in _chrgCtr: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	685
	
l4902:	
;main.c: 685: if(PORTA & 0x08)
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	btfss	(134)^080h,(3)&7	;volatile
	goto	u5161
	goto	u5160
u5161:
	goto	l4920
u5160:
	line	687
	
l4904:	
;main.c: 688: firstLock = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgFlag)
	incf	(_chrgFlag),f
	line	689
	
l4906:	
;main.c: 689: lowBatLock = 0;
	clrf	(_lowBatLock)
	line	690
;main.c: 690: modeStep = 0;
	clrf	(_modeStep)
	line	691
;main.c: 691: workStep = 0;
	clrf	(_workStep)
	line	692
;main.c: 692: powerFlag = 0;
	clrf	(_powerFlag)
	line	693
;main.c: 693: showWorkMinute = 0;
	clrf	(_showWorkMinute)
	line	694
;main.c: 694: count60s = 0;
	clrf	(_count60s)
	line	695
	
l4908:	
;main.c: 695: showBatLed();
	fcall	_showBatLed
	line	696
	
l4910:	
;main.c: 696: if(PORTB & 0x01)
	btfss	(6),(0)&7	;volatile
	goto	u5171
	goto	u5170
u5171:
	goto	l4918
u5170:
	line	698
	
l4912:	
;main.c: 697: {
;main.c: 698: if(++chrgFullTime > 200)
	movlw	low(0C9h)
	incf	(_chrgFullTime),f
	subwf	((_chrgFullTime)),w
	skipc
	goto	u5181
	goto	u5180
u5181:
	goto	l1125
u5180:
	line	700
	
l4914:	
;main.c: 699: {
;main.c: 700: chrgFullTime = 0;
	clrf	(_chrgFullTime)
	line	701
	
l4916:	
;main.c: 701: chrgFullFlag = 1;
	clrf	(_chrgFullFlag)
	incf	(_chrgFullFlag),f
	goto	l1125
	line	706
	
l4918:	
;main.c: 704: else
;main.c: 705: {
;main.c: 706: chrgFullTime = 0;
	clrf	(_chrgFullTime)
	goto	l1125
	line	712
	
l4920:	
;main.c: 710: else
;main.c: 711: {
;main.c: 712: chrgFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgFlag)
	line	713
;main.c: 713: chrgFullTime = 0;
	clrf	(_chrgFullTime)
	line	714
;main.c: 714: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	line	716
	
l4922:	
;main.c: 716: if(firstTime == 0)
	movf	((_firstTime)),w
	btfss	status,2
	goto	u5191
	goto	u5190
u5191:
	goto	l4926
u5190:
	line	718
	
l4924:	
;main.c: 717: {
;main.c: 718: showWork();
	fcall	_showWork
	line	719
;main.c: 719: }
	goto	l1125
	line	722
	
l4926:	
;main.c: 720: else
;main.c: 721: {
;main.c: 722: if(showBatStep < curBatStep)
	movf	(_curBatStep),w
	subwf	(_showBatStep),w
	skipnc
	goto	u5201
	goto	u5200
u5201:
	goto	l1124
u5200:
	line	724
	
l4928:	
;main.c: 723: {
;main.c: 724: showBatStep = curBatStep;
	movf	(_curBatStep),w
	movwf	(_showBatStep)
	line	725
	
l1124:	
	line	726
;main.c: 725: }
;main.c: 726: showNumShi = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumShi)
	line	727
;main.c: 727: showNumGe = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumGe)
	line	730
	
l1125:	
	return
	opt stack 0
GLOBAL	__end_of_chrgCtr
	__end_of_chrgCtr:
	signat	_chrgCtr,89
	global	_showWork

;; *************** function _showWork *****************
;; Defined at:
;;		line 664 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
;;      Temps:          0       0       0       0
;;      Totals:         0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_chrgCtr
;; This function uses a non-reentrant model
;;
psect	text12,local,class=CODE,delta=2,merge=1,group=0
	line	664
global __ptext12
__ptext12:	;psect for function _showWork
psect	text12
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	664
	global	__size_of_showWork
	__size_of_showWork	equ	__end_of_showWork-_showWork
	
_showWork:	
;incstack = 0
	opt	stack 3
; Regs used in _showWork: [wreg-fsr0h+status,2+status,0+pclath]
	line	666
	
l4392:	
;main.c: 666: if(powerFlag == 1)
		decf	((_powerFlag)),w
	btfss	status,2
	goto	u4271
	goto	u4270
u4271:
	goto	l4398
u4270:
	line	668
	
l4394:	
;main.c: 667: {
;main.c: 668: showNumShi = numArray[10];
	movlw	low((((_numArray+0Ah)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumShi)
	line	669
	
l4396:	
;main.c: 669: showNumGe = numArray[workStep];
	movf	(_workStep),w
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumGe)
	line	670
;main.c: 670: }
	goto	l1114
	line	671
	
l4398:	
;main.c: 671: else if(powerFlag == 2)
		movlw	2
	xorwf	((_powerFlag)),w
	btfss	status,2
	goto	u4281
	goto	u4280
u4281:
	goto	l4404
u4280:
	line	673
	
l4400:	
;main.c: 672: {
;main.c: 673: showNumShi = numArray[11];
	movlw	low((((_numArray+0Bh)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumShi)
	line	674
	
l4402:	
;main.c: 674: showNumGe = numArray[modeStep];
	movf	(_modeStep),w
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumGe)
	line	675
;main.c: 675: }
	goto	l1114
	line	678
	
l4404:	
;main.c: 676: else
;main.c: 677: {
;main.c: 678: showNumShi = 0;
	clrf	(_showNumShi)
	line	679
;main.c: 679: showNumGe = 0;
	clrf	(_showNumGe)
	line	681
	
l1114:	
	return
	opt stack 0
GLOBAL	__end_of_showWork
	__end_of_showWork:
	signat	_showWork,89
	global	_showBatLed

;; *************** function _showBatLed *****************
;; Defined at:
;;		line 558 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
	line	558
global __ptext13
__ptext13:	;psect for function _showBatLed
psect	text13
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	558
	global	__size_of_showBatLed
	__size_of_showBatLed	equ	__end_of_showBatLed-_showBatLed
	
_showBatLed:	
;incstack = 0
	opt	stack 2
; Regs used in _showBatLed: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	560
	
l4386:	
;main.c: 560: if(showBatStep >= 99)
	movlw	low(063h)
	subwf	(_showBatStep),w
	skipc
	goto	u4261
	goto	u4260
u4261:
	goto	l4390
u4260:
	line	562
	
l4388:	
;main.c: 561: {
;main.c: 562: showNumShi = numArray[9];
	movlw	low((((_numArray+09h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumShi)
	line	563
;main.c: 563: showNumGe = numArray[9];
	movlw	low((((_numArray+09h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumGe)
	line	564
;main.c: 564: }
	goto	l1081
	line	567
	
l4390:	
;main.c: 565: else
;main.c: 566: {
;main.c: 567: showNumShi = numArray[showBatStep/10];
	movlw	low(0Ah)
	movwf	(___lbdiv@divisor)
	movf	(_showBatStep),w
	fcall	___lbdiv
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumShi)
	line	568
;main.c: 568: showNumGe = numArray[showBatStep%10];
	movlw	low(0Ah)
	movwf	(___lbmod@divisor)
	movf	(_showBatStep),w
	fcall	___lbmod
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumGe)
	line	570
	
l1081:	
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
	
l4204:	
	movlw	low(08h)
	movwf	(___lbmod@counter)
	line	10
	
l4206:	
	clrf	(___lbmod@rem)
	line	12
	
l4208:	
	movf	(___lbmod@dividend),w
	movwf	(??___lbmod+0)+0
	movlw	07h
u3985:
	clrc
	rrf	(??___lbmod+0)+0,f
	addlw	-1
	skipz
	goto	u3985
	clrc
	rlf	(___lbmod@rem),w
	iorwf	0+(??___lbmod+0)+0,w
	movwf	(___lbmod@rem)
	line	13
	
l4210:	
	clrc
	rlf	(___lbmod@dividend),f
	line	14
	
l4212:	
	movf	(___lbmod@divisor),w
	subwf	(___lbmod@rem),w
	skipc
	goto	u3991
	goto	u3990
u3991:
	goto	l4216
u3990:
	line	15
	
l4214:	
	movf	(___lbmod@divisor),w
	subwf	(___lbmod@rem),f
	line	16
	
l4216:	
	decfsz	(___lbmod@counter),f
	goto	u4001
	goto	u4000
u4001:
	goto	l4208
u4000:
	line	17
	
l4218:	
	movf	(___lbmod@rem),w
	line	18
	
l1675:	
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
	
l4180:	
	clrf	(___lbdiv@quotient)
	line	10
	
l4182:	
	movf	((___lbdiv@divisor)),w
	btfsc	status,2
	goto	u3941
	goto	u3940
u3941:
	goto	l4200
u3940:
	line	11
	
l4184:	
	clrf	(___lbdiv@counter)
	incf	(___lbdiv@counter),f
	line	12
	goto	l4188
	
l1664:	
	line	13
	clrc
	rlf	(___lbdiv@divisor),f
	line	14
	
l4186:	
	incf	(___lbdiv@counter),f
	line	12
	
l4188:	
	btfss	(___lbdiv@divisor),(7)&7
	goto	u3951
	goto	u3950
u3951:
	goto	l1664
u3950:
	line	16
	
l1666:	
	line	17
	clrc
	rlf	(___lbdiv@quotient),f
	line	18
	
l4190:	
	movf	(___lbdiv@divisor),w
	subwf	(___lbdiv@dividend),w
	skipc
	goto	u3961
	goto	u3960
u3961:
	goto	l4196
u3960:
	line	19
	
l4192:	
	movf	(___lbdiv@divisor),w
	subwf	(___lbdiv@dividend),f
	line	20
	
l4194:	
	bsf	(___lbdiv@quotient)+(0/8),(0)&7
	line	22
	
l4196:	
	clrc
	rrf	(___lbdiv@divisor),f
	line	23
	
l4198:	
	decfsz	(___lbdiv@counter),f
	goto	u3971
	goto	u3970
u3971:
	goto	l1666
u3970:
	line	25
	
l4200:	
	movf	(___lbdiv@quotient),w
	line	26
	
l1669:	
	return
	opt stack 0
GLOBAL	__end_of___lbdiv
	__end_of___lbdiv:
	signat	___lbdiv,8313
	global	_WorkSleep

;; *************** function _WorkSleep *****************
;; Defined at:
;;		line 233 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
	line	233
global __ptext16
__ptext16:	;psect for function _WorkSleep
psect	text16
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	233
	global	__size_of_WorkSleep
	__size_of_WorkSleep	equ	__end_of_WorkSleep-_WorkSleep
	
_WorkSleep:	
;incstack = 0
	opt	stack 1
; Regs used in _WorkSleep: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	238
	
l4798:	
;main.c: 238: if(B_OnOff)time = 0;
	btfss	(_B_OnOff/8),(_B_OnOff)&7	;volatile
	goto	u4941
	goto	u4940
u4941:
	goto	l4802
u4940:
	
l4800:	
	clrf	(_time)
	clrf	(_time+1)
	line	240
	
l4802:	
;main.c: 240: if(++time >= 1000)
	incf	(_time),f
	skipnz
	incf	(_time+1),f
	movlw	03h
	subwf	((_time+1)),w
	movlw	0E8h
	skipnz
	subwf	((_time)),w
	skipc
	goto	u4951
	goto	u4950
u4951:
	goto	l997
u4950:
	line	242
	
l4804:	
;main.c: 241: {
;main.c: 242: time = 0;
	clrf	(_time)
	clrf	(_time+1)
	line	243
;main.c: 243: INTCON = 0;
	clrf	(11)	;volatile
	line	244
;main.c: 244: PIE1 = 0;
	clrf	(14)	;volatile
	line	245
;main.c: 245: PIE2 = 0;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(272)^0100h	;volatile
	line	246
;main.c: 246: PIR1 = 0;
	bcf	status, 6	;RP1=0, select bank0
	clrf	(13)	;volatile
	line	247
;main.c: 247: PIR2 = 0;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(271)^0100h	;volatile
	line	248
;main.c: 248: T2CON = 0;
	bcf	status, 6	;RP1=0, select bank0
	clrf	(19)	;volatile
	line	249
;main.c: 249: ADCON1 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(150)^080h	;volatile
	line	252
;main.c: 252: ADCON0 = 0;
	clrf	(149)^080h	;volatile
	line	255
	
l4806:	
;main.c: 255: TRISA = 0x08;
	movlw	low(08h)
	movwf	(133)^080h	;volatile
	line	256
	
l4808:	
;main.c: 256: PORTA = 0x03;
	movlw	low(03h)
	movwf	(134)^080h	;volatile
	line	257
	
l4810:	
;main.c: 257: TRISB = 0x0F;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	258
	
l4812:	
;main.c: 258: PORTB = 0;
	clrf	(6)	;volatile
	line	262
	
l4814:	
;main.c: 262: RAIF = 0;
	bcf	(107/8),(107)&7	;volatile
	line	263
	
l4816:	
;main.c: 263: RAIE = 1;
	bsf	(115/8),(115)&7	;volatile
	line	264
	
l4818:	
;main.c: 264: IOCA3= 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1099/8)^080h,(1099)&7	;volatile
	line	265
;main.c: 265: PORTA;
	movf	(134)^080h,w	;volatile
	line	277
	
l4820:	
;main.c: 277: SystemEnterSleep();
	fcall	_SystemEnterSleep
	line	278
	
l4822:	
;main.c: 278: if(RAIF)
	btfss	(107/8),(107)&7	;volatile
	goto	u4961
	goto	u4960
u4961:
	goto	l4828
u4960:
	line	280
	
l4824:	
;main.c: 279: {
;main.c: 280: RAIF = 0;
	bcf	(107/8),(107)&7	;volatile
	line	281
	
l4826:	
;main.c: 281: PORTA;
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w	;volatile
	line	284
	
l4828:	
;main.c: 282: }
;main.c: 284: Refurbish_Sfr();
	fcall	_Refurbish_Sfr
	line	285
	
l4830:	
;main.c: 285: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	286
	
l4832:	
;main.c: 286: ADON = 1;
	bsf	(1192/8)^080h,(1192)&7	;volatile
	line	287
	
l4834:	
;main.c: 287: ADCON1 = 0x00;
	clrf	(150)^080h	;volatile
	line	290
	
l997:	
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
	
l4228:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text17
	
l1385:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text17
	
l4230:	
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	clrf	(129)^080h	;volatile
	
l4232:	
	movlw	low(07h)
	bcf	status, 5	;RP0=0, select bank0
	iorwf	(1),f	;volatile
	
l4234:	
	bsf	(1)+(3/8),(3)&7	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text17
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\TouchKeyConst.h"
	line	5
	
l4236:	
	movlw	low(0Ah)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(1)	;volatile
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text17
	
l4238:	
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	clrf	(273)^0100h	;volatile
	
l4240:	
	clrf	(275)^0100h	;volatile
	
l4242:	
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
	
l4244:	
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	
l4246:	
	movlw	low(079h)
	bsf	status, 6	;RP1=1, select bank2
	movwf	(275)^0100h	;volatile
	
l4248:	
	fcall	_ClearResSum
	
l4250:	
	bsf	(_b_ksleep/8),(_b_ksleep)&7	;volatile
	
l4252:	
	fcall	_GetTouchKeyValue
	
l4254:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(SystemEnterSleep@91)
	
l4256:	
	clrf	(SystemEnterSleep@92)
	incf	(SystemEnterSleep@92),f
	clrf	(SystemEnterSleep@92+1)
	
l4258:	
	btfsc	(88/8),(88)&7	;volatile
	goto	u4021
	goto	u4020
u4021:
	goto	l4264
u4020:
	
l4260:	
	btfsc	(89/8),(89)&7	;volatile
	goto	u4031
	goto	u4030
u4031:
	goto	l4264
u4030:
	
l4262:	
	btfss	(107/8),(107)&7	;volatile
	goto	u4041
	goto	u4040
u4041:
	goto	l4276
u4040:
	
l4264:	
	fcall	_ClearResSum
	
l4266:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyCounter)
	
l4268:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l4270:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	goto	l1389
	
l4276:	
	movf	(SystemEnterSleep@92),w
	andlw	03h
	btfsc	status,2
	goto	u4051
	goto	u4050
u4051:
	goto	l4310
u4050:
	
l4278:	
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
	
l4280:	
	movf	((SystemEnterSleep@93)),w
iorwf	((SystemEnterSleep@93+1)),w
	btfsc	status,2
	goto	u4061
	goto	u4060
u4061:
	goto	l4310
u4060:
	
l4282:	
	movf	(SystemEnterSleep@91),w
	addlw	low((((_Table_KeyDown)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	addwf	(SystemEnterSleep@94),f
	skipnc
	incf	(SystemEnterSleep@94+1),f
	
l4284:	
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
	goto	u4075
	movf	(SystemEnterSleep@94),w
	subwf	0+(??_SystemEnterSleep+0)+0,w
u4075:
	skipc
	goto	u4071
	goto	u4070
u4071:
	goto	l4308
u4070:
	
l4286:	
	clrf	(SystemEnterSleep@91)
	
l4288:	
	clrf	(SystemEnterSleep@92)
	incf	(SystemEnterSleep@92),f
	clrf	(SystemEnterSleep@92+1)
	
l4290:	
	movf	(SystemEnterSleep@92),w
	andlw	03h
	btfss	status,2
	goto	u4081
	goto	u4080
u4081:
	goto	l4294
u4080:
	
l4292:	
	movf	(SystemEnterSleep@91),w
	fcall	_KeyClearOne
	
l4294:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(SystemEnterSleep@92),f
	rlf	(SystemEnterSleep@92+1),f
	
l4296:	
	movlw	low(03h)
	incf	(SystemEnterSleep@91),f
	subwf	((SystemEnterSleep@91)),w
	skipc
	goto	u4091
	goto	u4090
u4091:
	goto	l4290
u4090:
	goto	l4264
	
l4308:	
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
	
l4310:	
	clrc
	rlf	(SystemEnterSleep@92),f
	rlf	(SystemEnterSleep@92+1),f
	
l4312:	
	movlw	low(03h)
	incf	(SystemEnterSleep@91),f
	subwf	((SystemEnterSleep@91)),w
	skipc
	goto	u4101
	goto	u4100
u4101:
	goto	l4276
u4100:
	goto	l1385
	
l1389:	
	return
	opt stack 0
GLOBAL	__end_of_SystemEnterSleep
	__end_of_SystemEnterSleep:
	signat	_SystemEnterSleep,89
	global	_Refurbish_Sfr

;; *************** function _Refurbish_Sfr *****************
;; Defined at:
;;		line 126 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
	line	126
global __ptext18
__ptext18:	;psect for function _Refurbish_Sfr
psect	text18
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	126
	global	__size_of_Refurbish_Sfr
	__size_of_Refurbish_Sfr	equ	__end_of_Refurbish_Sfr-_Refurbish_Sfr
	
_Refurbish_Sfr:	
;incstack = 0
	opt	stack 3
; Regs used in _Refurbish_Sfr: [wreg+status,2+status,0]
	line	129
	
l4222:	
;main.c: 129: PIE1 = 2;
	movlw	low(02h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(14)	;volatile
	line	130
;main.c: 130: PR2 = 250;
	movlw	low(0FAh)
	movwf	(17)	;volatile
	line	131
;main.c: 131: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	132
	
l4224:	
;main.c: 132: if (4 != T2CON)
		movlw	4
	xorwf	((19)),w	;volatile
	btfsc	status,2
	goto	u4011
	goto	u4010
u4011:
	goto	l965
u4010:
	line	133
	
l4226:	
;main.c: 133: T2CON = 4;
	movlw	low(04h)
	movwf	(19)	;volatile
	line	134
	
l965:	
	return
	opt stack 0
GLOBAL	__end_of_Refurbish_Sfr
	__end_of_Refurbish_Sfr:
	signat	_Refurbish_Sfr,89
	global	_KeyServer

;; *************** function _KeyServer *****************
;; Defined at:
;;		line 140 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
	line	140
global __ptext19
__ptext19:	;psect for function _KeyServer
psect	text19
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	140
	global	__size_of_KeyServer
	__size_of_KeyServer	equ	__end_of_KeyServer-_KeyServer
	
_KeyServer:	
;incstack = 0
	opt	stack 4
; Regs used in _KeyServer: [wreg+status,2+status,0]
	line	143
	
l4740:	
;main.c: 142: static unsigned char KeyOldFlag = 0;
;main.c: 143: if (KeyFlag[0])
	movf	((_KeyFlag)),w	;volatile
	btfsc	status,2
	goto	u4771
	goto	u4770
u4771:
	goto	l4796
u4770:
	line	145
	
l4742:	
;main.c: 144: {
;main.c: 145: time = 0;
	clrf	(_time)
	clrf	(_time+1)
	line	146
	
l4744:	
;main.c: 146: if (KeyFlag[0] != KeyOldFlag)
	movf	(_KeyFlag),w	;volatile
	xorwf	(KeyServer@KeyOldFlag),w
	skipnz
	goto	u4781
	goto	u4780
u4781:
	goto	l4774
u4780:
	line	149
	
l4746:	
;main.c: 147: {
;main.c: 149: KeyOldFlag ^= KeyFlag[0];
	movf	(_KeyFlag),w	;volatile
	xorwf	(KeyServer@KeyOldFlag),f
	line	150
	
l4748:	
;main.c: 150: if ((KeyOldFlag & 0x2) && (KeyFlag[0] & 0x2) && powerFlag > 0)
	btfss	(KeyServer@KeyOldFlag),(1)&7
	goto	u4791
	goto	u4790
u4791:
	goto	l972
u4790:
	
l4750:	
	btfss	(_KeyFlag),(1)&7	;volatile
	goto	u4801
	goto	u4800
u4801:
	goto	l972
u4800:
	
l4752:	
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u4811
	goto	u4810
u4811:
	goto	l972
u4810:
	line	153
	
l4754:	
;main.c: 151: {
;main.c: 153: if(++workStep > 4)
	movlw	low(05h)
	incf	(_workStep),f
	subwf	((_workStep)),w
	skipc
	goto	u4821
	goto	u4820
u4821:
	goto	l973
u4820:
	line	155
	
l4756:	
;main.c: 154: {
;main.c: 155: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	line	156
	
l973:	
	line	157
;main.c: 156: }
;main.c: 157: powerFlag = 1;
	clrf	(_powerFlag)
	incf	(_powerFlag),f
	line	158
	
l972:	
	line	159
;main.c: 158: }
;main.c: 159: if ((KeyOldFlag & 0x4) && (KeyFlag[0] & 0x4) && powerFlag > 0)
	btfss	(KeyServer@KeyOldFlag),(2)&7
	goto	u4831
	goto	u4830
u4831:
	goto	l4772
u4830:
	
l4758:	
	btfss	(_KeyFlag),(2)&7	;volatile
	goto	u4841
	goto	u4840
u4841:
	goto	l4772
u4840:
	
l4760:	
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u4851
	goto	u4850
u4851:
	goto	l4772
u4850:
	line	162
	
l4762:	
;main.c: 160: {
;main.c: 162: if(++modeStep > 4)
	movlw	low(05h)
	incf	(_modeStep),f
	subwf	((_modeStep)),w
	skipc
	goto	u4861
	goto	u4860
u4861:
	goto	l4766
u4860:
	line	164
	
l4764:	
;main.c: 163: {
;main.c: 164: modeStep = 1;
	clrf	(_modeStep)
	incf	(_modeStep),f
	line	166
	
l4766:	
;main.c: 165: }
;main.c: 166: showWorkMinute = 4*modeStep;
	movf	(_modeStep),w
	movwf	(??_KeyServer+0)+0
	movlw	(02h)-1
u4875:
	clrc
	rlf	(??_KeyServer+0)+0,f
	addlw	-1
	skipz
	goto	u4875
	clrc
	rlf	(??_KeyServer+0)+0,w
	movwf	(_showWorkMinute)
	line	167
	
l4768:	
;main.c: 167: count60s = 0;
	clrf	(_count60s)
	line	168
	
l4770:	
;main.c: 168: powerFlag = 2;
	movlw	low(02h)
	movwf	(_powerFlag)
	line	172
	
l4772:	
;main.c: 169: }
;main.c: 172: KeyOldFlag = KeyFlag[0];
	movf	(_KeyFlag),w	;volatile
	movwf	(KeyServer@KeyOldFlag)
	line	174
	
l4774:	
;main.c: 173: }
;main.c: 174: if(KeyOldFlag & 0x1)
	btfss	(KeyServer@KeyOldFlag),(0)&7
	goto	u4881
	goto	u4880
u4881:
	goto	l983
u4880:
	line	176
	
l4776:	
;main.c: 175: {
;main.c: 176: if(++keyCount >= 200)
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
	goto	u4891
	goto	u4890
u4891:
	goto	l983
u4890:
	line	178
	
l4778:	
;main.c: 177: {
;main.c: 178: keyCount = 0;
	clrf	(_keyCount)^080h
	clrf	(_keyCount+1)^080h
	line	179
	
l4780:	
;main.c: 179: if(longKeyFlag == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_longKeyFlag)),w
	btfss	status,2
	goto	u4901
	goto	u4900
u4901:
	goto	l983
u4900:
	line	181
	
l4782:	
;main.c: 180: {
;main.c: 181: longKeyFlag = 1;
	clrf	(_longKeyFlag)
	incf	(_longKeyFlag),f
	line	182
	
l4784:	
;main.c: 182: if(powerFlag > 0)
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u4911
	goto	u4910
u4911:
	goto	l4788
u4910:
	line	184
	
l4786:	
;main.c: 183: {
;main.c: 184: modeStep = 0;
	clrf	(_modeStep)
	line	185
;main.c: 185: workStep = 0;
	clrf	(_workStep)
	line	186
;main.c: 186: powerFlag = 0;
	clrf	(_powerFlag)
	line	187
;main.c: 187: showWorkMinute = 0;
	clrf	(_showWorkMinute)
	line	188
;main.c: 188: count60s = 0;
	clrf	(_count60s)
	line	189
;main.c: 189: }
	goto	l983
	line	190
	
l4788:	
;main.c: 190: else if(lowBatLock == 0)
	movf	((_lowBatLock)),w
	btfss	status,2
	goto	u4921
	goto	u4920
u4921:
	goto	l977
u4920:
	line	192
	
l4790:	
;main.c: 191: {
;main.c: 192: powerFlag = 1;
	clrf	(_powerFlag)
	incf	(_powerFlag),f
	line	193
;main.c: 193: modeStep = 1;
	clrf	(_modeStep)
	incf	(_modeStep),f
	line	194
;main.c: 194: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	line	195
	
l4792:	
;main.c: 195: showWorkMinute = 4*modeStep;
	movf	(_modeStep),w
	movwf	(??_KeyServer+0)+0
	movlw	(02h)-1
u4935:
	clrc
	rlf	(??_KeyServer+0)+0,f
	addlw	-1
	skipz
	goto	u4935
	clrc
	rlf	(??_KeyServer+0)+0,w
	movwf	(_showWorkMinute)
	line	196
	
l4794:	
;main.c: 196: count60s = 0;
	clrf	(_count60s)
	goto	l983
	line	199
	
l977:	
	goto	l983
	line	204
	
l4796:	
;main.c: 202: else
;main.c: 203: {
;main.c: 204: KeyOldFlag = 0;
	clrf	(KeyServer@KeyOldFlag)
	line	205
;main.c: 205: longKeyFlag = 0;
	clrf	(_longKeyFlag)
	line	206
;main.c: 206: keyCount = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_keyCount)^080h
	clrf	(_keyCount+1)^080h
	line	208
	
l983:	
	return
	opt stack 0
GLOBAL	__end_of_KeyServer
	__end_of_KeyServer:
	signat	_KeyServer,89
	global	_Init_System

;; *************** function _Init_System *****************
;; Defined at:
;;		line 89 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
	line	89
global __ptext20
__ptext20:	;psect for function _Init_System
psect	text20
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	89
	global	__size_of_Init_System
	__size_of_Init_System	equ	__end_of_Init_System-_Init_System
	
_Init_System:	
;incstack = 0
	opt	stack 4
; Regs used in _Init_System: [wreg+status,2]
	line	91
	
l4714:	
# 91 "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
nop ;# 
	line	92
# 92 "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
clrwdt ;# 
psect	text20
	line	93
	
l4716:	
;main.c: 93: INTCON = 0;
	clrf	(11)	;volatile
	line	94
	
l4718:	
;main.c: 94: OSCCON = 0X72;
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	line	95
	
l4720:	
;main.c: 95: OPTION_REG = 0;
	clrf	(1)	;volatile
	line	100
;main.c: 100: TRISA = 0x08;
	movlw	low(08h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	101
;main.c: 101: PORTA = 0x03;
	movlw	low(03h)
	movwf	(134)^080h	;volatile
	line	102
;main.c: 102: TRISB = 0x0F;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	103
	
l4722:	
;main.c: 103: PORTB = 0;
	clrf	(6)	;volatile
	line	104
	
l4724:	
;main.c: 104: WPUB = 0x01;
	movlw	low(01h)
	movwf	(8)	;volatile
	line	105
;main.c: 105: TRISC = 0;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(261)^0100h	;volatile
	line	106
;main.c: 106: PORTC = 0;
	clrf	(262)^0100h	;volatile
	line	108
	
l4726:	
;main.c: 108: PIE1 = 2;
	movlw	low(02h)
	bcf	status, 6	;RP1=0, select bank0
	movwf	(14)	;volatile
	line	109
	
l4728:	
;main.c: 109: PR2 = 250;
	movlw	low(0FAh)
	movwf	(17)	;volatile
	line	110
	
l4730:	
;main.c: 110: T2CON = 4;
	movlw	low(04h)
	movwf	(19)	;volatile
	line	112
	
l4732:	
;main.c: 112: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	113
	
l4734:	
;main.c: 113: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	114
	
l4736:	
;main.c: 114: ADON = 1;
	bsf	(1192/8)^080h,(1192)&7	;volatile
	line	115
	
l4738:	
;main.c: 115: ADCON1 = 0x00;
	clrf	(150)^080h	;volatile
	line	116
	
l961:	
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
	
l5008:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text21
	btfsc	(_b_kover/8),(_b_kover)&7	;volatile
	goto	u5371
	goto	u5370
u5371:
	goto	l1373
u5370:
	
l5010:	
	fcall	_GetTouchKeyValue
	
l5012:	
	movlw	low(08h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(_KeyCounter),f
	subwf	((_KeyCounter)),w
	skipc
	goto	u5381
	goto	u5380
u5381:
	goto	l5042
u5380:
	
l5014:	
	clrf	(_KeyCounter)
	
l5016:	
	bsf	(_b_kover/8),(_b_kover)&7	;volatile
	goto	l5042
	
l1373:	
	btfsc	(_b_kover1/8),(_b_kover1)&7	;volatile
	goto	u5391
	goto	u5390
u5391:
	goto	l5036
u5390:
	
l5018:	
	fcall	_CheckOnceResult
	fcall	_TurnKeyFlags
	
l5020:	
	bsf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l5022:	
	btfsc	(_b_kerr/8),(_b_kerr)&7	;volatile
	goto	u5401
	goto	u5400
u5401:
	goto	l5026
u5400:
	
l5024:	
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(_KeyCounter),w
	skipc
	goto	u5411
	goto	u5410
u5411:
	goto	l5034
u5410:
	
l5026:	
	fcall	_KeyStopClear
	
l5028:	
	bcf	(_b_kerr/8),(_b_kerr)&7	;volatile
	
l5030:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l5032:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l5034:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyCounter)
	goto	l5042
	
l5036:	
	fcall	_CheckKeyOldValue
	fcall	_ClearResSum
	
l5038:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l5040:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l5042:	
	fcall	_CheckValidTime
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text21
	
l1381:	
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
	
l4556:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text22
	
l4558:	
	movf	0+(_KeyData)+01h,w	;volatile
	iorwf	(_KeyData),w	;volatile
	btfsc	status,2
	goto	u4531
	goto	u4530
u4531:
	goto	l4584
u4530:
	
l4560:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(TurnKeyFlags@F84)
	
l4562:	
	movf	(_KeyData),w	;volatile
	xorwf	(_KeyOldData),w	;volatile
	skipz
	goto	u4541
	goto	u4540
u4541:
	goto	l1354
u4540:
	
l4564:	
	movf	0+(_KeyData)+01h,w	;volatile
	xorwf	0+(_KeyOldData)+01h,w	;volatile
	skipz
	goto	u4551
	goto	u4550
u4551:
	goto	l1354
u4550:
	
l4566:	
	movlw	low(02h)
	incf	(TurnKeyFlags@F83),f
	subwf	((TurnKeyFlags@F83)),w
	skipc
	goto	u4561
	goto	u4560
u4561:
	goto	l1359
u4560:
	
l4568:	
	clrf	(TurnKeyFlags@F83)
	
l4570:	
	movf	(_KeyData),w	;volatile
	movwf	(_KeyFlag)	;volatile
	
l4572:	
	movf	0+(_KeyData)+01h,w	;volatile
	movwf	0+(_KeyFlag)+01h	;volatile
	
l4574:	
	btfsc	(_b_kclr/8),(_b_kclr)&7	;volatile
	goto	u4571
	goto	u4570
u4571:
	goto	l1355
u4570:
	
l4576:	
	bsf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l4578:	
	fcall	_KeyClearIn
	goto	l1359
	
l1355:	
	goto	l1359
	
l1354:	
	bcf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l4580:	
	movf	(_KeyData),w	;volatile
	movwf	(_KeyOldData)	;volatile
	movf	0+(_KeyData)+01h,w	;volatile
	movwf	0+(_KeyOldData)+01h	;volatile
	
l4582:	
	clrf	(TurnKeyFlags@F83)
	goto	l1359
	
l4584:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(TurnKeyFlags@F83)
	clrf	(_KeyOldData)	;volatile
	clrf	0+(_KeyOldData)+01h	;volatile
	
l4586:	
	movlw	low(02h)
	incf	(TurnKeyFlags@F84),f
	subwf	((TurnKeyFlags@F84)),w
	skipc
	goto	u4581
	goto	u4580
u4581:
	goto	l1359
u4580:
	
l4588:	
	clrf	(TurnKeyFlags@F84)
	clrf	(_KeyFlag)	;volatile
	clrf	0+(_KeyFlag)+01h	;volatile
	
l4590:	
	bcf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l1359:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text22
	
l1361:	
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
	
l4080:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text23
	
l4082:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(KeyClearIn@51)
	
l4088:	
	movf	(KeyClearIn@51),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u3781
	goto	u3780
u3781:
	goto	l4092
u3780:
	
l4090:	
	movf	(KeyClearIn@51),w
	fcall	_KeyClearOne
	
l4092:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(KeyClearIn@51),f
	
l4094:	
	movlw	low(03h)
	subwf	(KeyClearIn@51),w
	skipc
	goto	u3791
	goto	u3790
u3791:
	goto	l4088
u3790:
	
l1267:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text23
	
l1269:	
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
	
l4428:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text24
	
l4430:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyFlag)	;volatile
	clrf	0+(_KeyFlag)+01h	;volatile
	clrf	(KeyStopClear@53)
	
l4436:	
	clrc
	rlf	(KeyStopClear@53),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	clrf	indf
	incf	fsr0,f
	clrf	indf
	
l4438:	
	movf	(KeyStopClear@53),w
	fcall	_KeyClearOne
	
l4440:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(KeyStopClear@53),f
	
l4442:	
	movlw	low(03h)
	subwf	(KeyStopClear@53),w
	skipc
	goto	u4301
	goto	u4300
u4301:
	goto	l4436
u4300:
	
l1273:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text24
	
l1274:	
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
	
l4114:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text25
	
l4116:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(GetTouchKeyValue@62)
	
l4118:	
	clrf	(GetTouchKeyValue@63)
	incf	(GetTouchKeyValue@63),f
	clrf	(GetTouchKeyValue@63+1)
	
l4120:	
	btfss	(_b_ksleep/8),(_b_ksleep)&7	;volatile
	goto	u3811
	goto	u3810
u3811:
	goto	l4124
u3810:
	
l4122:	
	movf	(GetTouchKeyValue@63),w
	andlw	03h
	btfsc	status,2
	goto	u3821
	goto	u3820
u3821:
	goto	l4152
u3820:
	
l4124:	
	bsf	status, 6	;RP1=1, select bank2
	clrf	(273)^0100h	;volatile
	clrf	(274)^0100h	;volatile
	
l4126:	
	movlw	low(079h)
	movwf	(275)^0100h	;volatile
	
l4128:	
	bcf	status, 6	;RP1=0, select bank0
	bcf	(46/8),(46)&7	;volatile
	
l4130:	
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
	
l4132:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bsf	(46/8),(46)&7	;volatile
	
l4134:	
	movf	(GetTouchKeyValue@62),w
	addlw	low((((_Table_KeyCap)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	bsf	status, 6	;RP1=1, select bank2
	movwf	(273)^0100h	;volatile
	
l4136:	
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
	
l4138:	
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	bsf	(273)^0100h+(0/8),(0)&7	;volatile
	
l4140:	
	movlw	0D0h
	bcf	status, 6	;RP1=0, select bank0
	movwf	(GetTouchKeyValue@64)
	movlw	07h
	movwf	((GetTouchKeyValue@64))+1
	goto	l1295
	
l4142:	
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
	goto	u3831
	goto	u3830
u3831:
	goto	l1295
u3830:
	
l4144:	
	movlw	low(0FFh)
	movwf	(_KeyCounter)
	
l4146:	
	fcall	_ClearResSum
	goto	l1298
	
l1295:	
	bsf	status, 6	;RP1=1, select bank2
	btfss	(273)^0100h,(7)&7	;volatile
	goto	u3841
	goto	u3840
u3841:
	goto	l4142
u3840:
	
l4150:	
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
	
l4152:	
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(GetTouchKeyValue@63),f
	rlf	(GetTouchKeyValue@63+1),f
	
l4154:	
	movlw	low(03h)
	incf	(GetTouchKeyValue@62),f
	subwf	((GetTouchKeyValue@62)),w
	skipc
	goto	u3851
	goto	u3850
u3851:
	goto	l4120
u3850:
	
l1300:	
	bcf	(_b_ksleep/8),(_b_ksleep)&7	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text25
	
l1298:	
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
	
l4072:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text26
	
l4074:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(ClearResSum@56)
	
l4076:	
	clrc
	rlf	(ClearResSum@56),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	clrf	indf
	incf	fsr0,f
	clrf	indf
	
l4078:	
	movlw	low(03h)
	incf	(ClearResSum@56),f
	subwf	((ClearResSum@56)),w
	skipc
	goto	u3771
	goto	u3770
u3771:
	goto	l4076
u3770:
	
l1278:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text26
	
l1279:	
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
	
l4592:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text27
	
l4594:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	0+(_KeyFlag)+01h,w	;volatile
	iorwf	(_KeyFlag),w	;volatile
	btfsc	status,2
	goto	u4591
	goto	u4590
u4591:
	goto	l4600
u4590:
	
l4596:	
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
	goto	u4601
	goto	u4600
u4601:
	goto	l1366
u4600:
	
l4598:	
	bsf	(_b_kerr/8),(_b_kerr)&7	;volatile
	
l4600:	
	bsf	status, 5	;RP0=1, select bank1
	clrf	(CheckValidTime@F87)^080h
	clrf	(CheckValidTime@F87+1)^080h
	
l1366:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text27
	
l1370:	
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
	
l4444:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text28
	
l4446:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(CheckOnceResult@68)
	clrf	(_KeyData)	;volatile
	clrf	0+(_KeyData)+01h	;volatile
	clrf	(_KeyMaxSub)
	
l4448:	
	movf	(CheckOnceResult@68),w
	andlw	07h
	addlw	low((((_Table_KeyFalg)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(CheckOnceResult@70)
	
l4450:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	movlw	03h
u4315:
	incf	fsr0,f
	clrc
	bcf	status, 7	;select IRP bank1
	rrf	indf,f
	decf	fsr0,f
	rrf	indf,f
u4310:
	addlw	-1
	skipz
	goto	u4315
	
l4452:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckOnceResult@71)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckOnceResult@71+1)
	
l4454:	
	movf	(CheckOnceResult@68),w
	addlw	low((((_Table_KeyDown)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(CheckOnceResult@69)
	
l4456:	
	movf	(CheckOnceResult@69),w
	movwf	(CheckOnceResult@72)
	clrf	(CheckOnceResult@72+1)
	
l4458:	
	movf	(CheckOnceResult@71),w
	addwf	(CheckOnceResult@72),f
	skipnc
	incf	(CheckOnceResult@72+1),f
	movf	(CheckOnceResult@71+1),w
	addwf	(CheckOnceResult@72+1),f
	
l4460:	
	movf	(CheckOnceResult@68),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u4321
	goto	u4320
u4321:
	goto	l4490
u4320:
	
l4462:	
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
	goto	u4335
	movf	0+(??_CheckOnceResult+0)+0,w
	subwf	(CheckOnceResult@72),w
u4335:
	skipnc
	goto	u4331
	goto	u4330
u4331:
	goto	l4466
u4330:
	
l4464:	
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
	goto	l4474
	
l4466:	
	movf	(CheckOnceResult@73+1),w
	subwf	(CheckOnceResult@72+1),w
	skipz
	goto	u4345
	movf	(CheckOnceResult@73),w
	subwf	(CheckOnceResult@72),w
u4345:
	skipnc
	goto	u4341
	goto	u4340
u4341:
	goto	l4512
u4340:
	
l4468:	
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
	goto	u4355
	movf	0+(??_CheckOnceResult+0)+0,w
	subwf	(CheckOnceResult@72),w
u4355:
	skipnc
	goto	u4351
	goto	u4350
u4351:
	goto	l4512
u4350:
	
l4470:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	(CheckOnceResult@73),w
	movwf	indf
	incf	fsr0,f
	movf	(CheckOnceResult@73+1),w
	movwf	indf
	
l4472:	
	movf	(CheckOnceResult@71),w
	subwf	(CheckOnceResult@73),w
	movwf	(CheckOnceResult@71)
	movf	(CheckOnceResult@71+1),w
	skipc
	incf	(CheckOnceResult@71+1),w
	subwf	(CheckOnceResult@73+1),w
	movwf	1+(CheckOnceResult@71)
	
l4474:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	
l4476:	
	movf	(0+(CheckOnceResult@71)+01h),w
	btfsc	status,2
	goto	u4361
	goto	u4360
u4361:
	goto	l4480
u4360:
	
l4478:	
	movlw	low(0FFh)
	movwf	(CheckOnceResult@69)
	goto	l1312
	
l4480:	
	movf	(CheckOnceResult@71),w
	movwf	(CheckOnceResult@69)
	
l1312:	
	movf	(CheckOnceResult@69),w
	subwf	(_KeyMaxSub),w
	skipnc
	goto	u4371
	goto	u4370
u4371:
	goto	l4486
u4370:
	
l4482:	
	movf	(CheckOnceResult@69),w
	movwf	(_KeyMaxSub)
	
l4484:	
	movf	(CheckOnceResult@70),w
	movwf	(KeyHave@59)
	clrf	(KeyHave@59+1)
	movf	(CheckOnceResult@68),w
	fcall	_KeyHave
	goto	l4512
	
l4486:	
	incf	(_KeyCounter),f
	goto	l4512
	
l4490:	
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
	goto	u4385
	movf	(CheckOnceResult@72),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u4385:
	skipnc
	goto	u4381
	goto	u4380
u4381:
	goto	l4496
u4380:
	goto	l4512
	
l4496:	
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
	goto	u4395
	movf	(CheckOnceResult@71),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u4395:
	skipc
	goto	u4391
	goto	u4390
u4391:
	goto	l4500
u4390:
	
l4498:	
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
	goto	u4405
	movf	(CheckOnceResult@71),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u4405:
	skipnc
	goto	u4401
	goto	u4400
u4401:
	goto	l4504
u4400:
	
l4500:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	incf	indf,f
	movlw	low(09h)
	subwf	(indf),w
	skipc
	goto	u4411
	goto	u4410
u4411:
	goto	l1318
u4410:
	
l4502:	
	movf	(CheckOnceResult@68),w
	fcall	_KeyClearOne
	goto	l4512
	
l4504:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	goto	l4508
	
l1318:	
	
l4508:	
	movf	0+(_KeyData)+01h,w	;volatile
	iorwf	(_KeyData),w	;volatile
	btfss	status,2
	goto	u4421
	goto	u4420
u4421:
	goto	l4512
u4420:
	
l4510:	
	movf	(CheckOnceResult@70),w
	movwf	(KeyHave@59)
	clrf	(KeyHave@59+1)
	movf	(CheckOnceResult@68),w
	fcall	_KeyHave
	
l4512:	
	movlw	low(03h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(CheckOnceResult@68),f
	subwf	((CheckOnceResult@68)),w
	skipc
	goto	u4431
	goto	u4430
u4431:
	goto	l4448
u4430:
	
l1327:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text28
	
l1328:	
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
	
l4096:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text29
	
l4098:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(_KeyCounter),f
	
l4100:	
	clrf	(_KeyData)	;volatile
	
l4102:	
	clrf	0+(_KeyData)+01h	;volatile
	
l4104:	
	btfss	(KeyHave@58),(3)&7
	goto	u3801
	goto	u3800
u3801:
	goto	l4108
u3800:
	
l4106:	
	movf	(KeyHave@59),w
	movwf	0+(_KeyData)+01h	;volatile
	goto	l1285
	
l4108:	
	movf	(KeyHave@59),w
	movwf	(_KeyData)	;volatile
	
l1285:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text29
	
l1288:	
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
	
l4068:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text30
	
l4070:	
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
	
l1263:	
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
	
l4514:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text31
	
l4516:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(CheckKeyOldValue@78)
	
l4518:	
	movlw	low(04h)
	incf	(CheckKeyOldValue@F77),f
	subwf	((CheckKeyOldValue@F77)),w
	skipnc
	goto	u4441
	goto	u4440
u4441:
	goto	l4522
u4440:
	goto	l1334
	
l4522:	
	clrf	(CheckKeyOldValue@F77)
	
l4524:	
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
	
l4526:	
	movf	(CheckKeyOldValue@78),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u4451
	goto	u4450
u4451:
	goto	l1336
u4450:
	
l4528:	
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
	
l4530:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l4532:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u4461
	goto	u4460
u4461:
	goto	l4536
u4460:
	
l4534:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u4471
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u4471
	goto	u4470
u4471:
	goto	l1336
u4470:
	
l4536:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue1|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckKeyOldValue@80)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckKeyOldValue@80+1)
	
l4538:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l4540:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u4481
	goto	u4480
u4481:
	goto	l4544
u4480:
	
l4542:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u4491
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u4491
	goto	u4490
u4491:
	goto	l1336
u4490:
	
l4544:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue2|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckKeyOldValue@80)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckKeyOldValue@80+1)
	
l4546:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l4548:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u4501
	goto	u4500
u4501:
	goto	l4552
u4500:
	
l4550:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u4511
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u4511
	goto	u4510
u4511:
	goto	l1336
u4510:
	
l4552:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	(CheckKeyOldValue@79),w
	movwf	indf
	incf	fsr0,f
	movf	(CheckKeyOldValue@79+1),w
	movwf	indf
	
l1336:	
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
	
l4554:	
	movlw	low(03h)
	incf	(CheckKeyOldValue@78),f
	subwf	((CheckKeyOldValue@78)),w
	skipc
	goto	u4521
	goto	u4520
u4521:
	goto	l4524
u4520:
	
l1346:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text31
	
l1334:	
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
	
l4052:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text32
	
l4054:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(KeyIsIn@45),w
	andlw	07h
	addlw	low((((_Table_KeyFalg)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(KeyIsIn@46)
	
l4056:	
	btfss	(KeyIsIn@45),(3)&7
	goto	u3761
	goto	u3760
u3761:
	goto	l4060
u3760:
	
l4058:	
	movf	0+(_KeyFlag)+01h,w	;volatile
	andwf	(KeyIsIn@46),f
	goto	l4062
	
l4060:	
	movf	(_KeyFlag),w	;volatile
	andwf	(KeyIsIn@46),f
	
l4062:	
	movf	(KeyIsIn@46),w
	
l1260:	
	return
	opt stack 0
GLOBAL	__end_of_KeyIsIn
	__end_of_KeyIsIn:
	signat	_KeyIsIn,4217
	global	_Isr_Timer

;; *************** function _Isr_Timer *****************
;; Defined at:
;;		line 214 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
	line	214
global __ptext33
__ptext33:	;psect for function _Isr_Timer
psect	text33
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	214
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
	line	216
	
i1l3986:	
;main.c: 216: if(TMR2IF)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(105/8),(105)&7	;volatile
	goto	u370_21
	goto	u370_20
u370_21:
	goto	i1l3998
u370_20:
	line	218
	
i1l3988:	
;main.c: 217: {
;main.c: 218: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	219
	
i1l3990:	
;main.c: 219: ledShow();
	fcall	_ledShow
	line	220
	
i1l3992:	
;main.c: 220: if(++MainTime >= 64)
	movlw	low(040h)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_MainTime),f	;volatile
	subwf	((_MainTime)),w	;volatile
	skipc
	goto	u371_21
	goto	u371_20
u371_21:
	goto	i1l991
u371_20:
	line	222
	
i1l3994:	
;main.c: 221: {
;main.c: 222: MainTime = 0;
	clrf	(_MainTime)	;volatile
	line	223
	
i1l3996:	
;main.c: 223: B_MainLoop = 1;
	bsf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	goto	i1l991
	line	228
	
i1l3998:	
;main.c: 226: else
;main.c: 227: {
;main.c: 228: PIR1 = 0;
	clrf	(13)	;volatile
	line	231
	
i1l991:	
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
;;		line 435 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
	line	435
global __ptext34
__ptext34:	;psect for function _ledShow
psect	text34
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	435
	global	__size_of_ledShow
	__size_of_ledShow	equ	__end_of_ledShow-_ledShow
	
_ledShow:	
;incstack = 0
	opt	stack 1
; Regs used in _ledShow: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	438
	
i1l3678:	
;main.c: 438: if(++ledCnt > 16)
	movlw	low(011h)
	incf	(_ledCnt),f
	subwf	((_ledCnt)),w
	skipc
	goto	u304_21
	goto	u304_20
u304_21:
	goto	i1l3682
u304_20:
	line	440
	
i1l3680:	
;main.c: 439: {
;main.c: 440: ledCnt = 0;
	clrf	(_ledCnt)
	line	443
	
i1l3682:	
;main.c: 442: }
;main.c: 443: PORTA &= 0xCF;
	movlw	low(0CFh)
	bsf	status, 5	;RP0=1, select bank1
	andwf	(134)^080h,f	;volatile
	line	444
	
i1l3684:	
;main.c: 444: PORTB &= 0x4F;
	movlw	low(04Fh)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(6),f	;volatile
	line	445
	
i1l3686:	
;main.c: 445: TRISA |= 0x30;
	movlw	low(030h)
	bsf	status, 5	;RP0=1, select bank1
	iorwf	(133)^080h,f	;volatile
	line	446
	
i1l3688:	
;main.c: 446: TRISB |= 0xB0;
	movlw	low(0B0h)
	bcf	status, 5	;RP0=0, select bank0
	iorwf	(5),f	;volatile
	line	447
	
i1l3690:	
;main.c: 447: PORTA |= 0x03;
	movlw	low(03h)
	bsf	status, 5	;RP0=1, select bank1
	iorwf	(134)^080h,f	;volatile
	line	448
;main.c: 448: switch(ledCnt)
	goto	i1l3734
	line	450
;main.c: 449: {
;main.c: 450: case 0:
	
i1l1040:	
	line	451
;main.c: 451: if(showNumShi & 0x01)
	btfss	(_showNumShi),(0)&7
	goto	u305_21
	goto	u305_20
u305_21:
	goto	i1l1076
u305_20:
	line	453
	
i1l3692:	
;main.c: 452: {
;main.c: 453: ledOpen(3,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l1076
	line	456
;main.c: 456: case 1:
	
i1l1043:	
	line	457
;main.c: 457: if(showNumShi & 0x02)
	btfss	(_showNumShi),(1)&7
	goto	u306_21
	goto	u306_20
u306_21:
	goto	i1l1076
u306_20:
	line	459
	
i1l3694:	
;main.c: 458: {
;main.c: 459: ledOpen(2,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l1076
	line	462
;main.c: 462: case 2:
	
i1l1045:	
	line	463
;main.c: 463: if(showNumShi & 0x04)
	btfss	(_showNumShi),(2)&7
	goto	u307_21
	goto	u307_20
u307_21:
	goto	i1l1076
u307_20:
	line	465
	
i1l3696:	
;main.c: 464: {
;main.c: 465: ledOpen(3,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l1076
	line	468
;main.c: 468: case 3:
	
i1l1047:	
	line	469
;main.c: 469: if(showNumShi & 0x08)
	btfss	(_showNumShi),(3)&7
	goto	u308_21
	goto	u308_20
u308_21:
	goto	i1l1076
u308_20:
	line	471
	
i1l3698:	
;main.c: 470: {
;main.c: 471: ledOpen(2,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l1076
	line	474
;main.c: 474: case 4:
	
i1l1049:	
	line	475
;main.c: 475: if(showNumShi & 0x10)
	btfss	(_showNumShi),(4)&7
	goto	u309_21
	goto	u309_20
u309_21:
	goto	i1l1076
u309_20:
	line	477
	
i1l3700:	
;main.c: 476: {
;main.c: 477: ledOpen(2,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l1076
	line	480
;main.c: 480: case 5:
	
i1l1051:	
	line	481
;main.c: 481: if(showNumShi & 0x20)
	btfss	(_showNumShi),(5)&7
	goto	u310_21
	goto	u310_20
u310_21:
	goto	i1l1076
u310_20:
	line	483
	
i1l3702:	
;main.c: 482: {
;main.c: 483: ledOpen(3,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l1076
	line	486
;main.c: 486: case 6:
	
i1l1053:	
	line	487
;main.c: 487: if(showNumShi & 0x40)
	btfss	(_showNumShi),(6)&7
	goto	u311_21
	goto	u311_20
u311_21:
	goto	i1l1076
u311_20:
	line	489
	
i1l3704:	
;main.c: 488: {
;main.c: 489: ledOpen(4,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l1076
	line	492
;main.c: 492: case 7:
	
i1l1055:	
	line	493
;main.c: 493: if(showNumGe & 0x01)
	btfss	(_showNumGe),(0)&7
	goto	u312_21
	goto	u312_20
u312_21:
	goto	i1l1076
u312_20:
	line	495
	
i1l3706:	
;main.c: 494: {
;main.c: 495: ledOpen(2,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l1076
	line	498
;main.c: 498: case 8:
	
i1l1057:	
	line	499
;main.c: 499: if(showNumGe & 0x02)
	btfss	(_showNumGe),(1)&7
	goto	u313_21
	goto	u313_20
u313_21:
	goto	i1l1076
u313_20:
	line	501
	
i1l3708:	
;main.c: 500: {
;main.c: 501: ledOpen(1,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l1076
	line	504
;main.c: 504: case 9:
	
i1l1059:	
	line	505
;main.c: 505: if(showNumGe & 0x04)
	btfss	(_showNumGe),(2)&7
	goto	u314_21
	goto	u314_20
u314_21:
	goto	i1l1076
u314_20:
	line	507
	
i1l3710:	
;main.c: 506: {
;main.c: 507: ledOpen(3,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l1076
	line	510
;main.c: 510: case 10:
	
i1l1061:	
	line	511
;main.c: 511: if(showNumGe & 0x08)
	btfss	(_showNumGe),(3)&7
	goto	u315_21
	goto	u315_20
u315_21:
	goto	i1l1076
u315_20:
	line	513
	
i1l3712:	
;main.c: 512: {
;main.c: 513: ledOpen(1,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l1076
	line	516
;main.c: 516: case 11:
	
i1l1063:	
	line	517
;main.c: 517: if(showNumGe & 0x10)
	btfss	(_showNumGe),(4)&7
	goto	u316_21
	goto	u316_20
u316_21:
	goto	i1l1076
u316_20:
	line	519
	
i1l3714:	
;main.c: 518: {
;main.c: 519: ledOpen(4,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l1076
	line	522
;main.c: 522: case 12:
	
i1l1065:	
	line	523
;main.c: 523: if(showNumGe & 0x20)
	btfss	(_showNumGe),(5)&7
	goto	u317_21
	goto	u317_20
u317_21:
	goto	i1l1076
u317_20:
	line	525
	
i1l3716:	
;main.c: 524: {
;main.c: 525: ledOpen(1,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l1076
	line	528
;main.c: 528: case 13:
	
i1l1067:	
	line	529
;main.c: 529: if(showNumGe & 0x40)
	btfss	(_showNumGe),(6)&7
	goto	u318_21
	goto	u318_20
u318_21:
	goto	i1l1076
u318_20:
	line	531
	
i1l3718:	
;main.c: 530: {
;main.c: 531: ledOpen(1,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l1076
	line	535
	
i1l3720:	
;main.c: 535: if(powerFlag > 0)
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u319_21
	goto	u319_20
u319_21:
	goto	i1l1076
u319_20:
	line	537
	
i1l3722:	
;main.c: 536: {
;main.c: 537: ledOpen(5,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l1076
	line	541
	
i1l3724:	
;main.c: 541: if(powerFlag > 0)
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u320_21
	goto	u320_20
u320_21:
	goto	i1l1076
u320_20:
	line	543
	
i1l3726:	
;main.c: 542: {
;main.c: 543: RA1 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1073/8)^080h,(1073)&7	;volatile
	goto	i1l1076
	line	547
	
i1l3728:	
;main.c: 547: if(powerFlag > 0)
	movf	((_powerFlag)),w
	btfsc	status,2
	goto	u321_21
	goto	u321_20
u321_21:
	goto	i1l1076
u321_20:
	line	549
	
i1l3730:	
;main.c: 548: {
;main.c: 549: RA0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1072/8)^080h,(1072)&7	;volatile
	goto	i1l1076
	line	448
	
i1l3734:	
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
goto i1l1076
movlw high(i1S5096)
movwf pclath
	clrc
	rlf fsr,w
	addlw low(i1S5096)
	movwf pc
psect	swtext1,local,class=CONST,delta=2
global __pswtext1
__pswtext1:
i1S5096:
	ljmp	i1l1040
	ljmp	i1l1043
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
	ljmp	i1l3720
	ljmp	i1l3724
	ljmp	i1l3728
psect	text34

	line	556
	
i1l1076:	
	return
	opt stack 0
GLOBAL	__end_of_ledShow
	__end_of_ledShow:
	signat	_ledShow,89
	global	_ledOpen

;; *************** function _ledOpen *****************
;; Defined at:
;;		line 379 in file "C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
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
	line	379
global __ptext35
__ptext35:	;psect for function _ledOpen
psect	text35
	file	"C:\mcuproject\scm\zdt\D389_8F083_SOP16_\D389_8F083_SOP16_\main.c"
	line	379
	global	__size_of_ledOpen
	__size_of_ledOpen	equ	__end_of_ledOpen-_ledOpen
	
_ledOpen:	
;incstack = 0
	opt	stack 1
; Regs used in _ledOpen: [wreg-fsr0h+status,2+status,0]
;ledOpen@hight stored from wreg
	movwf	(ledOpen@hight)
	line	382
	
i1l3256:	
;main.c: 382: switch(hight)
	goto	i1l3260
	line	384
;main.c: 383: {
;main.c: 384: case 1:
	
i1l1020:	
	line	385
;main.c: 385: TRISB &= 0xEF;
	bcf	(5)+(4/8),(4)&7	;volatile
	line	386
;main.c: 386: RB4 = 1;
	bsf	(52/8),(52)&7	;volatile
	line	387
;main.c: 387: break;
	goto	i1l3264
	line	388
;main.c: 388: case 2:
	
i1l1022:	
	line	389
;main.c: 389: TRISB &= 0xDF;
	bcf	(5)+(5/8),(5)&7	;volatile
	line	390
;main.c: 390: RB5 = 1;
	bsf	(53/8),(53)&7	;volatile
	line	391
;main.c: 391: break;
	goto	i1l3264
	line	392
;main.c: 392: case 3:
	
i1l1023:	
	line	393
;main.c: 393: TRISA &= 0xEF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(4/8),(4)&7	;volatile
	line	394
;main.c: 394: RA4 = 1;
	bsf	(1076/8)^080h,(1076)&7	;volatile
	line	395
;main.c: 395: break;
	goto	i1l3264
	line	396
;main.c: 396: case 4:
	
i1l1024:	
	line	397
;main.c: 397: TRISA &= 0xDF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(5/8),(5)&7	;volatile
	line	398
;main.c: 398: RA5 = 1;
	bsf	(1077/8)^080h,(1077)&7	;volatile
	line	399
;main.c: 399: break;
	goto	i1l3264
	line	400
;main.c: 400: case 5:
	
i1l1025:	
	line	401
;main.c: 401: TRISB &= 0x7F;
	bcf	(5)+(7/8),(7)&7	;volatile
	line	402
;main.c: 402: RB7 = 1;
	bsf	(55/8),(55)&7	;volatile
	line	403
;main.c: 403: break;
	goto	i1l3264
	line	382
	
i1l3260:	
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
	goto	i1l1020
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1022
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1023
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1024
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1025
	goto	i1l3264
	opt asmopt_pop

	line	409
;main.c: 408: {
;main.c: 409: case 1:
	
i1l1028:	
	line	410
;main.c: 410: TRISB &= 0xEF;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(5)+(4/8),(4)&7	;volatile
	line	411
;main.c: 411: RB4 = 0;
	bcf	(52/8),(52)&7	;volatile
	line	412
;main.c: 412: break;
	goto	i1l1035
	line	413
;main.c: 413: case 2:
	
i1l1030:	
	line	414
;main.c: 414: TRISB &= 0xDF;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(5)+(5/8),(5)&7	;volatile
	line	415
;main.c: 415: RB5 = 0;
	bcf	(53/8),(53)&7	;volatile
	line	416
;main.c: 416: break;
	goto	i1l1035
	line	417
;main.c: 417: case 3:
	
i1l1031:	
	line	418
;main.c: 418: TRISA &= 0xEF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(4/8),(4)&7	;volatile
	line	419
;main.c: 419: RA4 = 0;
	bcf	(1076/8)^080h,(1076)&7	;volatile
	line	420
;main.c: 420: break;
	goto	i1l1035
	line	421
;main.c: 421: case 4:
	
i1l1032:	
	line	422
;main.c: 422: TRISA &= 0xDF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(5/8),(5)&7	;volatile
	line	423
;main.c: 423: RA5 = 0;
	bcf	(1077/8)^080h,(1077)&7	;volatile
	line	424
;main.c: 424: break;
	goto	i1l1035
	line	425
;main.c: 425: case 5:
	
i1l1033:	
	line	426
;main.c: 426: TRISB &= 0x7F;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(5)+(7/8),(7)&7	;volatile
	line	427
;main.c: 427: RB7 = 0;
	bcf	(55/8),(55)&7	;volatile
	line	428
;main.c: 428: break;
	goto	i1l1035
	line	407
	
i1l3264:	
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
	goto	i1l1028
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1030
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1031
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1032
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1033
	goto	i1l1035
	opt asmopt_pop

	line	433
	
i1l1035:	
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
