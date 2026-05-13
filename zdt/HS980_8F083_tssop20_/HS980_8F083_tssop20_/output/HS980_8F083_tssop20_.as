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
	FNCALL	_main,_checkBatAD
	FNCALL	_main,_checkOutAD
	FNCALL	_main,_chrgCtr
	FNCALL	_main,_showCtr
	FNCALL	_main,_workCtr
	FNCALL	_showCtr,___lbdiv
	FNCALL	_showCtr,___lbmod
	FNCALL	_showCtr,___lwdiv
	FNCALL	_showCtr,___lwmod
	FNCALL	_chrgCtr,_chrgInit
	FNCALL	_chrgCtr,_chrgStop
	FNCALL	_checkOutAD,_ADC_Sample
	FNCALL	_checkOutAD,___lbdiv
	FNCALL	_checkOutAD,_chrgStop
	FNCALL	_checkBatAD,_ADC_Sample
	FNCALL	_checkBatAD,_chrgStop
	FNCALL	_checkBatAD,_pwmStop
	FNCALL	_WorkSleep,_Refurbish_Sfr
	FNCALL	_WorkSleep,_SystemEnterSleep
	FNCALL	_SystemEnterSleep,_ClearResSum
	FNCALL	_SystemEnterSleep,_GetTouchKeyValue
	FNCALL	_SystemEnterSleep,_KeyClearOne
	FNCALL	_KeyServer,___wmul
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
	global	_showNumOpt
	global	_showNumBai
	global	_showNumAge
	global	_showNumAShi
psect	idataBANK0,class=CODE,space=0,delta=2,noexec
global __pidataBANK0
__pidataBANK0:
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\number.c"
	line	9

;initializer for _showNumOpt
	retlw	07Fh
	line	8

;initializer for _showNumBai
	retlw	07Fh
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
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	18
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
	retlw	079h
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
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\Touch_Kscan_Library.h"
	line	75
_Table_KeyDown:
	retlw	0Ah
	retlw	0Ah
	global __end_of_Table_KeyDown
__end_of_Table_KeyDown:
	global	_Table_KeyCap
psect	strings
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\Touch_Kscan_Library.h"
	line	69
_Table_KeyCap:
	retlw	02h
	retlw	02h
	global __end_of_Table_KeyCap
__end_of_Table_KeyCap:
	global	_Table_KeyChannel
psect	strings
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\Touch_Kscan_Library.h"
	line	63
_Table_KeyChannel:
	retlw	043h
	retlw	042h
	global __end_of_Table_KeyChannel
__end_of_Table_KeyChannel:
	global	_numArray
	global	_Table_KeyFalg
	global	_Table_KeyDown
	global	_Table_KeyCap
	global	_Table_KeyChannel
	global	_out_ad
	global	_power_ad
	global	_showBatValue
	global	_b_ksleep
	global	_b_kerr
	global	_b_kclr
	global	_b_kover1
	global	_b_kover
	global	_B_OnOff
	global	_B_MainLoop
	global	_KeyOldValue1
	global	_KeyData
	global	_KeyOldData
	global	_power_half_ad
	global	_adresult
	global	_overSSTime
	global	_motorTime
	global	_keyCount
	global	_shanshuoTime
	global	_KeyFlag
	global	TurnKeyFlags@F84
	global	TurnKeyFlags@F83
	global	CheckKeyOldValue@F77
	global	_KeyMaxSub
	global	_KeyCounter
	global	_ledCnt
	global	WorkSleep@time
	global	KeyServer@KeyOldFlag
	global	_test_adc
	global	_startTime
	global	_showFlag
	global	_chrgWaitTime
	global	_addTime
	global	_subTime
	global	_lockCount
	global	_chrgBatCount
	global	_chrgMode
	global	_chrgDuty
	global	_chrgMaxAD
	global	_ledBatTime
	global	_count10ms
	global	_count10
	global	_countHalfFull
	global	_protectFlag
	global	_batValue
	global	_longKeyFlag
	global	_lowBatLock
	global	_chrgFullTime
	global	_chrgFullFlag
	global	_chrgFlag
	global	_count10s
	global	_workStep
	global	_count1s
	global	_MainTime
	global	_KeyReference
	global	_KeyOldValue2
	global	_KeyOldValue0
	global	_KeyResSum
	global	CheckValidTime@F87
	global	_result
	global	_closeCount
	global	_count120s
	global	_count5s
	global	_checkTime
	global	_closeTime
	global	_KeyUpShake
	global	_firstLock
psect	nvBANK0,class=BANK0,space=1,noexec
global __pnvBANK0
__pnvBANK0:
_firstLock:
       ds      1

	global	_firstTime
psect	nvBANK1,class=BANK1,space=1,noexec
global __pnvBANK1
__pnvBANK1:
_firstTime:
       ds      2

	global	_PWMCON2
_PWMCON2	set	29
	global	_PWMD0L
_PWMD0L	set	25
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
	global	_TMR2IF
_TMR2IF	set	105
	global	_RAIF
_RAIF	set	107
	global	_RBIF
_RBIF	set	88
	global	_INTF
_INTF	set	89
	global	_RBIE
_RBIE	set	91
	global	_IOCB5
_IOCB5	set	77
	global	_RB4
_RB4	set	52
	global	_RB6
_RB6	set	54
	global	_TRISB6
_TRISB6	set	46
	global	_PWMD3L
_PWMD3L	set	156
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
	global	_WPUC
_WPUC	set	264
	global	_PORTC
_PORTC	set	262
	global	_TRISC
_TRISC	set	261
	global	_RC1
_RC1	set	2097
; #config settings
	file	"HS980_8F083_tssop20_.as"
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
_out_ad:
       ds      2

_power_ad:
       ds      2

_showBatValue:
       ds      1

psect	bssBANK0,class=BANK0,space=1,noexec
global __pbssBANK0
__pbssBANK0:
_KeyOldValue1:
       ds      4

_KeyData:
       ds      2

_KeyOldData:
       ds      2

_power_half_ad:
       ds      2

_adresult:
       ds      2

_overSSTime:
       ds      2

_motorTime:
       ds      2

_keyCount:
       ds      2

_shanshuoTime:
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

_ledCnt:
       ds      1

WorkSleep@time:
       ds      1

KeyServer@KeyOldFlag:
       ds      1

_test_adc:
       ds      1

_startTime:
       ds      1

_showFlag:
       ds      1

_chrgWaitTime:
       ds      1

_addTime:
       ds      1

_subTime:
       ds      1

_lockCount:
       ds      1

_chrgBatCount:
       ds      1

_chrgMode:
       ds      1

_chrgDuty:
       ds      1

_chrgMaxAD:
       ds      1

_ledBatTime:
       ds      1

_count10ms:
       ds      1

_count10:
       ds      1

_countHalfFull:
       ds      1

_protectFlag:
       ds      1

_batValue:
       ds      1

_longKeyFlag:
       ds      1

_lowBatLock:
       ds      1

_chrgFullTime:
       ds      1

_chrgFullFlag:
       ds      1

_chrgFlag:
       ds      1

_count10s:
       ds      1

_workStep:
       ds      1

_count1s:
       ds      1

_MainTime:
       ds      1

psect	dataBANK0,class=BANK0,space=1,noexec
global __pdataBANK0
__pdataBANK0:
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\number.c"
	line	9
_showNumOpt:
       ds      1

psect	dataBANK0
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\number.c"
	line	8
_showNumBai:
       ds      1

psect	dataBANK0
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\number.c"
	line	7
_showNumAge:
       ds      1

psect	dataBANK0
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\number.c"
	line	6
_showNumAShi:
       ds      1

psect	bssBANK1,class=BANK1,space=1,noexec
global __pbssBANK1
__pbssBANK1:
_KeyReference:
       ds      4

_KeyOldValue2:
       ds      4

_KeyOldValue0:
       ds      4

_KeyResSum:
       ds      4

CheckValidTime@F87:
       ds      2

_result:
       ds      2

_closeCount:
       ds      2

_count120s:
       ds      2

_count5s:
       ds      2

_checkTime:
       ds      2

_closeTime:
       ds      2

_KeyUpShake:
       ds      2

	file	"HS980_8F083_tssop20_.as"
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
	movlw	low((__pbssBANK1)+020h)
	fcall	clear_ram0
; Clear objects allocated to BANK0
psect cinit,class=CODE,delta=2,merge=1
	movlw	low(__pbssBANK0)
	movwf	fsr
	movlw	low((__pbssBANK0)+038h)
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
psect	cstackBANK1,class=BANK1,space=1,noexec
global __pcstackBANK1
__pcstackBANK1:
??_checkBatAD:	; 1 bytes @ 0x0
	ds	2
psect	cstackCOMMON,class=COMMON,space=1,noexec
global __pcstackCOMMON
__pcstackCOMMON:
?_refreshLed:	; 1 bytes @ 0x0
?_SystemEnterSleep:	; 1 bytes @ 0x0
?_chrgStop:	; 1 bytes @ 0x0
?_chrgInit:	; 1 bytes @ 0x0
?_CheckTouchKey:	; 1 bytes @ 0x0
?_Init_System:	; 1 bytes @ 0x0
?_Refurbish_Sfr:	; 1 bytes @ 0x0
?_KeyServer:	; 1 bytes @ 0x0
?_Isr_Timer:	; 1 bytes @ 0x0
?_WorkSleep:	; 1 bytes @ 0x0
?_chrgCtr:	; 1 bytes @ 0x0
?_pwmStop:	; 1 bytes @ 0x0
?_checkOutAD:	; 1 bytes @ 0x0
?_checkBatAD:	; 1 bytes @ 0x0
?_showCtr:	; 1 bytes @ 0x0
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
	global	ledOpen@hight
ledOpen@hight:	; 1 bytes @ 0x0
	ds	1
??_ledOpen:	; 1 bytes @ 0x1
	global	ledOpen@low
ledOpen@low:	; 1 bytes @ 0x1
	ds	1
??_refreshLed:	; 1 bytes @ 0x2
??_Isr_Timer:	; 1 bytes @ 0x2
	ds	3
psect	cstackBANK0,class=BANK0,space=1,noexec
global __pcstackBANK0
__pcstackBANK0:
??_chrgStop:	; 1 bytes @ 0x0
??_chrgInit:	; 1 bytes @ 0x0
??_Init_System:	; 1 bytes @ 0x0
??_Refurbish_Sfr:	; 1 bytes @ 0x0
?_ADC_Sample:	; 1 bytes @ 0x0
??_chrgCtr:	; 1 bytes @ 0x0
??_pwmStop:	; 1 bytes @ 0x0
??_workCtr:	; 1 bytes @ 0x0
??_KeyIsIn:	; 1 bytes @ 0x0
??_KeyClearOne:	; 1 bytes @ 0x0
??_ClearResSum:	; 1 bytes @ 0x0
?_KeyHave:	; 1 bytes @ 0x0
??_CheckValidTime:	; 1 bytes @ 0x0
?___lbdiv:	; 1 bytes @ 0x0
?___lbmod:	; 1 bytes @ 0x0
	global	?___wmul
?___wmul:	; 2 bytes @ 0x0
	global	?___lwdiv
?___lwdiv:	; 2 bytes @ 0x0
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
	global	___wmul@multiplier
___wmul@multiplier:	; 2 bytes @ 0x0
	global	___lwdiv@divisor
___lwdiv@divisor:	; 2 bytes @ 0x0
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
	global	___wmul@multiplicand
___wmul@multiplicand:	; 2 bytes @ 0x2
	global	___lwdiv@dividend
___lwdiv@dividend:	; 2 bytes @ 0x2
	ds	1
??_CheckOnceResult:	; 1 bytes @ 0x3
??_TurnKeyFlags:	; 1 bytes @ 0x3
	global	___lbdiv@quotient
___lbdiv@quotient:	; 1 bytes @ 0x3
	global	___lbmod@counter
___lbmod@counter:	; 1 bytes @ 0x3
	global	GetTouchKeyValue@63
GetTouchKeyValue@63:	; 2 bytes @ 0x3
	ds	1
??___wmul:	; 1 bytes @ 0x4
??___lwdiv:	; 1 bytes @ 0x4
	global	___lbmod@rem
___lbmod@rem:	; 1 bytes @ 0x4
	global	___lwdiv@counter
___lwdiv@counter:	; 1 bytes @ 0x4
	global	CheckKeyOldValue@79
CheckKeyOldValue@79:	; 2 bytes @ 0x4
	global	___wmul@product
___wmul@product:	; 2 bytes @ 0x4
	ds	1
	global	ADC_Sample@j
ADC_Sample@j:	; 1 bytes @ 0x5
	global	GetTouchKeyValue@62
GetTouchKeyValue@62:	; 1 bytes @ 0x5
	global	___lwdiv@quotient
___lwdiv@quotient:	; 2 bytes @ 0x5
	ds	1
??_SystemEnterSleep:	; 1 bytes @ 0x6
??_KeyServer:	; 1 bytes @ 0x6
	global	ADC_Sample@adch
ADC_Sample@adch:	; 1 bytes @ 0x6
	global	CheckKeyOldValue@80
CheckKeyOldValue@80:	; 2 bytes @ 0x6
	ds	1
	global	?___lwmod
?___lwmod:	; 2 bytes @ 0x7
	global	ADC_Sample@i
ADC_Sample@i:	; 1 bytes @ 0x7
	global	CheckOnceResult@73
CheckOnceResult@73:	; 2 bytes @ 0x7
	global	___lwmod@divisor
___lwmod@divisor:	; 2 bytes @ 0x7
	ds	1
	global	CheckKeyOldValue@78
CheckKeyOldValue@78:	; 1 bytes @ 0x8
	global	SystemEnterSleep@94
SystemEnterSleep@94:	; 2 bytes @ 0x8
	global	ADC_Sample@adsum
ADC_Sample@adsum:	; 4 bytes @ 0x8
	ds	1
	global	CheckOnceResult@70
CheckOnceResult@70:	; 1 bytes @ 0x9
	global	___lwmod@dividend
___lwmod@dividend:	; 2 bytes @ 0x9
	ds	1
	global	CheckOnceResult@72
CheckOnceResult@72:	; 2 bytes @ 0xA
	global	SystemEnterSleep@93
SystemEnterSleep@93:	; 2 bytes @ 0xA
	ds	1
??___lwmod:	; 1 bytes @ 0xB
	global	___lwmod@counter
___lwmod@counter:	; 1 bytes @ 0xB
	ds	1
??_showCtr:	; 1 bytes @ 0xC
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
	ds	1
??_WorkSleep:	; 1 bytes @ 0xF
	global	CheckOnceResult@68
CheckOnceResult@68:	; 1 bytes @ 0xF
	ds	1
??_CheckTouchKey:	; 1 bytes @ 0x10
	global	ADC_Sample@ad_temp
ADC_Sample@ad_temp:	; 2 bytes @ 0x10
	ds	2
??_checkOutAD:	; 1 bytes @ 0x12
??_main:	; 1 bytes @ 0x12
;!
;!Data Sizes:
;!    Strings     0
;!    Constant    27
;!    Data        4
;!    BSS         93
;!    Persistent  3
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMMON           14      5      11
;!    BANK0            80     18      79
;!    BANK1            80      2      36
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
;!    _showCtr->___lwmod
;!    ___lwmod->___lwdiv
;!    _checkOutAD->_ADC_Sample
;!    _checkBatAD->_ADC_Sample
;!    _WorkSleep->_SystemEnterSleep
;!    _SystemEnterSleep->_GetTouchKeyValue
;!    _KeyServer->___wmul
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
;!    _main->_checkBatAD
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
;! (0) _main                                                 0     0      0    9237
;!                      _CheckTouchKey
;!                        _Init_System
;!                          _KeyServer
;!                      _Refurbish_Sfr
;!                          _WorkSleep
;!                         _checkBatAD
;!                         _checkOutAD
;!                            _chrgCtr
;!                            _showCtr
;!                            _workCtr
;! ---------------------------------------------------------------------------------
;! (1) _workCtr                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _showCtr                                              0     0      0    1791
;!                            ___lbdiv
;!                            ___lbmod
;!                            ___lwdiv
;!                            ___lwmod
;! ---------------------------------------------------------------------------------
;! (2) ___lwmod                                              5     1      4     622
;!                                              7 BANK0      5     1      4
;!                            ___lwdiv (ARG)
;! ---------------------------------------------------------------------------------
;! (2) ___lwdiv                                              7     3      4     501
;!                                              0 BANK0      7     3      4
;! ---------------------------------------------------------------------------------
;! (2) ___lbmod                                              5     4      1     297
;!                                              0 BANK0      5     4      1
;! ---------------------------------------------------------------------------------
;! (1) _chrgCtr                                              3     3      0       0
;!                                              0 BANK0      3     3      0
;!                           _chrgInit
;!                           _chrgStop
;! ---------------------------------------------------------------------------------
;! (2) _chrgInit                                             0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _checkOutAD                                           0     0      0    1348
;!                         _ADC_Sample
;!                            ___lbdiv
;!                           _chrgStop
;! ---------------------------------------------------------------------------------
;! (2) ___lbdiv                                              4     3      1     371
;!                                              0 BANK0      4     3      1
;! ---------------------------------------------------------------------------------
;! (1) _checkBatAD                                           2     2      0     977
;!                                              0 BANK1      2     2      0
;!                         _ADC_Sample
;!                           _chrgStop
;!                            _pwmStop
;! ---------------------------------------------------------------------------------
;! (2) _pwmStop                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _chrgStop                                             0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _ADC_Sample                                          18    17      1     977
;!                                              0 BANK0     18    17      1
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
;! (1) _KeyServer                                            0     0      0     266
;!                             ___wmul
;! ---------------------------------------------------------------------------------
;! (2) ___wmul                                               6     2      4     266
;!                                              0 BANK0      6     2      4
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
;! (5) _Isr_Timer                                            3     3      0    1528
;!                                              2 COMMON     3     3      0
;!                         _refreshLed
;! ---------------------------------------------------------------------------------
;! (6) _refreshLed                                           0     0      0    1528
;!                            _ledOpen
;! ---------------------------------------------------------------------------------
;! (7) _ledOpen                                              2     1      1    1528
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
;!     ___wmul
;!   _Refurbish_Sfr
;!   _WorkSleep
;!     _Refurbish_Sfr
;!     _SystemEnterSleep
;!       _ClearResSum
;!       _GetTouchKeyValue
;!         _ClearResSum
;!       _KeyClearOne
;!   _checkBatAD
;!     _ADC_Sample
;!     _chrgStop
;!     _pwmStop
;!   _checkOutAD
;!     _ADC_Sample
;!     ___lbdiv
;!     _chrgStop
;!   _chrgCtr
;!     _chrgInit
;!     _chrgStop
;!   _showCtr
;!     ___lbdiv
;!     ___lbmod
;!     ___lwdiv
;!     ___lwmod
;!       ___lwdiv (ARG)
;!   _workCtr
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
;!BANK1               50      2      24       6       45.0%
;!BITBANK1            50      0       0       5        0.0%
;!SFR1                 0      0       0       2        0.0%
;!BITSFR1              0      0       0       2        0.0%
;!BANK0               50     12      4F       4       98.8%
;!BITBANK0            50      0       0       3        0.0%
;!SFR0                 0      0       0       1        0.0%
;!BITSFR0              0      0       0       1        0.0%
;!COMMON               E      5       B       1       78.6%
;!BITCOMMON            E      0       1       0        7.1%
;!CODE                 0      0       0       0        0.0%
;!DATA                 0      0      7E       9        0.0%
;!ABS                  0      0      7E       8        0.0%
;!NULL                 0      0       0       0        0.0%
;!STACK                0      0       0       2        0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 964 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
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
;;		_checkBatAD
;;		_checkOutAD
;;		_chrgCtr
;;		_showCtr
;;		_workCtr
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext,global,class=CODE,delta=2,split=1,group=0
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	964
global __pmaintext
__pmaintext:	;psect for function _main
psect	maintext
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	964
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
;incstack = 0
	opt	stack 1
; Regs used in _main: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	966
	
l6705:	
;main.c: 966: Init_System();
	fcall	_Init_System
	line	967
	
l6707:	
;main.c: 967: firstLock = 1;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_firstLock)
	incf	(_firstLock),f
	line	968
	
l6709:	
;main.c: 968: firstTime = 200;
	movlw	0C8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_firstTime)^080h
	clrf	(_firstTime+1)^080h
	line	971
	
l6711:	
;main.c: 970: {
;main.c: 971: if(B_MainLoop)
	btfss	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	goto	u6611
	goto	u6610
u6611:
	goto	l6721
u6610:
	line	973
	
l6713:	
;main.c: 972: {
;main.c: 973: B_MainLoop = 0;
	bcf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	line	974
# 974 "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
clrwdt ;# 
psect	maintext
	line	976
	
l6715:	
;main.c: 976: CheckTouchKey();
	fcall	_CheckTouchKey
	line	977
	
l6717:	
;main.c: 977: Refurbish_Sfr();
	fcall	_Refurbish_Sfr
	line	978
	
l6719:	
;main.c: 978: KeyServer();
	fcall	_KeyServer
	line	981
	
l6721:	
;main.c: 980: }
;main.c: 981: if(count10ms >= 20)
	movlw	low(014h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(_count10ms),w
	skipc
	goto	u6621
	goto	u6620
u6621:
	goto	l6711
u6620:
	line	983
	
l6723:	
;main.c: 982: {
;main.c: 983: checkOutAD();
	fcall	_checkOutAD
	line	984
	
l6725:	
;main.c: 984: count10ms = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_count10ms)
	line	985
	
l6727:	
;main.c: 985: chrgCtr();
	fcall	_chrgCtr
	line	986
	
l6729:	
;main.c: 986: workCtr();
	fcall	_workCtr
	line	987
	
l6731:	
;main.c: 987: showCtr();
	fcall	_showCtr
	line	988
	
l6733:	
;main.c: 988: checkBatAD();
	fcall	_checkBatAD
	line	989
	
l6735:	
;main.c: 989: if(firstTime == 0 && chrgFlag == 0 && workStep == 0 && keyCount == 0 && shanshuoTime == 0 && overSSTime == 0 && ledBatTime == 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstTime)^080h),w
iorwf	((_firstTime+1)^080h),w
	btfss	status,2
	goto	u6631
	goto	u6630
u6631:
	goto	l1218
u6630:
	
l6737:	
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u6641
	goto	u6640
u6641:
	goto	l1218
u6640:
	
l6739:	
	movf	((_workStep)),w
	btfss	status,2
	goto	u6651
	goto	u6650
u6651:
	goto	l1218
u6650:
	
l6741:	
	movf	((_keyCount)),w
iorwf	((_keyCount+1)),w
	btfss	status,2
	goto	u6661
	goto	u6660
u6661:
	goto	l1218
u6660:
	
l6743:	
	movf	((_shanshuoTime)),w
iorwf	((_shanshuoTime+1)),w
	btfss	status,2
	goto	u6671
	goto	u6670
u6671:
	goto	l1218
u6670:
	
l6745:	
	movf	((_overSSTime)),w
iorwf	((_overSSTime+1)),w
	btfss	status,2
	goto	u6681
	goto	u6680
u6681:
	goto	l1218
u6680:
	
l6747:	
	movf	((_ledBatTime)),w
	btfss	status,2
	goto	u6691
	goto	u6690
u6691:
	goto	l1218
u6690:
	line	991
	
l6749:	
;main.c: 990: {
;main.c: 991: showFlag = 0;
	clrf	(_showFlag)
	line	992
	
l6751:	
;main.c: 992: WorkSleep();
	fcall	_WorkSleep
	line	993
;main.c: 993: }
	goto	l6711
	line	994
	
l1218:	
	line	996
;main.c: 994: else
;main.c: 995: {
;main.c: 996: showFlag = 1;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_showFlag)
	incf	(_showFlag),f
	goto	l6711
	global	start
	ljmp	start
	opt stack 0
	line	1000
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_workCtr

;; *************** function _workCtr *****************
;; Defined at:
;;		line 901 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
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
psect	text1,local,class=CODE,delta=2,merge=1,group=0
	line	901
global __ptext1
__ptext1:	;psect for function _workCtr
psect	text1
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	901
	global	__size_of_workCtr
	__size_of_workCtr	equ	__end_of_workCtr-_workCtr
	
_workCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _workCtr: [wreg+status,2+status,0]
	line	903
	
l6625:	
;main.c: 903: if(startTime > 0)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	((_startTime)),w
	btfsc	status,2
	goto	u6461
	goto	u6460
u6461:
	goto	l6629
u6460:
	line	905
	
l6627:	
;main.c: 904: {
;main.c: 905: startTime--;
	decf	(_startTime),f
	line	907
	
l6629:	
;main.c: 906: }
;main.c: 907: if(++count1s >= 100)
	movlw	low(064h)
	incf	(_count1s),f
	subwf	((_count1s)),w
	skipc
	goto	u6471
	goto	u6470
u6471:
	goto	l6633
u6470:
	line	909
	
l6631:	
;main.c: 908: {
;main.c: 909: count1s = 0;
	clrf	(_count1s)
	line	911
	
l6633:	
;main.c: 910: }
;main.c: 911: if(firstTime > 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstTime)^080h),w
iorwf	((_firstTime+1)^080h),w
	btfsc	status,2
	goto	u6481
	goto	u6480
u6481:
	goto	l6639
u6480:
	line	913
	
l6635:	
;main.c: 912: {
;main.c: 913: firstTime--;
	movlw	01h
	subwf	(_firstTime)^080h,f
	movlw	0
	skipc
	decf	(_firstTime+1)^080h,f
	subwf	(_firstTime+1)^080h,f
	line	914
;main.c: 914: if(showBatValue < batValue)
	bcf	status, 5	;RP0=0, select bank0
	movf	(_batValue),w
	subwf	(_showBatValue),w
	skipnc
	goto	u6491
	goto	u6490
u6491:
	goto	l6639
u6490:
	line	916
	
l6637:	
;main.c: 915: {
;main.c: 916: showBatValue = batValue;
	movf	(_batValue),w
	movwf	(_showBatValue)
	line	919
	
l6639:	
;main.c: 917: }
;main.c: 918: }
;main.c: 919: if(shanshuoTime > 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_shanshuoTime)),w
iorwf	((_shanshuoTime+1)),w
	btfsc	status,2
	goto	u6501
	goto	u6500
u6501:
	goto	l6643
u6500:
	line	921
	
l6641:	
;main.c: 920: {
;main.c: 921: shanshuoTime--;
	movlw	01h
	subwf	(_shanshuoTime),f
	movlw	0
	skipc
	decf	(_shanshuoTime+1),f
	subwf	(_shanshuoTime+1),f
	line	923
	
l6643:	
;main.c: 922: }
;main.c: 923: if(overSSTime > 0)
	movf	((_overSSTime)),w
iorwf	((_overSSTime+1)),w
	btfsc	status,2
	goto	u6511
	goto	u6510
u6511:
	goto	l6647
u6510:
	line	925
	
l6645:	
;main.c: 924: {
;main.c: 925: overSSTime--;
	movlw	01h
	subwf	(_overSSTime),f
	movlw	0
	skipc
	decf	(_overSSTime+1),f
	subwf	(_overSSTime+1),f
	line	927
	
l6647:	
;main.c: 926: }
;main.c: 927: if(ledBatTime > 0)
	movf	((_ledBatTime)),w
	btfsc	status,2
	goto	u6521
	goto	u6520
u6521:
	goto	l6651
u6520:
	line	929
	
l6649:	
;main.c: 928: {
;main.c: 929: ledBatTime--;
	decf	(_ledBatTime),f
	line	931
	
l6651:	
;main.c: 930: }
;main.c: 931: if(motorTime > 0)
	movf	((_motorTime)),w
iorwf	((_motorTime+1)),w
	btfsc	status,2
	goto	u6531
	goto	u6530
u6531:
	goto	l1204
u6530:
	line	933
	
l6653:	
;main.c: 932: {
;main.c: 933: closeTime = 510;
	movlw	0FEh
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_closeTime)^080h
	movlw	01h
	movwf	((_closeTime)^080h)+1
	line	934
;main.c: 934: motorTime--;
	movlw	01h
	bcf	status, 5	;RP0=0, select bank0
	subwf	(_motorTime),f
	movlw	0
	skipc
	decf	(_motorTime+1),f
	subwf	(_motorTime+1),f
	line	935
	
l6655:	
;main.c: 935: if(PORTC & 0x01)
	bsf	status, 6	;RP1=1, select bank2
	btfss	(262)^0100h,(0)&7	;volatile
	goto	u6541
	goto	u6540
u6541:
	goto	l1205
u6540:
	line	937
	
l6657:	
;main.c: 936: {
;main.c: 937: RB4 = 0;
	bcf	status, 6	;RP1=0, select bank0
	bcf	(52/8),(52)&7	;volatile
	line	938
	
l6659:	
;main.c: 938: motorTime = 0;
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	939
	
l6661:	
;main.c: 939: shanshuoTime = 500;
	movlw	0F4h
	movwf	(_shanshuoTime)
	movlw	01h
	movwf	((_shanshuoTime))+1
	line	940
;main.c: 940: }
	goto	l1210
	line	941
	
l1205:	
	line	943
;main.c: 941: else
;main.c: 942: {
;main.c: 943: RB4 = 1;
	bcf	status, 6	;RP1=0, select bank0
	bsf	(52/8),(52)&7	;volatile
	goto	l1210
	line	946
	
l1204:	
	line	948
;main.c: 946: else
;main.c: 947: {
;main.c: 948: RB4 = 0;
	bcf	(52/8),(52)&7	;volatile
	line	949
	
l6663:	
;main.c: 949: if(closeTime > 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_closeTime)^080h),w
iorwf	((_closeTime+1)^080h),w
	btfsc	status,2
	goto	u6551
	goto	u6550
u6551:
	goto	l6667
u6550:
	line	951
	
l6665:	
;main.c: 950: {
;main.c: 951: closeTime--;
	movlw	01h
	subwf	(_closeTime)^080h,f
	movlw	0
	skipc
	decf	(_closeTime+1)^080h,f
	subwf	(_closeTime+1)^080h,f
	line	952
;main.c: 952: }
	goto	l1210
	line	955
	
l6667:	
;main.c: 953: else
;main.c: 954: {
;main.c: 955: workStep = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_workStep)
	line	959
	
l1210:	
	return
	opt stack 0
GLOBAL	__end_of_workCtr
	__end_of_workCtr:
	signat	_workCtr,89
	global	_showCtr

;; *************** function _showCtr *****************
;; Defined at:
;;		line 763 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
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
;; Hardware stack levels required when called:    4
;; This function calls:
;;		___lbdiv
;;		___lbmod
;;		___lwdiv
;;		___lwmod
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text2,local,class=CODE,delta=2,merge=1,group=0
	line	763
global __ptext2
__ptext2:	;psect for function _showCtr
psect	text2
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	763
	global	__size_of_showCtr
	__size_of_showCtr	equ	__end_of_showCtr-_showCtr
	
_showCtr:	
;incstack = 0
	opt	stack 3
; Regs used in _showCtr: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	765
	
l6525:	
;main.c: 765: if(firstTime > 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstTime)^080h),w
iorwf	((_firstTime+1)^080h),w
	btfsc	status,2
	goto	u6231
	goto	u6230
u6231:
	goto	l6529
u6230:
	line	767
	
l6527:	
;main.c: 766: {
;main.c: 767: showNumAShi = 0x7F;
	movlw	low(07Fh)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_showNumAShi)
	line	768
;main.c: 768: showNumAge = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumAge)
	line	769
;main.c: 769: showNumBai = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumBai)
	line	770
;main.c: 770: showNumOpt = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumOpt)
	line	771
;main.c: 771: }
	goto	l1194
	line	772
	
l6529:	
;main.c: 772: else if(chrgFlag || ledBatTime > 0 || workStep == 5)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u6241
	goto	u6240
u6241:
	goto	l6535
u6240:
	
l6531:	
	movf	((_ledBatTime)),w
	btfss	status,2
	goto	u6251
	goto	u6250
u6251:
	goto	l6535
u6250:
	
l6533:	
		movlw	5
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6261
	goto	u6260
u6261:
	goto	l6555
u6260:
	line	774
	
l6535:	
;main.c: 773: {
;main.c: 774: if(showBatValue >= 100)
	movlw	low(064h)
	subwf	(_showBatValue),w
	skipc
	goto	u6271
	goto	u6270
u6271:
	goto	l6539
u6270:
	line	776
	
l6537:	
;main.c: 775: {
;main.c: 776: showNumBai = numArray[1];
	movlw	low((((_numArray+01h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumBai)
	line	777
;main.c: 777: showNumAShi = numArray[0];
	movlw	low((_numArray-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	778
;main.c: 778: showNumAge = numArray[0];
	movlw	low((_numArray-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	779
;main.c: 779: }
	goto	l6545
	line	782
	
l6539:	
;main.c: 780: else
;main.c: 781: {
;main.c: 782: showNumBai = numArray[0];
	movlw	low((_numArray-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumBai)
	line	783
	
l6541:	
;main.c: 783: showNumAShi = numArray[showBatValue/10];
	movlw	low(0Ah)
	movwf	(___lbdiv@divisor)
	movf	(_showBatValue),w
	fcall	___lbdiv
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	784
	
l6543:	
;main.c: 784: showNumAge = numArray[showBatValue%10];
	movlw	low(0Ah)
	movwf	(___lbmod@divisor)
	movf	(_showBatValue),w
	fcall	___lbmod
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	786
	
l6545:	
;main.c: 785: }
;main.c: 786: if(workStep == 5)
		movlw	5
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6281
	goto	u6280
u6281:
	goto	l6553
u6280:
	line	788
	
l6547:	
;main.c: 787: {
;main.c: 788: if(count1s < 50)
	movlw	low(032h)
	subwf	(_count1s),w
	skipnc
	goto	u6291
	goto	u6290
u6291:
	goto	l6551
u6290:
	line	790
	
l6549:	
;main.c: 789: {
;main.c: 790: showNumOpt = 0x2F;
	movlw	low(02Fh)
	movwf	(_showNumOpt)
	line	791
;main.c: 791: }
	goto	l1194
	line	794
	
l6551:	
;main.c: 792: else
;main.c: 793: {
;main.c: 794: showNumOpt = 0x3F;
	movlw	low(03Fh)
	movwf	(_showNumOpt)
	goto	l1194
	line	799
	
l6553:	
;main.c: 797: else
;main.c: 798: {
;main.c: 799: showNumOpt = 0x10;
	movlw	low(010h)
	movwf	(_showNumOpt)
	goto	l1194
	line	802
	
l6555:	
;main.c: 802: else if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u6301
	goto	u6300
u6301:
	goto	l6623
u6300:
	line	804
	
l6557:	
;main.c: 803: {
;main.c: 804: showNumBai = 0x00;
	clrf	(_showNumBai)
	line	805
	
l6559:	
;main.c: 805: if(motorTime > 0)
	movf	((_motorTime)),w
iorwf	((_motorTime+1)),w
	btfsc	status,2
	goto	u6311
	goto	u6310
u6311:
	goto	l6563
u6310:
	line	807
	
l6561:	
;main.c: 806: {
;main.c: 807: showNumAShi = numArray[motorTime/1000];
	movlw	0E8h
	movwf	(___lwdiv@divisor)
	movlw	03h
	movwf	((___lwdiv@divisor))+1
	movf	(_motorTime+1),w
	movwf	(___lwdiv@dividend+1)
	movf	(_motorTime),w
	movwf	(___lwdiv@dividend)
	fcall	___lwdiv
	movf	(0+(?___lwdiv)),w
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	808
;main.c: 808: showNumAge = numArray[(motorTime/100)%10];
	movlw	0Ah
	movwf	(___lwmod@divisor)
	clrf	(___lwmod@divisor+1)
	movlw	064h
	movwf	(___lwdiv@divisor)
	clrf	(___lwdiv@divisor+1)
	movf	(_motorTime+1),w
	movwf	(___lwdiv@dividend+1)
	movf	(_motorTime),w
	movwf	(___lwdiv@dividend)
	fcall	___lwdiv
	movf	(1+(?___lwdiv)),w
	movwf	(___lwmod@dividend+1)
	movf	(0+(?___lwdiv)),w
	movwf	(___lwmod@dividend)
	fcall	___lwmod
	movf	(0+(?___lwmod)),w
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	809
;main.c: 809: }
	goto	l6567
	line	812
	
l6563:	
;main.c: 810: else
;main.c: 811: {
;main.c: 812: showNumAShi = numArray[10];
	movlw	low((((_numArray+0Ah)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	813
	
l6565:	
;main.c: 813: showNumAge = numArray[workStep];
	movf	(_workStep),w
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	815
	
l6567:	
;main.c: 814: }
;main.c: 815: if(overSSTime > 0)
	movf	((_overSSTime)),w
iorwf	((_overSSTime+1)),w
	btfsc	status,2
	goto	u6321
	goto	u6320
u6321:
	goto	l6575
u6320:
	line	817
	
l6569:	
;main.c: 816: {
;main.c: 817: if(overSSTime % 60 < 30)
	movlw	03Ch
	movwf	(___lwmod@divisor)
	clrf	(___lwmod@divisor+1)
	movf	(_overSSTime+1),w
	movwf	(___lwmod@dividend+1)
	movf	(_overSSTime),w
	movwf	(___lwmod@dividend)
	fcall	___lwmod
	movlw	0
	subwf	(1+(?___lwmod)),w
	movlw	01Eh
	skipnz
	subwf	(0+(?___lwmod)),w
	skipnc
	goto	u6331
	goto	u6330
u6331:
	goto	l6573
u6330:
	line	819
	
l6571:	
;main.c: 818: {
;main.c: 819: showNumOpt = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumOpt)
	line	820
;main.c: 820: }
	goto	l1194
	line	823
	
l6573:	
;main.c: 821: else
;main.c: 822: {
;main.c: 823: showNumOpt = 0;
	clrf	(_showNumOpt)
	goto	l1194
	line	826
	
l6575:	
;main.c: 826: else if(shanshuoTime > 0)
	movf	((_shanshuoTime)),w
iorwf	((_shanshuoTime+1)),w
	btfsc	status,2
	goto	u6341
	goto	u6340
u6341:
	goto	l6583
u6340:
	line	829
	
l6577:	
;main.c: 827: {
;main.c: 829: if(shanshuoTime % 60 < 30)
	movlw	03Ch
	movwf	(___lwmod@divisor)
	clrf	(___lwmod@divisor+1)
	movf	(_shanshuoTime+1),w
	movwf	(___lwmod@dividend+1)
	movf	(_shanshuoTime),w
	movwf	(___lwmod@dividend)
	fcall	___lwmod
	movlw	0
	subwf	(1+(?___lwmod)),w
	movlw	01Eh
	skipnz
	subwf	(0+(?___lwmod)),w
	skipnc
	goto	u6351
	goto	u6350
u6351:
	goto	l6573
u6350:
	goto	l6571
	line	841
	
l6583:	
;main.c: 838: else
;main.c: 839: {
;main.c: 841: if(motorTime > 0)
	movf	((_motorTime)),w
iorwf	((_motorTime+1)),w
	btfsc	status,2
	goto	u6361
	goto	u6360
u6361:
	goto	l6603
u6360:
	line	843
	
l6585:	
;main.c: 842: {
;main.c: 843: if(workStep == 1)
		decf	((_workStep)),w
	btfss	status,2
	goto	u6371
	goto	u6370
u6371:
	goto	l6589
u6370:
	line	845
	
l6587:	
;main.c: 844: {
;main.c: 845: showNumOpt = 0x21;
	movlw	low(021h)
	movwf	(_showNumOpt)
	line	846
;main.c: 846: }
	goto	l6601
	line	847
	
l6589:	
;main.c: 847: else if(workStep == 2)
		movlw	2
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6381
	goto	u6380
u6381:
	goto	l6593
u6380:
	line	849
	
l6591:	
;main.c: 848: {
;main.c: 849: showNumOpt = 0x22;
	movlw	low(022h)
	movwf	(_showNumOpt)
	line	850
;main.c: 850: }
	goto	l6601
	line	851
	
l6593:	
;main.c: 851: else if(workStep == 3)
		movlw	3
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6391
	goto	u6390
u6391:
	goto	l6597
u6390:
	line	853
	
l6595:	
;main.c: 852: {
;main.c: 853: showNumOpt = 0x24;
	movlw	low(024h)
	movwf	(_showNumOpt)
	line	854
;main.c: 854: }
	goto	l6601
	line	855
	
l6597:	
;main.c: 855: else if(workStep == 4)
		movlw	4
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6401
	goto	u6400
u6401:
	goto	l1179
u6400:
	line	857
	
l6599:	
;main.c: 856: {
;main.c: 857: showNumOpt = 0x28;
	movlw	low(028h)
	movwf	(_showNumOpt)
	goto	l6601
	line	859
	
l1179:	
	
l6601:	
;main.c: 858: }
;main.c: 859: showNumOpt |= 0x40;
	bsf	(_showNumOpt)+(6/8),(6)&7
	line	860
;main.c: 860: }
	goto	l1194
	line	863
	
l6603:	
;main.c: 861: else
;main.c: 862: {
;main.c: 863: if(count1s < 50)
	movlw	low(032h)
	subwf	(_count1s),w
	skipnc
	goto	u6411
	goto	u6410
u6411:
	goto	l6571
u6410:
	line	865
	
l6605:	
;main.c: 864: {
;main.c: 865: if(workStep == 1)
		decf	((_workStep)),w
	btfss	status,2
	goto	u6421
	goto	u6420
u6421:
	goto	l6609
u6420:
	line	867
	
l6607:	
;main.c: 866: {
;main.c: 867: showNumOpt = 0x7E;
	movlw	low(07Eh)
	movwf	(_showNumOpt)
	line	868
;main.c: 868: }
	goto	l1194
	line	869
	
l6609:	
;main.c: 869: else if(workStep == 2)
		movlw	2
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6431
	goto	u6430
u6431:
	goto	l6613
u6430:
	line	871
	
l6611:	
;main.c: 870: {
;main.c: 871: showNumOpt = 0x7D;
	movlw	low(07Dh)
	movwf	(_showNumOpt)
	line	872
;main.c: 872: }
	goto	l1194
	line	873
	
l6613:	
;main.c: 873: else if(workStep == 3)
		movlw	3
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6441
	goto	u6440
u6441:
	goto	l6617
u6440:
	line	875
	
l6615:	
;main.c: 874: {
;main.c: 875: showNumOpt = 0x7B;
	movlw	low(07Bh)
	movwf	(_showNumOpt)
	line	876
;main.c: 876: }
	goto	l1194
	line	877
	
l6617:	
;main.c: 877: else if(workStep == 4)
		movlw	4
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6451
	goto	u6450
u6451:
	goto	l1186
u6450:
	line	879
	
l6619:	
;main.c: 878: {
;main.c: 879: showNumOpt = 0x77;
	movlw	low(077h)
	movwf	(_showNumOpt)
	goto	l1194
	line	881
	
l1186:	
;main.c: 880: }
;main.c: 881: }
	goto	l1194
	line	892
	
l6623:	
;main.c: 890: else
;main.c: 891: {
;main.c: 892: showNumAShi = 0x00;
	clrf	(_showNumAShi)
	line	893
;main.c: 893: showNumAge = 0x00;
	clrf	(_showNumAge)
	line	894
;main.c: 894: showNumBai = 0x00;
	clrf	(_showNumBai)
	line	895
;main.c: 895: showNumOpt = 0x00;
	clrf	(_showNumOpt)
	line	897
	
l1194:	
	return
	opt stack 0
GLOBAL	__end_of_showCtr
	__end_of_showCtr:
	signat	_showCtr,89
	global	___lwmod

;; *************** function ___lwmod *****************
;; Defined at:
;;		line 6 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwmod.c"
;; Parameters:    Size  Location     Type
;;  divisor         2    7[BANK0 ] unsigned int 
;;  dividend        2    9[BANK0 ] unsigned int 
;; Auto vars:     Size  Location     Type
;;  counter         1   11[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    7[BANK0 ] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       4       0       0
;;      Locals:         0       1       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       5       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_showCtr
;; This function uses a non-reentrant model
;;
psect	text3,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwmod.c"
	line	6
global __ptext3
__ptext3:	;psect for function ___lwmod
psect	text3
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwmod.c"
	line	6
	global	__size_of___lwmod
	__size_of___lwmod	equ	__end_of___lwmod-___lwmod
	
___lwmod:	
;incstack = 0
	opt	stack 3
; Regs used in ___lwmod: [wreg+status,2+status,0]
	line	13
	
l6071:	
	movf	((___lwmod@divisor)),w
iorwf	((___lwmod@divisor+1)),w
	btfsc	status,2
	goto	u5371
	goto	u5370
u5371:
	goto	l6087
u5370:
	line	14
	
l6073:	
	clrf	(___lwmod@counter)
	incf	(___lwmod@counter),f
	line	15
	goto	l6077
	line	16
	
l6075:	
	clrc
	rlf	(___lwmod@divisor),f
	rlf	(___lwmod@divisor+1),f
	line	17
	incf	(___lwmod@counter),f
	line	15
	
l6077:	
	btfss	(___lwmod@divisor+1),(15)&7
	goto	u5381
	goto	u5380
u5381:
	goto	l6075
u5380:
	line	20
	
l6079:	
	movf	(___lwmod@divisor+1),w
	subwf	(___lwmod@dividend+1),w
	skipz
	goto	u5395
	movf	(___lwmod@divisor),w
	subwf	(___lwmod@dividend),w
u5395:
	skipc
	goto	u5391
	goto	u5390
u5391:
	goto	l6083
u5390:
	line	21
	
l6081:	
	movf	(___lwmod@divisor),w
	subwf	(___lwmod@dividend),f
	movf	(___lwmod@divisor+1),w
	skipc
	decf	(___lwmod@dividend+1),f
	subwf	(___lwmod@dividend+1),f
	line	22
	
l6083:	
	clrc
	rrf	(___lwmod@divisor+1),f
	rrf	(___lwmod@divisor),f
	line	23
	
l6085:	
	decfsz	(___lwmod@counter),f
	goto	u5401
	goto	u5400
u5401:
	goto	l6079
u5400:
	line	25
	
l6087:	
	movf	(___lwmod@dividend+1),w
	movwf	(?___lwmod+1)
	movf	(___lwmod@dividend),w
	movwf	(?___lwmod)
	line	26
	
l2724:	
	return
	opt stack 0
GLOBAL	__end_of___lwmod
	__end_of___lwmod:
	signat	___lwmod,8314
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
;;		_showCtr
;; This function uses a non-reentrant model
;;
psect	text4,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwdiv.c"
	line	6
global __ptext4
__ptext4:	;psect for function ___lwdiv
psect	text4
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwdiv.c"
	line	6
	global	__size_of___lwdiv
	__size_of___lwdiv	equ	__end_of___lwdiv-___lwdiv
	
___lwdiv:	
;incstack = 0
	opt	stack 3
; Regs used in ___lwdiv: [wreg+status,2+status,0]
	line	14
	
l6045:	
	clrf	(___lwdiv@quotient)
	clrf	(___lwdiv@quotient+1)
	line	15
	
l6047:	
	movf	((___lwdiv@divisor)),w
iorwf	((___lwdiv@divisor+1)),w
	btfsc	status,2
	goto	u5331
	goto	u5330
u5331:
	goto	l6067
u5330:
	line	16
	
l6049:	
	clrf	(___lwdiv@counter)
	incf	(___lwdiv@counter),f
	line	17
	goto	l6053
	line	18
	
l6051:	
	clrc
	rlf	(___lwdiv@divisor),f
	rlf	(___lwdiv@divisor+1),f
	line	19
	incf	(___lwdiv@counter),f
	line	17
	
l6053:	
	btfss	(___lwdiv@divisor+1),(15)&7
	goto	u5341
	goto	u5340
u5341:
	goto	l6051
u5340:
	line	22
	
l6055:	
	clrc
	rlf	(___lwdiv@quotient),f
	rlf	(___lwdiv@quotient+1),f
	line	23
	
l6057:	
	movf	(___lwdiv@divisor+1),w
	subwf	(___lwdiv@dividend+1),w
	skipz
	goto	u5355
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),w
u5355:
	skipc
	goto	u5351
	goto	u5350
u5351:
	goto	l6063
u5350:
	line	24
	
l6059:	
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),f
	movf	(___lwdiv@divisor+1),w
	skipc
	decf	(___lwdiv@dividend+1),f
	subwf	(___lwdiv@dividend+1),f
	line	25
	
l6061:	
	bsf	(___lwdiv@quotient)+(0/8),(0)&7
	line	27
	
l6063:	
	clrc
	rrf	(___lwdiv@divisor+1),f
	rrf	(___lwdiv@divisor),f
	line	28
	
l6065:	
	decfsz	(___lwdiv@counter),f
	goto	u5361
	goto	u5360
u5361:
	goto	l6055
u5360:
	line	30
	
l6067:	
	movf	(___lwdiv@quotient+1),w
	movwf	(?___lwdiv+1)
	movf	(___lwdiv@quotient),w
	movwf	(?___lwdiv)
	line	31
	
l2714:	
	return
	opt stack 0
GLOBAL	__end_of___lwdiv
	__end_of___lwdiv:
	signat	___lwdiv,8314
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
;;		_showCtr
;; This function uses a non-reentrant model
;;
psect	text5,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbmod.c"
	line	4
global __ptext5
__ptext5:	;psect for function ___lbmod
psect	text5
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbmod.c"
	line	4
	global	__size_of___lbmod
	__size_of___lbmod	equ	__end_of___lbmod-___lbmod
	
___lbmod:	
;incstack = 0
	opt	stack 3
; Regs used in ___lbmod: [wreg+status,2+status,0]
;___lbmod@dividend stored from wreg
	movwf	(___lbmod@dividend)
	line	9
	
l6027:	
	movlw	low(08h)
	movwf	(___lbmod@counter)
	line	10
	
l6029:	
	clrf	(___lbmod@rem)
	line	12
	
l6031:	
	movf	(___lbmod@dividend),w
	movwf	(??___lbmod+0)+0
	movlw	07h
u5305:
	clrc
	rrf	(??___lbmod+0)+0,f
	addlw	-1
	skipz
	goto	u5305
	clrc
	rlf	(___lbmod@rem),w
	iorwf	0+(??___lbmod+0)+0,w
	movwf	(___lbmod@rem)
	line	13
	
l6033:	
	clrc
	rlf	(___lbmod@dividend),f
	line	14
	
l6035:	
	movf	(___lbmod@divisor),w
	subwf	(___lbmod@rem),w
	skipc
	goto	u5311
	goto	u5310
u5311:
	goto	l6039
u5310:
	line	15
	
l6037:	
	movf	(___lbmod@divisor),w
	subwf	(___lbmod@rem),f
	line	16
	
l6039:	
	decfsz	(___lbmod@counter),f
	goto	u5321
	goto	u5320
u5321:
	goto	l6031
u5320:
	line	17
	
l6041:	
	movf	(___lbmod@rem),w
	line	18
	
l2646:	
	return
	opt stack 0
GLOBAL	__end_of___lbmod
	__end_of___lbmod:
	signat	___lbmod,8313
	global	_chrgCtr

;; *************** function _chrgCtr *****************
;; Defined at:
;;		line 444 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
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
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       3       0       0
;;      Totals:         0       3       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_chrgInit
;;		_chrgStop
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text6,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	444
global __ptext6
__ptext6:	;psect for function _chrgCtr
psect	text6
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	444
	global	__size_of_chrgCtr
	__size_of_chrgCtr	equ	__end_of_chrgCtr-_chrgCtr
	
_chrgCtr:	
;incstack = 0
	opt	stack 3
; Regs used in _chrgCtr: [wreg+status,2+status,0+pclath+cstack]
	line	447
	
l6259:	
;main.c: 447: if(PORTB & 0x20)
	btfss	(6),(5)&7	;volatile
	goto	u5671
	goto	u5670
u5671:
	goto	l6381
u5670:
	line	449
	
l6261:	
;main.c: 448: {
;main.c: 449: chrgFlag = 1;
	clrf	(_chrgFlag)
	incf	(_chrgFlag),f
	line	450
	
l6263:	
;main.c: 450: firstLock = 0;
	clrf	(_firstLock)
	line	451
;main.c: 451: lowBatLock = 0;
	clrf	(_lowBatLock)
	line	452
;main.c: 452: motorTime = 0;
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	453
;main.c: 453: workStep = 0;
	clrf	(_workStep)
	line	454
;main.c: 454: ledBatTime = 0;
	clrf	(_ledBatTime)
	line	455
	
l6265:	
;main.c: 455: if(protectFlag)
	movf	((_protectFlag)),w
	btfsc	status,2
	goto	u5681
	goto	u5680
u5681:
	goto	l6275
u5680:
	line	457
	
l6267:	
;main.c: 456: {
;main.c: 457: chrgStop();
	fcall	_chrgStop
	line	458
	
l6269:	
;main.c: 458: if(power_ad < 1530)
	movlw	05h
	subwf	(_power_ad+1),w	;volatile
	movlw	0FAh
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5691
	goto	u5690
u5691:
	goto	l1074
u5690:
	line	460
	
l6271:	
;main.c: 459: {
;main.c: 460: protectFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_protectFlag)
	line	461
;main.c: 461: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	goto	l1074
	line	465
	
l6275:	
;main.c: 464: }
;main.c: 465: if(++count5s >= 5000)
	bsf	status, 5	;RP0=1, select bank1
	incf	(_count5s)^080h,f
	skipnz
	incf	(_count5s+1)^080h,f
	movlw	013h
	subwf	((_count5s+1)^080h),w
	movlw	088h
	skipnz
	subwf	((_count5s)^080h),w
	skipc
	goto	u5701
	goto	u5700
u5701:
	goto	l6295
u5700:
	line	467
	
l6277:	
;main.c: 466: {
;main.c: 467: count5s = 0;
	clrf	(_count5s)^080h
	clrf	(_count5s+1)^080h
	line	468
	
l6279:	
;main.c: 468: if(chrgFlag && showBatValue < 100)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u5711
	goto	u5710
u5711:
	goto	l6295
u5710:
	
l6281:	
	movlw	low(064h)
	subwf	(_showBatValue),w
	skipnc
	goto	u5721
	goto	u5720
u5721:
	goto	l6295
u5720:
	line	470
	
l6283:	
;main.c: 469: {
;main.c: 470: if(batValue >= showBatValue)
	movf	(_showBatValue),w
	subwf	(_batValue),w
	skipc
	goto	u5731
	goto	u5730
u5731:
	goto	l6289
u5730:
	line	472
	
l6285:	
;main.c: 471: {
;main.c: 472: showBatValue = showBatValue+1;
	incf	(_showBatValue),f
	line	473
	
l6287:	
;main.c: 473: count120s = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_count120s)^080h
	clrf	(_count120s+1)^080h
	line	474
;main.c: 474: }
	goto	l6295
	line	475
	
l6289:	
;main.c: 475: else if(++count120s >= 24)
	bsf	status, 5	;RP0=1, select bank1
	incf	(_count120s)^080h,f
	skipnz
	incf	(_count120s+1)^080h,f
	movlw	0
	subwf	((_count120s+1)^080h),w
	movlw	018h
	skipnz
	subwf	((_count120s)^080h),w
	skipc
	goto	u5741
	goto	u5740
u5741:
	goto	l1076
u5740:
	goto	l6285
	line	480
	
l1076:	
	line	482
	
l6295:	
;main.c: 479: }
;main.c: 480: }
;main.c: 481: }
;main.c: 482: if(power_ad < 1118)
	movlw	04h
	subwf	(_power_ad+1),w	;volatile
	movlw	05Eh
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5751
	goto	u5750
u5751:
	goto	l6301
u5750:
	line	484
	
l6297:	
;main.c: 483: {
;main.c: 484: chrgMode = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgMode)
	line	485
;main.c: 485: lockCount = 0;
	clrf	(_lockCount)
	line	486
	
l6299:	
;main.c: 486: chrgMaxAD = 8;
	movlw	low(08h)
	movwf	(_chrgMaxAD)
	line	487
;main.c: 487: }
	goto	l6325
	line	488
	
l6301:	
;main.c: 488: else if(power_ad < 1530)
	movlw	05h
	subwf	(_power_ad+1),w	;volatile
	movlw	0FAh
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5761
	goto	u5760
u5761:
	goto	l6315
u5760:
	line	490
	
l6303:	
;main.c: 489: {
;main.c: 490: chrgMode = 1;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgMode)
	incf	(_chrgMode),f
	line	491
	
l6305:	
;main.c: 491: chrgMaxAD = 40;
	movlw	low(028h)
	movwf	(_chrgMaxAD)
	line	492
	
l6307:	
;main.c: 492: lockCount = 0;
	clrf	(_lockCount)
	line	493
	
l6309:	
;main.c: 493: if(++chrgBatCount > 200)
	movlw	low(0C9h)
	incf	(_chrgBatCount),f
	subwf	((_chrgBatCount)),w
	skipc
	goto	u5771
	goto	u5770
u5771:
	goto	l6325
u5770:
	line	495
	
l6311:	
;main.c: 494: {
;main.c: 495: chrgBatCount = 200;
	movlw	low(0C8h)
	movwf	(_chrgBatCount)
	line	496
	
l6313:	
;main.c: 496: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	goto	l6325
	line	503
	
l6315:	
;main.c: 500: else
;main.c: 501: {
;main.c: 503: if(++lockCount > 200)
	movlw	low(0C9h)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_lockCount),f
	subwf	((_lockCount)),w
	skipc
	goto	u5781
	goto	u5780
u5781:
	goto	l6323
u5780:
	line	505
	
l6317:	
;main.c: 504: {
;main.c: 505: lockCount = 200;
	movlw	low(0C8h)
	movwf	(_lockCount)
	line	506
	
l6319:	
;main.c: 506: chrgBatCount = 0;
	clrf	(_chrgBatCount)
	line	507
	
l6321:	
;main.c: 507: chrgMode = 2;
	movlw	low(02h)
	movwf	(_chrgMode)
	line	509
	
l6323:	
;main.c: 508: }
;main.c: 509: chrgMaxAD = 40;
	movlw	low(028h)
	movwf	(_chrgMaxAD)
	line	511
	
l6325:	
;main.c: 510: }
;main.c: 511: if(chrgMode == 2 && out_ad < 6)
		movlw	2
	xorwf	((_chrgMode)),w
	btfss	status,2
	goto	u5791
	goto	u5790
u5791:
	goto	l6335
u5790:
	
l6327:	
	movlw	0
	subwf	(_out_ad+1),w	;volatile
	movlw	06h
	skipnz
	subwf	(_out_ad),w	;volatile
	skipnc
	goto	u5801
	goto	u5800
u5801:
	goto	l6335
u5800:
	line	513
	
l6329:	
;main.c: 512: {
;main.c: 513: if(++chrgFullTime >= 250)
	movlw	low(0FAh)
	incf	(_chrgFullTime),f
	subwf	((_chrgFullTime)),w
	skipc
	goto	u5811
	goto	u5810
u5811:
	goto	l6337
u5810:
	line	515
	
l6331:	
;main.c: 514: {
;main.c: 515: chrgFullTime = 250;
	movlw	low(0FAh)
	movwf	(_chrgFullTime)
	line	516
	
l6333:	
;main.c: 516: chrgFullFlag = 1;
	clrf	(_chrgFullFlag)
	incf	(_chrgFullFlag),f
	goto	l6337
	line	521
	
l6335:	
;main.c: 519: else
;main.c: 520: {
;main.c: 521: chrgFullTime = 0;
	clrf	(_chrgFullTime)
	line	523
	
l6337:	
;main.c: 522: }
;main.c: 523: if(chrgFullFlag)
	movf	((_chrgFullFlag)),w
	btfsc	status,2
	goto	u5821
	goto	u5820
u5821:
	goto	l6343
u5820:
	line	525
	
l6339:	
;main.c: 524: {
;main.c: 525: showBatValue = 100;
	movlw	low(064h)
	movwf	(_showBatValue)
	line	526
	
l6341:	
;main.c: 526: chrgStop();
	fcall	_chrgStop
	line	527
;main.c: 527: }
	goto	l1074
	line	530
	
l6343:	
;main.c: 528: else
;main.c: 529: {
;main.c: 530: if(power_ad > 1545 || out_ad >chrgMaxAD)
	movlw	06h
	subwf	(_power_ad+1),w	;volatile
	movlw	0Ah
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5831
	goto	u5830
u5831:
	goto	l6347
u5830:
	
l6345:	
	movf	(_chrgMaxAD),w
	movwf	(??_chrgCtr+0)+0
	clrf	(??_chrgCtr+0)+0+1
	movf	(_out_ad+1),w	;volatile
	subwf	1+(??_chrgCtr+0)+0,w
	skipz
	goto	u5845
	movf	(_out_ad),w	;volatile
	subwf	0+(??_chrgCtr+0)+0,w
u5845:
	skipnc
	goto	u5841
	goto	u5840
u5841:
	goto	l6357
u5840:
	line	532
	
l6347:	
;main.c: 531: {
;main.c: 532: if(++subTime > chrgWaitTime)
	incf	(_subTime),f
	movf	((_subTime)),w
	subwf	(_chrgWaitTime),w
	skipnc
	goto	u5851
	goto	u5850
u5851:
	goto	l6355
u5850:
	line	534
	
l6349:	
;main.c: 533: {
;main.c: 534: chrgDuty = chrgDuty - 1;
	movlw	low(0FFh)
	addwf	(_chrgDuty),f
	line	535
	
l6351:	
;main.c: 535: subTime = 0;
	clrf	(_subTime)
	line	536
	
l6353:	
;main.c: 536: chrgWaitTime = 40;
	movlw	low(028h)
	movwf	(_chrgWaitTime)
	line	538
	
l6355:	
;main.c: 537: }
;main.c: 538: addTime = 0;
	clrf	(_addTime)
	line	539
;main.c: 539: }
	goto	l6371
	line	540
	
l6357:	
;main.c: 540: else if(power_ad < 1545 && out_ad <chrgMaxAD)
	movlw	06h
	subwf	(_power_ad+1),w	;volatile
	movlw	09h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5861
	goto	u5860
u5861:
	goto	l6371
u5860:
	
l6359:	
	movf	(_chrgMaxAD),w
	movwf	(??_chrgCtr+0)+0
	clrf	(??_chrgCtr+0)+0+1
	movf	1+(??_chrgCtr+0)+0,w
	subwf	(_out_ad+1),w	;volatile
	skipz
	goto	u5875
	movf	0+(??_chrgCtr+0)+0,w
	subwf	(_out_ad),w	;volatile
u5875:
	skipnc
	goto	u5871
	goto	u5870
u5871:
	goto	l6371
u5870:
	line	542
	
l6361:	
;main.c: 541: {
;main.c: 542: if(++addTime > chrgWaitTime)
	incf	(_addTime),f
	movf	((_addTime)),w
	subwf	(_chrgWaitTime),w
	skipnc
	goto	u5881
	goto	u5880
u5881:
	goto	l6369
u5880:
	line	544
	
l6363:	
;main.c: 543: {
;main.c: 544: if(out_ad < (chrgMaxAD-3))
	movf	(_chrgMaxAD),w
	addlw	low(0FFFDh)
	movwf	(??_chrgCtr+0)+0
	movlw	high(0FFFDh)
	skipnc
	movlw	(high(0FFFDh)+1)&0ffh
	movwf	((??_chrgCtr+0)+0)+1
	movf	1+(??_chrgCtr+0)+0,w
	subwf	(_out_ad+1),w	;volatile
	skipz
	goto	u5895
	movf	0+(??_chrgCtr+0)+0,w
	subwf	(_out_ad),w	;volatile
u5895:
	skipnc
	goto	u5891
	goto	u5890
u5891:
	goto	l6367
u5890:
	line	546
	
l6365:	
;main.c: 545: {
;main.c: 546: chrgDuty = chrgDuty + 1;
	incf	(_chrgDuty),f
	line	548
	
l6367:	
;main.c: 547: }
;main.c: 548: addTime = 0;
	clrf	(_addTime)
	line	550
	
l6369:	
;main.c: 549: }
;main.c: 550: subTime = 0;
	clrf	(_subTime)
	line	552
	
l6371:	
;main.c: 551: }
;main.c: 552: if(chrgDuty < 1)
	movf	((_chrgDuty)),w
	btfss	status,2
	goto	u5901
	goto	u5900
u5901:
	goto	l6375
u5900:
	line	553
	
l6373:	
;main.c: 553: chrgDuty = 1;
	clrf	(_chrgDuty)
	incf	(_chrgDuty),f
	line	554
	
l6375:	
;main.c: 554: if(chrgDuty > 85)
	movlw	low(056h)
	subwf	(_chrgDuty),w
	skipc
	goto	u5911
	goto	u5910
u5911:
	goto	l6379
u5910:
	line	555
	
l6377:	
;main.c: 555: chrgDuty = 85;
	movlw	low(055h)
	movwf	(_chrgDuty)
	line	556
	
l6379:	
;main.c: 556: chrgInit();
	fcall	_chrgInit
	goto	l1074
	line	565
	
l6381:	
;main.c: 563: else
;main.c: 564: {
;main.c: 565: chrgStop();
	fcall	_chrgStop
	line	566
	
l6383:	
;main.c: 566: chrgFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgFlag)
	line	567
	
l6385:	
;main.c: 567: chrgFullTime = 0;
	clrf	(_chrgFullTime)
	line	568
	
l6387:	
;main.c: 568: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	line	569
	
l6389:	
;main.c: 569: chrgWaitTime = 50;
	movlw	low(032h)
	movwf	(_chrgWaitTime)
	line	570
	
l6391:	
;main.c: 570: protectFlag = 0;
	clrf	(_protectFlag)
	line	571
	
l6393:	
;main.c: 571: chrgDuty = 0;
	clrf	(_chrgDuty)
	line	572
	
l6395:	
;main.c: 572: if(workStep > 0 && workStep < 5 && showBatValue > (batValue + 1))
	movf	((_workStep)),w
	btfsc	status,2
	goto	u5921
	goto	u5920
u5921:
	goto	l1074
u5920:
	
l6397:	
	movlw	low(05h)
	subwf	(_workStep),w
	skipnc
	goto	u5931
	goto	u5930
u5931:
	goto	l1074
u5930:
	
l6399:	
	movf	(_batValue),w
	addlw	low(01h)
	movwf	(??_chrgCtr+0)+0
	movlw	high(01h)
	skipnc
	movlw	(high(01h)+1)&0ffh
	movwf	((??_chrgCtr+0)+0)+1
	movf	1+(??_chrgCtr+0)+0,w
	xorlw	80h
	movwf	(??_chrgCtr+2)+0
	movlw	80h
	subwf	(??_chrgCtr+2)+0,w
	skipz
	goto	u5945
	movf	(_showBatValue),w
	subwf	0+(??_chrgCtr+0)+0,w
u5945:

	skipnc
	goto	u5941
	goto	u5940
u5941:
	goto	l1074
u5940:
	line	574
	
l6401:	
;main.c: 573: {
;main.c: 574: if(++count5s >= 500)
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	incf	(_count5s)^080h,f
	skipnz
	incf	(_count5s+1)^080h,f
	movlw	01h
	subwf	((_count5s+1)^080h),w
	movlw	0F4h
	skipnz
	subwf	((_count5s)^080h),w
	skipc
	goto	u5951
	goto	u5950
u5951:
	goto	l1074
u5950:
	line	576
	
l6403:	
;main.c: 575: {
;main.c: 576: count5s = 0;
	clrf	(_count5s)^080h
	clrf	(_count5s+1)^080h
	line	577
	
l6405:	
;main.c: 577: showBatValue = showBatValue - 1;
	movlw	low(0FFh)
	addwf	(_showBatValue),f
	line	581
	
l1074:	
	return
	opt stack 0
GLOBAL	__end_of_chrgCtr
	__end_of_chrgCtr:
	signat	_chrgCtr,89
	global	_chrgInit

;; *************** function _chrgInit *****************
;; Defined at:
;;		line 603 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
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
psect	text7,local,class=CODE,delta=2,merge=1,group=0
	line	603
global __ptext7
__ptext7:	;psect for function _chrgInit
psect	text7
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	603
	global	__size_of_chrgInit
	__size_of_chrgInit	equ	__end_of_chrgInit-_chrgInit
	
_chrgInit:	
;incstack = 0
	opt	stack 3
; Regs used in _chrgInit: [wreg+status,2]
	line	606
	
l5795:	
;main.c: 606: PWMTH = 0x00;
	clrf	(24)	;volatile
	line	607
	
l5797:	
;main.c: 607: PWMTL = 100;
	movlw	low(064h)
	movwf	(23)	;volatile
	line	608
	
l5799:	
;main.c: 608: PWMD0L = chrgDuty;
	movf	(_chrgDuty),w
	movwf	(25)	;volatile
	line	609
	
l5801:	
;main.c: 609: PWMCON1 = 0x40;
	movlw	low(040h)
	movwf	(22)	;volatile
	line	610
	
l5803:	
;main.c: 610: PWMCON2 = 0x00;
	clrf	(29)	;volatile
	line	611
;main.c: 611: PWMCON0 = 0x01;
	movlw	low(01h)
	movwf	(21)	;volatile
	line	612
	
l1112:	
	return
	opt stack 0
GLOBAL	__end_of_chrgInit
	__end_of_chrgInit:
	signat	_chrgInit,89
	global	_checkOutAD

;; *************** function _checkOutAD *****************
;; Defined at:
;;		line 622 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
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
;;		On exit  : 200/0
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
;;		___lbdiv
;;		_chrgStop
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text8,local,class=CODE,delta=2,merge=1,group=0
	line	622
global __ptext8
__ptext8:	;psect for function _checkOutAD
psect	text8
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	622
	global	__size_of_checkOutAD
	__size_of_checkOutAD	equ	__end_of_checkOutAD-_checkOutAD
	
_checkOutAD:	
;incstack = 0
	opt	stack 3
; Regs used in _checkOutAD: [wreg+status,2+status,0+pclath+cstack]
	line	624
	
l6407:	
;main.c: 624: test_adc = ADC_Sample(6, 5);
	movlw	low(05h)
	movwf	(ADC_Sample@adldo)
	movlw	low(06h)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	625
	
l6409:	
;main.c: 625: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u5961
	goto	u5960
u5961:
	goto	l6413
u5960:
	line	627
	
l6411:	
;main.c: 626: {
;main.c: 627: out_ad = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_out_ad+1)	;volatile
	movf	(_adresult),w	;volatile
	movwf	(_out_ad)	;volatile
	line	629
	
l6413:	
;main.c: 628: }
;main.c: 629: if(chrgFlag && out_ad > (40*3))
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u5971
	goto	u5970
u5971:
	goto	l6421
u5970:
	
l6415:	
	movlw	0
	subwf	(_out_ad+1),w	;volatile
	movlw	079h
	skipnz
	subwf	(_out_ad),w	;volatile
	skipc
	goto	u5981
	goto	u5980
u5981:
	goto	l6421
u5980:
	line	631
	
l6417:	
;main.c: 630: {
;main.c: 631: protectFlag = 1;
	clrf	(_protectFlag)
	incf	(_protectFlag),f
	line	632
	
l6419:	
;main.c: 632: chrgStop();
	fcall	_chrgStop
	line	634
	
l6421:	
;main.c: 633: }
;main.c: 634: if(workStep > 0 && out_ad > 350)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_workStep)),w
	btfsc	status,2
	goto	u5991
	goto	u5990
u5991:
	goto	l6435
u5990:
	
l6423:	
	movlw	01h
	subwf	(_out_ad+1),w	;volatile
	movlw	05Fh
	skipnz
	subwf	(_out_ad),w	;volatile
	skipc
	goto	u6001
	goto	u6000
u6001:
	goto	l6435
u6000:
	line	636
	
l6425:	
;main.c: 635: {
;main.c: 636: if(++count10s > 20)
	movlw	low(015h)
	incf	(_count10s),f
	subwf	((_count10s)),w
	skipc
	goto	u6011
	goto	u6010
u6011:
	goto	l6437
u6010:
	line	638
	
l6427:	
;main.c: 637: {
;main.c: 638: count10s = 0;
	clrf	(_count10s)
	line	639
	
l6429:	
;main.c: 639: overSSTime = 300;
	movlw	02Ch
	movwf	(_overSSTime)
	movlw	01h
	movwf	((_overSSTime))+1
	line	640
	
l6431:	
;main.c: 640: closeTime = 3000;
	movlw	0B8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_closeTime)^080h
	movlw	0Bh
	movwf	((_closeTime)^080h)+1
	line	641
;main.c: 641: motorTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	642
;main.c: 643: loadTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	line	644
	
l6433:	
;main.c: 644: RB4 = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(52/8),(52)&7	;volatile
	goto	l6437
	line	649
	
l6435:	
;main.c: 647: else
;main.c: 648: {
;main.c: 649: count10s = 0;
	clrf	(_count10s)
	line	652
	
l6437:	
;main.c: 650: }
;main.c: 652: if(checkTime > 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_checkTime)^080h),w
iorwf	((_checkTime+1)^080h),w
	btfsc	status,2
	goto	u6021
	goto	u6020
u6021:
	goto	l1126
u6020:
	line	654
	
l6439:	
;main.c: 653: {
;main.c: 654: if(--checkTime == 0)
	movlw	01h
	subwf	(_checkTime)^080h,f
	movlw	0
	skipc
	decf	(_checkTime+1)^080h,f
	subwf	(_checkTime+1)^080h,f
	line	669
	
l6441:	
;main.c: 670: {
;main.c: 671: loadTime++;
	movlw	low(014h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(___lbdiv@divisor)
	movf	(_batValue),w
	fcall	___lbdiv
	line	674
	
l1126:	
	return
	opt stack 0
GLOBAL	__end_of_checkOutAD
	__end_of_checkOutAD:
	signat	_checkOutAD,89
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
;;		_checkOutAD
;;		_showCtr
;; This function uses a non-reentrant model
;;
psect	text9,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbdiv.c"
	line	4
global __ptext9
__ptext9:	;psect for function ___lbdiv
psect	text9
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbdiv.c"
	line	4
	global	__size_of___lbdiv
	__size_of___lbdiv	equ	__end_of___lbdiv-___lbdiv
	
___lbdiv:	
;incstack = 0
	opt	stack 3
; Regs used in ___lbdiv: [wreg+status,2+status,0]
;___lbdiv@dividend stored from wreg
	movwf	(___lbdiv@dividend)
	line	9
	
l6003:	
	clrf	(___lbdiv@quotient)
	line	10
	
l6005:	
	movf	((___lbdiv@divisor)),w
	btfsc	status,2
	goto	u5261
	goto	u5260
u5261:
	goto	l6023
u5260:
	line	11
	
l6007:	
	clrf	(___lbdiv@counter)
	incf	(___lbdiv@counter),f
	line	12
	goto	l6011
	
l2635:	
	line	13
	clrc
	rlf	(___lbdiv@divisor),f
	line	14
	
l6009:	
	incf	(___lbdiv@counter),f
	line	12
	
l6011:	
	btfss	(___lbdiv@divisor),(7)&7
	goto	u5271
	goto	u5270
u5271:
	goto	l2635
u5270:
	line	16
	
l2637:	
	line	17
	clrc
	rlf	(___lbdiv@quotient),f
	line	18
	
l6013:	
	movf	(___lbdiv@divisor),w
	subwf	(___lbdiv@dividend),w
	skipc
	goto	u5281
	goto	u5280
u5281:
	goto	l6019
u5280:
	line	19
	
l6015:	
	movf	(___lbdiv@divisor),w
	subwf	(___lbdiv@dividend),f
	line	20
	
l6017:	
	bsf	(___lbdiv@quotient)+(0/8),(0)&7
	line	22
	
l6019:	
	clrc
	rrf	(___lbdiv@divisor),f
	line	23
	
l6021:	
	decfsz	(___lbdiv@counter),f
	goto	u5291
	goto	u5290
u5291:
	goto	l2637
u5290:
	line	25
	
l6023:	
	movf	(___lbdiv@quotient),w
	line	26
	
l2640:	
	return
	opt stack 0
GLOBAL	__end_of___lbdiv
	__end_of___lbdiv:
	signat	___lbdiv,8313
	global	_checkBatAD

;; *************** function _checkBatAD *****************
;; Defined at:
;;		line 676 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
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
;;		On exit  : 200/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       0       2       0
;;      Totals:         0       0       2       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_ADC_Sample
;;		_chrgStop
;;		_pwmStop
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text10,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	676
global __ptext10
__ptext10:	;psect for function _checkBatAD
psect	text10
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	676
	global	__size_of_checkBatAD
	__size_of_checkBatAD	equ	__end_of_checkBatAD-_checkBatAD
	
_checkBatAD:	
;incstack = 0
	opt	stack 3
; Regs used in _checkBatAD: [wreg+status,2+status,0+pclath+cstack]
	line	678
	
l6443:	
;main.c: 678: test_adc = ADC_Sample(15, 5);
	movlw	low(05h)
	movwf	(ADC_Sample@adldo)
	movlw	low(0Fh)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	679
	
l6445:	
;main.c: 679: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u6031
	goto	u6030
u6031:
	goto	l6449
u6030:
	line	681
	
l6447:	
;main.c: 680: {
;main.c: 681: power_ad = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_power_ad+1)	;volatile
	movf	(_adresult),w	;volatile
	movwf	(_power_ad)	;volatile
	line	683
	
l6449:	
;main.c: 682: }
;main.c: 683: if(chrgFlag && power_ad > 1676)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u6041
	goto	u6040
u6041:
	goto	l6457
u6040:
	
l6451:	
	movlw	06h
	subwf	(_power_ad+1),w	;volatile
	movlw	08Dh
	skipnz
	subwf	(_power_ad),w	;volatile
	skipc
	goto	u6051
	goto	u6050
u6051:
	goto	l6457
u6050:
	line	685
	
l6453:	
;main.c: 684: {
;main.c: 685: protectFlag = 1;
	clrf	(_protectFlag)
	incf	(_protectFlag),f
	line	686
	
l6455:	
;main.c: 686: chrgStop();
	fcall	_chrgStop
	line	689
	
l6457:	
;main.c: 687: }
;main.c: 689: if(power_ad < 1024 && chrgFlag == 0)
	movlw	04h
	subwf	(_power_ad+1),w	;volatile
	movlw	0
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u6061
	goto	u6060
u6061:
	goto	l6481
u6060:
	
l6459:	
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u6071
	goto	u6070
u6071:
	goto	l6481
u6070:
	line	692
	
l6461:	
;main.c: 690: {
;main.c: 692: if(++closeCount >= 1000)
	bsf	status, 5	;RP0=1, select bank1
	incf	(_closeCount)^080h,f
	skipnz
	incf	(_closeCount+1)^080h,f
	movlw	03h
	subwf	((_closeCount+1)^080h),w
	movlw	0E8h
	skipnz
	subwf	((_closeCount)^080h),w
	skipc
	goto	u6081
	goto	u6080
u6081:
	goto	l6483
u6080:
	line	694
	
l6463:	
;main.c: 693: {
;main.c: 694: closeCount = 0;
	clrf	(_closeCount)^080h
	clrf	(_closeCount+1)^080h
	line	695
	
l6465:	
;main.c: 695: if(workStep > 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_workStep)),w
	btfsc	status,2
	goto	u6091
	goto	u6090
u6091:
	goto	l6479
u6090:
	line	697
	
l6467:	
;main.c: 696: {
;main.c: 697: showBatValue = 0;
	clrf	(_showBatValue)
	line	698
	
l6469:	
;main.c: 698: pwmStop();
	fcall	_pwmStop
	line	699
	
l6471:	
;main.c: 699: motorTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	700
	
l6473:	
;main.c: 701: loadTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	line	702
	
l6475:	
;main.c: 702: overSSTime = 180;
	movlw	0B4h
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_overSSTime)
	clrf	(_overSSTime+1)
	line	703
	
l6477:	
;main.c: 703: closeTime = 200;
	movlw	0C8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_closeTime)^080h
	clrf	(_closeTime+1)^080h
	line	704
	
l6479:	
;main.c: 704: lowBatLock = 1;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_lowBatLock)
	incf	(_lowBatLock),f
	line	705
;main.c: 705: }
	goto	l6483
	line	714
	
l6481:	
;main.c: 712: else
;main.c: 713: {
;main.c: 714: closeCount = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_closeCount)^080h
	clrf	(_closeCount+1)^080h
	line	716
	
l6483:	
;main.c: 715: }
;main.c: 716: if(power_ad < 1118)
	movlw	04h
	subwf	(_power_ad+1),w	;volatile
	movlw	05Eh
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u6101
	goto	u6100
u6101:
	goto	l6497
u6100:
	line	718
	
l6485:	
;main.c: 717: {
;main.c: 718: batValue = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_batValue)
	line	719
	
l6487:	
;main.c: 719: if(firstTime == 0 && chrgFlag == 0 && showBatValue == 0 && workStep == 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstTime)^080h),w
iorwf	((_firstTime+1)^080h),w
	btfss	status,2
	goto	u6111
	goto	u6110
u6111:
	goto	l6507
u6110:
	
l6489:	
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u6121
	goto	u6120
u6121:
	goto	l6507
u6120:
	
l6491:	
	movf	((_showBatValue)),w
	btfss	status,2
	goto	u6131
	goto	u6130
u6131:
	goto	l6507
u6130:
	
l6493:	
	movf	((_workStep)),w
	btfss	status,2
	goto	u6141
	goto	u6140
u6141:
	goto	l6507
u6140:
	line	721
	
l6495:	
;main.c: 720: {
;main.c: 721: lowBatLock = 1;
	clrf	(_lowBatLock)
	incf	(_lowBatLock),f
	goto	l6507
	line	726
	
l6497:	
;main.c: 724: else
;main.c: 725: {
;main.c: 726: if(power_ad >= 1366)
	movlw	05h
	subwf	(_power_ad+1),w	;volatile
	movlw	056h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipc
	goto	u6151
	goto	u6150
u6151:
	goto	l6501
u6150:
	line	729
	
l6499:	
;main.c: 727: {
;main.c: 729: batValue = ((power_ad - 1366) /2) + 16;
	movf	(_power_ad),w	;volatile
	addlw	low(0FAAAh)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(??_checkBatAD+0)^080h+0
	movf	(_power_ad+1),w	;volatile
	skipnc
	addlw	1
	addlw	high(0FAAAh)
	movwf	1+(??_checkBatAD+0)^080h+0
	clrc
	rrf	(??_checkBatAD+0)^080h+1,f
	rrf	(??_checkBatAD+0)^080h+0,f
	movf	0+(??_checkBatAD+0)^080h+0,w
	addlw	010h
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_batValue)
	line	730
;main.c: 730: }
	goto	l6503
	line	733
	
l6501:	
;main.c: 731: else
;main.c: 732: {
;main.c: 733: batValue = (power_ad - 1118) / 16;
	movf	(_power_ad),w	;volatile
	addlw	low(0FBA2h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(??_checkBatAD+0)^080h+0
	movf	(_power_ad+1),w	;volatile
	skipnc
	addlw	1
	addlw	high(0FBA2h)
	movwf	1+(??_checkBatAD+0)^080h+0
	movlw	04h
u6165:
	clrc
	rrf	(??_checkBatAD+0)^080h+1,f
	rrf	(??_checkBatAD+0)^080h+0,f
	addlw	-1
	skipz
	goto	u6165
	movf	0+(??_checkBatAD+0)^080h+0,w
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_batValue)
	line	735
	
l6503:	
;main.c: 734: }
;main.c: 735: if(batValue > 100)
	movlw	low(065h)
	subwf	(_batValue),w
	skipc
	goto	u6171
	goto	u6170
u6171:
	goto	l6507
u6170:
	line	736
	
l6505:	
;main.c: 736: batValue = 100;
	movlw	low(064h)
	movwf	(_batValue)
	line	739
	
l6507:	
;main.c: 738: }
;main.c: 739: test_adc = ADC_Sample(7, 5);
	movlw	low(05h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(ADC_Sample@adldo)
	movlw	low(07h)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	740
	
l6509:	
;main.c: 740: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u6181
	goto	u6180
u6181:
	goto	l1142
u6180:
	line	742
	
l6511:	
;main.c: 741: {
;main.c: 742: power_half_ad = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_power_half_ad+1)	;volatile
	movf	(_adresult),w	;volatile
	movwf	(_power_half_ad)	;volatile
	line	743
	
l1142:	
	line	744
;main.c: 743: }
;main.c: 744: if(power_half_ad > 100)
	movlw	0
	subwf	(_power_half_ad+1),w	;volatile
	movlw	065h
	skipnz
	subwf	(_power_half_ad),w	;volatile
	skipc
	goto	u6191
	goto	u6190
u6191:
	goto	l1149
u6190:
	line	747
	
l6513:	
;main.c: 745: {
;main.c: 747: if(power_half_ad > 800 || (power_ad - power_half_ad) > 800)
	movlw	03h
	subwf	(_power_half_ad+1),w	;volatile
	movlw	021h
	skipnz
	subwf	(_power_half_ad),w	;volatile
	skipnc
	goto	u6201
	goto	u6200
u6201:
	goto	l6517
u6200:
	
l6515:	
	movf	(_power_half_ad),w	;volatile
	subwf	(_power_ad),w	;volatile
	bsf	status, 5	;RP0=1, select bank1
	movwf	(??_checkBatAD+0)^080h+0
	bcf	status, 5	;RP0=0, select bank0
	movf	(_power_half_ad+1),w	;volatile
	skipc
	incf	(_power_half_ad+1),w	;volatile
	subwf	(_power_ad+1),w	;volatile
	bsf	status, 5	;RP0=1, select bank1
	movwf	1+(??_checkBatAD+0)^080h+0
	movlw	03h
	subwf	1+(??_checkBatAD+0)^080h+0,w
	movlw	021h
	skipnz
	subwf	0+(??_checkBatAD+0)^080h+0,w
	skipc
	goto	u6211
	goto	u6210
u6211:
	goto	l6523
u6210:
	line	750
	
l6517:	
;main.c: 748: {
;main.c: 750: if(++countHalfFull > 200)
	movlw	low(0C9h)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_countHalfFull),f
	subwf	((_countHalfFull)),w
	skipc
	goto	u6221
	goto	u6220
u6221:
	goto	l1149
u6220:
	line	752
	
l6519:	
;main.c: 751: {
;main.c: 752: protectFlag = 2;
	movlw	low(02h)
	movwf	(_protectFlag)
	line	753
	
l6521:	
;main.c: 753: chrgStop();
	fcall	_chrgStop
	goto	l1149
	line	758
	
l6523:	
;main.c: 756: else
;main.c: 757: {
;main.c: 758: countHalfFull = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_countHalfFull)
	line	761
	
l1149:	
	return
	opt stack 0
GLOBAL	__end_of_checkBatAD
	__end_of_checkBatAD:
	signat	_checkBatAD,89
	global	_pwmStop

;; *************** function _pwmStop *****************
;; Defined at:
;;		line 596 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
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
;;		_checkBatAD
;; This function uses a non-reentrant model
;;
psect	text11,local,class=CODE,delta=2,merge=1,group=0
	line	596
global __ptext11
__ptext11:	;psect for function _pwmStop
psect	text11
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	596
	global	__size_of_pwmStop
	__size_of_pwmStop	equ	__end_of_pwmStop-_pwmStop
	
_pwmStop:	
;incstack = 0
	opt	stack 3
; Regs used in _pwmStop: [status,2]
	line	598
	
l5805:	
;main.c: 598: PWMD3L = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(156)^080h	;volatile
	line	599
	
l5807:	
;main.c: 599: PWMCON0 &= 0xF7;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(21)+(3/8),(3)&7	;volatile
	line	600
	
l5809:	
;main.c: 600: PORTA &= 0xF7;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(134)^080h+(3/8),(3)&7	;volatile
	line	601
	
l1109:	
	return
	opt stack 0
GLOBAL	__end_of_pwmStop
	__end_of_pwmStop:
	signat	_pwmStop,89
	global	_chrgStop

;; *************** function _chrgStop *****************
;; Defined at:
;;		line 614 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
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
;;		_chrgCtr
;;		_checkOutAD
;;		_checkBatAD
;; This function uses a non-reentrant model
;;
psect	text12,local,class=CODE,delta=2,merge=1,group=0
	line	614
global __ptext12
__ptext12:	;psect for function _chrgStop
psect	text12
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	614
	global	__size_of_chrgStop
	__size_of_chrgStop	equ	__end_of_chrgStop-_chrgStop
	
_chrgStop:	
;incstack = 0
	opt	stack 3
; Regs used in _chrgStop: [status,2]
	line	616
	
l5789:	
;main.c: 616: PWMD0L = 0;
	clrf	(25)	;volatile
	line	617
	
l5791:	
;main.c: 617: PWMCON0 &= 0xFE;
	bcf	(21)+(0/8),(0)&7	;volatile
	line	618
	
l5793:	
;main.c: 618: PORTA &= 0xDF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(134)^080h+(5/8),(5)&7	;volatile
	line	619
	
l1115:	
	return
	opt stack 0
GLOBAL	__end_of_chrgStop
	__end_of_chrgStop:
	signat	_chrgStop,89
	global	_ADC_Sample

;; *************** function _ADC_Sample *****************
;; Defined at:
;;		line 375 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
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
;;		_checkOutAD
;;		_checkBatAD
;; This function uses a non-reentrant model
;;
psect	text13,local,class=CODE,delta=2,merge=1,group=0
	line	375
global __ptext13
__ptext13:	;psect for function _ADC_Sample
psect	text13
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	375
	global	__size_of_ADC_Sample
	__size_of_ADC_Sample	equ	__end_of_ADC_Sample-_ADC_Sample
	
_ADC_Sample:	
;incstack = 0
	opt	stack 3
; Regs used in _ADC_Sample: [wreg+status,2+status,0]
;ADC_Sample@adch stored from wreg
	movwf	(ADC_Sample@adch)
	line	377
	
l5717:	
;main.c: 377: volatile unsigned long adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	378
	
l5719:	
;main.c: 378: volatile unsigned int admin = 0, admax = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	379
;main.c: 379: volatile unsigned int ad_temp = 0;
	clrf	(ADC_Sample@ad_temp)	;volatile
	clrf	(ADC_Sample@ad_temp+1)	;volatile
	line	381
	
l5721:	
;main.c: 381: if ((!LDO_EN) && (adldo & 0x04) )
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1202/8)^080h,(1202)&7	;volatile
	goto	u4781
	goto	u4780
u4781:
	goto	l5727
u4780:
	
l5723:	
	bcf	status, 5	;RP0=0, select bank0
	btfss	(ADC_Sample@adldo),(2)&7
	goto	u4791
	goto	u4790
u4791:
	goto	l5727
u4790:
	line	384
	
l5725:	
;main.c: 382: {
;main.c: 384: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	line	385
;main.c: 385: _delay((unsigned long)((100)*(8000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	66
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
movwf	((??_ADC_Sample+0)+0),f
	u6707:
decfsz	(??_ADC_Sample+0)+0,f
	goto	u6707
opt asmopt_pop

	line	386
;main.c: 386: }
	goto	l5729
	line	388
	
l5727:	
;main.c: 387: else
;main.c: 388: ADCON1 = adldo;
	bcf	status, 5	;RP0=0, select bank0
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	line	390
	
l5729:	
;main.c: 390: if(adch & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(ADC_Sample@adch),(4)&7
	goto	u4801
	goto	u4800
u4801:
	goto	l5735
u4800:
	line	392
	
l5731:	
;main.c: 391: {
;main.c: 392: CHS4 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1206/8)^080h,(1206)&7	;volatile
	line	393
	
l5733:	
;main.c: 393: adch &= 0x0f;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(ADC_Sample@adch),f
	line	395
	
l5735:	
	line	396
	
l5737:	
;main.c: 396: for (i = 0; i < 10; i++)
	clrf	(ADC_Sample@i)
	line	398
	
l5743:	
;main.c: 397: {
;main.c: 398: ADCON0 = (unsigned char)(0X41 | (adch << 2));
	movf	(ADC_Sample@adch),w
	movwf	(??_ADC_Sample+0)+0
	movlw	(02h)-1
u4815:
	clrc
	rlf	(??_ADC_Sample+0)+0,f
	addlw	-1
	skipz
	goto	u4815
	clrc
	rlf	(??_ADC_Sample+0)+0,w
	iorlw	041h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	399
# 399 "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
nop ;# 
	line	400
# 400 "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
nop ;# 
	line	401
# 401 "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
nop ;# 
	line	402
# 402 "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
nop ;# 
psect	text13
	line	403
	
l5745:	
;main.c: 403: GODONE = 1;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bsf	(1193/8)^080h,(1193)&7	;volatile
	line	405
	
l5747:	
;main.c: 405: unsigned char j = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(ADC_Sample@j)
	line	406
;main.c: 406: while (GODONE)
	goto	l1057
	
l1058:	
	line	408
;main.c: 407: {
;main.c: 408: _delay((unsigned long)((2)*(8000000/4000000.0)));
		opt asmopt_push
	opt asmopt_off
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	opt asmopt_pop

	line	410
;main.c: 410: if (0 == (--j))
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	decfsz	(ADC_Sample@j),f
	goto	u4821
	goto	u4820
u4821:
	goto	l1057
u4820:
	line	411
	
l5749:	
;main.c: 411: return 0;
	movlw	low(0)
	goto	l1060
	line	412
	
l1057:	
	line	406
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1193/8)^080h,(1193)&7	;volatile
	goto	u4831
	goto	u4830
u4831:
	goto	l1058
u4830:
	line	414
	
l5753:	
;main.c: 412: }
;main.c: 414: ad_temp = (unsigned int)((ADRESH << 4) + (ADRESL >> 4));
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
	
l5755:	
	bsf	status, 5	;RP0=1, select bank1
	swapf	(152)^080h,w	;volatile
	andlw	(0ffh shr 4) & 0ffh
	bcf	status, 5	;RP0=0, select bank0
	addwf	(ADC_Sample@ad_temp),f	;volatile
	skipnc
	incf	(ADC_Sample@ad_temp+1),f	;volatile
	line	416
	
l5757:	
;main.c: 416: if (0 == admax)
	movf	((ADC_Sample@admax)),w	;volatile
iorwf	((ADC_Sample@admax+1)),w	;volatile
	btfss	status,2
	goto	u4841
	goto	u4840
u4841:
	goto	l5761
u4840:
	line	418
	
l5759:	
;main.c: 417: {
;main.c: 418: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	line	419
;main.c: 419: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	420
;main.c: 420: }
	goto	l1063
	line	421
	
l5761:	
;main.c: 421: else if (ad_temp > admax)
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	subwf	(ADC_Sample@admax+1),w	;volatile
	skipz
	goto	u4855
	movf	(ADC_Sample@ad_temp),w	;volatile
	subwf	(ADC_Sample@admax),w	;volatile
u4855:
	skipnc
	goto	u4851
	goto	u4850
u4851:
	goto	l5765
u4850:
	line	422
	
l5763:	
;main.c: 422: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	goto	l1063
	line	423
	
l5765:	
;main.c: 423: else if (ad_temp < admin)
	movf	(ADC_Sample@admin+1),w	;volatile
	subwf	(ADC_Sample@ad_temp+1),w	;volatile
	skipz
	goto	u4865
	movf	(ADC_Sample@admin),w	;volatile
	subwf	(ADC_Sample@ad_temp),w	;volatile
u4865:
	skipnc
	goto	u4861
	goto	u4860
u4861:
	goto	l1063
u4860:
	line	424
	
l5767:	
;main.c: 424: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	426
	
l1063:	
;main.c: 426: adsum += ad_temp;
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
	goto	u4871
	addwf	(ADC_Sample@adsum+1),f	;volatile
u4871:
	movf	2+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u4872
	addwf	(ADC_Sample@adsum+2),f	;volatile
u4872:
	movf	3+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u4873
	addwf	(ADC_Sample@adsum+3),f	;volatile
u4873:

	line	396
	
l5769:	
	incf	(ADC_Sample@i),f
	
l5771:	
	movlw	low(0Ah)
	subwf	(ADC_Sample@i),w
	skipc
	goto	u4881
	goto	u4880
u4881:
	goto	l5743
u4880:
	line	428
	
l5773:	
;main.c: 427: }
;main.c: 428: adsum -= admax;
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
	goto	u4895
	goto	u4896
u4895:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u4896:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u4897
	goto	u4898
u4897:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u4898:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u4899
	goto	u4890
u4899:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u4890:

	line	429
;main.c: 429: if (adsum >= admin)
	movf	(ADC_Sample@admin),w	;volatile
	movwf	((??_ADC_Sample+0)+0)
	movf	(ADC_Sample@admin+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	clrf	((??_ADC_Sample+0)+0+2)
	clrf	((??_ADC_Sample+0)+0+3)
	movf	3+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+3),w	;volatile
	skipz
	goto	u4905
	movf	2+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+2),w	;volatile
	skipz
	goto	u4905
	movf	1+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+1),w	;volatile
	skipz
	goto	u4905
	movf	0+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum),w	;volatile
u4905:
	skipc
	goto	u4901
	goto	u4900
u4901:
	goto	l1067
u4900:
	line	430
	
l5775:	
;main.c: 430: adsum -= admin;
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
	goto	u4915
	goto	u4916
u4915:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u4916:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u4917
	goto	u4918
u4917:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u4918:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u4919
	goto	u4910
u4919:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u4910:

	goto	l5777
	line	431
	
l1067:	
	line	432
;main.c: 431: else
;main.c: 432: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	434
	
l5777:	
;main.c: 434: adresult = adsum >> 3;
	movf	(ADC_Sample@adsum),w	;volatile
	movwf	(??_ADC_Sample+0)+0
	movf	(ADC_Sample@adsum+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	movf	(ADC_Sample@adsum+2),w	;volatile
	movwf	((??_ADC_Sample+0)+0+2)
	movf	(ADC_Sample@adsum+3),w	;volatile
	movwf	((??_ADC_Sample+0)+0+3)
	movlw	03h
u4925:
	clrc
	rrf	(??_ADC_Sample+0)+3,f
	rrf	(??_ADC_Sample+0)+2,f
	rrf	(??_ADC_Sample+0)+1,f
	rrf	(??_ADC_Sample+0)+0,f
u4920:
	addlw	-1
	skipz
	goto	u4925
	movf	1+(??_ADC_Sample+0)+0,w
	movwf	(_adresult+1)	;volatile
	movf	0+(??_ADC_Sample+0)+0,w
	movwf	(_adresult)	;volatile
	line	436
	
l5779:	
;main.c: 436: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	437
	
l5781:	
;main.c: 437: admin = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	line	438
	
l5783:	
;main.c: 438: admax = 0;
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	439
	
l5785:	
;main.c: 439: return 0xA5;
	movlw	low(0A5h)
	line	441
	
l1060:	
	return
	opt stack 0
GLOBAL	__end_of_ADC_Sample
	__end_of_ADC_Sample:
	signat	_ADC_Sample,8313
	global	_WorkSleep

;; *************** function _WorkSleep *****************
;; Defined at:
;;		line 292 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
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
;;		On exit  : 100/0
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
psect	text14,local,class=CODE,delta=2,merge=1,group=0
	line	292
global __ptext14
__ptext14:	;psect for function _WorkSleep
psect	text14
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	292
	global	__size_of_WorkSleep
	__size_of_WorkSleep	equ	__end_of_WorkSleep-_WorkSleep
	
_WorkSleep:	
;incstack = 0
	opt	stack 1
; Regs used in _WorkSleep: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	297
	
l6209:	
;main.c: 295: static unsigned char time;
;main.c: 297: if(B_OnOff)time = 0;
	btfss	(_B_OnOff/8),(_B_OnOff)&7	;volatile
	goto	u5641
	goto	u5640
u5641:
	goto	l6213
u5640:
	
l6211:	
	clrf	(WorkSleep@time)
	line	299
	
l6213:	
;main.c: 299: if(++time >= 125)
	movlw	low(07Dh)
	incf	(WorkSleep@time),f
	subwf	((WorkSleep@time)),w
	skipc
	goto	u5651
	goto	u5650
u5651:
	goto	l1049
u5650:
	line	301
	
l6215:	
;main.c: 300: {
;main.c: 301: time = 0;
	clrf	(WorkSleep@time)
	line	302
;main.c: 302: INTCON = 0;
	clrf	(11)	;volatile
	line	303
;main.c: 303: PIE1 = 0;
	clrf	(14)	;volatile
	line	304
;main.c: 304: PIE2 = 0;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(272)^0100h	;volatile
	line	305
;main.c: 305: PIR1 = 0;
	bcf	status, 6	;RP1=0, select bank0
	clrf	(13)	;volatile
	line	306
;main.c: 306: PIR2 = 0;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(271)^0100h	;volatile
	line	307
;main.c: 307: T2CON = 0;
	bcf	status, 6	;RP1=0, select bank0
	clrf	(19)	;volatile
	line	308
;main.c: 308: ADCON1 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(150)^080h	;volatile
	line	311
;main.c: 311: ADCON0 = 0;
	clrf	(149)^080h	;volatile
	line	314
	
l6217:	
;main.c: 314: TRISA = 0xC0;
	movlw	low(0C0h)
	movwf	(133)^080h	;volatile
	line	315
	
l6219:	
;main.c: 315: PORTA = 0;
	clrf	(134)^080h	;volatile
	line	316
;main.c: 316: TRISB = 0xA0;
	movlw	low(0A0h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	317
	
l6221:	
;main.c: 317: PORTB = 0;
	clrf	(6)	;volatile
	line	318
	
l6223:	
;main.c: 318: WPUB = 0x00;
	clrf	(8)	;volatile
	line	319
	
l6225:	
;main.c: 319: TRISC = 0x00;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(261)^0100h	;volatile
	line	320
	
l6227:	
;main.c: 320: PORTC = 0;
	clrf	(262)^0100h	;volatile
	line	321
	
l6229:	
;main.c: 321: WPUC = 0x00;
	clrf	(264)^0100h	;volatile
	line	323
	
l6231:	
;main.c: 323: RBIF = 0;
	bcf	(88/8),(88)&7	;volatile
	line	324
	
l6233:	
;main.c: 324: RBIE = 1;
	bsf	(91/8),(91)&7	;volatile
	line	325
	
l6235:	
;main.c: 325: IOCB5= 1;
	bcf	status, 6	;RP1=0, select bank0
	bsf	(77/8),(77)&7	;volatile
	line	326
	
l6237:	
;main.c: 326: PORTB;
	movf	(6),w	;volatile
	line	339
	
l6239:	
;main.c: 339: SystemEnterSleep();
	fcall	_SystemEnterSleep
	line	340
	
l6241:	
;main.c: 340: if(RAIF)
	btfss	(107/8),(107)&7	;volatile
	goto	u5661
	goto	u5660
u5661:
	goto	l6247
u5660:
	line	342
	
l6243:	
;main.c: 341: {
;main.c: 342: RAIF = 0;
	bcf	(107/8),(107)&7	;volatile
	line	343
	
l6245:	
;main.c: 343: PORTA;
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w	;volatile
	line	346
	
l6247:	
;main.c: 344: }
;main.c: 346: Refurbish_Sfr();
	fcall	_Refurbish_Sfr
	line	347
	
l6249:	
;main.c: 347: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	348
	
l6251:	
;main.c: 348: ADON = 1;
	bsf	(1192/8)^080h,(1192)&7	;volatile
	line	349
	
l6253:	
;main.c: 349: ADCON1 = 0x00;
	clrf	(150)^080h	;volatile
	line	350
	
l6255:	
;main.c: 350: TRISC = 0x01;
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	movwf	(261)^0100h	;volatile
	line	351
	
l6257:	
;main.c: 351: WPUC = 0x01;
	movlw	low(01h)
	movwf	(264)^0100h	;volatile
	line	354
	
l1049:	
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
;;		On entry : 300/0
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
psect	text15,local,class=CODE,delta=2,merge=1,group=1
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
global __ptext15
__ptext15:	;psect for function _SystemEnterSleep
psect	text15
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_SystemEnterSleep
	__size_of_SystemEnterSleep	equ	__end_of_SystemEnterSleep-_SystemEnterSleep
	
_SystemEnterSleep:	
;incstack = 0
	opt	stack 1
; Regs used in _SystemEnterSleep: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	
l5631:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text15
	
l2356:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text15
	
l5633:	
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	clrf	(129)^080h	;volatile
	
l5635:	
	movlw	low(07h)
	bcf	status, 5	;RP0=0, select bank0
	iorwf	(1),f	;volatile
	
l5637:	
	bsf	(1)+(3/8),(3)&7	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text15
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\TouchKeyConst.h"
	line	5
	
l5639:	
	movlw	low(0Bh)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(1)	;volatile
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text15
	
l5641:	
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	clrf	(273)^0100h	;volatile
	
l5643:	
	clrf	(275)^0100h	;volatile
	
l5645:	
	movlw	low(02h)
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
sleep ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
nop ;# 
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text15
	
l5647:	
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	
l5649:	
	movlw	low(079h)
	bsf	status, 6	;RP1=1, select bank2
	movwf	(275)^0100h	;volatile
	
l5651:	
	fcall	_ClearResSum
	
l5653:	
	bsf	(_b_ksleep/8),(_b_ksleep)&7	;volatile
	
l5655:	
	fcall	_GetTouchKeyValue
	
l5657:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(SystemEnterSleep@91)
	
l5659:	
	clrf	(SystemEnterSleep@92)
	incf	(SystemEnterSleep@92),f
	clrf	(SystemEnterSleep@92+1)
	
l5661:	
	btfsc	(88/8),(88)&7	;volatile
	goto	u4691
	goto	u4690
u4691:
	goto	l5667
u4690:
	
l5663:	
	btfsc	(89/8),(89)&7	;volatile
	goto	u4701
	goto	u4700
u4701:
	goto	l5667
u4700:
	
l5665:	
	btfss	(107/8),(107)&7	;volatile
	goto	u4711
	goto	u4710
u4711:
	goto	l5679
u4710:
	
l5667:	
	fcall	_ClearResSum
	
l5669:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyCounter)
	
l5671:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l5673:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	goto	l2360
	
l5679:	
	movf	(SystemEnterSleep@92),w
	andlw	07h
	btfsc	status,2
	goto	u4721
	goto	u4720
u4721:
	goto	l5713
u4720:
	
l5681:	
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
	
l5683:	
	movf	((SystemEnterSleep@93)),w
iorwf	((SystemEnterSleep@93+1)),w
	btfsc	status,2
	goto	u4731
	goto	u4730
u4731:
	goto	l5713
u4730:
	
l5685:	
	movf	(SystemEnterSleep@91),w
	addlw	low((((_Table_KeyDown)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	addwf	(SystemEnterSleep@94),f
	skipnc
	incf	(SystemEnterSleep@94+1),f
	
l5687:	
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
	goto	u4745
	movf	(SystemEnterSleep@94),w
	subwf	0+(??_SystemEnterSleep+0)+0,w
u4745:
	skipc
	goto	u4741
	goto	u4740
u4741:
	goto	l5711
u4740:
	
l5689:	
	clrf	(SystemEnterSleep@91)
	
l5691:	
	clrf	(SystemEnterSleep@92)
	incf	(SystemEnterSleep@92),f
	clrf	(SystemEnterSleep@92+1)
	
l5693:	
	movf	(SystemEnterSleep@92),w
	andlw	07h
	btfss	status,2
	goto	u4751
	goto	u4750
u4751:
	goto	l5697
u4750:
	
l5695:	
	movf	(SystemEnterSleep@91),w
	fcall	_KeyClearOne
	
l5697:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(SystemEnterSleep@92),f
	rlf	(SystemEnterSleep@92+1),f
	
l5699:	
	movlw	low(02h)
	incf	(SystemEnterSleep@91),f
	subwf	((SystemEnterSleep@91)),w
	skipc
	goto	u4761
	goto	u4760
u4761:
	goto	l5693
u4760:
	goto	l5667
	
l5711:	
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
	
l5713:	
	clrc
	rlf	(SystemEnterSleep@92),f
	rlf	(SystemEnterSleep@92+1),f
	
l5715:	
	movlw	low(02h)
	incf	(SystemEnterSleep@91),f
	subwf	((SystemEnterSleep@91)),w
	skipc
	goto	u4771
	goto	u4770
u4771:
	goto	l5679
u4770:
	goto	l2356
	
l2360:	
	return
	opt stack 0
GLOBAL	__end_of_SystemEnterSleep
	__end_of_SystemEnterSleep:
	signat	_SystemEnterSleep,89
	global	_Refurbish_Sfr

;; *************** function _Refurbish_Sfr *****************
;; Defined at:
;;		line 130 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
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
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_WorkSleep
;;		_main
;; This function uses a non-reentrant model
;;
psect	text16,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	130
global __ptext16
__ptext16:	;psect for function _Refurbish_Sfr
psect	text16
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	130
	global	__size_of_Refurbish_Sfr
	__size_of_Refurbish_Sfr	equ	__end_of_Refurbish_Sfr-_Refurbish_Sfr
	
_Refurbish_Sfr:	
;incstack = 0
	opt	stack 3
; Regs used in _Refurbish_Sfr: [wreg+status,2+status,0]
	line	133
	
l5625:	
;main.c: 133: PIE1 = 2;
	movlw	low(02h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(14)	;volatile
	line	134
;main.c: 134: PR2 = 250;
	movlw	low(0FAh)
	movwf	(17)	;volatile
	line	135
;main.c: 135: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	136
	
l5627:	
;main.c: 136: if (4 != T2CON)
		movlw	4
	xorwf	((19)),w	;volatile
	btfsc	status,2
	goto	u4681
	goto	u4680
u4681:
	goto	l1007
u4680:
	line	137
	
l5629:	
;main.c: 137: T2CON = 4;
	movlw	low(04h)
	movwf	(19)	;volatile
	line	138
	
l1007:	
	return
	opt stack 0
GLOBAL	__end_of_Refurbish_Sfr
	__end_of_Refurbish_Sfr:
	signat	_Refurbish_Sfr,89
	global	_KeyServer

;; *************** function _KeyServer *****************
;; Defined at:
;;		line 144 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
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
;;		On exit  : 200/0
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
;;		___wmul
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text17,local,class=CODE,delta=2,merge=1,group=0
	line	144
global __ptext17
__ptext17:	;psect for function _KeyServer
psect	text17
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	144
	global	__size_of_KeyServer
	__size_of_KeyServer	equ	__end_of_KeyServer-_KeyServer
	
_KeyServer:	
;incstack = 0
	opt	stack 3
; Regs used in _KeyServer: [wreg+status,2+status,0+pclath+cstack]
	line	147
	
l6111:	
;main.c: 146: static unsigned char KeyOldFlag = 0;
;main.c: 147: if (KeyFlag[0])
	movf	((_KeyFlag)),w	;volatile
	btfsc	status,2
	goto	u5411
	goto	u5410
u5411:
	goto	l6207
u5410:
	line	149
	
l6113:	
;main.c: 148: {
;main.c: 149: if (KeyFlag[0] != KeyOldFlag)
	movf	(_KeyFlag),w	;volatile
	xorwf	(KeyServer@KeyOldFlag),w
	skipnz
	goto	u5421
	goto	u5420
u5421:
	goto	l6179
u5420:
	line	152
	
l6115:	
;main.c: 150: {
;main.c: 152: KeyOldFlag ^= KeyFlag[0];
	movf	(_KeyFlag),w	;volatile
	xorwf	(KeyServer@KeyOldFlag),f
	line	153
	
l6117:	
;main.c: 153: if ((KeyOldFlag & 0x2) && (KeyFlag[0] & 0x2) && firstLock == 0 && lowBatLock == 0 && closeTime > 0)
	btfss	(KeyServer@KeyOldFlag),(1)&7
	goto	u5431
	goto	u5430
u5431:
	goto	l6137
u5430:
	
l6119:	
	btfss	(_KeyFlag),(1)&7	;volatile
	goto	u5441
	goto	u5440
u5441:
	goto	l6137
u5440:
	
l6121:	
	movf	((_firstLock)),w
	btfss	status,2
	goto	u5451
	goto	u5450
u5451:
	goto	l6137
u5450:
	
l6123:	
	movf	((_lowBatLock)),w
	btfss	status,2
	goto	u5461
	goto	u5460
u5461:
	goto	l6137
u5460:
	
l6125:	
	bsf	status, 5	;RP0=1, select bank1
	movf	((_closeTime)^080h),w
iorwf	((_closeTime+1)^080h),w
	btfsc	status,2
	goto	u5471
	goto	u5470
u5471:
	goto	l6137
u5470:
	line	156
	
l6127:	
;main.c: 154: {
;main.c: 156: if(++workStep > 5)
	movlw	low(06h)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_workStep),f
	subwf	((_workStep)),w
	skipc
	goto	u5481
	goto	u5480
u5481:
	goto	l6131
u5480:
	line	158
	
l6129:	
;main.c: 157: {
;main.c: 158: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	line	160
	
l6131:	
;main.c: 159: }
;main.c: 160: closeTime = 3000;
	movlw	0B8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_closeTime)^080h
	movlw	0Bh
	movwf	((_closeTime)^080h)+1
	line	161
	
l6133:	
;main.c: 161: motorTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	162
	
l6135:	
;main.c: 163: loadTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	line	165
	
l6137:	
;main.c: 164: }
;main.c: 165: if ((KeyOldFlag & 0x1) && (KeyFlag[0] & 0x1) && firstLock == 0 && startTime == 0)
	bcf	status, 5	;RP0=0, select bank0
	btfss	(KeyServer@KeyOldFlag),(0)&7
	goto	u5491
	goto	u5490
u5491:
	goto	l1016
u5490:
	
l6139:	
	btfss	(_KeyFlag),(0)&7	;volatile
	goto	u5501
	goto	u5500
u5501:
	goto	l1016
u5500:
	
l6141:	
	movf	((_firstLock)),w
	btfss	status,2
	goto	u5511
	goto	u5510
u5511:
	goto	l1016
u5510:
	
l6143:	
	movf	((_startTime)),w
	btfss	status,2
	goto	u5521
	goto	u5520
u5521:
	goto	l1016
u5520:
	line	168
	
l6145:	
;main.c: 166: {
;main.c: 168: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u5531
	goto	u5530
u5531:
	goto	l1016
u5530:
	line	170
	
l6147:	
;main.c: 169: {
;main.c: 170: if(motorTime > 0)
	movf	((_motorTime)),w
iorwf	((_motorTime+1)),w
	btfsc	status,2
	goto	u5541
	goto	u5540
u5541:
	goto	l6153
u5540:
	line	172
	
l6149:	
;main.c: 171: {
;main.c: 172: motorTime = 0;
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	173
;main.c: 174: loadTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	line	175
	
l6151:	
;main.c: 175: closeTime = 3000;
	movlw	0B8h
	movwf	(_closeTime)^080h
	movlw	0Bh
	movwf	((_closeTime)^080h)+1
	line	176
;main.c: 176: }
	goto	l1016
	line	177
	
l6153:	
;main.c: 177: else if(lowBatLock)
	movf	((_lowBatLock)),w
	btfsc	status,2
	goto	u5551
	goto	u5550
u5551:
	goto	l6161
u5550:
	line	179
	
l6155:	
;main.c: 178: {
;main.c: 179: showBatValue = 0;
	clrf	(_showBatValue)
	line	180
;main.c: 180: motorTime = 0;
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	181
;main.c: 182: loadTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	line	183
	
l6157:	
;main.c: 183: overSSTime = 180;
	movlw	0B4h
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_overSSTime)
	clrf	(_overSSTime+1)
	line	184
	
l6159:	
;main.c: 184: closeTime = 200;
	movlw	0C8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_closeTime)^080h
	clrf	(_closeTime+1)^080h
	line	185
;main.c: 185: }
	goto	l1016
	line	186
	
l6161:	
;main.c: 186: else if(workStep < 4)
	movlw	low(04h)
	subwf	(_workStep),w
	skipnc
	goto	u5561
	goto	u5560
u5561:
	goto	l6171
u5560:
	line	188
	
l6163:	
;main.c: 187: {
;main.c: 188: motorTime = 2599 + (workStep*1000);
	movf	(_workStep),w
	movwf	(___wmul@multiplier)
	clrf	(___wmul@multiplier+1)
	movlw	0E8h
	movwf	(___wmul@multiplicand)
	movlw	03h
	movwf	((___wmul@multiplicand))+1
	fcall	___wmul
	movf	(1+(?___wmul)),w
	movwf	(_motorTime+1)
	movf	(0+(?___wmul)),w
	movwf	(_motorTime)
	
l6165:	
	movlw	027h
	addwf	(_motorTime),f
	skipnc
	incf	(_motorTime+1),f
	movlw	0Ah
	addwf	(_motorTime+1),f
	line	189
	
l6167:	
;main.c: 189: checkTime = 500;
	movlw	0F4h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_checkTime)^080h
	movlw	01h
	movwf	((_checkTime)^080h)+1
	line	190
	
l6169:	
;main.c: 191: loadTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_shanshuoTime)
	clrf	(_shanshuoTime+1)
	line	192
;main.c: 192: }
	goto	l1016
	line	193
	
l6171:	
;main.c: 193: else if(workStep == 4)
		movlw	4
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u5571
	goto	u5570
u5571:
	goto	l1019
u5570:
	line	195
	
l6173:	
;main.c: 194: {
;main.c: 195: motorTime = 1599;
	movlw	03Fh
	movwf	(_motorTime)
	movlw	06h
	movwf	((_motorTime))+1
	line	196
	
l6175:	
;main.c: 196: checkTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	goto	l6169
	line	200
	
l1019:	
	line	203
	
l1016:	
	line	205
;main.c: 199: }
;main.c: 200: }
;main.c: 203: }
;main.c: 205: KeyOldFlag = KeyFlag[0];
	bcf	status, 5	;RP0=0, select bank0
	movf	(_KeyFlag),w	;volatile
	movwf	(KeyServer@KeyOldFlag)
	line	207
	
l6179:	
;main.c: 206: }
;main.c: 207: if(firstLock == 0 && KeyOldFlag & 0x01 && lowBatLock == 0)
	movf	((_firstLock)),w
	btfss	status,2
	goto	u5581
	goto	u5580
u5581:
	goto	l1031
u5580:
	
l6181:	
	btfss	(KeyServer@KeyOldFlag),(0)&7
	goto	u5591
	goto	u5590
u5591:
	goto	l1031
u5590:
	
l6183:	
	movf	((_lowBatLock)),w
	btfss	status,2
	goto	u5601
	goto	u5600
u5601:
	goto	l1031
u5600:
	line	209
	
l6185:	
;main.c: 208: {
;main.c: 209: if(++keyCount >= 600)
	incf	(_keyCount),f
	skipnz
	incf	(_keyCount+1),f
	movlw	02h
	subwf	((_keyCount+1)),w
	movlw	058h
	skipnz
	subwf	((_keyCount)),w
	skipc
	goto	u5611
	goto	u5610
u5611:
	goto	l1031
u5610:
	line	211
	
l6187:	
;main.c: 210: {
;main.c: 211: keyCount = 0;
	clrf	(_keyCount)
	clrf	(_keyCount+1)
	line	212
	
l6189:	
;main.c: 212: if(longKeyFlag == 0)
	movf	((_longKeyFlag)),w
	btfss	status,2
	goto	u5621
	goto	u5620
u5621:
	goto	l1031
u5620:
	line	214
	
l6191:	
;main.c: 213: {
;main.c: 214: longKeyFlag = 1;
	clrf	(_longKeyFlag)
	incf	(_longKeyFlag),f
	line	215
	
l6193:	
;main.c: 215: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u5631
	goto	u5630
u5631:
	goto	l1028
u5630:
	line	217
	
l6195:	
;main.c: 216: {
;main.c: 217: workStep = 0;
	clrf	(_workStep)
	line	218
;main.c: 218: closeTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_closeTime)^080h
	clrf	(_closeTime+1)^080h
	line	219
;main.c: 219: motorTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	220
;main.c: 221: loadTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	line	222
;main.c: 222: }
	goto	l1031
	line	223
	
l1028:	
	line	225
;main.c: 223: else
;main.c: 224: {
;main.c: 225: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	line	226
	
l6197:	
;main.c: 226: closeTime = 5000;
	movlw	088h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_closeTime)^080h
	movlw	013h
	movwf	((_closeTime)^080h)+1
	line	227
	
l6199:	
;main.c: 227: motorTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	228
	
l6201:	
;main.c: 229: loadTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	line	230
	
l6203:	
;main.c: 230: overSSTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_overSSTime)
	clrf	(_overSSTime+1)
	line	231
	
l6205:	
;main.c: 231: shanshuoTime = 0;
	clrf	(_shanshuoTime)
	clrf	(_shanshuoTime+1)
	line	232
;main.c: 232: startTime = 50;
	movlw	low(032h)
	movwf	(_startTime)
	goto	l1031
	line	254
	
l6207:	
;main.c: 239: else
;main.c: 240: {
;main.c: 254: KeyOldFlag = 0;
	clrf	(KeyServer@KeyOldFlag)
	line	255
;main.c: 255: longKeyFlag = 0;
	clrf	(_longKeyFlag)
	line	256
;main.c: 256: keyCount = 0;
	clrf	(_keyCount)
	clrf	(_keyCount+1)
	line	258
	
l1031:	
	return
	opt stack 0
GLOBAL	__end_of_KeyServer
	__end_of_KeyServer:
	signat	_KeyServer,89
	global	___wmul

;; *************** function ___wmul *****************
;; Defined at:
;;		line 15 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul16.c"
;; Parameters:    Size  Location     Type
;;  multiplier      2    0[BANK0 ] unsigned int 
;;  multiplicand    2    2[BANK0 ] unsigned int 
;; Auto vars:     Size  Location     Type
;;  product         2    4[BANK0 ] unsigned int 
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
;;      Locals:         0       2       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       6       0       0
;;Total ram usage:        6 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_KeyServer
;; This function uses a non-reentrant model
;;
psect	text18,local,class=CODE,delta=2,merge=1,group=2
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul16.c"
	line	15
global __ptext18
__ptext18:	;psect for function ___wmul
psect	text18
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul16.c"
	line	15
	global	__size_of___wmul
	__size_of___wmul	equ	__end_of___wmul-___wmul
	
___wmul:	
;incstack = 0
	opt	stack 3
; Regs used in ___wmul: [wreg+status,2+status,0]
	line	43
	
l5987:	
	clrf	(___wmul@product)
	clrf	(___wmul@product+1)
	line	45
	
l5989:	
	btfss	(___wmul@multiplier),(0)&7
	goto	u5241
	goto	u5240
u5241:
	goto	l5993
u5240:
	line	46
	
l5991:	
	movf	(___wmul@multiplicand),w
	addwf	(___wmul@product),f
	skipnc
	incf	(___wmul@product+1),f
	movf	(___wmul@multiplicand+1),w
	addwf	(___wmul@product+1),f
	line	47
	
l5993:	
	clrc
	rlf	(___wmul@multiplicand),f
	rlf	(___wmul@multiplicand+1),f
	line	48
	
l5995:	
	clrc
	rrf	(___wmul@multiplier+1),f
	rrf	(___wmul@multiplier),f
	line	49
	
l5997:	
	movf	((___wmul@multiplier)),w
iorwf	((___wmul@multiplier+1)),w
	btfss	status,2
	goto	u5251
	goto	u5250
u5251:
	goto	l5989
u5250:
	line	52
	
l5999:	
	movf	(___wmul@product+1),w
	movwf	(?___wmul+1)
	movf	(___wmul@product),w
	movwf	(?___wmul)
	line	53
	
l2377:	
	return
	opt stack 0
GLOBAL	__end_of___wmul
	__end_of___wmul:
	signat	___wmul,8314
	global	_Init_System

;; *************** function _Init_System *****************
;; Defined at:
;;		line 93 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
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
psect	text19,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	93
global __ptext19
__ptext19:	;psect for function _Init_System
psect	text19
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	93
	global	__size_of_Init_System
	__size_of_Init_System	equ	__end_of_Init_System-_Init_System
	
_Init_System:	
;incstack = 0
	opt	stack 4
; Regs used in _Init_System: [wreg+status,2]
	line	95
	
l6091:	
# 95 "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
nop ;# 
	line	96
# 96 "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
clrwdt ;# 
psect	text19
	line	97
	
l6093:	
;main.c: 97: INTCON = 0;
	clrf	(11)	;volatile
	line	98
	
l6095:	
;main.c: 98: OSCCON = 0X72;
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	line	99
	
l6097:	
;main.c: 99: OPTION_REG = 0;
	clrf	(1)	;volatile
	line	104
;main.c: 104: TRISA = 0xC0;
	movlw	low(0C0h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	105
	
l6099:	
;main.c: 105: PORTA = 0;
	clrf	(134)^080h	;volatile
	line	106
	
l6101:	
;main.c: 106: TRISB = 0xA0;
	movlw	low(0A0h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	107
;main.c: 107: PORTB = 0;
	clrf	(6)	;volatile
	line	108
;main.c: 108: WPUB = 0x00;
	clrf	(8)	;volatile
	line	109
	
l6103:	
;main.c: 109: TRISC = 0x01;
	movlw	low(01h)
	bsf	status, 6	;RP1=1, select bank2
	movwf	(261)^0100h	;volatile
	line	110
	
l6105:	
;main.c: 110: PORTC = 0;
	clrf	(262)^0100h	;volatile
	line	111
;main.c: 111: WPUC = 0x01;
	movlw	low(01h)
	movwf	(264)^0100h	;volatile
	line	112
;main.c: 112: PIE1 = 2;
	movlw	low(02h)
	bcf	status, 6	;RP1=0, select bank0
	movwf	(14)	;volatile
	line	113
;main.c: 113: PR2 = 250;
	movlw	low(0FAh)
	movwf	(17)	;volatile
	line	114
;main.c: 114: T2CON = 4;
	movlw	low(04h)
	movwf	(19)	;volatile
	line	116
;main.c: 116: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	117
;main.c: 117: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	118
	
l6107:	
;main.c: 118: ADON = 1;
	bsf	(1192/8)^080h,(1192)&7	;volatile
	line	119
	
l6109:	
;main.c: 119: ADCON1 = 0x00;
	clrf	(150)^080h	;volatile
	line	120
	
l1003:	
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
psect	text20,local,class=CODE,delta=2,merge=1,group=1
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
global __ptext20
__ptext20:	;psect for function _CheckTouchKey
psect	text20
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckTouchKey
	__size_of_CheckTouchKey	equ	__end_of_CheckTouchKey-_CheckTouchKey
	
_CheckTouchKey:	
;incstack = 0
	opt	stack 1
; Regs used in _CheckTouchKey: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	
l6669:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text20
	btfsc	(_b_kover/8),(_b_kover)&7	;volatile
	goto	u6561
	goto	u6560
u6561:
	goto	l2344
u6560:
	
l6671:	
	fcall	_GetTouchKeyValue
	
l6673:	
	movlw	low(08h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(_KeyCounter),f
	subwf	((_KeyCounter)),w
	skipc
	goto	u6571
	goto	u6570
u6571:
	goto	l6703
u6570:
	
l6675:	
	clrf	(_KeyCounter)
	
l6677:	
	bsf	(_b_kover/8),(_b_kover)&7	;volatile
	goto	l6703
	
l2344:	
	btfsc	(_b_kover1/8),(_b_kover1)&7	;volatile
	goto	u6581
	goto	u6580
u6581:
	goto	l6697
u6580:
	
l6679:	
	fcall	_CheckOnceResult
	fcall	_TurnKeyFlags
	
l6681:	
	bsf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l6683:	
	btfsc	(_b_kerr/8),(_b_kerr)&7	;volatile
	goto	u6591
	goto	u6590
u6591:
	goto	l6687
u6590:
	
l6685:	
	movlw	low(02h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(_KeyCounter),w
	skipc
	goto	u6601
	goto	u6600
u6601:
	goto	l6695
u6600:
	
l6687:	
	fcall	_KeyStopClear
	
l6689:	
	bcf	(_b_kerr/8),(_b_kerr)&7	;volatile
	
l6691:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l6693:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l6695:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyCounter)
	goto	l6703
	
l6697:	
	fcall	_CheckKeyOldValue
	fcall	_ClearResSum
	
l6699:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l6701:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l6703:	
	fcall	_CheckValidTime
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text20
	
l2352:	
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
psect	text21,local,class=CODE,delta=2,merge=1,group=1
global __ptext21
__ptext21:	;psect for function _TurnKeyFlags
psect	text21
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_TurnKeyFlags
	__size_of_TurnKeyFlags	equ	__end_of_TurnKeyFlags-_TurnKeyFlags
	
_TurnKeyFlags:	
;incstack = 0
	opt	stack 1
; Regs used in _TurnKeyFlags: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l5939:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text21
	
l5941:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	0+(_KeyData)+01h,w	;volatile
	iorwf	(_KeyData),w	;volatile
	btfsc	status,2
	goto	u5161
	goto	u5160
u5161:
	goto	l5967
u5160:
	
l5943:	
	clrf	(TurnKeyFlags@F84)
	
l5945:	
	movf	(_KeyData),w	;volatile
	xorwf	(_KeyOldData),w	;volatile
	skipz
	goto	u5171
	goto	u5170
u5171:
	goto	l2325
u5170:
	
l5947:	
	movf	0+(_KeyData)+01h,w	;volatile
	xorwf	0+(_KeyOldData)+01h,w	;volatile
	skipz
	goto	u5181
	goto	u5180
u5181:
	goto	l2325
u5180:
	
l5949:	
	movlw	low(05h)
	incf	(TurnKeyFlags@F83),f
	subwf	((TurnKeyFlags@F83)),w
	skipc
	goto	u5191
	goto	u5190
u5191:
	goto	l2330
u5190:
	
l5951:	
	clrf	(TurnKeyFlags@F83)
	
l5953:	
	movf	(_KeyData),w	;volatile
	movwf	(_KeyFlag)	;volatile
	
l5955:	
	movf	0+(_KeyData)+01h,w	;volatile
	movwf	0+(_KeyFlag)+01h	;volatile
	
l5957:	
	btfsc	(_b_kclr/8),(_b_kclr)&7	;volatile
	goto	u5201
	goto	u5200
u5201:
	goto	l2326
u5200:
	
l5959:	
	bsf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l5961:	
	fcall	_KeyClearIn
	goto	l2330
	
l2326:	
	goto	l2330
	
l2325:	
	bcf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l5963:	
	movf	(_KeyData),w	;volatile
	movwf	(_KeyOldData)	;volatile
	movf	0+(_KeyData)+01h,w	;volatile
	movwf	0+(_KeyOldData)+01h	;volatile
	
l5965:	
	clrf	(TurnKeyFlags@F83)
	goto	l2330
	
l5967:	
	clrf	(TurnKeyFlags@F83)
	clrf	(_KeyOldData)	;volatile
	clrf	0+(_KeyOldData)+01h	;volatile
	
l5969:	
	movlw	low(02h)
	incf	(TurnKeyFlags@F84),f
	subwf	((TurnKeyFlags@F84)),w
	skipc
	goto	u5211
	goto	u5210
u5211:
	goto	l2330
u5210:
	
l5971:	
	clrf	(TurnKeyFlags@F84)
	clrf	(_KeyFlag)	;volatile
	clrf	0+(_KeyFlag)+01h	;volatile
	
l5973:	
	bcf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l2330:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text21
	
l2332:	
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
psect	text22,local,class=CODE,delta=2,merge=1,group=1
global __ptext22
__ptext22:	;psect for function _KeyClearIn
psect	text22
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_KeyClearIn
	__size_of_KeyClearIn	equ	__end_of_KeyClearIn-_KeyClearIn
	
_KeyClearIn:	
;incstack = 0
	opt	stack 1
; Regs used in _KeyClearIn: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l5549:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text22
	
l5551:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(KeyClearIn@51)
	
l5557:	
	movf	(KeyClearIn@51),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u4601
	goto	u4600
u4601:
	goto	l5561
u4600:
	
l5559:	
	movf	(KeyClearIn@51),w
	fcall	_KeyClearOne
	
l5561:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(KeyClearIn@51),f
	
l5563:	
	movlw	low(02h)
	subwf	(KeyClearIn@51),w
	skipc
	goto	u4611
	goto	u4610
u4611:
	goto	l5557
u4610:
	
l2238:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text22
	
l2240:	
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
psect	text23,local,class=CODE,delta=2,merge=1,group=1
global __ptext23
__ptext23:	;psect for function _KeyStopClear
psect	text23
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_KeyStopClear
	__size_of_KeyStopClear	equ	__end_of_KeyStopClear-_KeyStopClear
	
_KeyStopClear:	
;incstack = 0
	opt	stack 2
; Regs used in _KeyStopClear: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l5811:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text23
	
l5813:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyFlag)	;volatile
	clrf	0+(_KeyFlag)+01h	;volatile
	clrf	(KeyStopClear@53)
	
l5819:	
	clrc
	rlf	(KeyStopClear@53),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	clrf	indf
	incf	fsr0,f
	clrf	indf
	
l5821:	
	movf	(KeyStopClear@53),w
	fcall	_KeyClearOne
	
l5823:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(KeyStopClear@53),f
	
l5825:	
	movlw	low(02h)
	subwf	(KeyStopClear@53),w
	skipc
	goto	u4931
	goto	u4930
u4931:
	goto	l5819
u4930:
	
l2244:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text23
	
l2245:	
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
psect	text24,local,class=CODE,delta=2,merge=1,group=1
global __ptext24
__ptext24:	;psect for function _GetTouchKeyValue
psect	text24
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_GetTouchKeyValue
	__size_of_GetTouchKeyValue	equ	__end_of_GetTouchKeyValue-_GetTouchKeyValue
	
_GetTouchKeyValue:	
;incstack = 0
	opt	stack 1
; Regs used in _GetTouchKeyValue: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	
l5583:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text24
	
l5585:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(GetTouchKeyValue@62)
	
l5587:	
	clrf	(GetTouchKeyValue@63)
	incf	(GetTouchKeyValue@63),f
	clrf	(GetTouchKeyValue@63+1)
	
l5589:	
	btfss	(_b_ksleep/8),(_b_ksleep)&7	;volatile
	goto	u4631
	goto	u4630
u4631:
	goto	l5593
u4630:
	
l5591:	
	movf	(GetTouchKeyValue@63),w
	andlw	07h
	btfsc	status,2
	goto	u4641
	goto	u4640
u4641:
	goto	l5621
u4640:
	
l5593:	
	bsf	status, 6	;RP1=1, select bank2
	clrf	(273)^0100h	;volatile
	clrf	(274)^0100h	;volatile
	
l5595:	
	movlw	low(079h)
	movwf	(275)^0100h	;volatile
	
l5597:	
	bcf	status, 6	;RP1=0, select bank0
	bcf	(46/8),(46)&7	;volatile
	
l5599:	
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
psect	text24
	
l5601:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bsf	(46/8),(46)&7	;volatile
	
l5603:	
	movf	(GetTouchKeyValue@62),w
	addlw	low((((_Table_KeyCap)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	bsf	status, 6	;RP1=1, select bank2
	movwf	(273)^0100h	;volatile
	
l5605:	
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
psect	text24
	
l5607:	
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	bsf	(273)^0100h+(0/8),(0)&7	;volatile
	
l5609:	
	movlw	0D0h
	bcf	status, 6	;RP1=0, select bank0
	movwf	(GetTouchKeyValue@64)
	movlw	07h
	movwf	((GetTouchKeyValue@64))+1
	goto	l2266
	
l5611:	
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
	goto	u4651
	goto	u4650
u4651:
	goto	l2266
u4650:
	
l5613:	
	movlw	low(0FFh)
	movwf	(_KeyCounter)
	
l5615:	
	fcall	_ClearResSum
	goto	l2269
	
l2266:	
	bsf	status, 6	;RP1=1, select bank2
	btfss	(273)^0100h,(7)&7	;volatile
	goto	u4661
	goto	u4660
u4661:
	goto	l5611
u4660:
	
l5619:	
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
	
l5621:	
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(GetTouchKeyValue@63),f
	rlf	(GetTouchKeyValue@63+1),f
	
l5623:	
	movlw	low(02h)
	incf	(GetTouchKeyValue@62),f
	subwf	((GetTouchKeyValue@62)),w
	skipc
	goto	u4671
	goto	u4670
u4671:
	goto	l5589
u4670:
	
l2271:	
	bcf	(_b_ksleep/8),(_b_ksleep)&7	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text24
	
l2269:	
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
psect	text25,local,class=CODE,delta=2,merge=1,group=1
global __ptext25
__ptext25:	;psect for function _ClearResSum
psect	text25
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_ClearResSum
	__size_of_ClearResSum	equ	__end_of_ClearResSum-_ClearResSum
	
_ClearResSum:	
;incstack = 0
	opt	stack 1
; Regs used in _ClearResSum: [wreg-fsr0h+status,2+status,0]
	
l5541:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text25
	
l5543:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(ClearResSum@56)
	
l5545:	
	clrc
	rlf	(ClearResSum@56),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	clrf	indf
	incf	fsr0,f
	clrf	indf
	
l5547:	
	movlw	low(02h)
	incf	(ClearResSum@56),f
	subwf	((ClearResSum@56)),w
	skipc
	goto	u4591
	goto	u4590
u4591:
	goto	l5545
u4590:
	
l2249:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text25
	
l2250:	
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
psect	text26,local,class=CODE,delta=2,merge=1,group=1
global __ptext26
__ptext26:	;psect for function _CheckValidTime
psect	text26
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckValidTime
	__size_of_CheckValidTime	equ	__end_of_CheckValidTime-_CheckValidTime
	
_CheckValidTime:	
;incstack = 0
	opt	stack 3
; Regs used in _CheckValidTime: [wreg+status,2+status,0]
	
l5975:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text26
	
l5977:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	0+(_KeyFlag)+01h,w	;volatile
	iorwf	(_KeyFlag),w	;volatile
	btfsc	status,2
	goto	u5221
	goto	u5220
u5221:
	goto	l5983
u5220:
	
l5979:	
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
	goto	u5231
	goto	u5230
u5231:
	goto	l2337
u5230:
	
l5981:	
	bsf	(_b_kerr/8),(_b_kerr)&7	;volatile
	
l5983:	
	bsf	status, 5	;RP0=1, select bank1
	clrf	(CheckValidTime@F87)^080h
	clrf	(CheckValidTime@F87+1)^080h
	
l2337:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text26
	
l2341:	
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
psect	text27,local,class=CODE,delta=2,merge=1,group=1
global __ptext27
__ptext27:	;psect for function _CheckOnceResult
psect	text27
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckOnceResult
	__size_of_CheckOnceResult	equ	__end_of_CheckOnceResult-_CheckOnceResult
	
_CheckOnceResult:	
;incstack = 0
	opt	stack 2
; Regs used in _CheckOnceResult: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l5827:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text27
	
l5829:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(CheckOnceResult@68)
	clrf	(_KeyData)	;volatile
	clrf	0+(_KeyData)+01h	;volatile
	clrf	(_KeyMaxSub)
	
l5831:	
	movf	(CheckOnceResult@68),w
	andlw	07h
	addlw	low((((_Table_KeyFalg)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(CheckOnceResult@70)
	
l5833:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	movlw	03h
u4945:
	incf	fsr0,f
	clrc
	bcf	status, 7	;select IRP bank1
	rrf	indf,f
	decf	fsr0,f
	rrf	indf,f
u4940:
	addlw	-1
	skipz
	goto	u4945
	
l5835:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckOnceResult@71)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckOnceResult@71+1)
	
l5837:	
	movf	(CheckOnceResult@68),w
	addlw	low((((_Table_KeyDown)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(CheckOnceResult@69)
	
l5839:	
	movf	(CheckOnceResult@69),w
	movwf	(CheckOnceResult@72)
	clrf	(CheckOnceResult@72+1)
	
l5841:	
	movf	(CheckOnceResult@71),w
	addwf	(CheckOnceResult@72),f
	skipnc
	incf	(CheckOnceResult@72+1),f
	movf	(CheckOnceResult@71+1),w
	addwf	(CheckOnceResult@72+1),f
	
l5843:	
	movf	(CheckOnceResult@68),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u4951
	goto	u4950
u4951:
	goto	l5873
u4950:
	
l5845:	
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
	goto	u4965
	movf	0+(??_CheckOnceResult+0)+0,w
	subwf	(CheckOnceResult@72),w
u4965:
	skipnc
	goto	u4961
	goto	u4960
u4961:
	goto	l5849
u4960:
	
l5847:	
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
	goto	l5857
	
l5849:	
	movf	(CheckOnceResult@73+1),w
	subwf	(CheckOnceResult@72+1),w
	skipz
	goto	u4975
	movf	(CheckOnceResult@73),w
	subwf	(CheckOnceResult@72),w
u4975:
	skipnc
	goto	u4971
	goto	u4970
u4971:
	goto	l5895
u4970:
	
l5851:	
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
	goto	u4985
	movf	0+(??_CheckOnceResult+0)+0,w
	subwf	(CheckOnceResult@72),w
u4985:
	skipnc
	goto	u4981
	goto	u4980
u4981:
	goto	l5895
u4980:
	
l5853:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	(CheckOnceResult@73),w
	movwf	indf
	incf	fsr0,f
	movf	(CheckOnceResult@73+1),w
	movwf	indf
	
l5855:	
	movf	(CheckOnceResult@71),w
	subwf	(CheckOnceResult@73),w
	movwf	(CheckOnceResult@71)
	movf	(CheckOnceResult@71+1),w
	skipc
	incf	(CheckOnceResult@71+1),w
	subwf	(CheckOnceResult@73+1),w
	movwf	1+(CheckOnceResult@71)
	
l5857:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	
l5859:	
	movf	(0+(CheckOnceResult@71)+01h),w
	btfsc	status,2
	goto	u4991
	goto	u4990
u4991:
	goto	l5863
u4990:
	
l5861:	
	movlw	low(0FFh)
	movwf	(CheckOnceResult@69)
	goto	l2283
	
l5863:	
	movf	(CheckOnceResult@71),w
	movwf	(CheckOnceResult@69)
	
l2283:	
	movf	(CheckOnceResult@69),w
	subwf	(_KeyMaxSub),w
	skipnc
	goto	u5001
	goto	u5000
u5001:
	goto	l5869
u5000:
	
l5865:	
	movf	(CheckOnceResult@69),w
	movwf	(_KeyMaxSub)
	
l5867:	
	movf	(CheckOnceResult@70),w
	movwf	(KeyHave@59)
	clrf	(KeyHave@59+1)
	movf	(CheckOnceResult@68),w
	fcall	_KeyHave
	goto	l5895
	
l5869:	
	incf	(_KeyCounter),f
	goto	l5895
	
l5873:	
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
	goto	u5015
	movf	(CheckOnceResult@72),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u5015:
	skipnc
	goto	u5011
	goto	u5010
u5011:
	goto	l5879
u5010:
	goto	l5895
	
l5879:	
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
	goto	u5025
	movf	(CheckOnceResult@71),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u5025:
	skipc
	goto	u5021
	goto	u5020
u5021:
	goto	l5883
u5020:
	
l5881:	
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
	goto	u5035
	movf	(CheckOnceResult@71),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u5035:
	skipnc
	goto	u5031
	goto	u5030
u5031:
	goto	l5887
u5030:
	
l5883:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	incf	indf,f
	movlw	low(09h)
	subwf	(indf),w
	skipc
	goto	u5041
	goto	u5040
u5041:
	goto	l2289
u5040:
	
l5885:	
	movf	(CheckOnceResult@68),w
	fcall	_KeyClearOne
	goto	l5895
	
l5887:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	goto	l5891
	
l2289:	
	
l5891:	
	movf	0+(_KeyData)+01h,w	;volatile
	iorwf	(_KeyData),w	;volatile
	btfss	status,2
	goto	u5051
	goto	u5050
u5051:
	goto	l5895
u5050:
	
l5893:	
	movf	(CheckOnceResult@70),w
	movwf	(KeyHave@59)
	clrf	(KeyHave@59+1)
	movf	(CheckOnceResult@68),w
	fcall	_KeyHave
	
l5895:	
	movlw	low(02h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(CheckOnceResult@68),f
	subwf	((CheckOnceResult@68)),w
	skipc
	goto	u5061
	goto	u5060
u5061:
	goto	l5831
u5060:
	
l2298:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text27
	
l2299:	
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
psect	text28,local,class=CODE,delta=2,merge=1,group=1
global __ptext28
__ptext28:	;psect for function _KeyHave
psect	text28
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
	
l5565:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text28
	
l5567:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(_KeyCounter),f
	
l5569:	
	clrf	(_KeyData)	;volatile
	
l5571:	
	clrf	0+(_KeyData)+01h	;volatile
	
l5573:	
	btfss	(KeyHave@58),(3)&7
	goto	u4621
	goto	u4620
u4621:
	goto	l5577
u4620:
	
l5575:	
	movf	(KeyHave@59),w
	movwf	0+(_KeyData)+01h	;volatile
	goto	l2256
	
l5577:	
	movf	(KeyHave@59),w
	movwf	(_KeyData)	;volatile
	
l2256:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text28
	
l2259:	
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
psect	text29,local,class=CODE,delta=2,merge=1,group=1
global __ptext29
__ptext29:	;psect for function _KeyClearOne
psect	text29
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
	
l5537:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text29
	
l5539:	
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
psect	text29
	
l2234:	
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
psect	text30,local,class=CODE,delta=2,merge=1,group=1
global __ptext30
__ptext30:	;psect for function _CheckKeyOldValue
psect	text30
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
	global	__size_of_CheckKeyOldValue
	__size_of_CheckKeyOldValue	equ	__end_of_CheckKeyOldValue-_CheckKeyOldValue
	
_CheckKeyOldValue:	
;incstack = 0
	opt	stack 2
; Regs used in _CheckKeyOldValue: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	
l5897:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text30
	
l5899:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(CheckKeyOldValue@78)
	
l5901:	
	movlw	low(04h)
	incf	(CheckKeyOldValue@F77),f
	subwf	((CheckKeyOldValue@F77)),w
	skipnc
	goto	u5071
	goto	u5070
u5071:
	goto	l5905
u5070:
	goto	l2305
	
l5905:	
	clrf	(CheckKeyOldValue@F77)
	
l5907:	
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
	
l5909:	
	movf	(CheckKeyOldValue@78),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u5081
	goto	u5080
u5081:
	goto	l2307
u5080:
	
l5911:	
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
	
l5913:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l5915:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u5091
	goto	u5090
u5091:
	goto	l5919
u5090:
	
l5917:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u5101
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u5101
	goto	u5100
u5101:
	goto	l2307
u5100:
	
l5919:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue1|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckKeyOldValue@80)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckKeyOldValue@80+1)
	
l5921:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l5923:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u5111
	goto	u5110
u5111:
	goto	l5927
u5110:
	
l5925:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u5121
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u5121
	goto	u5120
u5121:
	goto	l2307
u5120:
	
l5927:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue2|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckKeyOldValue@80)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckKeyOldValue@80+1)
	
l5929:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l5931:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u5131
	goto	u5130
u5131:
	goto	l5935
u5130:
	
l5933:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u5141
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u5141
	goto	u5140
u5141:
	goto	l2307
u5140:
	
l5935:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	(CheckKeyOldValue@79),w
	movwf	indf
	incf	fsr0,f
	movf	(CheckKeyOldValue@79+1),w
	movwf	indf
	
l2307:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue1|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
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
	
l5937:	
	movlw	low(02h)
	incf	(CheckKeyOldValue@78),f
	subwf	((CheckKeyOldValue@78)),w
	skipc
	goto	u5151
	goto	u5150
u5151:
	goto	l5907
u5150:
	
l2317:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text30
	
l2305:	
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
psect	text31,local,class=CODE,delta=2,merge=1,group=1
global __ptext31
__ptext31:	;psect for function _KeyIsIn
psect	text31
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
	
l5521:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text31
	
l5523:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(KeyIsIn@45),w
	andlw	07h
	addlw	low((((_Table_KeyFalg)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(KeyIsIn@46)
	
l5525:	
	btfss	(KeyIsIn@45),(3)&7
	goto	u4581
	goto	u4580
u4581:
	goto	l5529
u4580:
	
l5527:	
	movf	0+(_KeyFlag)+01h,w	;volatile
	andwf	(KeyIsIn@46),f
	goto	l5531
	
l5529:	
	movf	(_KeyFlag),w	;volatile
	andwf	(KeyIsIn@46),f
	
l5531:	
	movf	(KeyIsIn@46),w
	
l2231:	
	return
	opt stack 0
GLOBAL	__end_of_KeyIsIn
	__end_of_KeyIsIn:
	signat	_KeyIsIn,4217
	global	_Isr_Timer

;; *************** function _Isr_Timer *****************
;; Defined at:
;;		line 264 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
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
psect	text32,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	264
global __ptext32
__ptext32:	;psect for function _Isr_Timer
psect	text32
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\main.c"
	line	264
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
psect	text32
	line	266
	
i1l5431:	
;main.c: 266: if(TMR2IF)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(105/8),(105)&7	;volatile
	goto	u445_21
	goto	u445_20
u445_21:
	goto	i1l5451
u445_20:
	line	268
	
i1l5433:	
;main.c: 267: {
;main.c: 268: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	269
	
i1l5435:	
;main.c: 269: if(++MainTime >= 32)
	movlw	low(020h)
	incf	(_MainTime),f	;volatile
	subwf	((_MainTime)),w	;volatile
	skipc
	goto	u446_21
	goto	u446_20
u446_21:
	goto	i1l5441
u446_20:
	line	271
	
i1l5437:	
;main.c: 270: {
;main.c: 271: MainTime = 0;
	clrf	(_MainTime)	;volatile
	line	272
	
i1l5439:	
;main.c: 272: B_MainLoop = 1;
	bsf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	line	276
	
i1l5441:	
;main.c: 275: }
;main.c: 276: if(++count10 >= 8)
	movlw	low(08h)
	incf	(_count10),f
	subwf	((_count10)),w
	skipc
	goto	u447_21
	goto	u447_20
u447_21:
	goto	i1l1041
u447_20:
	line	278
	
i1l5443:	
;main.c: 277: {
;main.c: 278: count10 = 0;
	clrf	(_count10)
	line	279
	
i1l5445:	
;main.c: 279: count10ms++;
	incf	(_count10ms),f
	line	280
	
i1l5447:	
;main.c: 280: if(showFlag)
	movf	((_showFlag)),w
	btfsc	status,2
	goto	u448_21
	goto	u448_20
u448_21:
	goto	i1l1041
u448_20:
	line	281
	
i1l5449:	
;main.c: 281: refreshLed();
	fcall	_refreshLed
	goto	i1l1041
	line	287
	
i1l5451:	
;main.c: 285: else
;main.c: 286: {
;main.c: 287: PIR1 = 0;
	clrf	(13)	;volatile
	line	290
	
i1l1041:	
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
;;		line 77 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\number.c"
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
psect	text33,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\number.c"
	line	77
global __ptext33
__ptext33:	;psect for function _refreshLed
psect	text33
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\number.c"
	line	77
	global	__size_of_refreshLed
	__size_of_refreshLed	equ	__end_of_refreshLed-_refreshLed
	
_refreshLed:	
;incstack = 0
	opt	stack 1
; Regs used in _refreshLed: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	81
	
i1l4829:	
;number.c: 81: TRISA |= 0x1F;
	movlw	low(01Fh)
	bsf	status, 5	;RP0=1, select bank1
	iorwf	(133)^080h,f	;volatile
	line	82
;number.c: 82: PORTA &= 0xE0;
	movlw	low(0E0h)
	andwf	(134)^080h,f	;volatile
	line	83
	
i1l4831:	
;number.c: 83: TRISC |= 0x02;
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	bsf	(261)^0100h+(1/8),(1)&7	;volatile
	line	84
	
i1l4833:	
;number.c: 84: PORTC &= 0xFD;
	bcf	(262)^0100h+(1/8),(1)&7	;volatile
	line	85
;number.c: 85: switch(ledCnt)
	goto	i1l4925
	line	87
;number.c: 86: {
;number.c: 87: case 0:
	
i1l2081:	
	line	88
;number.c: 88: if(showNumBai & 0x20)
	btfss	(_showNumBai),(5)&7
	goto	u319_21
	goto	u319_20
u319_21:
	goto	i1l4837
u319_20:
	line	90
	
i1l4835:	
;number.c: 89: {
;number.c: 90: ledOpen(2,1);
	clrf	(ledOpen@hight)
	incf	(ledOpen@hight),f
	movlw	low(02h)
	fcall	_ledOpen
	line	92
	
i1l4837:	
;number.c: 91: }
;number.c: 92: if(showNumAShi & 0x08)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAShi),(3)&7
	goto	u320_21
	goto	u320_20
u320_21:
	goto	i1l4927
u320_20:
	line	94
	
i1l4839:	
;number.c: 93: {
;number.c: 94: ledOpen(3,1);
	clrf	(ledOpen@hight)
	incf	(ledOpen@hight),f
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l4927
	line	97
;number.c: 97: case 1:
	
i1l2085:	
	line	98
;number.c: 98: if(showNumAge & 0x02)
	btfss	(_showNumAge),(1)&7
	goto	u321_21
	goto	u321_20
u321_21:
	goto	i1l4843
u321_20:
	line	100
	
i1l4841:	
;number.c: 99: {
;number.c: 100: ledOpen(4,1);
	clrf	(ledOpen@hight)
	incf	(ledOpen@hight),f
	movlw	low(04h)
	fcall	_ledOpen
	line	102
	
i1l4843:	
;number.c: 101: }
;number.c: 102: if(showNumAge & 0x40)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAge),(6)&7
	goto	u322_21
	goto	u322_20
u322_21:
	goto	i1l4847
u322_20:
	line	104
	
i1l4845:	
;number.c: 103: {
;number.c: 104: ledOpen(5,1);
	clrf	(ledOpen@hight)
	incf	(ledOpen@hight),f
	movlw	low(05h)
	fcall	_ledOpen
	line	106
	
i1l4847:	
;number.c: 105: }
;number.c: 106: if(showNumOpt & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumOpt),(4)&7
	goto	u323_21
	goto	u323_20
u323_21:
	goto	i1l4927
u323_20:
	line	108
	
i1l4849:	
;number.c: 107: {
;number.c: 108: ledOpen(6,1);
	clrf	(ledOpen@hight)
	incf	(ledOpen@hight),f
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l4927
	line	111
;number.c: 111: case 2:
	
i1l2089:	
	line	112
;number.c: 112: if(showNumBai & 0x01)
	btfss	(_showNumBai),(0)&7
	goto	u324_21
	goto	u324_20
u324_21:
	goto	i1l4853
u324_20:
	line	114
	
i1l4851:	
;number.c: 113: {
;number.c: 114: ledOpen(1,2);
	movlw	low(02h)
	movwf	(ledOpen@hight)
	movlw	low(01h)
	fcall	_ledOpen
	line	116
	
i1l4853:	
;number.c: 115: }
;number.c: 116: if(showNumAShi & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAShi),(4)&7
	goto	u325_21
	goto	u325_20
u325_21:
	goto	i1l4927
u325_20:
	line	118
	
i1l4855:	
;number.c: 117: {
;number.c: 118: ledOpen(3,2);
	movlw	low(02h)
	movwf	(ledOpen@hight)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l4927
	line	121
;number.c: 121: case 3:
	
i1l2092:	
	line	122
;number.c: 122: if(showNumAge & 0x04)
	btfss	(_showNumAge),(2)&7
	goto	u326_21
	goto	u326_20
u326_21:
	goto	i1l4859
u326_20:
	line	124
	
i1l4857:	
;number.c: 123: {
;number.c: 124: ledOpen(4,2);
	movlw	low(02h)
	movwf	(ledOpen@hight)
	movlw	low(04h)
	fcall	_ledOpen
	line	126
	
i1l4859:	
;number.c: 125: }
;number.c: 126: if(showNumOpt & 0x01)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumOpt),(0)&7
	goto	u327_21
	goto	u327_20
u327_21:
	goto	i1l4863
u327_20:
	line	128
	
i1l4861:	
;number.c: 127: {
;number.c: 128: ledOpen(5,2);
	movlw	low(02h)
	movwf	(ledOpen@hight)
	movlw	low(05h)
	fcall	_ledOpen
	line	130
	
i1l4863:	
;number.c: 129: }
;number.c: 130: if(showNumOpt & 0x20)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumOpt),(5)&7
	goto	u328_21
	goto	u328_20
u328_21:
	goto	i1l4927
u328_20:
	line	132
	
i1l4865:	
;number.c: 131: {
;number.c: 132: ledOpen(6,2);
	movlw	low(02h)
	movwf	(ledOpen@hight)
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l4927
	line	135
;number.c: 135: case 4:
	
i1l2096:	
	line	136
;number.c: 136: if(showNumBai & 0x02)
	btfss	(_showNumBai),(1)&7
	goto	u329_21
	goto	u329_20
u329_21:
	goto	i1l4869
u329_20:
	line	138
	
i1l4867:	
;number.c: 137: {
;number.c: 138: ledOpen(1,3);
	movlw	low(03h)
	movwf	(ledOpen@hight)
	movlw	low(01h)
	fcall	_ledOpen
	line	140
	
i1l4869:	
;number.c: 139: }
;number.c: 140: if(showNumBai & 0x40)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumBai),(6)&7
	goto	u330_21
	goto	u330_20
u330_21:
	goto	i1l4927
u330_20:
	line	142
	
i1l4871:	
;number.c: 141: {
;number.c: 142: ledOpen(2,3);
	movlw	low(03h)
	movwf	(ledOpen@hight)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4927
	line	145
;number.c: 145: case 5:
	
i1l2099:	
	line	146
;number.c: 146: if(showNumAge & 0x08)
	btfss	(_showNumAge),(3)&7
	goto	u331_21
	goto	u331_20
u331_21:
	goto	i1l4875
u331_20:
	line	148
	
i1l4873:	
;number.c: 147: {
;number.c: 148: ledOpen(4,3);
	movlw	low(03h)
	movwf	(ledOpen@hight)
	movlw	low(04h)
	fcall	_ledOpen
	line	150
	
i1l4875:	
;number.c: 149: }
;number.c: 150: if(showNumOpt & 0x02)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumOpt),(1)&7
	goto	u332_21
	goto	u332_20
u332_21:
	goto	i1l4879
u332_20:
	line	152
	
i1l4877:	
;number.c: 151: {
;number.c: 152: ledOpen(5,3);
	movlw	low(03h)
	movwf	(ledOpen@hight)
	movlw	low(05h)
	fcall	_ledOpen
	line	154
	
i1l4879:	
;number.c: 153: }
;number.c: 154: if(showNumOpt & 0x40)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumOpt),(6)&7
	goto	u333_21
	goto	u333_20
u333_21:
	goto	i1l4927
u333_20:
	line	156
	
i1l4881:	
;number.c: 155: {
;number.c: 156: ledOpen(6,3);
	movlw	low(03h)
	movwf	(ledOpen@hight)
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l4927
	line	159
;number.c: 159: case 6:
	
i1l2103:	
	line	160
;number.c: 160: if(showNumBai & 0x04)
	btfss	(_showNumBai),(2)&7
	goto	u334_21
	goto	u334_20
u334_21:
	goto	i1l4885
u334_20:
	line	162
	
i1l4883:	
;number.c: 161: {
;number.c: 162: ledOpen(1,4);
	movlw	low(04h)
	movwf	(ledOpen@hight)
	movlw	low(01h)
	fcall	_ledOpen
	line	164
	
i1l4885:	
;number.c: 163: }
;number.c: 164: if(showNumAShi & 0x01)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAShi),(0)&7
	goto	u335_21
	goto	u335_20
u335_21:
	goto	i1l4927
u335_20:
	line	166
	
i1l4887:	
;number.c: 165: {
;number.c: 166: ledOpen(2,4);
	movlw	low(04h)
	movwf	(ledOpen@hight)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4927
	line	169
;number.c: 169: case 7:
	
i1l2106:	
	line	170
;number.c: 170: if(showNumAShi & 0x20)
	btfss	(_showNumAShi),(5)&7
	goto	u336_21
	goto	u336_20
u336_21:
	goto	i1l4891
u336_20:
	line	172
	
i1l4889:	
;number.c: 171: {
;number.c: 172: ledOpen(3,4);
	movlw	low(04h)
	movwf	(ledOpen@hight)
	movlw	low(03h)
	fcall	_ledOpen
	line	174
	
i1l4891:	
;number.c: 173: }
;number.c: 174: if(showNumOpt & 0x04)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumOpt),(2)&7
	goto	u337_21
	goto	u337_20
u337_21:
	goto	i1l4927
u337_20:
	line	176
	
i1l4893:	
;number.c: 175: {
;number.c: 176: ledOpen(5,4);
	movlw	low(04h)
	movwf	(ledOpen@hight)
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l4927
	line	179
;number.c: 179: case 8:
	
i1l2109:	
	line	180
;number.c: 180: if(showNumBai & 0x08)
	btfss	(_showNumBai),(3)&7
	goto	u338_21
	goto	u338_20
u338_21:
	goto	i1l4897
u338_20:
	line	182
	
i1l4895:	
;number.c: 181: {
;number.c: 182: ledOpen(1,5);
	movlw	low(05h)
	movwf	(ledOpen@hight)
	movlw	low(01h)
	fcall	_ledOpen
	line	184
	
i1l4897:	
;number.c: 183: }
;number.c: 184: if(showNumAShi & 0x02)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAShi),(1)&7
	goto	u339_21
	goto	u339_20
u339_21:
	goto	i1l4927
u339_20:
	line	186
	
i1l4899:	
;number.c: 185: {
;number.c: 186: ledOpen(2,5);
	movlw	low(05h)
	movwf	(ledOpen@hight)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4927
	line	189
;number.c: 189: case 9:
	
i1l2112:	
	line	190
;number.c: 190: if(showNumAShi & 0x40)
	btfss	(_showNumAShi),(6)&7
	goto	u340_21
	goto	u340_20
u340_21:
	goto	i1l4903
u340_20:
	line	192
	
i1l4901:	
;number.c: 191: {
;number.c: 192: ledOpen(3,5);
	movlw	low(05h)
	movwf	(ledOpen@hight)
	movlw	low(03h)
	fcall	_ledOpen
	line	194
	
i1l4903:	
;number.c: 193: }
;number.c: 194: if(showNumAge & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAge),(4)&7
	goto	u341_21
	goto	u341_20
u341_21:
	goto	i1l4927
u341_20:
	line	196
	
i1l4905:	
;number.c: 195: {
;number.c: 196: ledOpen(4,5);
	movlw	low(05h)
	movwf	(ledOpen@hight)
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l4927
	line	199
;number.c: 199: case 10:
	
i1l2115:	
	line	200
;number.c: 200: if(showNumBai & 0x10)
	btfss	(_showNumBai),(4)&7
	goto	u342_21
	goto	u342_20
u342_21:
	goto	i1l4909
u342_20:
	line	202
	
i1l4907:	
;number.c: 201: {
;number.c: 202: ledOpen(1,6);
	movlw	low(06h)
	movwf	(ledOpen@hight)
	movlw	low(01h)
	fcall	_ledOpen
	line	204
	
i1l4909:	
;number.c: 203: }
;number.c: 204: if(showNumAShi & 0x04)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAShi),(2)&7
	goto	u343_21
	goto	u343_20
u343_21:
	goto	i1l4927
u343_20:
	line	206
	
i1l4911:	
;number.c: 205: {
;number.c: 206: ledOpen(2,6);
	movlw	low(06h)
	movwf	(ledOpen@hight)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4927
	line	209
;number.c: 209: case 11:
	
i1l2118:	
	line	210
;number.c: 210: if(showNumAge & 0x01)
	btfss	(_showNumAge),(0)&7
	goto	u344_21
	goto	u344_20
u344_21:
	goto	i1l4915
u344_20:
	line	212
	
i1l4913:	
;number.c: 211: {
;number.c: 212: ledOpen(3,6);
	movlw	low(06h)
	movwf	(ledOpen@hight)
	movlw	low(03h)
	fcall	_ledOpen
	line	214
	
i1l4915:	
;number.c: 213: }
;number.c: 214: if(showNumAge & 0x20)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAge),(5)&7
	goto	u345_21
	goto	u345_20
u345_21:
	goto	i1l4919
u345_20:
	line	216
	
i1l4917:	
;number.c: 215: {
;number.c: 216: ledOpen(4,6);
	movlw	low(06h)
	movwf	(ledOpen@hight)
	movlw	low(04h)
	fcall	_ledOpen
	line	218
	
i1l4919:	
;number.c: 217: }
;number.c: 218: if(showNumOpt & 0x08)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumOpt),(3)&7
	goto	u346_21
	goto	u346_20
u346_21:
	goto	i1l4927
u346_20:
	line	220
	
i1l4921:	
;number.c: 219: {
;number.c: 220: ledOpen(5,6);
	movlw	low(06h)
	movwf	(ledOpen@hight)
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l4927
	line	85
	
i1l4925:	
	bcf	status, 6	;RP1=0, select bank0
	movf	(_ledCnt),w
	; Switch size 1, requested type "space"
; Number of cases is 12, Range of values is 0 to 11
; switch strategies available:
; Name         Instructions Cycles
; direct_byte           31     7 (fixed)
; simple_byte           37    19 (average)
; jumptable            260     6 (fixed)
;	Chosen strategy is direct_byte

	movwf fsr
	movlw	12
	subwf	fsr,w
skipnc
goto i1l4927
movlw high(i1S6773)
movwf pclath
	clrc
	rlf fsr,w
	addlw low(i1S6773)
	movwf pc
psect	swtext1,local,class=CONST,delta=2
global __pswtext1
__pswtext1:
i1S6773:
	ljmp	i1l2081
	ljmp	i1l2085
	ljmp	i1l2089
	ljmp	i1l2092
	ljmp	i1l2096
	ljmp	i1l2099
	ljmp	i1l2103
	ljmp	i1l2106
	ljmp	i1l2109
	ljmp	i1l2112
	ljmp	i1l2115
	ljmp	i1l2118
psect	text33

	line	226
	
i1l4927:	
;number.c: 226: if(++ledCnt > 11)
	movlw	low(0Ch)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(_ledCnt),f
	subwf	((_ledCnt)),w
	skipc
	goto	u347_21
	goto	u347_20
u347_21:
	goto	i1l2124
u347_20:
	line	228
	
i1l4929:	
;number.c: 227: {
;number.c: 228: ledCnt = 0;
	clrf	(_ledCnt)
	line	230
	
i1l2124:	
	return
	opt stack 0
GLOBAL	__end_of_refreshLed
	__end_of_refreshLed:
	signat	_refreshLed,89
	global	_ledOpen

;; *************** function _ledOpen *****************
;; Defined at:
;;		line 12 in file "C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\number.c"
;; Parameters:    Size  Location     Type
;;  low             1    wreg     unsigned char 
;;  hight           1    0[COMMON] unsigned char 
;; Auto vars:     Size  Location     Type
;;  low             1    1[COMMON] unsigned char 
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
psect	text34,local,class=CODE,delta=2,merge=1,group=0
	line	12
global __ptext34
__ptext34:	;psect for function _ledOpen
psect	text34
	file	"C:\mcuproject\scm\zdt\HS980_8F083_tssop20_\HS980_8F083_tssop20_\number.c"
	line	12
	global	__size_of_ledOpen
	__size_of_ledOpen	equ	__end_of_ledOpen-_ledOpen
	
_ledOpen:	
;incstack = 0
	opt	stack 1
; Regs used in _ledOpen: [wreg-fsr0h+status,2+status,0]
;ledOpen@low stored from wreg
	movwf	(ledOpen@low)
	line	14
	
i1l4421:	
;number.c: 14: switch(hight)
	goto	i1l4425
	line	16
;number.c: 15: {
;number.c: 16: case 1:
	
i1l2060:	
	line	17
;number.c: 17: TRISA &= 0xEF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(4/8),(4)&7	;volatile
	line	18
;number.c: 18: RA4 = 1;
	bsf	(1076/8)^080h,(1076)&7	;volatile
	line	19
;number.c: 19: break;
	goto	i1l4429
	line	20
;number.c: 20: case 2:
	
i1l2062:	
	line	21
;number.c: 21: TRISA &= 0xF7;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(3/8),(3)&7	;volatile
	line	22
;number.c: 22: RA3 = 1;
	bsf	(1075/8)^080h,(1075)&7	;volatile
	line	23
;number.c: 23: break;
	goto	i1l4429
	line	24
;number.c: 24: case 3:
	
i1l2063:	
	line	25
;number.c: 25: TRISA &= 0xFB;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(2/8),(2)&7	;volatile
	line	26
;number.c: 26: RA2 = 1;
	bsf	(1074/8)^080h,(1074)&7	;volatile
	line	27
;number.c: 27: break;
	goto	i1l4429
	line	28
;number.c: 28: case 4:
	
i1l2064:	
	line	29
;number.c: 29: TRISA &= 0xFD;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(1/8),(1)&7	;volatile
	line	30
;number.c: 30: RA1 = 1;
	bsf	(1073/8)^080h,(1073)&7	;volatile
	line	31
;number.c: 31: break;
	goto	i1l4429
	line	32
;number.c: 32: case 5:
	
i1l2065:	
	line	33
;number.c: 33: TRISA &= 0xFE;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(0/8),(0)&7	;volatile
	line	34
;number.c: 34: RA0 = 1;
	bsf	(1072/8)^080h,(1072)&7	;volatile
	line	35
;number.c: 35: break;
	goto	i1l4429
	line	36
;number.c: 36: case 6:
	
i1l2066:	
	line	37
;number.c: 37: TRISC &= 0xFD;
	bsf	status, 6	;RP1=1, select bank2
	bcf	(261)^0100h+(1/8),(1)&7	;volatile
	line	38
;number.c: 38: RC1 = 1;
	bsf	(2097/8)^0100h,(2097)&7	;volatile
	line	39
;number.c: 39: break;
	goto	i1l4429
	line	14
	
i1l4425:	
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
	goto	i1l2060
	xorlw	2^1	; case 2
	skipnz
	goto	i1l2062
	xorlw	3^2	; case 3
	skipnz
	goto	i1l2063
	xorlw	4^3	; case 4
	skipnz
	goto	i1l2064
	xorlw	5^4	; case 5
	skipnz
	goto	i1l2065
	xorlw	6^5	; case 6
	skipnz
	goto	i1l2066
	goto	i1l4429
	opt asmopt_pop

	line	45
;number.c: 44: {
;number.c: 45: case 1:
	
i1l2069:	
	line	46
;number.c: 46: TRISA &= 0xEF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bcf	(133)^080h+(4/8),(4)&7	;volatile
	line	47
;number.c: 47: RA4 = 0;
	bcf	(1076/8)^080h,(1076)&7	;volatile
	line	48
;number.c: 48: break;
	goto	i1l2077
	line	49
;number.c: 49: case 2:
	
i1l2071:	
	line	50
;number.c: 50: TRISA &= 0xF7;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bcf	(133)^080h+(3/8),(3)&7	;volatile
	line	51
;number.c: 51: RA3 = 0;
	bcf	(1075/8)^080h,(1075)&7	;volatile
	line	52
;number.c: 52: break;
	goto	i1l2077
	line	53
;number.c: 53: case 3:
	
i1l2072:	
	line	54
;number.c: 54: TRISA &= 0xFB;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bcf	(133)^080h+(2/8),(2)&7	;volatile
	line	55
;number.c: 55: RA2 = 0;
	bcf	(1074/8)^080h,(1074)&7	;volatile
	line	56
;number.c: 56: break;
	goto	i1l2077
	line	57
;number.c: 57: case 4:
	
i1l2073:	
	line	58
;number.c: 58: TRISA &= 0xFD;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bcf	(133)^080h+(1/8),(1)&7	;volatile
	line	59
;number.c: 59: RA1 = 0;
	bcf	(1073/8)^080h,(1073)&7	;volatile
	line	60
;number.c: 60: break;
	goto	i1l2077
	line	61
;number.c: 61: case 5:
	
i1l2074:	
	line	62
;number.c: 62: TRISA &= 0xFE;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bcf	(133)^080h+(0/8),(0)&7	;volatile
	line	63
;number.c: 63: RA0 = 0;
	bcf	(1072/8)^080h,(1072)&7	;volatile
	line	64
;number.c: 64: break;
	goto	i1l2077
	line	65
;number.c: 65: case 6:
	
i1l2075:	
	line	66
;number.c: 66: TRISC &= 0xFD;
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	bcf	(261)^0100h+(1/8),(1)&7	;volatile
	line	67
;number.c: 67: RC1 = 0;
	bcf	(2097/8)^0100h,(2097)&7	;volatile
	line	68
;number.c: 68: break;
	goto	i1l2077
	line	43
	
i1l4429:	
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
	goto	i1l2069
	xorlw	2^1	; case 2
	skipnz
	goto	i1l2071
	xorlw	3^2	; case 3
	skipnz
	goto	i1l2072
	xorlw	4^3	; case 4
	skipnz
	goto	i1l2073
	xorlw	5^4	; case 5
	skipnz
	goto	i1l2074
	xorlw	6^5	; case 6
	skipnz
	goto	i1l2075
	goto	i1l2077
	opt asmopt_pop

	line	72
	
i1l2077:	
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
