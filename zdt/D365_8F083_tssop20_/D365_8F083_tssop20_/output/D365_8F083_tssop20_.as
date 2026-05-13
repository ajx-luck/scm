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
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\number.c"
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
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\Touch_Kscan_Library.h"
	line	75
_Table_KeyDown:
	retlw	0Ah
	retlw	0Ah
	global __end_of_Table_KeyDown
__end_of_Table_KeyDown:
	global	_Table_KeyCap
psect	strings
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\Touch_Kscan_Library.h"
	line	69
_Table_KeyCap:
	retlw	02h
	retlw	02h
	global __end_of_Table_KeyCap
__end_of_Table_KeyCap:
	global	_Table_KeyChannel
psect	strings
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\Touch_Kscan_Library.h"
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
	global	_KeyResSum
	global	_KeyData
	global	_KeyOldData
	global	_power_half_ad
	global	_adresult
	global	_overSSTime
	global	_motorTime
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
	global	CheckValidTime@F87
	global	_result
	global	_closeCount
	global	_count120s
	global	_count5s
	global	_loadTime
	global	_checkTime
	global	_closeTime
	global	_keyCount
	global	_KeyUpShake
	global	_firstTime
psect	nvBANK1,class=BANK1,space=1,noexec
global __pnvBANK1
__pnvBANK1:
_firstTime:
       ds      2

	global	_firstLock
_firstLock:
       ds      1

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
	file	"D365_8F083_tssop20_.as"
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

_KeyResSum:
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
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\number.c"
	line	9
_showNumOpt:
       ds      1

psect	dataBANK0
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\number.c"
	line	8
_showNumBai:
       ds      1

psect	dataBANK0
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\number.c"
	line	7
_showNumAge:
       ds      1

psect	dataBANK0
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\number.c"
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

_loadTime:
       ds      2

_checkTime:
       ds      2

_closeTime:
       ds      2

_keyCount:
       ds      2

_KeyUpShake:
       ds      2

	file	"D365_8F083_tssop20_.as"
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
	movlw	low((__pbssBANK0)+039h)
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
??_checkOutAD:	; 1 bytes @ 0x0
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
??_main:	; 1 bytes @ 0x12
;!
;!Data Sizes:
;!    Strings     0
;!    Constant    27
;!    Data        4
;!    BSS         94
;!    Persistent  3
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMMON           14      5      11
;!    BANK0            80     18      79
;!    BANK1            80      2      37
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
;!    _main->_checkOutAD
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
;! (1) _checkOutAD                                           2     2      0    1348
;!                                              0 BANK1      2     2      0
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
;!BANK1               50      2      25       6       46.3%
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
;!DATA                 0      0      7F       9        0.0%
;!ABS                  0      0      7F       8        0.0%
;!NULL                 0      0       0       0        0.0%
;!STACK                0      0       0       2        0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 953 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	953
global __pmaintext
__pmaintext:	;psect for function _main
psect	maintext
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	953
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
;incstack = 0
	opt	stack 1
; Regs used in _main: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	955
	
l6719:	
;main.c: 955: Init_System();
	fcall	_Init_System
	line	956
	
l6721:	
;main.c: 956: firstLock = 1;
	clrf	(_firstLock)^080h
	incf	(_firstLock)^080h,f
	line	957
	
l6723:	
;main.c: 957: firstTime = 200;
	movlw	0C8h
	movwf	(_firstTime)^080h
	clrf	(_firstTime+1)^080h
	line	960
	
l6725:	
;main.c: 959: {
;main.c: 960: if(B_MainLoop)
	btfss	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	goto	u6641
	goto	u6640
u6641:
	goto	l6735
u6640:
	line	962
	
l6727:	
;main.c: 961: {
;main.c: 962: B_MainLoop = 0;
	bcf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	line	963
# 963 "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
clrwdt ;# 
psect	maintext
	line	965
	
l6729:	
;main.c: 965: CheckTouchKey();
	fcall	_CheckTouchKey
	line	966
	
l6731:	
;main.c: 966: Refurbish_Sfr();
	fcall	_Refurbish_Sfr
	line	967
	
l6733:	
;main.c: 967: KeyServer();
	fcall	_KeyServer
	line	970
	
l6735:	
;main.c: 969: }
;main.c: 970: if(count10ms >= 20)
	movlw	low(014h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(_count10ms),w
	skipc
	goto	u6651
	goto	u6650
u6651:
	goto	l6725
u6650:
	line	972
	
l6737:	
;main.c: 971: {
;main.c: 972: checkOutAD();
	fcall	_checkOutAD
	line	973
	
l6739:	
;main.c: 973: count10ms = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_count10ms)
	line	974
	
l6741:	
;main.c: 974: chrgCtr();
	fcall	_chrgCtr
	line	975
	
l6743:	
;main.c: 975: workCtr();
	fcall	_workCtr
	line	976
	
l6745:	
;main.c: 976: showCtr();
	fcall	_showCtr
	line	977
	
l6747:	
;main.c: 977: checkBatAD();
	fcall	_checkBatAD
	line	978
	
l6749:	
;main.c: 978: if(firstTime == 0 && chrgFlag == 0 && workStep == 0 && keyCount == 0 && shanshuoTime == 0 && overSSTime == 0 && ledBatTime == 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstTime)^080h),w
iorwf	((_firstTime+1)^080h),w
	btfss	status,2
	goto	u6661
	goto	u6660
u6661:
	goto	l1216
u6660:
	
l6751:	
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u6671
	goto	u6670
u6671:
	goto	l1216
u6670:
	
l6753:	
	movf	((_workStep)),w
	btfss	status,2
	goto	u6681
	goto	u6680
u6681:
	goto	l1216
u6680:
	
l6755:	
	bsf	status, 5	;RP0=1, select bank1
	movf	((_keyCount)^080h),w
iorwf	((_keyCount+1)^080h),w
	btfss	status,2
	goto	u6691
	goto	u6690
u6691:
	goto	l1216
u6690:
	
l6757:	
	bcf	status, 5	;RP0=0, select bank0
	movf	((_shanshuoTime)),w
iorwf	((_shanshuoTime+1)),w
	btfss	status,2
	goto	u6701
	goto	u6700
u6701:
	goto	l1216
u6700:
	
l6759:	
	movf	((_overSSTime)),w
iorwf	((_overSSTime+1)),w
	btfss	status,2
	goto	u6711
	goto	u6710
u6711:
	goto	l1216
u6710:
	
l6761:	
	movf	((_ledBatTime)),w
	btfss	status,2
	goto	u6721
	goto	u6720
u6721:
	goto	l1216
u6720:
	line	980
	
l6763:	
;main.c: 979: {
;main.c: 980: showFlag = 0;
	clrf	(_showFlag)
	line	981
	
l6765:	
;main.c: 981: WorkSleep();
	fcall	_WorkSleep
	line	982
;main.c: 982: }
	goto	l6725
	line	983
	
l1216:	
	line	985
;main.c: 983: else
;main.c: 984: {
;main.c: 985: showFlag = 1;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_showFlag)
	incf	(_showFlag),f
	goto	l6725
	global	start
	ljmp	start
	opt stack 0
	line	989
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_workCtr

;; *************** function _workCtr *****************
;; Defined at:
;;		line 894 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
	line	894
global __ptext1
__ptext1:	;psect for function _workCtr
psect	text1
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	894
	global	__size_of_workCtr
	__size_of_workCtr	equ	__end_of_workCtr-_workCtr
	
_workCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _workCtr: [wreg+status,2+status,0]
	line	896
	
l6643:	
;main.c: 896: if(++count1s >= 100)
	movlw	low(064h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(_count1s),f
	subwf	((_count1s)),w
	skipc
	goto	u6501
	goto	u6500
u6501:
	goto	l6647
u6500:
	line	898
	
l6645:	
;main.c: 897: {
;main.c: 898: count1s = 0;
	clrf	(_count1s)
	line	900
	
l6647:	
;main.c: 899: }
;main.c: 900: if(firstTime > 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstTime)^080h),w
iorwf	((_firstTime+1)^080h),w
	btfsc	status,2
	goto	u6511
	goto	u6510
u6511:
	goto	l6653
u6510:
	line	902
	
l6649:	
;main.c: 901: {
;main.c: 902: firstTime--;
	movlw	01h
	subwf	(_firstTime)^080h,f
	movlw	0
	skipc
	decf	(_firstTime+1)^080h,f
	subwf	(_firstTime+1)^080h,f
	line	903
;main.c: 903: if(showBatValue < batValue)
	bcf	status, 5	;RP0=0, select bank0
	movf	(_batValue),w
	subwf	(_showBatValue),w
	skipnc
	goto	u6521
	goto	u6520
u6521:
	goto	l6653
u6520:
	line	905
	
l6651:	
;main.c: 904: {
;main.c: 905: showBatValue = batValue;
	movf	(_batValue),w
	movwf	(_showBatValue)
	line	908
	
l6653:	
;main.c: 906: }
;main.c: 907: }
;main.c: 908: if(shanshuoTime > 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_shanshuoTime)),w
iorwf	((_shanshuoTime+1)),w
	btfsc	status,2
	goto	u6531
	goto	u6530
u6531:
	goto	l6657
u6530:
	line	910
	
l6655:	
;main.c: 909: {
;main.c: 910: shanshuoTime--;
	movlw	01h
	subwf	(_shanshuoTime),f
	movlw	0
	skipc
	decf	(_shanshuoTime+1),f
	subwf	(_shanshuoTime+1),f
	line	912
	
l6657:	
;main.c: 911: }
;main.c: 912: if(overSSTime > 0)
	movf	((_overSSTime)),w
iorwf	((_overSSTime+1)),w
	btfsc	status,2
	goto	u6541
	goto	u6540
u6541:
	goto	l6661
u6540:
	line	914
	
l6659:	
;main.c: 913: {
;main.c: 914: overSSTime--;
	movlw	01h
	subwf	(_overSSTime),f
	movlw	0
	skipc
	decf	(_overSSTime+1),f
	subwf	(_overSSTime+1),f
	line	916
	
l6661:	
;main.c: 915: }
;main.c: 916: if(ledBatTime > 0)
	movf	((_ledBatTime)),w
	btfsc	status,2
	goto	u6551
	goto	u6550
u6551:
	goto	l6665
u6550:
	line	918
	
l6663:	
;main.c: 917: {
;main.c: 918: ledBatTime--;
	decf	(_ledBatTime),f
	line	920
	
l6665:	
;main.c: 919: }
;main.c: 920: if(motorTime > 0)
	movf	((_motorTime)),w
iorwf	((_motorTime+1)),w
	btfsc	status,2
	goto	u6561
	goto	u6560
u6561:
	goto	l1202
u6560:
	line	922
	
l6667:	
;main.c: 921: {
;main.c: 922: closeTime = 200;
	movlw	0C8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_closeTime)^080h
	clrf	(_closeTime+1)^080h
	line	923
;main.c: 923: motorTime--;
	movlw	01h
	bcf	status, 5	;RP0=0, select bank0
	subwf	(_motorTime),f
	movlw	0
	skipc
	decf	(_motorTime+1),f
	subwf	(_motorTime+1),f
	line	924
	
l6669:	
;main.c: 924: if(PORTC & 0x01)
	bsf	status, 6	;RP1=1, select bank2
	btfss	(262)^0100h,(0)&7	;volatile
	goto	u6571
	goto	u6570
u6571:
	goto	l1203
u6570:
	line	926
	
l6671:	
;main.c: 925: {
;main.c: 926: RB4 = 0;
	bcf	status, 6	;RP1=0, select bank0
	bcf	(52/8),(52)&7	;volatile
	line	927
	
l6673:	
;main.c: 927: motorTime = 0;
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	928
	
l6675:	
;main.c: 928: shanshuoTime = 180;
	movlw	0B4h
	movwf	(_shanshuoTime)
	clrf	(_shanshuoTime+1)
	line	929
;main.c: 929: }
	goto	l1208
	line	930
	
l1203:	
	line	932
;main.c: 930: else
;main.c: 931: {
;main.c: 932: RB4 = 1;
	bcf	status, 6	;RP1=0, select bank0
	bsf	(52/8),(52)&7	;volatile
	goto	l1208
	line	935
	
l1202:	
	line	937
;main.c: 935: else
;main.c: 936: {
;main.c: 937: RB4 = 0;
	bcf	(52/8),(52)&7	;volatile
	line	938
	
l6677:	
;main.c: 938: if(closeTime > 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_closeTime)^080h),w
iorwf	((_closeTime+1)^080h),w
	btfsc	status,2
	goto	u6581
	goto	u6580
u6581:
	goto	l6681
u6580:
	line	940
	
l6679:	
;main.c: 939: {
;main.c: 940: closeTime--;
	movlw	01h
	subwf	(_closeTime)^080h,f
	movlw	0
	skipc
	decf	(_closeTime+1)^080h,f
	subwf	(_closeTime+1)^080h,f
	line	941
;main.c: 941: }
	goto	l1208
	line	944
	
l6681:	
;main.c: 942: else
;main.c: 943: {
;main.c: 944: workStep = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_workStep)
	line	948
	
l1208:	
	return
	opt stack 0
GLOBAL	__end_of_workCtr
	__end_of_workCtr:
	signat	_workCtr,89
	global	_showCtr

;; *************** function _showCtr *****************
;; Defined at:
;;		line 755 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
	line	755
global __ptext2
__ptext2:	;psect for function _showCtr
psect	text2
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	755
	global	__size_of_showCtr
	__size_of_showCtr	equ	__end_of_showCtr-_showCtr
	
_showCtr:	
;incstack = 0
	opt	stack 3
; Regs used in _showCtr: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	757
	
l6543:	
;main.c: 757: if(firstTime > 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstTime)^080h),w
iorwf	((_firstTime+1)^080h),w
	btfsc	status,2
	goto	u6271
	goto	u6270
u6271:
	goto	l6547
u6270:
	line	759
	
l6545:	
;main.c: 758: {
;main.c: 759: showNumAShi = 0x7F;
	movlw	low(07Fh)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_showNumAShi)
	line	760
;main.c: 760: showNumAge = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumAge)
	line	761
;main.c: 761: showNumBai = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumBai)
	line	762
;main.c: 762: showNumOpt = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumOpt)
	line	763
;main.c: 763: }
	goto	l1193
	line	764
	
l6547:	
;main.c: 764: else if(chrgFlag || ledBatTime > 0 || workStep == 5)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u6281
	goto	u6280
u6281:
	goto	l6553
u6280:
	
l6549:	
	movf	((_ledBatTime)),w
	btfss	status,2
	goto	u6291
	goto	u6290
u6291:
	goto	l6553
u6290:
	
l6551:	
		movlw	5
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6301
	goto	u6300
u6301:
	goto	l6573
u6300:
	line	766
	
l6553:	
;main.c: 765: {
;main.c: 766: if(showBatValue >= 100)
	movlw	low(064h)
	subwf	(_showBatValue),w
	skipc
	goto	u6311
	goto	u6310
u6311:
	goto	l6557
u6310:
	line	768
	
l6555:	
;main.c: 767: {
;main.c: 768: showNumBai = numArray[1];
	movlw	low((((_numArray+01h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumBai)
	line	769
;main.c: 769: showNumAShi = numArray[0];
	movlw	low((_numArray-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	770
;main.c: 770: showNumAge = numArray[0];
	movlw	low((_numArray-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	771
;main.c: 771: }
	goto	l6563
	line	774
	
l6557:	
;main.c: 772: else
;main.c: 773: {
;main.c: 774: showNumBai = numArray[0];
	movlw	low((_numArray-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumBai)
	line	775
	
l6559:	
;main.c: 775: showNumAShi = numArray[showBatValue/10];
	movlw	low(0Ah)
	movwf	(___lbdiv@divisor)
	movf	(_showBatValue),w
	fcall	___lbdiv
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	776
	
l6561:	
;main.c: 776: showNumAge = numArray[showBatValue%10];
	movlw	low(0Ah)
	movwf	(___lbmod@divisor)
	movf	(_showBatValue),w
	fcall	___lbmod
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	778
	
l6563:	
;main.c: 777: }
;main.c: 778: if(workStep == 5)
		movlw	5
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6321
	goto	u6320
u6321:
	goto	l6571
u6320:
	line	780
	
l6565:	
;main.c: 779: {
;main.c: 780: if(count1s < 50)
	movlw	low(032h)
	subwf	(_count1s),w
	skipnc
	goto	u6331
	goto	u6330
u6331:
	goto	l6569
u6330:
	line	782
	
l6567:	
;main.c: 781: {
;main.c: 782: showNumOpt = 0x2F;
	movlw	low(02Fh)
	movwf	(_showNumOpt)
	line	783
;main.c: 783: }
	goto	l1193
	line	786
	
l6569:	
;main.c: 784: else
;main.c: 785: {
;main.c: 786: showNumOpt = 0x3F;
	movlw	low(03Fh)
	movwf	(_showNumOpt)
	goto	l1193
	line	791
	
l6571:	
;main.c: 789: else
;main.c: 790: {
;main.c: 791: showNumOpt = 0x10;
	movlw	low(010h)
	movwf	(_showNumOpt)
	goto	l1193
	line	794
	
l6573:	
;main.c: 794: else if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u6341
	goto	u6340
u6341:
	goto	l6641
u6340:
	line	796
	
l6575:	
;main.c: 795: {
;main.c: 796: showNumBai = 0x00;
	clrf	(_showNumBai)
	line	797
	
l6577:	
;main.c: 797: if(motorTime > 0)
	movf	((_motorTime)),w
iorwf	((_motorTime+1)),w
	btfsc	status,2
	goto	u6351
	goto	u6350
u6351:
	goto	l6581
u6350:
	line	799
	
l6579:	
;main.c: 798: {
;main.c: 799: showNumAShi = numArray[motorTime/1000];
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
	line	800
;main.c: 800: showNumAge = numArray[(motorTime/100)%10];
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
	line	801
;main.c: 801: }
	goto	l6585
	line	804
	
l6581:	
;main.c: 802: else
;main.c: 803: {
;main.c: 804: showNumAShi = numArray[10];
	movlw	low((((_numArray+0Ah)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	805
	
l6583:	
;main.c: 805: showNumAge = numArray[workStep];
	movf	(_workStep),w
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	807
	
l6585:	
;main.c: 806: }
;main.c: 807: if(overSSTime > 0)
	movf	((_overSSTime)),w
iorwf	((_overSSTime+1)),w
	btfsc	status,2
	goto	u6361
	goto	u6360
u6361:
	goto	l6593
u6360:
	line	809
	
l6587:	
;main.c: 808: {
;main.c: 809: if(overSSTime % 60 < 30)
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
	goto	u6371
	goto	u6370
u6371:
	goto	l6591
u6370:
	line	811
	
l6589:	
;main.c: 810: {
;main.c: 811: showNumOpt = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumOpt)
	line	812
;main.c: 812: }
	goto	l1193
	line	815
	
l6591:	
;main.c: 813: else
;main.c: 814: {
;main.c: 815: showNumOpt = 0;
	clrf	(_showNumOpt)
	goto	l1193
	line	818
	
l6593:	
;main.c: 818: else if(shanshuoTime > 0)
	movf	((_shanshuoTime)),w
iorwf	((_shanshuoTime+1)),w
	btfsc	status,2
	goto	u6381
	goto	u6380
u6381:
	goto	l6601
u6380:
	line	821
	
l6595:	
;main.c: 819: {
;main.c: 821: if(shanshuoTime % 60 < 30)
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
	goto	u6391
	goto	u6390
u6391:
	goto	l6591
u6390:
	goto	l6589
	line	833
	
l6601:	
;main.c: 830: else
;main.c: 831: {
;main.c: 833: if(motorTime > 0)
	movf	((_motorTime)),w
iorwf	((_motorTime+1)),w
	btfsc	status,2
	goto	u6401
	goto	u6400
u6401:
	goto	l1174
u6400:
	line	835
	
l6603:	
;main.c: 834: {
;main.c: 835: if(workStep == 1)
		decf	((_workStep)),w
	btfss	status,2
	goto	u6411
	goto	u6410
u6411:
	goto	l6607
u6410:
	line	837
	
l6605:	
;main.c: 836: {
;main.c: 837: showNumOpt = 0x21;
	movlw	low(021h)
	movwf	(_showNumOpt)
	line	838
;main.c: 838: }
	goto	l6619
	line	839
	
l6607:	
;main.c: 839: else if(workStep == 2)
		movlw	2
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6421
	goto	u6420
u6421:
	goto	l6611
u6420:
	line	841
	
l6609:	
;main.c: 840: {
;main.c: 841: showNumOpt = 0x22;
	movlw	low(022h)
	movwf	(_showNumOpt)
	line	842
;main.c: 842: }
	goto	l6619
	line	843
	
l6611:	
;main.c: 843: else if(workStep == 3)
		movlw	3
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6431
	goto	u6430
u6431:
	goto	l6615
u6430:
	line	845
	
l6613:	
;main.c: 844: {
;main.c: 845: showNumOpt = 0x24;
	movlw	low(024h)
	movwf	(_showNumOpt)
	line	846
;main.c: 846: }
	goto	l6619
	line	847
	
l6615:	
;main.c: 847: else if(workStep == 4)
		movlw	4
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6441
	goto	u6440
u6441:
	goto	l1178
u6440:
	line	849
	
l6617:	
;main.c: 848: {
;main.c: 849: showNumOpt = 0x28;
	movlw	low(028h)
	movwf	(_showNumOpt)
	goto	l6619
	line	851
	
l1178:	
	
l6619:	
;main.c: 850: }
;main.c: 851: showNumOpt |= 0x40;
	bsf	(_showNumOpt)+(6/8),(6)&7
	line	852
;main.c: 852: }
	goto	l1193
	line	853
	
l1174:	
	line	855
;main.c: 853: else
;main.c: 854: {
;main.c: 855: showNumOpt &= 0xBF;
	bcf	(_showNumOpt)+(6/8),(6)&7
	line	856
	
l6621:	
;main.c: 856: if(count1s < 50)
	movlw	low(032h)
	subwf	(_count1s),w
	skipnc
	goto	u6451
	goto	u6450
u6451:
	goto	l6569
u6450:
	line	858
	
l6623:	
;main.c: 857: {
;main.c: 858: if(workStep == 1)
		decf	((_workStep)),w
	btfss	status,2
	goto	u6461
	goto	u6460
u6461:
	goto	l6627
u6460:
	line	860
	
l6625:	
;main.c: 859: {
;main.c: 860: showNumOpt = 0x3E;
	movlw	low(03Eh)
	movwf	(_showNumOpt)
	line	861
;main.c: 861: }
	goto	l1193
	line	862
	
l6627:	
;main.c: 862: else if(workStep == 2)
		movlw	2
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6471
	goto	u6470
u6471:
	goto	l6631
u6470:
	line	864
	
l6629:	
;main.c: 863: {
;main.c: 864: showNumOpt = 0x3D;
	movlw	low(03Dh)
	movwf	(_showNumOpt)
	line	865
;main.c: 865: }
	goto	l1193
	line	866
	
l6631:	
;main.c: 866: else if(workStep == 3)
		movlw	3
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6481
	goto	u6480
u6481:
	goto	l6635
u6480:
	line	868
	
l6633:	
;main.c: 867: {
;main.c: 868: showNumOpt = 0x3B;
	movlw	low(03Bh)
	movwf	(_showNumOpt)
	line	869
;main.c: 869: }
	goto	l1193
	line	870
	
l6635:	
;main.c: 870: else if(workStep == 4)
		movlw	4
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u6491
	goto	u6490
u6491:
	goto	l1185
u6490:
	line	872
	
l6637:	
;main.c: 871: {
;main.c: 872: showNumOpt = 0x37;
	movlw	low(037h)
	movwf	(_showNumOpt)
	goto	l1193
	line	874
	
l1185:	
;main.c: 873: }
;main.c: 874: }
	goto	l1193
	line	885
	
l6641:	
;main.c: 883: else
;main.c: 884: {
;main.c: 885: showNumAShi = 0x00;
	clrf	(_showNumAShi)
	line	886
;main.c: 886: showNumAge = 0x00;
	clrf	(_showNumAge)
	line	887
;main.c: 887: showNumBai = 0x00;
	clrf	(_showNumBai)
	line	888
;main.c: 888: showNumOpt = 0x00;
	clrf	(_showNumOpt)
	line	890
	
l1193:	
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
	
l6079:	
	movf	((___lwmod@divisor)),w
iorwf	((___lwmod@divisor+1)),w
	btfsc	status,2
	goto	u5391
	goto	u5390
u5391:
	goto	l6095
u5390:
	line	14
	
l6081:	
	clrf	(___lwmod@counter)
	incf	(___lwmod@counter),f
	line	15
	goto	l6085
	line	16
	
l6083:	
	clrc
	rlf	(___lwmod@divisor),f
	rlf	(___lwmod@divisor+1),f
	line	17
	incf	(___lwmod@counter),f
	line	15
	
l6085:	
	btfss	(___lwmod@divisor+1),(15)&7
	goto	u5401
	goto	u5400
u5401:
	goto	l6083
u5400:
	line	20
	
l6087:	
	movf	(___lwmod@divisor+1),w
	subwf	(___lwmod@dividend+1),w
	skipz
	goto	u5415
	movf	(___lwmod@divisor),w
	subwf	(___lwmod@dividend),w
u5415:
	skipc
	goto	u5411
	goto	u5410
u5411:
	goto	l6091
u5410:
	line	21
	
l6089:	
	movf	(___lwmod@divisor),w
	subwf	(___lwmod@dividend),f
	movf	(___lwmod@divisor+1),w
	skipc
	decf	(___lwmod@dividend+1),f
	subwf	(___lwmod@dividend+1),f
	line	22
	
l6091:	
	clrc
	rrf	(___lwmod@divisor+1),f
	rrf	(___lwmod@divisor),f
	line	23
	
l6093:	
	decfsz	(___lwmod@counter),f
	goto	u5421
	goto	u5420
u5421:
	goto	l6087
u5420:
	line	25
	
l6095:	
	movf	(___lwmod@dividend+1),w
	movwf	(?___lwmod+1)
	movf	(___lwmod@dividend),w
	movwf	(?___lwmod)
	line	26
	
l2722:	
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
	
l6053:	
	clrf	(___lwdiv@quotient)
	clrf	(___lwdiv@quotient+1)
	line	15
	
l6055:	
	movf	((___lwdiv@divisor)),w
iorwf	((___lwdiv@divisor+1)),w
	btfsc	status,2
	goto	u5351
	goto	u5350
u5351:
	goto	l6075
u5350:
	line	16
	
l6057:	
	clrf	(___lwdiv@counter)
	incf	(___lwdiv@counter),f
	line	17
	goto	l6061
	line	18
	
l6059:	
	clrc
	rlf	(___lwdiv@divisor),f
	rlf	(___lwdiv@divisor+1),f
	line	19
	incf	(___lwdiv@counter),f
	line	17
	
l6061:	
	btfss	(___lwdiv@divisor+1),(15)&7
	goto	u5361
	goto	u5360
u5361:
	goto	l6059
u5360:
	line	22
	
l6063:	
	clrc
	rlf	(___lwdiv@quotient),f
	rlf	(___lwdiv@quotient+1),f
	line	23
	
l6065:	
	movf	(___lwdiv@divisor+1),w
	subwf	(___lwdiv@dividend+1),w
	skipz
	goto	u5375
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),w
u5375:
	skipc
	goto	u5371
	goto	u5370
u5371:
	goto	l6071
u5370:
	line	24
	
l6067:	
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),f
	movf	(___lwdiv@divisor+1),w
	skipc
	decf	(___lwdiv@dividend+1),f
	subwf	(___lwdiv@dividend+1),f
	line	25
	
l6069:	
	bsf	(___lwdiv@quotient)+(0/8),(0)&7
	line	27
	
l6071:	
	clrc
	rrf	(___lwdiv@divisor+1),f
	rrf	(___lwdiv@divisor),f
	line	28
	
l6073:	
	decfsz	(___lwdiv@counter),f
	goto	u5381
	goto	u5380
u5381:
	goto	l6063
u5380:
	line	30
	
l6075:	
	movf	(___lwdiv@quotient+1),w
	movwf	(?___lwdiv+1)
	movf	(___lwdiv@quotient),w
	movwf	(?___lwdiv)
	line	31
	
l2712:	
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
	
l6035:	
	movlw	low(08h)
	movwf	(___lbmod@counter)
	line	10
	
l6037:	
	clrf	(___lbmod@rem)
	line	12
	
l6039:	
	movf	(___lbmod@dividend),w
	movwf	(??___lbmod+0)+0
	movlw	07h
u5325:
	clrc
	rrf	(??___lbmod+0)+0,f
	addlw	-1
	skipz
	goto	u5325
	clrc
	rlf	(___lbmod@rem),w
	iorwf	0+(??___lbmod+0)+0,w
	movwf	(___lbmod@rem)
	line	13
	
l6041:	
	clrc
	rlf	(___lbmod@dividend),f
	line	14
	
l6043:	
	movf	(___lbmod@divisor),w
	subwf	(___lbmod@rem),w
	skipc
	goto	u5331
	goto	u5330
u5331:
	goto	l6047
u5330:
	line	15
	
l6045:	
	movf	(___lbmod@divisor),w
	subwf	(___lbmod@rem),f
	line	16
	
l6047:	
	decfsz	(___lbmod@counter),f
	goto	u5341
	goto	u5340
u5341:
	goto	l6039
u5340:
	line	17
	
l6049:	
	movf	(___lbmod@rem),w
	line	18
	
l2644:	
	return
	opt stack 0
GLOBAL	__end_of___lbmod
	__end_of___lbmod:
	signat	___lbmod,8313
	global	_chrgCtr

;; *************** function _chrgCtr *****************
;; Defined at:
;;		line 438 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	438
global __ptext6
__ptext6:	;psect for function _chrgCtr
psect	text6
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	438
	global	__size_of_chrgCtr
	__size_of_chrgCtr	equ	__end_of_chrgCtr-_chrgCtr
	
_chrgCtr:	
;incstack = 0
	opt	stack 3
; Regs used in _chrgCtr: [wreg+status,2+status,0+pclath+cstack]
	line	441
	
l6263:	
;main.c: 441: if(PORTB & 0x20)
	btfss	(6),(5)&7	;volatile
	goto	u5681
	goto	u5680
u5681:
	goto	l6385
u5680:
	line	443
	
l6265:	
;main.c: 442: {
;main.c: 443: chrgFlag = 1;
	clrf	(_chrgFlag)
	incf	(_chrgFlag),f
	line	444
	
l6267:	
;main.c: 444: firstLock = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_firstLock)^080h
	line	445
;main.c: 445: lowBatLock = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_lowBatLock)
	line	446
;main.c: 446: motorTime = 0;
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	447
;main.c: 447: workStep = 0;
	clrf	(_workStep)
	line	448
;main.c: 448: ledBatTime = 0;
	clrf	(_ledBatTime)
	line	449
	
l6269:	
;main.c: 449: if(protectFlag)
	movf	((_protectFlag)),w
	btfsc	status,2
	goto	u5691
	goto	u5690
u5691:
	goto	l6279
u5690:
	line	451
	
l6271:	
;main.c: 450: {
;main.c: 451: chrgStop();
	fcall	_chrgStop
	line	452
	
l6273:	
;main.c: 452: if(power_ad < 1530)
	movlw	05h
	subwf	(_power_ad+1),w	;volatile
	movlw	0FAh
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5701
	goto	u5700
u5701:
	goto	l1072
u5700:
	line	454
	
l6275:	
;main.c: 453: {
;main.c: 454: protectFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_protectFlag)
	line	455
;main.c: 455: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	goto	l1072
	line	459
	
l6279:	
;main.c: 458: }
;main.c: 459: if(++count5s >= 5000)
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
	goto	u5711
	goto	u5710
u5711:
	goto	l6299
u5710:
	line	461
	
l6281:	
;main.c: 460: {
;main.c: 461: count5s = 0;
	clrf	(_count5s)^080h
	clrf	(_count5s+1)^080h
	line	462
	
l6283:	
;main.c: 462: if(chrgFlag && showBatValue < 100)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u5721
	goto	u5720
u5721:
	goto	l6299
u5720:
	
l6285:	
	movlw	low(064h)
	subwf	(_showBatValue),w
	skipnc
	goto	u5731
	goto	u5730
u5731:
	goto	l6299
u5730:
	line	464
	
l6287:	
;main.c: 463: {
;main.c: 464: if(batValue >= showBatValue)
	movf	(_showBatValue),w
	subwf	(_batValue),w
	skipc
	goto	u5741
	goto	u5740
u5741:
	goto	l6293
u5740:
	line	466
	
l6289:	
;main.c: 465: {
;main.c: 466: showBatValue = showBatValue+1;
	incf	(_showBatValue),f
	line	467
	
l6291:	
;main.c: 467: count120s = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_count120s)^080h
	clrf	(_count120s+1)^080h
	line	468
;main.c: 468: }
	goto	l6299
	line	469
	
l6293:	
;main.c: 469: else if(++count120s >= 24)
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
	goto	u5751
	goto	u5750
u5751:
	goto	l1074
u5750:
	goto	l6289
	line	474
	
l1074:	
	line	476
	
l6299:	
;main.c: 473: }
;main.c: 474: }
;main.c: 475: }
;main.c: 476: if(power_ad < 1118)
	movlw	04h
	subwf	(_power_ad+1),w	;volatile
	movlw	05Eh
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5761
	goto	u5760
u5761:
	goto	l6305
u5760:
	line	478
	
l6301:	
;main.c: 477: {
;main.c: 478: chrgMode = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgMode)
	line	479
;main.c: 479: lockCount = 0;
	clrf	(_lockCount)
	line	480
	
l6303:	
;main.c: 480: chrgMaxAD = 8;
	movlw	low(08h)
	movwf	(_chrgMaxAD)
	line	481
;main.c: 481: }
	goto	l6329
	line	482
	
l6305:	
;main.c: 482: else if(power_ad < 1530)
	movlw	05h
	subwf	(_power_ad+1),w	;volatile
	movlw	0FAh
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5771
	goto	u5770
u5771:
	goto	l6319
u5770:
	line	484
	
l6307:	
;main.c: 483: {
;main.c: 484: chrgMode = 1;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgMode)
	incf	(_chrgMode),f
	line	485
	
l6309:	
;main.c: 485: chrgMaxAD = 40;
	movlw	low(028h)
	movwf	(_chrgMaxAD)
	line	486
	
l6311:	
;main.c: 486: lockCount = 0;
	clrf	(_lockCount)
	line	487
	
l6313:	
;main.c: 487: if(++chrgBatCount > 200)
	movlw	low(0C9h)
	incf	(_chrgBatCount),f
	subwf	((_chrgBatCount)),w
	skipc
	goto	u5781
	goto	u5780
u5781:
	goto	l6329
u5780:
	line	489
	
l6315:	
;main.c: 488: {
;main.c: 489: chrgBatCount = 200;
	movlw	low(0C8h)
	movwf	(_chrgBatCount)
	line	490
	
l6317:	
;main.c: 490: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	goto	l6329
	line	497
	
l6319:	
;main.c: 494: else
;main.c: 495: {
;main.c: 497: if(++lockCount > 200)
	movlw	low(0C9h)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_lockCount),f
	subwf	((_lockCount)),w
	skipc
	goto	u5791
	goto	u5790
u5791:
	goto	l6327
u5790:
	line	499
	
l6321:	
;main.c: 498: {
;main.c: 499: lockCount = 200;
	movlw	low(0C8h)
	movwf	(_lockCount)
	line	500
	
l6323:	
;main.c: 500: chrgBatCount = 0;
	clrf	(_chrgBatCount)
	line	501
	
l6325:	
;main.c: 501: chrgMode = 2;
	movlw	low(02h)
	movwf	(_chrgMode)
	line	503
	
l6327:	
;main.c: 502: }
;main.c: 503: chrgMaxAD = 40;
	movlw	low(028h)
	movwf	(_chrgMaxAD)
	line	505
	
l6329:	
;main.c: 504: }
;main.c: 505: if(chrgMode == 2 && out_ad < 6)
		movlw	2
	xorwf	((_chrgMode)),w
	btfss	status,2
	goto	u5801
	goto	u5800
u5801:
	goto	l6339
u5800:
	
l6331:	
	movlw	0
	subwf	(_out_ad+1),w	;volatile
	movlw	06h
	skipnz
	subwf	(_out_ad),w	;volatile
	skipnc
	goto	u5811
	goto	u5810
u5811:
	goto	l6339
u5810:
	line	507
	
l6333:	
;main.c: 506: {
;main.c: 507: if(++chrgFullTime >= 250)
	movlw	low(0FAh)
	incf	(_chrgFullTime),f
	subwf	((_chrgFullTime)),w
	skipc
	goto	u5821
	goto	u5820
u5821:
	goto	l6341
u5820:
	line	509
	
l6335:	
;main.c: 508: {
;main.c: 509: chrgFullTime = 250;
	movlw	low(0FAh)
	movwf	(_chrgFullTime)
	line	510
	
l6337:	
;main.c: 510: chrgFullFlag = 1;
	clrf	(_chrgFullFlag)
	incf	(_chrgFullFlag),f
	goto	l6341
	line	515
	
l6339:	
;main.c: 513: else
;main.c: 514: {
;main.c: 515: chrgFullTime = 0;
	clrf	(_chrgFullTime)
	line	517
	
l6341:	
;main.c: 516: }
;main.c: 517: if(chrgFullFlag)
	movf	((_chrgFullFlag)),w
	btfsc	status,2
	goto	u5831
	goto	u5830
u5831:
	goto	l6347
u5830:
	line	519
	
l6343:	
;main.c: 518: {
;main.c: 519: showBatValue = 100;
	movlw	low(064h)
	movwf	(_showBatValue)
	line	520
	
l6345:	
;main.c: 520: chrgStop();
	fcall	_chrgStop
	line	521
;main.c: 521: }
	goto	l1072
	line	524
	
l6347:	
;main.c: 522: else
;main.c: 523: {
;main.c: 524: if(power_ad > 1545 || out_ad >chrgMaxAD)
	movlw	06h
	subwf	(_power_ad+1),w	;volatile
	movlw	0Ah
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5841
	goto	u5840
u5841:
	goto	l6351
u5840:
	
l6349:	
	movf	(_chrgMaxAD),w
	movwf	(??_chrgCtr+0)+0
	clrf	(??_chrgCtr+0)+0+1
	movf	(_out_ad+1),w	;volatile
	subwf	1+(??_chrgCtr+0)+0,w
	skipz
	goto	u5855
	movf	(_out_ad),w	;volatile
	subwf	0+(??_chrgCtr+0)+0,w
u5855:
	skipnc
	goto	u5851
	goto	u5850
u5851:
	goto	l6361
u5850:
	line	526
	
l6351:	
;main.c: 525: {
;main.c: 526: if(++subTime > chrgWaitTime)
	incf	(_subTime),f
	movf	((_subTime)),w
	subwf	(_chrgWaitTime),w
	skipnc
	goto	u5861
	goto	u5860
u5861:
	goto	l6359
u5860:
	line	528
	
l6353:	
;main.c: 527: {
;main.c: 528: chrgDuty = chrgDuty - 1;
	movlw	low(0FFh)
	addwf	(_chrgDuty),f
	line	529
	
l6355:	
;main.c: 529: subTime = 0;
	clrf	(_subTime)
	line	530
	
l6357:	
;main.c: 530: chrgWaitTime = 40;
	movlw	low(028h)
	movwf	(_chrgWaitTime)
	line	532
	
l6359:	
;main.c: 531: }
;main.c: 532: addTime = 0;
	clrf	(_addTime)
	line	533
;main.c: 533: }
	goto	l6375
	line	534
	
l6361:	
;main.c: 534: else if(power_ad < 1545 && out_ad <chrgMaxAD)
	movlw	06h
	subwf	(_power_ad+1),w	;volatile
	movlw	09h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u5871
	goto	u5870
u5871:
	goto	l6375
u5870:
	
l6363:	
	movf	(_chrgMaxAD),w
	movwf	(??_chrgCtr+0)+0
	clrf	(??_chrgCtr+0)+0+1
	movf	1+(??_chrgCtr+0)+0,w
	subwf	(_out_ad+1),w	;volatile
	skipz
	goto	u5885
	movf	0+(??_chrgCtr+0)+0,w
	subwf	(_out_ad),w	;volatile
u5885:
	skipnc
	goto	u5881
	goto	u5880
u5881:
	goto	l6375
u5880:
	line	536
	
l6365:	
;main.c: 535: {
;main.c: 536: if(++addTime > chrgWaitTime)
	incf	(_addTime),f
	movf	((_addTime)),w
	subwf	(_chrgWaitTime),w
	skipnc
	goto	u5891
	goto	u5890
u5891:
	goto	l6373
u5890:
	line	538
	
l6367:	
;main.c: 537: {
;main.c: 538: if(out_ad < (chrgMaxAD-3))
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
	goto	u5905
	movf	0+(??_chrgCtr+0)+0,w
	subwf	(_out_ad),w	;volatile
u5905:
	skipnc
	goto	u5901
	goto	u5900
u5901:
	goto	l6371
u5900:
	line	540
	
l6369:	
;main.c: 539: {
;main.c: 540: chrgDuty = chrgDuty + 1;
	incf	(_chrgDuty),f
	line	542
	
l6371:	
;main.c: 541: }
;main.c: 542: addTime = 0;
	clrf	(_addTime)
	line	544
	
l6373:	
;main.c: 543: }
;main.c: 544: subTime = 0;
	clrf	(_subTime)
	line	546
	
l6375:	
;main.c: 545: }
;main.c: 546: if(chrgDuty < 1)
	movf	((_chrgDuty)),w
	btfss	status,2
	goto	u5911
	goto	u5910
u5911:
	goto	l6379
u5910:
	line	547
	
l6377:	
;main.c: 547: chrgDuty = 1;
	clrf	(_chrgDuty)
	incf	(_chrgDuty),f
	line	548
	
l6379:	
;main.c: 548: if(chrgDuty > 85)
	movlw	low(056h)
	subwf	(_chrgDuty),w
	skipc
	goto	u5921
	goto	u5920
u5921:
	goto	l6383
u5920:
	line	549
	
l6381:	
;main.c: 549: chrgDuty = 85;
	movlw	low(055h)
	movwf	(_chrgDuty)
	line	550
	
l6383:	
;main.c: 550: chrgInit();
	fcall	_chrgInit
	goto	l1072
	line	559
	
l6385:	
;main.c: 557: else
;main.c: 558: {
;main.c: 559: chrgStop();
	fcall	_chrgStop
	line	560
	
l6387:	
;main.c: 560: chrgFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgFlag)
	line	561
	
l6389:	
;main.c: 561: chrgFullTime = 0;
	clrf	(_chrgFullTime)
	line	562
	
l6391:	
;main.c: 562: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	line	563
	
l6393:	
;main.c: 563: chrgWaitTime = 50;
	movlw	low(032h)
	movwf	(_chrgWaitTime)
	line	564
	
l6395:	
;main.c: 564: protectFlag = 0;
	clrf	(_protectFlag)
	line	565
	
l6397:	
;main.c: 565: chrgDuty = 0;
	clrf	(_chrgDuty)
	line	566
	
l6399:	
;main.c: 566: if(workStep > 0 && workStep < 5 && showBatValue > (batValue + 1))
	movf	((_workStep)),w
	btfsc	status,2
	goto	u5931
	goto	u5930
u5931:
	goto	l1072
u5930:
	
l6401:	
	movlw	low(05h)
	subwf	(_workStep),w
	skipnc
	goto	u5941
	goto	u5940
u5941:
	goto	l1072
u5940:
	
l6403:	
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
	goto	u5955
	movf	(_showBatValue),w
	subwf	0+(??_chrgCtr+0)+0,w
u5955:

	skipnc
	goto	u5951
	goto	u5950
u5951:
	goto	l1072
u5950:
	line	568
	
l6405:	
;main.c: 567: {
;main.c: 568: if(++count5s >= 500)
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
	goto	u5961
	goto	u5960
u5961:
	goto	l1072
u5960:
	line	570
	
l6407:	
;main.c: 569: {
;main.c: 570: count5s = 0;
	clrf	(_count5s)^080h
	clrf	(_count5s+1)^080h
	line	571
	
l6409:	
;main.c: 571: showBatValue = showBatValue - 1;
	movlw	low(0FFh)
	addwf	(_showBatValue),f
	line	575
	
l1072:	
	return
	opt stack 0
GLOBAL	__end_of_chrgCtr
	__end_of_chrgCtr:
	signat	_chrgCtr,89
	global	_chrgInit

;; *************** function _chrgInit *****************
;; Defined at:
;;		line 597 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
	line	597
global __ptext7
__ptext7:	;psect for function _chrgInit
psect	text7
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	597
	global	__size_of_chrgInit
	__size_of_chrgInit	equ	__end_of_chrgInit-_chrgInit
	
_chrgInit:	
;incstack = 0
	opt	stack 3
; Regs used in _chrgInit: [wreg+status,2]
	line	600
	
l5803:	
;main.c: 600: PWMTH = 0x00;
	clrf	(24)	;volatile
	line	601
	
l5805:	
;main.c: 601: PWMTL = 100;
	movlw	low(064h)
	movwf	(23)	;volatile
	line	602
	
l5807:	
;main.c: 602: PWMD0L = chrgDuty;
	movf	(_chrgDuty),w
	movwf	(25)	;volatile
	line	603
	
l5809:	
;main.c: 603: PWMCON1 = 0x40;
	movlw	low(040h)
	movwf	(22)	;volatile
	line	604
	
l5811:	
;main.c: 604: PWMCON2 = 0x00;
	clrf	(29)	;volatile
	line	605
;main.c: 605: PWMCON0 = 0x01;
	movlw	low(01h)
	movwf	(21)	;volatile
	line	606
	
l1110:	
	return
	opt stack 0
GLOBAL	__end_of_chrgInit
	__end_of_chrgInit:
	signat	_chrgInit,89
	global	_checkOutAD

;; *************** function _checkOutAD *****************
;; Defined at:
;;		line 616 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
;;		On exit  : 300/100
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
;;		___lbdiv
;;		_chrgStop
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text8,local,class=CODE,delta=2,merge=1,group=0
	line	616
global __ptext8
__ptext8:	;psect for function _checkOutAD
psect	text8
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	616
	global	__size_of_checkOutAD
	__size_of_checkOutAD	equ	__end_of_checkOutAD-_checkOutAD
	
_checkOutAD:	
;incstack = 0
	opt	stack 3
; Regs used in _checkOutAD: [wreg+status,2+status,0+pclath+cstack]
	line	618
	
l6411:	
;main.c: 618: test_adc = ADC_Sample(6, 5);
	movlw	low(05h)
	movwf	(ADC_Sample@adldo)
	movlw	low(06h)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	619
	
l6413:	
;main.c: 619: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u5971
	goto	u5970
u5971:
	goto	l6417
u5970:
	line	621
	
l6415:	
;main.c: 620: {
;main.c: 621: out_ad = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_out_ad+1)	;volatile
	movf	(_adresult),w	;volatile
	movwf	(_out_ad)	;volatile
	line	623
	
l6417:	
;main.c: 622: }
;main.c: 623: if(chrgFlag && out_ad > (40*3))
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u5981
	goto	u5980
u5981:
	goto	l6425
u5980:
	
l6419:	
	movlw	0
	subwf	(_out_ad+1),w	;volatile
	movlw	079h
	skipnz
	subwf	(_out_ad),w	;volatile
	skipc
	goto	u5991
	goto	u5990
u5991:
	goto	l6425
u5990:
	line	625
	
l6421:	
;main.c: 624: {
;main.c: 625: protectFlag = 1;
	clrf	(_protectFlag)
	incf	(_protectFlag),f
	line	626
	
l6423:	
;main.c: 626: chrgStop();
	fcall	_chrgStop
	line	628
	
l6425:	
;main.c: 627: }
;main.c: 628: if(workStep > 0 && out_ad > 350)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_workStep)),w
	btfsc	status,2
	goto	u6001
	goto	u6000
u6001:
	goto	l6439
u6000:
	
l6427:	
	movlw	01h
	subwf	(_out_ad+1),w	;volatile
	movlw	05Fh
	skipnz
	subwf	(_out_ad),w	;volatile
	skipc
	goto	u6011
	goto	u6010
u6011:
	goto	l6439
u6010:
	line	630
	
l6429:	
;main.c: 629: {
;main.c: 630: if(++count10s > 20)
	movlw	low(015h)
	incf	(_count10s),f
	subwf	((_count10s)),w
	skipc
	goto	u6021
	goto	u6020
u6021:
	goto	l6441
u6020:
	line	632
	
l6431:	
;main.c: 631: {
;main.c: 632: count10s = 0;
	clrf	(_count10s)
	line	633
	
l6433:	
;main.c: 633: overSSTime = 300;
	movlw	02Ch
	movwf	(_overSSTime)
	movlw	01h
	movwf	((_overSSTime))+1
	line	634
	
l6435:	
;main.c: 634: closeTime = 3000;
	movlw	0B8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_closeTime)^080h
	movlw	0Bh
	movwf	((_closeTime)^080h)+1
	line	635
;main.c: 635: motorTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	636
;main.c: 636: checkTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	line	637
;main.c: 637: loadTime = 0;
	clrf	(_loadTime)^080h
	clrf	(_loadTime+1)^080h
	line	638
	
l6437:	
;main.c: 638: RB4 = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(52/8),(52)&7	;volatile
	goto	l6441
	line	643
	
l6439:	
;main.c: 641: else
;main.c: 642: {
;main.c: 643: count10s = 0;
	clrf	(_count10s)
	line	646
	
l6441:	
;main.c: 644: }
;main.c: 646: if(checkTime > 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_checkTime)^080h),w
iorwf	((_checkTime+1)^080h),w
	btfsc	status,2
	goto	u6031
	goto	u6030
u6031:
	goto	l1125
u6030:
	line	648
	
l6443:	
;main.c: 647: {
;main.c: 648: if(--checkTime == 0)
	movlw	01h
	subwf	(_checkTime)^080h,f
	movlw	0
	skipc
	decf	(_checkTime+1)^080h,f
	subwf	(_checkTime+1)^080h,f
	movf	(((_checkTime)^080h)),w
iorwf	(((_checkTime+1)^080h)),w
	btfss	status,2
	goto	u6041
	goto	u6040
u6041:
	goto	l6455
u6040:
	line	650
	
l6445:	
;main.c: 649: {
;main.c: 650: if(loadTime < 100)
	movlw	0
	subwf	(_loadTime+1)^080h,w
	movlw	064h
	skipnz
	subwf	(_loadTime)^080h,w
	skipnc
	goto	u6051
	goto	u6050
u6051:
	goto	l6455
u6050:
	line	653
	
l6447:	
;main.c: 651: {
;main.c: 653: motorTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	654
;main.c: 654: checkTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	line	655
;main.c: 655: loadTime = 0;
	clrf	(_loadTime)^080h
	clrf	(_loadTime+1)^080h
	line	656
	
l6449:	
;main.c: 656: RB4 = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(52/8),(52)&7	;volatile
	line	657
	
l6451:	
;main.c: 657: overSSTime = 240;
	movlw	0F0h
	movwf	(_overSSTime)
	clrf	(_overSSTime+1)
	line	658
	
l6453:	
;main.c: 658: closeTime = 3000;
	movlw	0B8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_closeTime)^080h
	movlw	0Bh
	movwf	((_closeTime)^080h)+1
	line	661
	
l6455:	
;main.c: 659: }
;main.c: 660: }
;main.c: 661: if(out_ad > 23 + (batValue/20))
	movlw	low(014h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(___lbdiv@divisor)
	movf	(_batValue),w
	fcall	___lbdiv
	addlw	low(017h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(??_checkOutAD+0)^080h+0
	movlw	high(017h)
	skipnc
	movlw	(high(017h)+1)&0ffh
	movwf	((??_checkOutAD+0)^080h+0)+1
	movf	(_out_ad+1),w	;volatile
	subwf	1+(??_checkOutAD+0)^080h+0,w
	skipz
	goto	u6065
	movf	(_out_ad),w	;volatile
	subwf	0+(??_checkOutAD+0)^080h+0,w
u6065:
	skipnc
	goto	u6061
	goto	u6060
u6061:
	goto	l1125
u6060:
	line	663
	
l6457:	
;main.c: 662: {
;main.c: 663: loadTime++;
	incf	(_loadTime)^080h,f
	skipnz
	incf	(_loadTime+1)^080h,f
	line	666
	
l1125:	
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
	
l6011:	
	clrf	(___lbdiv@quotient)
	line	10
	
l6013:	
	movf	((___lbdiv@divisor)),w
	btfsc	status,2
	goto	u5281
	goto	u5280
u5281:
	goto	l6031
u5280:
	line	11
	
l6015:	
	clrf	(___lbdiv@counter)
	incf	(___lbdiv@counter),f
	line	12
	goto	l6019
	
l2633:	
	line	13
	clrc
	rlf	(___lbdiv@divisor),f
	line	14
	
l6017:	
	incf	(___lbdiv@counter),f
	line	12
	
l6019:	
	btfss	(___lbdiv@divisor),(7)&7
	goto	u5291
	goto	u5290
u5291:
	goto	l2633
u5290:
	line	16
	
l2635:	
	line	17
	clrc
	rlf	(___lbdiv@quotient),f
	line	18
	
l6021:	
	movf	(___lbdiv@divisor),w
	subwf	(___lbdiv@dividend),w
	skipc
	goto	u5301
	goto	u5300
u5301:
	goto	l6027
u5300:
	line	19
	
l6023:	
	movf	(___lbdiv@divisor),w
	subwf	(___lbdiv@dividend),f
	line	20
	
l6025:	
	bsf	(___lbdiv@quotient)+(0/8),(0)&7
	line	22
	
l6027:	
	clrc
	rrf	(___lbdiv@divisor),f
	line	23
	
l6029:	
	decfsz	(___lbdiv@counter),f
	goto	u5311
	goto	u5310
u5311:
	goto	l2635
u5310:
	line	25
	
l6031:	
	movf	(___lbdiv@quotient),w
	line	26
	
l2638:	
	return
	opt stack 0
GLOBAL	__end_of___lbdiv
	__end_of___lbdiv:
	signat	___lbdiv,8313
	global	_checkBatAD

;; *************** function _checkBatAD *****************
;; Defined at:
;;		line 668 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	668
global __ptext10
__ptext10:	;psect for function _checkBatAD
psect	text10
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	668
	global	__size_of_checkBatAD
	__size_of_checkBatAD	equ	__end_of_checkBatAD-_checkBatAD
	
_checkBatAD:	
;incstack = 0
	opt	stack 3
; Regs used in _checkBatAD: [wreg+status,2+status,0+pclath+cstack]
	line	670
	
l6459:	
;main.c: 670: test_adc = ADC_Sample(15, 5);
	movlw	low(05h)
	movwf	(ADC_Sample@adldo)
	movlw	low(0Fh)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	671
	
l6461:	
;main.c: 671: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u6071
	goto	u6070
u6071:
	goto	l6465
u6070:
	line	673
	
l6463:	
;main.c: 672: {
;main.c: 673: power_ad = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_power_ad+1)	;volatile
	movf	(_adresult),w	;volatile
	movwf	(_power_ad)	;volatile
	line	675
	
l6465:	
;main.c: 674: }
;main.c: 675: if(chrgFlag && power_ad > 1676)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u6081
	goto	u6080
u6081:
	goto	l6473
u6080:
	
l6467:	
	movlw	06h
	subwf	(_power_ad+1),w	;volatile
	movlw	08Dh
	skipnz
	subwf	(_power_ad),w	;volatile
	skipc
	goto	u6091
	goto	u6090
u6091:
	goto	l6473
u6090:
	line	677
	
l6469:	
;main.c: 676: {
;main.c: 677: protectFlag = 1;
	clrf	(_protectFlag)
	incf	(_protectFlag),f
	line	678
	
l6471:	
;main.c: 678: chrgStop();
	fcall	_chrgStop
	line	681
	
l6473:	
;main.c: 679: }
;main.c: 681: if(power_ad < 1024 && chrgFlag == 0)
	movlw	04h
	subwf	(_power_ad+1),w	;volatile
	movlw	0
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u6101
	goto	u6100
u6101:
	goto	l6499
u6100:
	
l6475:	
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u6111
	goto	u6110
u6111:
	goto	l6499
u6110:
	line	684
	
l6477:	
;main.c: 682: {
;main.c: 684: if(++closeCount >= 1000)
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
	goto	u6121
	goto	u6120
u6121:
	goto	l6501
u6120:
	line	686
	
l6479:	
;main.c: 685: {
;main.c: 686: closeCount = 0;
	clrf	(_closeCount)^080h
	clrf	(_closeCount+1)^080h
	line	687
	
l6481:	
;main.c: 687: if(workStep > 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_workStep)),w
	btfsc	status,2
	goto	u6131
	goto	u6130
u6131:
	goto	l6497
u6130:
	line	689
	
l6483:	
;main.c: 688: {
;main.c: 689: showBatValue = 0;
	clrf	(_showBatValue)
	line	690
	
l6485:	
;main.c: 690: pwmStop();
	fcall	_pwmStop
	line	691
	
l6487:	
;main.c: 691: motorTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	692
	
l6489:	
;main.c: 692: checkTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	line	693
	
l6491:	
;main.c: 693: loadTime = 0;
	clrf	(_loadTime)^080h
	clrf	(_loadTime+1)^080h
	line	694
	
l6493:	
;main.c: 694: overSSTime = 180;
	movlw	0B4h
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_overSSTime)
	clrf	(_overSSTime+1)
	line	695
	
l6495:	
;main.c: 695: closeTime = 200;
	movlw	0C8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_closeTime)^080h
	clrf	(_closeTime+1)^080h
	line	696
	
l6497:	
;main.c: 696: lowBatLock = 1;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_lowBatLock)
	incf	(_lowBatLock),f
	line	697
;main.c: 697: }
	goto	l6501
	line	706
	
l6499:	
;main.c: 704: else
;main.c: 705: {
;main.c: 706: closeCount = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_closeCount)^080h
	clrf	(_closeCount+1)^080h
	line	708
	
l6501:	
;main.c: 707: }
;main.c: 708: if(power_ad < 1118)
	movlw	04h
	subwf	(_power_ad+1),w	;volatile
	movlw	05Eh
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u6141
	goto	u6140
u6141:
	goto	l6515
u6140:
	line	710
	
l6503:	
;main.c: 709: {
;main.c: 710: batValue = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_batValue)
	line	711
	
l6505:	
;main.c: 711: if(firstTime == 0 && chrgFlag == 0 && showBatValue == 0 && workStep == 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstTime)^080h),w
iorwf	((_firstTime+1)^080h),w
	btfss	status,2
	goto	u6151
	goto	u6150
u6151:
	goto	l6525
u6150:
	
l6507:	
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u6161
	goto	u6160
u6161:
	goto	l6525
u6160:
	
l6509:	
	movf	((_showBatValue)),w
	btfss	status,2
	goto	u6171
	goto	u6170
u6171:
	goto	l6525
u6170:
	
l6511:	
	movf	((_workStep)),w
	btfss	status,2
	goto	u6181
	goto	u6180
u6181:
	goto	l6525
u6180:
	line	713
	
l6513:	
;main.c: 712: {
;main.c: 713: lowBatLock = 1;
	clrf	(_lowBatLock)
	incf	(_lowBatLock),f
	goto	l6525
	line	718
	
l6515:	
;main.c: 716: else
;main.c: 717: {
;main.c: 718: if(power_ad >= 1366)
	movlw	05h
	subwf	(_power_ad+1),w	;volatile
	movlw	056h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipc
	goto	u6191
	goto	u6190
u6191:
	goto	l6519
u6190:
	line	721
	
l6517:	
;main.c: 719: {
;main.c: 721: batValue = ((power_ad - 1366) /2) + 16;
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
	line	722
;main.c: 722: }
	goto	l6521
	line	725
	
l6519:	
;main.c: 723: else
;main.c: 724: {
;main.c: 725: batValue = (power_ad - 1118) / 16;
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
u6205:
	clrc
	rrf	(??_checkBatAD+0)^080h+1,f
	rrf	(??_checkBatAD+0)^080h+0,f
	addlw	-1
	skipz
	goto	u6205
	movf	0+(??_checkBatAD+0)^080h+0,w
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_batValue)
	line	727
	
l6521:	
;main.c: 726: }
;main.c: 727: if(batValue > 100)
	movlw	low(065h)
	subwf	(_batValue),w
	skipc
	goto	u6211
	goto	u6210
u6211:
	goto	l6525
u6210:
	line	728
	
l6523:	
;main.c: 728: batValue = 100;
	movlw	low(064h)
	movwf	(_batValue)
	line	731
	
l6525:	
;main.c: 730: }
;main.c: 731: test_adc = ADC_Sample(7, 5);
	movlw	low(05h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(ADC_Sample@adldo)
	movlw	low(07h)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	732
	
l6527:	
;main.c: 732: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u6221
	goto	u6220
u6221:
	goto	l1141
u6220:
	line	734
	
l6529:	
;main.c: 733: {
;main.c: 734: power_half_ad = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_power_half_ad+1)	;volatile
	movf	(_adresult),w	;volatile
	movwf	(_power_half_ad)	;volatile
	line	735
	
l1141:	
	line	736
;main.c: 735: }
;main.c: 736: if(power_half_ad > 100)
	movlw	0
	subwf	(_power_half_ad+1),w	;volatile
	movlw	065h
	skipnz
	subwf	(_power_half_ad),w	;volatile
	skipc
	goto	u6231
	goto	u6230
u6231:
	goto	l1148
u6230:
	line	739
	
l6531:	
;main.c: 737: {
;main.c: 739: if(power_half_ad > 800 || (power_ad - power_half_ad) > 800)
	movlw	03h
	subwf	(_power_half_ad+1),w	;volatile
	movlw	021h
	skipnz
	subwf	(_power_half_ad),w	;volatile
	skipnc
	goto	u6241
	goto	u6240
u6241:
	goto	l6535
u6240:
	
l6533:	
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
	goto	u6251
	goto	u6250
u6251:
	goto	l6541
u6250:
	line	742
	
l6535:	
;main.c: 740: {
;main.c: 742: if(++countHalfFull > 200)
	movlw	low(0C9h)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_countHalfFull),f
	subwf	((_countHalfFull)),w
	skipc
	goto	u6261
	goto	u6260
u6261:
	goto	l1148
u6260:
	line	744
	
l6537:	
;main.c: 743: {
;main.c: 744: protectFlag = 2;
	movlw	low(02h)
	movwf	(_protectFlag)
	line	745
	
l6539:	
;main.c: 745: chrgStop();
	fcall	_chrgStop
	goto	l1148
	line	750
	
l6541:	
;main.c: 748: else
;main.c: 749: {
;main.c: 750: countHalfFull = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_countHalfFull)
	line	753
	
l1148:	
	return
	opt stack 0
GLOBAL	__end_of_checkBatAD
	__end_of_checkBatAD:
	signat	_checkBatAD,89
	global	_pwmStop

;; *************** function _pwmStop *****************
;; Defined at:
;;		line 590 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
	line	590
global __ptext11
__ptext11:	;psect for function _pwmStop
psect	text11
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	590
	global	__size_of_pwmStop
	__size_of_pwmStop	equ	__end_of_pwmStop-_pwmStop
	
_pwmStop:	
;incstack = 0
	opt	stack 3
; Regs used in _pwmStop: [status,2]
	line	592
	
l5813:	
;main.c: 592: PWMD3L = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(156)^080h	;volatile
	line	593
	
l5815:	
;main.c: 593: PWMCON0 &= 0xF7;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(21)+(3/8),(3)&7	;volatile
	line	594
	
l5817:	
;main.c: 594: PORTA &= 0xF7;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(134)^080h+(3/8),(3)&7	;volatile
	line	595
	
l1107:	
	return
	opt stack 0
GLOBAL	__end_of_pwmStop
	__end_of_pwmStop:
	signat	_pwmStop,89
	global	_chrgStop

;; *************** function _chrgStop *****************
;; Defined at:
;;		line 608 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
	line	608
global __ptext12
__ptext12:	;psect for function _chrgStop
psect	text12
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	608
	global	__size_of_chrgStop
	__size_of_chrgStop	equ	__end_of_chrgStop-_chrgStop
	
_chrgStop:	
;incstack = 0
	opt	stack 3
; Regs used in _chrgStop: [status,2]
	line	610
	
l5797:	
;main.c: 610: PWMD0L = 0;
	clrf	(25)	;volatile
	line	611
	
l5799:	
;main.c: 611: PWMCON0 &= 0xFE;
	bcf	(21)+(0/8),(0)&7	;volatile
	line	612
	
l5801:	
;main.c: 612: PORTA &= 0xDF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(134)^080h+(5/8),(5)&7	;volatile
	line	613
	
l1113:	
	return
	opt stack 0
GLOBAL	__end_of_chrgStop
	__end_of_chrgStop:
	signat	_chrgStop,89
	global	_ADC_Sample

;; *************** function _ADC_Sample *****************
;; Defined at:
;;		line 369 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
	line	369
global __ptext13
__ptext13:	;psect for function _ADC_Sample
psect	text13
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	369
	global	__size_of_ADC_Sample
	__size_of_ADC_Sample	equ	__end_of_ADC_Sample-_ADC_Sample
	
_ADC_Sample:	
;incstack = 0
	opt	stack 3
; Regs used in _ADC_Sample: [wreg+status,2+status,0]
;ADC_Sample@adch stored from wreg
	movwf	(ADC_Sample@adch)
	line	371
	
l5725:	
;main.c: 371: volatile unsigned long adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	372
	
l5727:	
;main.c: 372: volatile unsigned int admin = 0, admax = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	373
;main.c: 373: volatile unsigned int ad_temp = 0;
	clrf	(ADC_Sample@ad_temp)	;volatile
	clrf	(ADC_Sample@ad_temp+1)	;volatile
	line	375
	
l5729:	
;main.c: 375: if ((!LDO_EN) && (adldo & 0x04) )
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1202/8)^080h,(1202)&7	;volatile
	goto	u4801
	goto	u4800
u4801:
	goto	l5735
u4800:
	
l5731:	
	bcf	status, 5	;RP0=0, select bank0
	btfss	(ADC_Sample@adldo),(2)&7
	goto	u4811
	goto	u4810
u4811:
	goto	l5735
u4810:
	line	378
	
l5733:	
;main.c: 376: {
;main.c: 378: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	line	379
;main.c: 379: _delay((unsigned long)((100)*(8000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	66
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
movwf	((??_ADC_Sample+0)+0),f
	u6737:
decfsz	(??_ADC_Sample+0)+0,f
	goto	u6737
opt asmopt_pop

	line	380
;main.c: 380: }
	goto	l5737
	line	382
	
l5735:	
;main.c: 381: else
;main.c: 382: ADCON1 = adldo;
	bcf	status, 5	;RP0=0, select bank0
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	line	384
	
l5737:	
;main.c: 384: if(adch & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(ADC_Sample@adch),(4)&7
	goto	u4821
	goto	u4820
u4821:
	goto	l5743
u4820:
	line	386
	
l5739:	
;main.c: 385: {
;main.c: 386: CHS4 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1206/8)^080h,(1206)&7	;volatile
	line	387
	
l5741:	
;main.c: 387: adch &= 0x0f;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(ADC_Sample@adch),f
	line	389
	
l5743:	
	line	390
	
l5745:	
;main.c: 390: for (i = 0; i < 10; i++)
	clrf	(ADC_Sample@i)
	line	392
	
l5751:	
;main.c: 391: {
;main.c: 392: ADCON0 = (unsigned char)(0X41 | (adch << 2));
	movf	(ADC_Sample@adch),w
	movwf	(??_ADC_Sample+0)+0
	movlw	(02h)-1
u4835:
	clrc
	rlf	(??_ADC_Sample+0)+0,f
	addlw	-1
	skipz
	goto	u4835
	clrc
	rlf	(??_ADC_Sample+0)+0,w
	iorlw	041h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	393
# 393 "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
nop ;# 
	line	394
# 394 "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
nop ;# 
	line	395
# 395 "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
nop ;# 
	line	396
# 396 "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
nop ;# 
psect	text13
	line	397
	
l5753:	
;main.c: 397: GODONE = 1;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bsf	(1193/8)^080h,(1193)&7	;volatile
	line	399
	
l5755:	
;main.c: 399: unsigned char j = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(ADC_Sample@j)
	line	400
;main.c: 400: while (GODONE)
	goto	l1055
	
l1056:	
	line	402
;main.c: 401: {
;main.c: 402: _delay((unsigned long)((2)*(8000000/4000000.0)));
		opt asmopt_push
	opt asmopt_off
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	opt asmopt_pop

	line	404
;main.c: 404: if (0 == (--j))
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	decfsz	(ADC_Sample@j),f
	goto	u4841
	goto	u4840
u4841:
	goto	l1055
u4840:
	line	405
	
l5757:	
;main.c: 405: return 0;
	movlw	low(0)
	goto	l1058
	line	406
	
l1055:	
	line	400
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1193/8)^080h,(1193)&7	;volatile
	goto	u4851
	goto	u4850
u4851:
	goto	l1056
u4850:
	line	408
	
l5761:	
;main.c: 406: }
;main.c: 408: ad_temp = (unsigned int)((ADRESH << 4) + (ADRESL >> 4));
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
	
l5763:	
	bsf	status, 5	;RP0=1, select bank1
	swapf	(152)^080h,w	;volatile
	andlw	(0ffh shr 4) & 0ffh
	bcf	status, 5	;RP0=0, select bank0
	addwf	(ADC_Sample@ad_temp),f	;volatile
	skipnc
	incf	(ADC_Sample@ad_temp+1),f	;volatile
	line	410
	
l5765:	
;main.c: 410: if (0 == admax)
	movf	((ADC_Sample@admax)),w	;volatile
iorwf	((ADC_Sample@admax+1)),w	;volatile
	btfss	status,2
	goto	u4861
	goto	u4860
u4861:
	goto	l5769
u4860:
	line	412
	
l5767:	
;main.c: 411: {
;main.c: 412: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	line	413
;main.c: 413: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	414
;main.c: 414: }
	goto	l1061
	line	415
	
l5769:	
;main.c: 415: else if (ad_temp > admax)
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	subwf	(ADC_Sample@admax+1),w	;volatile
	skipz
	goto	u4875
	movf	(ADC_Sample@ad_temp),w	;volatile
	subwf	(ADC_Sample@admax),w	;volatile
u4875:
	skipnc
	goto	u4871
	goto	u4870
u4871:
	goto	l5773
u4870:
	line	416
	
l5771:	
;main.c: 416: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	goto	l1061
	line	417
	
l5773:	
;main.c: 417: else if (ad_temp < admin)
	movf	(ADC_Sample@admin+1),w	;volatile
	subwf	(ADC_Sample@ad_temp+1),w	;volatile
	skipz
	goto	u4885
	movf	(ADC_Sample@admin),w	;volatile
	subwf	(ADC_Sample@ad_temp),w	;volatile
u4885:
	skipnc
	goto	u4881
	goto	u4880
u4881:
	goto	l1061
u4880:
	line	418
	
l5775:	
;main.c: 418: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	420
	
l1061:	
;main.c: 420: adsum += ad_temp;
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
	goto	u4891
	addwf	(ADC_Sample@adsum+1),f	;volatile
u4891:
	movf	2+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u4892
	addwf	(ADC_Sample@adsum+2),f	;volatile
u4892:
	movf	3+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u4893
	addwf	(ADC_Sample@adsum+3),f	;volatile
u4893:

	line	390
	
l5777:	
	incf	(ADC_Sample@i),f
	
l5779:	
	movlw	low(0Ah)
	subwf	(ADC_Sample@i),w
	skipc
	goto	u4901
	goto	u4900
u4901:
	goto	l5751
u4900:
	line	422
	
l5781:	
;main.c: 421: }
;main.c: 422: adsum -= admax;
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

	line	423
;main.c: 423: if (adsum >= admin)
	movf	(ADC_Sample@admin),w	;volatile
	movwf	((??_ADC_Sample+0)+0)
	movf	(ADC_Sample@admin+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	clrf	((??_ADC_Sample+0)+0+2)
	clrf	((??_ADC_Sample+0)+0+3)
	movf	3+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+3),w	;volatile
	skipz
	goto	u4925
	movf	2+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+2),w	;volatile
	skipz
	goto	u4925
	movf	1+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+1),w	;volatile
	skipz
	goto	u4925
	movf	0+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum),w	;volatile
u4925:
	skipc
	goto	u4921
	goto	u4920
u4921:
	goto	l1065
u4920:
	line	424
	
l5783:	
;main.c: 424: adsum -= admin;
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
	goto	u4935
	goto	u4936
u4935:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u4936:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u4937
	goto	u4938
u4937:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u4938:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u4939
	goto	u4930
u4939:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u4930:

	goto	l5785
	line	425
	
l1065:	
	line	426
;main.c: 425: else
;main.c: 426: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	428
	
l5785:	
;main.c: 428: adresult = adsum >> 3;
	movf	(ADC_Sample@adsum),w	;volatile
	movwf	(??_ADC_Sample+0)+0
	movf	(ADC_Sample@adsum+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	movf	(ADC_Sample@adsum+2),w	;volatile
	movwf	((??_ADC_Sample+0)+0+2)
	movf	(ADC_Sample@adsum+3),w	;volatile
	movwf	((??_ADC_Sample+0)+0+3)
	movlw	03h
u4945:
	clrc
	rrf	(??_ADC_Sample+0)+3,f
	rrf	(??_ADC_Sample+0)+2,f
	rrf	(??_ADC_Sample+0)+1,f
	rrf	(??_ADC_Sample+0)+0,f
u4940:
	addlw	-1
	skipz
	goto	u4945
	movf	1+(??_ADC_Sample+0)+0,w
	movwf	(_adresult+1)	;volatile
	movf	0+(??_ADC_Sample+0)+0,w
	movwf	(_adresult)	;volatile
	line	430
	
l5787:	
;main.c: 430: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	431
	
l5789:	
;main.c: 431: admin = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	line	432
	
l5791:	
;main.c: 432: admax = 0;
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	433
	
l5793:	
;main.c: 433: return 0xA5;
	movlw	low(0A5h)
	line	435
	
l1058:	
	return
	opt stack 0
GLOBAL	__end_of_ADC_Sample
	__end_of_ADC_Sample:
	signat	_ADC_Sample,8313
	global	_WorkSleep

;; *************** function _WorkSleep *****************
;; Defined at:
;;		line 287 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
	line	287
global __ptext14
__ptext14:	;psect for function _WorkSleep
psect	text14
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	287
	global	__size_of_WorkSleep
	__size_of_WorkSleep	equ	__end_of_WorkSleep-_WorkSleep
	
_WorkSleep:	
;incstack = 0
	opt	stack 1
; Regs used in _WorkSleep: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	292
	
l6219:	
;main.c: 290: static unsigned char time;
;main.c: 292: if(B_OnOff)time = 0;
	btfss	(_B_OnOff/8),(_B_OnOff)&7	;volatile
	goto	u5651
	goto	u5650
u5651:
	goto	l6223
u5650:
	
l6221:	
	clrf	(WorkSleep@time)
	line	294
	
l6223:	
;main.c: 294: if(++time >= 125)
	movlw	low(07Dh)
	incf	(WorkSleep@time),f
	subwf	((WorkSleep@time)),w
	skipc
	goto	u5661
	goto	u5660
u5661:
	goto	l1047
u5660:
	line	296
	
l6225:	
;main.c: 295: {
;main.c: 296: time = 0;
	clrf	(WorkSleep@time)
	line	297
;main.c: 297: INTCON = 0;
	clrf	(11)	;volatile
	line	298
;main.c: 298: PIE1 = 0;
	clrf	(14)	;volatile
	line	299
;main.c: 299: PIE2 = 0;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(272)^0100h	;volatile
	line	300
;main.c: 300: PIR1 = 0;
	bcf	status, 6	;RP1=0, select bank0
	clrf	(13)	;volatile
	line	301
;main.c: 301: PIR2 = 0;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(271)^0100h	;volatile
	line	302
;main.c: 302: T2CON = 0;
	bcf	status, 6	;RP1=0, select bank0
	clrf	(19)	;volatile
	line	303
;main.c: 303: ADCON1 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(150)^080h	;volatile
	line	306
;main.c: 306: ADCON0 = 0;
	clrf	(149)^080h	;volatile
	line	309
	
l6227:	
;main.c: 309: TRISA = 0xC0;
	movlw	low(0C0h)
	movwf	(133)^080h	;volatile
	line	310
	
l6229:	
;main.c: 310: PORTA = 0;
	clrf	(134)^080h	;volatile
	line	311
;main.c: 311: TRISB = 0xA0;
	movlw	low(0A0h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	312
	
l6231:	
;main.c: 312: PORTB = 0;
	clrf	(6)	;volatile
	line	313
	
l6233:	
;main.c: 313: WPUB = 0x00;
	clrf	(8)	;volatile
	line	314
;main.c: 314: TRISC = 0x01;
	movlw	low(01h)
	bsf	status, 6	;RP1=1, select bank2
	movwf	(261)^0100h	;volatile
	line	315
	
l6235:	
;main.c: 315: PORTC = 0;
	clrf	(262)^0100h	;volatile
	line	316
	
l6237:	
;main.c: 316: WPUC = 0x00;
	clrf	(264)^0100h	;volatile
	line	318
	
l6239:	
;main.c: 318: RBIF = 0;
	bcf	(88/8),(88)&7	;volatile
	line	319
	
l6241:	
;main.c: 319: RBIE = 1;
	bsf	(91/8),(91)&7	;volatile
	line	320
	
l6243:	
;main.c: 320: IOCB5= 1;
	bcf	status, 6	;RP1=0, select bank0
	bsf	(77/8),(77)&7	;volatile
	line	321
;main.c: 321: PORTB;
	movf	(6),w	;volatile
	line	334
	
l6245:	
;main.c: 334: SystemEnterSleep();
	fcall	_SystemEnterSleep
	line	335
	
l6247:	
;main.c: 335: if(RAIF)
	btfss	(107/8),(107)&7	;volatile
	goto	u5671
	goto	u5670
u5671:
	goto	l6253
u5670:
	line	337
	
l6249:	
;main.c: 336: {
;main.c: 337: RAIF = 0;
	bcf	(107/8),(107)&7	;volatile
	line	338
	
l6251:	
;main.c: 338: PORTA;
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w	;volatile
	line	341
	
l6253:	
;main.c: 339: }
;main.c: 341: Refurbish_Sfr();
	fcall	_Refurbish_Sfr
	line	342
	
l6255:	
;main.c: 342: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	343
	
l6257:	
;main.c: 343: ADON = 1;
	bsf	(1192/8)^080h,(1192)&7	;volatile
	line	344
	
l6259:	
;main.c: 344: ADCON1 = 0x00;
	clrf	(150)^080h	;volatile
	line	345
	
l6261:	
;main.c: 345: WPUC = 0x01;
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	movwf	(264)^0100h	;volatile
	line	348
	
l1047:	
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
	
l5639:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text15
	
l2354:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text15
	
l5641:	
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	clrf	(129)^080h	;volatile
	
l5643:	
	movlw	low(07h)
	bcf	status, 5	;RP0=0, select bank0
	iorwf	(1),f	;volatile
	
l5645:	
	bsf	(1)+(3/8),(3)&7	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text15
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\TouchKeyConst.h"
	line	5
	
l5647:	
	movlw	low(0Ah)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(1)	;volatile
	file	"D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
	line	1
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
clrwdt ;# 
psect	text15
	
l5649:	
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	clrf	(273)^0100h	;volatile
	
l5651:	
	clrf	(275)^0100h	;volatile
	
l5653:	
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
	
l5655:	
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	
l5657:	
	movlw	low(079h)
	bsf	status, 6	;RP1=1, select bank2
	movwf	(275)^0100h	;volatile
	
l5659:	
	fcall	_ClearResSum
	
l5661:	
	bsf	(_b_ksleep/8),(_b_ksleep)&7	;volatile
	
l5663:	
	fcall	_GetTouchKeyValue
	
l5665:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(SystemEnterSleep@91)
	
l5667:	
	clrf	(SystemEnterSleep@92)
	incf	(SystemEnterSleep@92),f
	clrf	(SystemEnterSleep@92+1)
	
l5669:	
	btfsc	(88/8),(88)&7	;volatile
	goto	u4711
	goto	u4710
u4711:
	goto	l5675
u4710:
	
l5671:	
	btfsc	(89/8),(89)&7	;volatile
	goto	u4721
	goto	u4720
u4721:
	goto	l5675
u4720:
	
l5673:	
	btfss	(107/8),(107)&7	;volatile
	goto	u4731
	goto	u4730
u4731:
	goto	l5687
u4730:
	
l5675:	
	fcall	_ClearResSum
	
l5677:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyCounter)
	
l5679:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l5681:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	goto	l2358
	
l5687:	
	movf	(SystemEnterSleep@92),w
	andlw	07h
	btfsc	status,2
	goto	u4741
	goto	u4740
u4741:
	goto	l5721
u4740:
	
l5689:	
	clrc
	rlf	(SystemEnterSleep@91),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	movf	indf,w
	movwf	(SystemEnterSleep@93)
	incf	fsr0,f
	movf	indf,w
	movwf	(SystemEnterSleep@93+1)
	movf	((SystemEnterSleep@93+1)),w
	movwf	(SystemEnterSleep@94+1)
	movf	((SystemEnterSleep@93)),w
	movwf	(SystemEnterSleep@94)
	
l5691:	
	movf	((SystemEnterSleep@93)),w
iorwf	((SystemEnterSleep@93+1)),w
	btfsc	status,2
	goto	u4751
	goto	u4750
u4751:
	goto	l5721
u4750:
	
l5693:	
	movf	(SystemEnterSleep@91),w
	addlw	low((((_Table_KeyDown)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	addwf	(SystemEnterSleep@94),f
	skipnc
	incf	(SystemEnterSleep@94+1),f
	
l5695:	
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
	goto	u4765
	movf	(SystemEnterSleep@94),w
	subwf	0+(??_SystemEnterSleep+0)+0,w
u4765:
	skipc
	goto	u4761
	goto	u4760
u4761:
	goto	l5719
u4760:
	
l5697:	
	clrf	(SystemEnterSleep@91)
	
l5699:	
	clrf	(SystemEnterSleep@92)
	incf	(SystemEnterSleep@92),f
	clrf	(SystemEnterSleep@92+1)
	
l5701:	
	movf	(SystemEnterSleep@92),w
	andlw	07h
	btfss	status,2
	goto	u4771
	goto	u4770
u4771:
	goto	l5705
u4770:
	
l5703:	
	movf	(SystemEnterSleep@91),w
	fcall	_KeyClearOne
	
l5705:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(SystemEnterSleep@92),f
	rlf	(SystemEnterSleep@92+1),f
	
l5707:	
	movlw	low(02h)
	incf	(SystemEnterSleep@91),f
	subwf	((SystemEnterSleep@91)),w
	skipc
	goto	u4781
	goto	u4780
u4781:
	goto	l5701
u4780:
	goto	l5675
	
l5719:	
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
	
l5721:	
	clrc
	rlf	(SystemEnterSleep@92),f
	rlf	(SystemEnterSleep@92+1),f
	
l5723:	
	movlw	low(02h)
	incf	(SystemEnterSleep@91),f
	subwf	((SystemEnterSleep@91)),w
	skipc
	goto	u4791
	goto	u4790
u4791:
	goto	l5687
u4790:
	goto	l2354
	
l2358:	
	return
	opt stack 0
GLOBAL	__end_of_SystemEnterSleep
	__end_of_SystemEnterSleep:
	signat	_SystemEnterSleep,89
	global	_Refurbish_Sfr

;; *************** function _Refurbish_Sfr *****************
;; Defined at:
;;		line 129 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	129
global __ptext16
__ptext16:	;psect for function _Refurbish_Sfr
psect	text16
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	129
	global	__size_of_Refurbish_Sfr
	__size_of_Refurbish_Sfr	equ	__end_of_Refurbish_Sfr-_Refurbish_Sfr
	
_Refurbish_Sfr:	
;incstack = 0
	opt	stack 3
; Regs used in _Refurbish_Sfr: [wreg+status,2+status,0]
	line	132
	
l5633:	
;main.c: 132: PIE1 = 2;
	movlw	low(02h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(14)	;volatile
	line	133
;main.c: 133: PR2 = 250;
	movlw	low(0FAh)
	movwf	(17)	;volatile
	line	134
;main.c: 134: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	135
	
l5635:	
;main.c: 135: if (4 != T2CON)
		movlw	4
	xorwf	((19)),w	;volatile
	btfsc	status,2
	goto	u4701
	goto	u4700
u4701:
	goto	l1005
u4700:
	line	136
	
l5637:	
;main.c: 136: T2CON = 4;
	movlw	low(04h)
	movwf	(19)	;volatile
	line	137
	
l1005:	
	return
	opt stack 0
GLOBAL	__end_of_Refurbish_Sfr
	__end_of_Refurbish_Sfr:
	signat	_Refurbish_Sfr,89
	global	_KeyServer

;; *************** function _KeyServer *****************
;; Defined at:
;;		line 143 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
	line	143
global __ptext17
__ptext17:	;psect for function _KeyServer
psect	text17
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	143
	global	__size_of_KeyServer
	__size_of_KeyServer	equ	__end_of_KeyServer-_KeyServer
	
_KeyServer:	
;incstack = 0
	opt	stack 3
; Regs used in _KeyServer: [wreg+status,2+status,0+pclath+cstack]
	line	146
	
l6119:	
;main.c: 145: static unsigned char KeyOldFlag = 0;
;main.c: 146: if (KeyFlag[0])
	movf	((_KeyFlag)),w	;volatile
	btfsc	status,2
	goto	u5431
	goto	u5430
u5431:
	goto	l6217
u5430:
	line	148
	
l6121:	
;main.c: 147: {
;main.c: 148: if (KeyFlag[0] != KeyOldFlag)
	movf	(_KeyFlag),w	;volatile
	xorwf	(KeyServer@KeyOldFlag),w
	skipnz
	goto	u5441
	goto	u5440
u5441:
	goto	l6191
u5440:
	line	151
	
l6123:	
;main.c: 149: {
;main.c: 151: KeyOldFlag ^= KeyFlag[0];
	movf	(_KeyFlag),w	;volatile
	xorwf	(KeyServer@KeyOldFlag),f
	line	152
	
l6125:	
;main.c: 152: if ((KeyOldFlag & 0x2) && (KeyFlag[0] & 0x2) && firstLock == 0 && lowBatLock == 0 && closeTime > 0)
	btfss	(KeyServer@KeyOldFlag),(1)&7
	goto	u5451
	goto	u5450
u5451:
	goto	l6147
u5450:
	
l6127:	
	btfss	(_KeyFlag),(1)&7	;volatile
	goto	u5461
	goto	u5460
u5461:
	goto	l6147
u5460:
	
l6129:	
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstLock)^080h),w
	btfss	status,2
	goto	u5471
	goto	u5470
u5471:
	goto	l6147
u5470:
	
l6131:	
	bcf	status, 5	;RP0=0, select bank0
	movf	((_lowBatLock)),w
	btfss	status,2
	goto	u5481
	goto	u5480
u5481:
	goto	l6147
u5480:
	
l6133:	
	bsf	status, 5	;RP0=1, select bank1
	movf	((_closeTime)^080h),w
iorwf	((_closeTime+1)^080h),w
	btfsc	status,2
	goto	u5491
	goto	u5490
u5491:
	goto	l6147
u5490:
	line	155
	
l6135:	
;main.c: 153: {
;main.c: 155: if(++workStep > 5)
	movlw	low(06h)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_workStep),f
	subwf	((_workStep)),w
	skipc
	goto	u5501
	goto	u5500
u5501:
	goto	l6139
u5500:
	line	157
	
l6137:	
;main.c: 156: {
;main.c: 157: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	line	159
	
l6139:	
;main.c: 158: }
;main.c: 159: closeTime = 3000;
	movlw	0B8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_closeTime)^080h
	movlw	0Bh
	movwf	((_closeTime)^080h)+1
	line	160
	
l6141:	
;main.c: 160: motorTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	161
	
l6143:	
;main.c: 161: checkTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	line	162
	
l6145:	
;main.c: 162: loadTime = 0;
	clrf	(_loadTime)^080h
	clrf	(_loadTime+1)^080h
	line	164
	
l6147:	
;main.c: 163: }
;main.c: 164: if ((KeyOldFlag & 0x1) && (KeyFlag[0] & 0x1) && firstLock == 0)
	bcf	status, 5	;RP0=0, select bank0
	btfss	(KeyServer@KeyOldFlag),(0)&7
	goto	u5511
	goto	u5510
u5511:
	goto	l6189
u5510:
	
l6149:	
	btfss	(_KeyFlag),(0)&7	;volatile
	goto	u5521
	goto	u5520
u5521:
	goto	l6189
u5520:
	
l6151:	
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstLock)^080h),w
	btfss	status,2
	goto	u5531
	goto	u5530
u5531:
	goto	l6189
u5530:
	line	167
	
l6153:	
;main.c: 165: {
;main.c: 167: if(workStep > 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_workStep)),w
	btfsc	status,2
	goto	u5541
	goto	u5540
u5541:
	goto	l6189
u5540:
	line	169
	
l6155:	
;main.c: 168: {
;main.c: 169: if(motorTime > 0)
	movf	((_motorTime)),w
iorwf	((_motorTime+1)),w
	btfsc	status,2
	goto	u5551
	goto	u5550
u5551:
	goto	l6159
u5550:
	line	171
	
l6157:	
;main.c: 170: {
;main.c: 171: motorTime = 0;
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	172
;main.c: 172: checkTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	line	173
;main.c: 173: loadTime = 0;
	clrf	(_loadTime)^080h
	clrf	(_loadTime+1)^080h
	line	174
;main.c: 174: }
	goto	l6189
	line	175
	
l6159:	
;main.c: 175: else if(lowBatLock)
	movf	((_lowBatLock)),w
	btfsc	status,2
	goto	u5561
	goto	u5560
u5561:
	goto	l6167
u5560:
	line	177
	
l6161:	
;main.c: 176: {
;main.c: 177: showBatValue = 0;
	clrf	(_showBatValue)
	line	178
;main.c: 178: motorTime = 0;
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	179
;main.c: 179: checkTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	line	180
;main.c: 180: loadTime = 0;
	clrf	(_loadTime)^080h
	clrf	(_loadTime+1)^080h
	line	181
	
l6163:	
;main.c: 181: overSSTime = 180;
	movlw	0B4h
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_overSSTime)
	clrf	(_overSSTime+1)
	line	182
	
l6165:	
;main.c: 182: closeTime = 200;
	movlw	0C8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_closeTime)^080h
	clrf	(_closeTime+1)^080h
	line	183
;main.c: 183: }
	goto	l6189
	line	184
	
l6167:	
;main.c: 184: else if(workStep < 4)
	movlw	low(04h)
	subwf	(_workStep),w
	skipnc
	goto	u5571
	goto	u5570
u5571:
	goto	l6179
u5570:
	line	186
	
l6169:	
;main.c: 185: {
;main.c: 186: motorTime = 2599 + (workStep*1000);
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
	
l6171:	
	movlw	027h
	addwf	(_motorTime),f
	skipnc
	incf	(_motorTime+1),f
	movlw	0Ah
	addwf	(_motorTime+1),f
	line	187
	
l6173:	
;main.c: 187: checkTime = 500;
	movlw	0F4h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_checkTime)^080h
	movlw	01h
	movwf	((_checkTime)^080h)+1
	line	188
	
l6175:	
;main.c: 188: shanshuoTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_shanshuoTime)
	clrf	(_shanshuoTime+1)
	line	189
	
l6177:	
;main.c: 189: loadTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_loadTime)^080h
	clrf	(_loadTime+1)^080h
	line	190
;main.c: 190: }
	goto	l6189
	line	191
	
l6179:	
;main.c: 191: else if(workStep == 4)
		movlw	4
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u5581
	goto	u5580
u5581:
	goto	l1017
u5580:
	line	193
	
l6181:	
;main.c: 192: {
;main.c: 193: motorTime = 1599;
	movlw	03Fh
	movwf	(_motorTime)
	movlw	06h
	movwf	((_motorTime))+1
	line	194
	
l6183:	
;main.c: 194: checkTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	goto	l6175
	line	198
	
l1017:	
	line	203
	
l6189:	
;main.c: 197: }
;main.c: 198: }
;main.c: 201: }
;main.c: 203: KeyOldFlag = KeyFlag[0];
	bcf	status, 5	;RP0=0, select bank0
	movf	(_KeyFlag),w	;volatile
	movwf	(KeyServer@KeyOldFlag)
	line	205
	
l6191:	
;main.c: 204: }
;main.c: 205: if(firstLock == 0 && KeyOldFlag & 0x01 && lowBatLock == 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstLock)^080h),w
	btfss	status,2
	goto	u5591
	goto	u5590
u5591:
	goto	l1029
u5590:
	
l6193:	
	bcf	status, 5	;RP0=0, select bank0
	btfss	(KeyServer@KeyOldFlag),(0)&7
	goto	u5601
	goto	u5600
u5601:
	goto	l1029
u5600:
	
l6195:	
	movf	((_lowBatLock)),w
	btfss	status,2
	goto	u5611
	goto	u5610
u5611:
	goto	l1029
u5610:
	line	207
	
l6197:	
;main.c: 206: {
;main.c: 207: if(++keyCount >= 400)
	bsf	status, 5	;RP0=1, select bank1
	incf	(_keyCount)^080h,f
	skipnz
	incf	(_keyCount+1)^080h,f
	movlw	01h
	subwf	((_keyCount+1)^080h),w
	movlw	090h
	skipnz
	subwf	((_keyCount)^080h),w
	skipc
	goto	u5621
	goto	u5620
u5621:
	goto	l1029
u5620:
	line	209
	
l6199:	
;main.c: 208: {
;main.c: 209: keyCount = 0;
	clrf	(_keyCount)^080h
	clrf	(_keyCount+1)^080h
	line	210
	
l6201:	
;main.c: 210: if(longKeyFlag == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_longKeyFlag)),w
	btfss	status,2
	goto	u5631
	goto	u5630
u5631:
	goto	l1029
u5630:
	line	212
	
l6203:	
;main.c: 211: {
;main.c: 212: longKeyFlag = 1;
	clrf	(_longKeyFlag)
	incf	(_longKeyFlag),f
	line	213
	
l6205:	
;main.c: 213: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u5641
	goto	u5640
u5641:
	goto	l1026
u5640:
	line	215
	
l6207:	
;main.c: 214: {
;main.c: 215: workStep = 0;
	clrf	(_workStep)
	line	216
;main.c: 216: closeTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_closeTime)^080h
	clrf	(_closeTime+1)^080h
	line	217
;main.c: 217: motorTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	218
;main.c: 218: checkTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	line	219
;main.c: 219: loadTime = 0;
	clrf	(_loadTime)^080h
	clrf	(_loadTime+1)^080h
	line	220
;main.c: 220: }
	goto	l1029
	line	221
	
l1026:	
	line	223
;main.c: 221: else
;main.c: 222: {
;main.c: 223: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	line	224
	
l6209:	
;main.c: 224: closeTime = 3000;
	movlw	0B8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_closeTime)^080h
	movlw	0Bh
	movwf	((_closeTime)^080h)+1
	line	225
	
l6211:	
;main.c: 225: motorTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_motorTime)
	clrf	(_motorTime+1)
	line	226
	
l6213:	
;main.c: 226: checkTime = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_checkTime)^080h
	clrf	(_checkTime+1)^080h
	line	227
	
l6215:	
;main.c: 227: loadTime = 0;
	clrf	(_loadTime)^080h
	clrf	(_loadTime+1)^080h
	goto	l1029
	line	249
	
l6217:	
;main.c: 234: else
;main.c: 235: {
;main.c: 249: KeyOldFlag = 0;
	clrf	(KeyServer@KeyOldFlag)
	line	250
;main.c: 250: longKeyFlag = 0;
	clrf	(_longKeyFlag)
	line	251
;main.c: 251: keyCount = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_keyCount)^080h
	clrf	(_keyCount+1)^080h
	line	253
	
l1029:	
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
	
l5995:	
	clrf	(___wmul@product)
	clrf	(___wmul@product+1)
	line	45
	
l5997:	
	btfss	(___wmul@multiplier),(0)&7
	goto	u5261
	goto	u5260
u5261:
	goto	l6001
u5260:
	line	46
	
l5999:	
	movf	(___wmul@multiplicand),w
	addwf	(___wmul@product),f
	skipnc
	incf	(___wmul@product+1),f
	movf	(___wmul@multiplicand+1),w
	addwf	(___wmul@product+1),f
	line	47
	
l6001:	
	clrc
	rlf	(___wmul@multiplicand),f
	rlf	(___wmul@multiplicand+1),f
	line	48
	
l6003:	
	clrc
	rrf	(___wmul@multiplier+1),f
	rrf	(___wmul@multiplier),f
	line	49
	
l6005:	
	movf	((___wmul@multiplier)),w
iorwf	((___wmul@multiplier+1)),w
	btfss	status,2
	goto	u5271
	goto	u5270
u5271:
	goto	l5997
u5270:
	line	52
	
l6007:	
	movf	(___wmul@product+1),w
	movwf	(?___wmul+1)
	movf	(___wmul@product),w
	movwf	(?___wmul)
	line	53
	
l2375:	
	return
	opt stack 0
GLOBAL	__end_of___wmul
	__end_of___wmul:
	signat	___wmul,8314
	global	_Init_System

;; *************** function _Init_System *****************
;; Defined at:
;;		line 92 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	92
global __ptext19
__ptext19:	;psect for function _Init_System
psect	text19
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	92
	global	__size_of_Init_System
	__size_of_Init_System	equ	__end_of_Init_System-_Init_System
	
_Init_System:	
;incstack = 0
	opt	stack 4
; Regs used in _Init_System: [wreg+status,2]
	line	94
	
l6099:	
# 94 "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
nop ;# 
	line	95
# 95 "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
clrwdt ;# 
psect	text19
	line	96
	
l6101:	
;main.c: 96: INTCON = 0;
	clrf	(11)	;volatile
	line	97
	
l6103:	
;main.c: 97: OSCCON = 0X72;
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	line	98
	
l6105:	
;main.c: 98: OPTION_REG = 0;
	clrf	(1)	;volatile
	line	103
;main.c: 103: TRISA = 0xC0;
	movlw	low(0C0h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	104
	
l6107:	
;main.c: 104: PORTA = 0;
	clrf	(134)^080h	;volatile
	line	105
	
l6109:	
;main.c: 105: TRISB = 0xA0;
	movlw	low(0A0h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	106
;main.c: 106: PORTB = 0;
	clrf	(6)	;volatile
	line	107
;main.c: 107: WPUB = 0x00;
	clrf	(8)	;volatile
	line	108
	
l6111:	
;main.c: 108: TRISC = 0x01;
	movlw	low(01h)
	bsf	status, 6	;RP1=1, select bank2
	movwf	(261)^0100h	;volatile
	line	109
	
l6113:	
;main.c: 109: PORTC = 0;
	clrf	(262)^0100h	;volatile
	line	110
;main.c: 110: WPUC = 0x01;
	movlw	low(01h)
	movwf	(264)^0100h	;volatile
	line	111
;main.c: 111: PIE1 = 2;
	movlw	low(02h)
	bcf	status, 6	;RP1=0, select bank0
	movwf	(14)	;volatile
	line	112
;main.c: 112: PR2 = 250;
	movlw	low(0FAh)
	movwf	(17)	;volatile
	line	113
;main.c: 113: T2CON = 4;
	movlw	low(04h)
	movwf	(19)	;volatile
	line	115
;main.c: 115: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	116
;main.c: 116: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	117
	
l6115:	
;main.c: 117: ADON = 1;
	bsf	(1192/8)^080h,(1192)&7	;volatile
	line	118
	
l6117:	
;main.c: 118: ADCON1 = 0x00;
	clrf	(150)^080h	;volatile
	line	119
	
l1001:	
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
	
l6683:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text20
	btfsc	(_b_kover/8),(_b_kover)&7	;volatile
	goto	u6591
	goto	u6590
u6591:
	goto	l2342
u6590:
	
l6685:	
	fcall	_GetTouchKeyValue
	
l6687:	
	movlw	low(08h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(_KeyCounter),f
	subwf	((_KeyCounter)),w
	skipc
	goto	u6601
	goto	u6600
u6601:
	goto	l6717
u6600:
	
l6689:	
	clrf	(_KeyCounter)
	
l6691:	
	bsf	(_b_kover/8),(_b_kover)&7	;volatile
	goto	l6717
	
l2342:	
	btfsc	(_b_kover1/8),(_b_kover1)&7	;volatile
	goto	u6611
	goto	u6610
u6611:
	goto	l6711
u6610:
	
l6693:	
	fcall	_CheckOnceResult
	fcall	_TurnKeyFlags
	
l6695:	
	bsf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l6697:	
	btfsc	(_b_kerr/8),(_b_kerr)&7	;volatile
	goto	u6621
	goto	u6620
u6621:
	goto	l6701
u6620:
	
l6699:	
	movlw	low(02h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(_KeyCounter),w
	skipc
	goto	u6631
	goto	u6630
u6631:
	goto	l6709
u6630:
	
l6701:	
	fcall	_KeyStopClear
	
l6703:	
	bcf	(_b_kerr/8),(_b_kerr)&7	;volatile
	
l6705:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l6707:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l6709:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyCounter)
	goto	l6717
	
l6711:	
	fcall	_CheckKeyOldValue
	fcall	_ClearResSum
	
l6713:	
	bcf	(_b_kover/8),(_b_kover)&7	;volatile
	
l6715:	
	bcf	(_b_kover1/8),(_b_kover1)&7	;volatile
	
l6717:	
	fcall	_CheckValidTime
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text20
	
l2350:	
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
	
l5947:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text21
	
l5949:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	0+(_KeyData)+01h,w	;volatile
	iorwf	(_KeyData),w	;volatile
	btfsc	status,2
	goto	u5181
	goto	u5180
u5181:
	goto	l5975
u5180:
	
l5951:	
	clrf	(TurnKeyFlags@F84)
	
l5953:	
	movf	(_KeyData),w	;volatile
	xorwf	(_KeyOldData),w	;volatile
	skipz
	goto	u5191
	goto	u5190
u5191:
	goto	l2323
u5190:
	
l5955:	
	movf	0+(_KeyData)+01h,w	;volatile
	xorwf	0+(_KeyOldData)+01h,w	;volatile
	skipz
	goto	u5201
	goto	u5200
u5201:
	goto	l2323
u5200:
	
l5957:	
	movlw	low(02h)
	incf	(TurnKeyFlags@F83),f
	subwf	((TurnKeyFlags@F83)),w
	skipc
	goto	u5211
	goto	u5210
u5211:
	goto	l2328
u5210:
	
l5959:	
	clrf	(TurnKeyFlags@F83)
	
l5961:	
	movf	(_KeyData),w	;volatile
	movwf	(_KeyFlag)	;volatile
	
l5963:	
	movf	0+(_KeyData)+01h,w	;volatile
	movwf	0+(_KeyFlag)+01h	;volatile
	
l5965:	
	btfsc	(_b_kclr/8),(_b_kclr)&7	;volatile
	goto	u5221
	goto	u5220
u5221:
	goto	l2324
u5220:
	
l5967:	
	bsf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l5969:	
	fcall	_KeyClearIn
	goto	l2328
	
l2324:	
	goto	l2328
	
l2323:	
	bcf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l5971:	
	movf	(_KeyData),w	;volatile
	movwf	(_KeyOldData)	;volatile
	movf	0+(_KeyData)+01h,w	;volatile
	movwf	0+(_KeyOldData)+01h	;volatile
	
l5973:	
	clrf	(TurnKeyFlags@F83)
	goto	l2328
	
l5975:	
	clrf	(TurnKeyFlags@F83)
	clrf	(_KeyOldData)	;volatile
	clrf	0+(_KeyOldData)+01h	;volatile
	
l5977:	
	movlw	low(02h)
	incf	(TurnKeyFlags@F84),f
	subwf	((TurnKeyFlags@F84)),w
	skipc
	goto	u5231
	goto	u5230
u5231:
	goto	l2328
u5230:
	
l5979:	
	clrf	(TurnKeyFlags@F84)
	clrf	(_KeyFlag)	;volatile
	clrf	0+(_KeyFlag)+01h	;volatile
	
l5981:	
	bcf	(_b_kclr/8),(_b_kclr)&7	;volatile
	
l2328:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text21
	
l2330:	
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
	
l5557:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text22
	
l5559:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(KeyClearIn@51)
	
l5565:	
	movf	(KeyClearIn@51),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u4621
	goto	u4620
u4621:
	goto	l5569
u4620:
	
l5567:	
	movf	(KeyClearIn@51),w
	fcall	_KeyClearOne
	
l5569:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(KeyClearIn@51),f
	
l5571:	
	movlw	low(02h)
	subwf	(KeyClearIn@51),w
	skipc
	goto	u4631
	goto	u4630
u4631:
	goto	l5565
u4630:
	
l2236:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text22
	
l2238:	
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
	
l5819:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text23
	
l5821:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_KeyFlag)	;volatile
	clrf	0+(_KeyFlag)+01h	;volatile
	clrf	(KeyStopClear@53)
	
l5827:	
	clrc
	rlf	(KeyStopClear@53),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	clrf	indf
	incf	fsr0,f
	clrf	indf
	
l5829:	
	movf	(KeyStopClear@53),w
	fcall	_KeyClearOne
	
l5831:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(KeyStopClear@53),f
	
l5833:	
	movlw	low(02h)
	subwf	(KeyStopClear@53),w
	skipc
	goto	u4951
	goto	u4950
u4951:
	goto	l5827
u4950:
	
l2242:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text23
	
l2243:	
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
	
l5591:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text24
	
l5593:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(GetTouchKeyValue@62)
	
l5595:	
	clrf	(GetTouchKeyValue@63)
	incf	(GetTouchKeyValue@63),f
	clrf	(GetTouchKeyValue@63+1)
	
l5597:	
	btfss	(_b_ksleep/8),(_b_ksleep)&7	;volatile
	goto	u4651
	goto	u4650
u4651:
	goto	l5601
u4650:
	
l5599:	
	movf	(GetTouchKeyValue@63),w
	andlw	07h
	btfsc	status,2
	goto	u4661
	goto	u4660
u4661:
	goto	l5629
u4660:
	
l5601:	
	bsf	status, 6	;RP1=1, select bank2
	clrf	(273)^0100h	;volatile
	clrf	(274)^0100h	;volatile
	
l5603:	
	movlw	low(079h)
	movwf	(275)^0100h	;volatile
	
l5605:	
	bcf	status, 6	;RP1=0, select bank0
	bcf	(46/8),(46)&7	;volatile
	
l5607:	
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
	
l5609:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bsf	(46/8),(46)&7	;volatile
	
l5611:	
	movf	(GetTouchKeyValue@62),w
	addlw	low((((_Table_KeyCap)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	bsf	status, 6	;RP1=1, select bank2
	movwf	(273)^0100h	;volatile
	
l5613:	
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
	
l5615:	
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	bsf	(273)^0100h+(0/8),(0)&7	;volatile
	
l5617:	
	movlw	0D0h
	bcf	status, 6	;RP1=0, select bank0
	movwf	(GetTouchKeyValue@64)
	movlw	07h
	movwf	((GetTouchKeyValue@64))+1
	goto	l2264
	
l5619:	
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
	goto	u4671
	goto	u4670
u4671:
	goto	l2264
u4670:
	
l5621:	
	movlw	low(0FFh)
	movwf	(_KeyCounter)
	
l5623:	
	fcall	_ClearResSum
	goto	l2267
	
l2264:	
	bsf	status, 6	;RP1=1, select bank2
	btfss	(273)^0100h,(7)&7	;volatile
	goto	u4681
	goto	u4680
u4681:
	goto	l5619
u4680:
	
l5627:	
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(GetTouchKeyValue@62),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bsf	status, 6	;RP1=1, select bank2
	movf	(278)^0100h,w	;volatile
	bcf	status, 7	;select IRP bank0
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
	
l5629:	
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(GetTouchKeyValue@63),f
	rlf	(GetTouchKeyValue@63+1),f
	
l5631:	
	movlw	low(02h)
	incf	(GetTouchKeyValue@62),f
	subwf	((GetTouchKeyValue@62)),w
	skipc
	goto	u4691
	goto	u4690
u4691:
	goto	l5597
u4690:
	
l2269:	
	bcf	(_b_ksleep/8),(_b_ksleep)&7	;volatile
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text24
	
l2267:	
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
	
l5549:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text25
	
l5551:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(ClearResSum@56)
	
l5553:	
	clrc
	rlf	(ClearResSum@56),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	clrf	indf
	incf	fsr0,f
	clrf	indf
	
l5555:	
	movlw	low(02h)
	incf	(ClearResSum@56),f
	subwf	((ClearResSum@56)),w
	skipc
	goto	u4611
	goto	u4610
u4611:
	goto	l5553
u4610:
	
l2247:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text25
	
l2248:	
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
	
l5983:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text26
	
l5985:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	0+(_KeyFlag)+01h,w	;volatile
	iorwf	(_KeyFlag),w	;volatile
	btfsc	status,2
	goto	u5241
	goto	u5240
u5241:
	goto	l5991
u5240:
	
l5987:	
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
	goto	u5251
	goto	u5250
u5251:
	goto	l2335
u5250:
	
l5989:	
	bsf	(_b_kerr/8),(_b_kerr)&7	;volatile
	
l5991:	
	bsf	status, 5	;RP0=1, select bank1
	clrf	(CheckValidTime@F87)^080h
	clrf	(CheckValidTime@F87+1)^080h
	
l2335:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text26
	
l2339:	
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
	
l5835:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text27
	
l5837:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(CheckOnceResult@68)
	clrf	(_KeyData)	;volatile
	clrf	0+(_KeyData)+01h	;volatile
	clrf	(_KeyMaxSub)
	
l5839:	
	movf	(CheckOnceResult@68),w
	andlw	07h
	addlw	low((((_Table_KeyFalg)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(CheckOnceResult@70)
	
l5841:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	movlw	03h
u4965:
	incf	fsr0,f
	clrc
	bcf	status, 7	;select IRP bank0
	rrf	indf,f
	decf	fsr0,f
	rrf	indf,f
u4960:
	addlw	-1
	skipz
	goto	u4965
	
l5843:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckOnceResult@71)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckOnceResult@71+1)
	
l5845:	
	movf	(CheckOnceResult@68),w
	addlw	low((((_Table_KeyDown)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(CheckOnceResult@69)
	
l5847:	
	movf	(CheckOnceResult@69),w
	movwf	(CheckOnceResult@72)
	clrf	(CheckOnceResult@72+1)
	
l5849:	
	movf	(CheckOnceResult@71),w
	addwf	(CheckOnceResult@72),f
	skipnc
	incf	(CheckOnceResult@72+1),f
	movf	(CheckOnceResult@71+1),w
	addwf	(CheckOnceResult@72+1),f
	
l5851:	
	movf	(CheckOnceResult@68),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u4971
	goto	u4970
u4971:
	goto	l5881
u4970:
	
l5853:	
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
	goto	u4985
	movf	0+(??_CheckOnceResult+0)+0,w
	subwf	(CheckOnceResult@72),w
u4985:
	skipnc
	goto	u4981
	goto	u4980
u4981:
	goto	l5857
u4980:
	
l5855:	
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
	goto	l5865
	
l5857:	
	movf	(CheckOnceResult@73+1),w
	subwf	(CheckOnceResult@72+1),w
	skipz
	goto	u4995
	movf	(CheckOnceResult@73),w
	subwf	(CheckOnceResult@72),w
u4995:
	skipnc
	goto	u4991
	goto	u4990
u4991:
	goto	l5903
u4990:
	
l5859:	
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
	goto	u5005
	movf	0+(??_CheckOnceResult+0)+0,w
	subwf	(CheckOnceResult@72),w
u5005:
	skipnc
	goto	u5001
	goto	u5000
u5001:
	goto	l5903
u5000:
	
l5861:	
	clrc
	rlf	(CheckOnceResult@68),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	(CheckOnceResult@73),w
	movwf	indf
	incf	fsr0,f
	movf	(CheckOnceResult@73+1),w
	movwf	indf
	
l5863:	
	movf	(CheckOnceResult@71),w
	subwf	(CheckOnceResult@73),w
	movwf	(CheckOnceResult@71)
	movf	(CheckOnceResult@71+1),w
	skipc
	incf	(CheckOnceResult@71+1),w
	subwf	(CheckOnceResult@73+1),w
	movwf	1+(CheckOnceResult@71)
	
l5865:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	
l5867:	
	movf	(0+(CheckOnceResult@71)+01h),w
	btfsc	status,2
	goto	u5011
	goto	u5010
u5011:
	goto	l5871
u5010:
	
l5869:	
	movlw	low(0FFh)
	movwf	(CheckOnceResult@69)
	goto	l2281
	
l5871:	
	movf	(CheckOnceResult@71),w
	movwf	(CheckOnceResult@69)
	
l2281:	
	movf	(CheckOnceResult@69),w
	subwf	(_KeyMaxSub),w
	skipnc
	goto	u5021
	goto	u5020
u5021:
	goto	l5877
u5020:
	
l5873:	
	movf	(CheckOnceResult@69),w
	movwf	(_KeyMaxSub)
	
l5875:	
	movf	(CheckOnceResult@70),w
	movwf	(KeyHave@59)
	clrf	(KeyHave@59+1)
	movf	(CheckOnceResult@68),w
	fcall	_KeyHave
	goto	l5903
	
l5877:	
	incf	(_KeyCounter),f
	goto	l5903
	
l5881:	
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
	goto	u5035
	movf	(CheckOnceResult@72),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u5035:
	skipnc
	goto	u5031
	goto	u5030
u5031:
	goto	l5887
u5030:
	goto	l5903
	
l5887:	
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
	goto	u5045
	movf	(CheckOnceResult@71),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u5045:
	skipc
	goto	u5041
	goto	u5040
u5041:
	goto	l5891
u5040:
	
l5889:	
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
	goto	u5055
	movf	(CheckOnceResult@71),w
	subwf	0+(??_CheckOnceResult+2)+0,w
u5055:
	skipnc
	goto	u5051
	goto	u5050
u5051:
	goto	l5895
u5050:
	
l5891:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	incf	indf,f
	movlw	low(09h)
	subwf	(indf),w
	skipc
	goto	u5061
	goto	u5060
u5061:
	goto	l2287
u5060:
	
l5893:	
	movf	(CheckOnceResult@68),w
	fcall	_KeyClearOne
	goto	l5903
	
l5895:	
	movf	(CheckOnceResult@68),w
	addlw	low(_KeyUpShake|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	goto	l5899
	
l2287:	
	
l5899:	
	movf	0+(_KeyData)+01h,w	;volatile
	iorwf	(_KeyData),w	;volatile
	btfss	status,2
	goto	u5071
	goto	u5070
u5071:
	goto	l5903
u5070:
	
l5901:	
	movf	(CheckOnceResult@70),w
	movwf	(KeyHave@59)
	clrf	(KeyHave@59+1)
	movf	(CheckOnceResult@68),w
	fcall	_KeyHave
	
l5903:	
	movlw	low(02h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(CheckOnceResult@68),f
	subwf	((CheckOnceResult@68)),w
	skipc
	goto	u5081
	goto	u5080
u5081:
	goto	l5839
u5080:
	
l2296:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text27
	
l2297:	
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
	
l5573:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text28
	
l5575:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(_KeyCounter),f
	
l5577:	
	clrf	(_KeyData)	;volatile
	
l5579:	
	clrf	0+(_KeyData)+01h	;volatile
	
l5581:	
	btfss	(KeyHave@58),(3)&7
	goto	u4641
	goto	u4640
u4641:
	goto	l5585
u4640:
	
l5583:	
	movf	(KeyHave@59),w
	movwf	0+(_KeyData)+01h	;volatile
	goto	l2254
	
l5585:	
	movf	(KeyHave@59),w
	movwf	(_KeyData)	;volatile
	
l2254:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text28
	
l2257:	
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
	
l5545:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text29
	
l5547:	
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
	
l2232:	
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
	
l5905:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text30
	
l5907:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(CheckKeyOldValue@78)
	
l5909:	
	movlw	low(04h)
	incf	(CheckKeyOldValue@F77),f
	subwf	((CheckKeyOldValue@F77)),w
	skipnc
	goto	u5091
	goto	u5090
u5091:
	goto	l5913
u5090:
	goto	l2303
	
l5913:	
	clrf	(CheckKeyOldValue@F77)
	
l5915:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyResSum|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	movf	indf,w
	movwf	(CheckKeyOldValue@79)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckKeyOldValue@79+1)
	
l5917:	
	movf	(CheckKeyOldValue@78),w
	fcall	_KeyIsIn
	xorlw	0
	skipz
	goto	u5101
	goto	u5100
u5101:
	goto	l2305
u5100:
	
l5919:	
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
	goto	l2305
u5120:
	
l5927:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue1|((0x0)<<8))&0ffh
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
	goto	l2305
u5140:
	
l5935:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyOldValue2|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	indf,w
	movwf	(CheckKeyOldValue@80)
	incf	fsr0,f
	movf	indf,w
	movwf	(CheckKeyOldValue@80+1)
	
l5937:	
	movf	(CheckKeyOldValue@79),w
	subwf	(CheckKeyOldValue@80),f
	movf	(CheckKeyOldValue@79+1),w
	skipc
	decf	(CheckKeyOldValue@80+1),f
	subwf	(CheckKeyOldValue@80+1),f
	
l5939:	
	movlw	0
	subwf	(CheckKeyOldValue@80+1),w
	movlw	02h
	skipnz
	subwf	(CheckKeyOldValue@80),w
	skipc
	goto	u5151
	goto	u5150
u5151:
	goto	l5943
u5150:
	
l5941:	
		incf	((CheckKeyOldValue@80)),w
	skipz
	goto	u5161
	incf	((CheckKeyOldValue@80+1)),w
	btfss	status,2
	goto	u5161
	goto	u5160
u5161:
	goto	l2305
u5160:
	
l5943:	
	clrc
	rlf	(CheckKeyOldValue@78),w
	addlw	low(_KeyReference|((0x0)<<8))&0ffh
	movwf	fsr0
	movf	(CheckKeyOldValue@79),w
	movwf	indf
	incf	fsr0,f
	movf	(CheckKeyOldValue@79+1),w
	movwf	indf
	
l2305:	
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
	
l5945:	
	movlw	low(02h)
	incf	(CheckKeyOldValue@78),f
	subwf	((CheckKeyOldValue@78)),w
	skipc
	goto	u5171
	goto	u5170
u5171:
	goto	l5915
u5170:
	
l2315:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt list ;# 
psect	text30
	
l2303:	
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
	
l5529:	
# 1 "D:\TOOL_PUBLISH\SCMCU\SCMCU_IDE_V2\SCTouch_lib\Sleep\XC8\81A1\CheckTouchKey.c"
opt nolist ;# 
psect	text31
	
l5531:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(KeyIsIn@45),w
	andlw	07h
	addlw	low((((_Table_KeyFalg)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(KeyIsIn@46)
	
l5533:	
	btfss	(KeyIsIn@45),(3)&7
	goto	u4601
	goto	u4600
u4601:
	goto	l5537
u4600:
	
l5535:	
	movf	0+(_KeyFlag)+01h,w	;volatile
	andwf	(KeyIsIn@46),f
	goto	l5539
	
l5537:	
	movf	(_KeyFlag),w	;volatile
	andwf	(KeyIsIn@46),f
	
l5539:	
	movf	(KeyIsIn@46),w
	
l2229:	
	return
	opt stack 0
GLOBAL	__end_of_KeyIsIn
	__end_of_KeyIsIn:
	signat	_KeyIsIn,4217
	global	_Isr_Timer

;; *************** function _Isr_Timer *****************
;; Defined at:
;;		line 259 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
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
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	259
global __ptext32
__ptext32:	;psect for function _Isr_Timer
psect	text32
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\main.c"
	line	259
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
	line	261
	
i1l5439:	
;main.c: 261: if(TMR2IF)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(105/8),(105)&7	;volatile
	goto	u447_21
	goto	u447_20
u447_21:
	goto	i1l5459
u447_20:
	line	263
	
i1l5441:	
;main.c: 262: {
;main.c: 263: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	264
	
i1l5443:	
;main.c: 264: if(++MainTime >= 32)
	movlw	low(020h)
	incf	(_MainTime),f	;volatile
	subwf	((_MainTime)),w	;volatile
	skipc
	goto	u448_21
	goto	u448_20
u448_21:
	goto	i1l5449
u448_20:
	line	266
	
i1l5445:	
;main.c: 265: {
;main.c: 266: MainTime = 0;
	clrf	(_MainTime)	;volatile
	line	267
	
i1l5447:	
;main.c: 267: B_MainLoop = 1;
	bsf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	line	271
	
i1l5449:	
;main.c: 270: }
;main.c: 271: if(++count10 >= 8)
	movlw	low(08h)
	incf	(_count10),f
	subwf	((_count10)),w
	skipc
	goto	u449_21
	goto	u449_20
u449_21:
	goto	i1l1039
u449_20:
	line	273
	
i1l5451:	
;main.c: 272: {
;main.c: 273: count10 = 0;
	clrf	(_count10)
	line	274
	
i1l5453:	
;main.c: 274: count10ms++;
	incf	(_count10ms),f
	line	275
	
i1l5455:	
;main.c: 275: if(showFlag)
	movf	((_showFlag)),w
	btfsc	status,2
	goto	u450_21
	goto	u450_20
u450_21:
	goto	i1l1039
u450_20:
	line	276
	
i1l5457:	
;main.c: 276: refreshLed();
	fcall	_refreshLed
	goto	i1l1039
	line	282
	
i1l5459:	
;main.c: 280: else
;main.c: 281: {
;main.c: 282: PIR1 = 0;
	clrf	(13)	;volatile
	line	285
	
i1l1039:	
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
;;		line 77 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\number.c"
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
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\number.c"
	line	77
global __ptext33
__ptext33:	;psect for function _refreshLed
psect	text33
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\number.c"
	line	77
	global	__size_of_refreshLed
	__size_of_refreshLed	equ	__end_of_refreshLed-_refreshLed
	
_refreshLed:	
;incstack = 0
	opt	stack 1
; Regs used in _refreshLed: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	81
	
i1l4833:	
;number.c: 81: TRISA |= 0x1F;
	movlw	low(01Fh)
	bsf	status, 5	;RP0=1, select bank1
	iorwf	(133)^080h,f	;volatile
	line	82
;number.c: 82: PORTA &= 0xE0;
	movlw	low(0E0h)
	andwf	(134)^080h,f	;volatile
	line	83
	
i1l4835:	
;number.c: 83: TRISC |= 0x02;
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	bsf	(261)^0100h+(1/8),(1)&7	;volatile
	line	84
	
i1l4837:	
;number.c: 84: PORTC &= 0xFD;
	bcf	(262)^0100h+(1/8),(1)&7	;volatile
	line	85
;number.c: 85: switch(ledCnt)
	goto	i1l4929
	line	87
;number.c: 86: {
;number.c: 87: case 0:
	
i1l2079:	
	line	88
;number.c: 88: if(showNumBai & 0x20)
	btfss	(_showNumBai),(5)&7
	goto	u319_21
	goto	u319_20
u319_21:
	goto	i1l4841
u319_20:
	line	90
	
i1l4839:	
;number.c: 89: {
;number.c: 90: ledOpen(2,1);
	clrf	(ledOpen@hight)
	incf	(ledOpen@hight),f
	movlw	low(02h)
	fcall	_ledOpen
	line	92
	
i1l4841:	
;number.c: 91: }
;number.c: 92: if(showNumAShi & 0x08)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAShi),(3)&7
	goto	u320_21
	goto	u320_20
u320_21:
	goto	i1l4931
u320_20:
	line	94
	
i1l4843:	
;number.c: 93: {
;number.c: 94: ledOpen(3,1);
	clrf	(ledOpen@hight)
	incf	(ledOpen@hight),f
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l4931
	line	97
;number.c: 97: case 1:
	
i1l2083:	
	line	98
;number.c: 98: if(showNumAge & 0x02)
	btfss	(_showNumAge),(1)&7
	goto	u321_21
	goto	u321_20
u321_21:
	goto	i1l4847
u321_20:
	line	100
	
i1l4845:	
;number.c: 99: {
;number.c: 100: ledOpen(4,1);
	clrf	(ledOpen@hight)
	incf	(ledOpen@hight),f
	movlw	low(04h)
	fcall	_ledOpen
	line	102
	
i1l4847:	
;number.c: 101: }
;number.c: 102: if(showNumAge & 0x40)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAge),(6)&7
	goto	u322_21
	goto	u322_20
u322_21:
	goto	i1l4851
u322_20:
	line	104
	
i1l4849:	
;number.c: 103: {
;number.c: 104: ledOpen(5,1);
	clrf	(ledOpen@hight)
	incf	(ledOpen@hight),f
	movlw	low(05h)
	fcall	_ledOpen
	line	106
	
i1l4851:	
;number.c: 105: }
;number.c: 106: if(showNumOpt & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumOpt),(4)&7
	goto	u323_21
	goto	u323_20
u323_21:
	goto	i1l4931
u323_20:
	line	108
	
i1l4853:	
;number.c: 107: {
;number.c: 108: ledOpen(6,1);
	clrf	(ledOpen@hight)
	incf	(ledOpen@hight),f
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l4931
	line	111
;number.c: 111: case 2:
	
i1l2087:	
	line	112
;number.c: 112: if(showNumBai & 0x01)
	btfss	(_showNumBai),(0)&7
	goto	u324_21
	goto	u324_20
u324_21:
	goto	i1l4857
u324_20:
	line	114
	
i1l4855:	
;number.c: 113: {
;number.c: 114: ledOpen(1,2);
	movlw	low(02h)
	movwf	(ledOpen@hight)
	movlw	low(01h)
	fcall	_ledOpen
	line	116
	
i1l4857:	
;number.c: 115: }
;number.c: 116: if(showNumAShi & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAShi),(4)&7
	goto	u325_21
	goto	u325_20
u325_21:
	goto	i1l4931
u325_20:
	line	118
	
i1l4859:	
;number.c: 117: {
;number.c: 118: ledOpen(3,2);
	movlw	low(02h)
	movwf	(ledOpen@hight)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l4931
	line	121
;number.c: 121: case 3:
	
i1l2090:	
	line	122
;number.c: 122: if(showNumAge & 0x04)
	btfss	(_showNumAge),(2)&7
	goto	u326_21
	goto	u326_20
u326_21:
	goto	i1l4863
u326_20:
	line	124
	
i1l4861:	
;number.c: 123: {
;number.c: 124: ledOpen(4,2);
	movlw	low(02h)
	movwf	(ledOpen@hight)
	movlw	low(04h)
	fcall	_ledOpen
	line	126
	
i1l4863:	
;number.c: 125: }
;number.c: 126: if(showNumOpt & 0x01)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumOpt),(0)&7
	goto	u327_21
	goto	u327_20
u327_21:
	goto	i1l4867
u327_20:
	line	128
	
i1l4865:	
;number.c: 127: {
;number.c: 128: ledOpen(5,2);
	movlw	low(02h)
	movwf	(ledOpen@hight)
	movlw	low(05h)
	fcall	_ledOpen
	line	130
	
i1l4867:	
;number.c: 129: }
;number.c: 130: if(showNumOpt & 0x20)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumOpt),(5)&7
	goto	u328_21
	goto	u328_20
u328_21:
	goto	i1l4931
u328_20:
	line	132
	
i1l4869:	
;number.c: 131: {
;number.c: 132: ledOpen(6,2);
	movlw	low(02h)
	movwf	(ledOpen@hight)
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l4931
	line	135
;number.c: 135: case 4:
	
i1l2094:	
	line	136
;number.c: 136: if(showNumBai & 0x02)
	btfss	(_showNumBai),(1)&7
	goto	u329_21
	goto	u329_20
u329_21:
	goto	i1l4873
u329_20:
	line	138
	
i1l4871:	
;number.c: 137: {
;number.c: 138: ledOpen(1,3);
	movlw	low(03h)
	movwf	(ledOpen@hight)
	movlw	low(01h)
	fcall	_ledOpen
	line	140
	
i1l4873:	
;number.c: 139: }
;number.c: 140: if(showNumBai & 0x40)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumBai),(6)&7
	goto	u330_21
	goto	u330_20
u330_21:
	goto	i1l4931
u330_20:
	line	142
	
i1l4875:	
;number.c: 141: {
;number.c: 142: ledOpen(2,3);
	movlw	low(03h)
	movwf	(ledOpen@hight)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4931
	line	145
;number.c: 145: case 5:
	
i1l2097:	
	line	146
;number.c: 146: if(showNumAge & 0x08)
	btfss	(_showNumAge),(3)&7
	goto	u331_21
	goto	u331_20
u331_21:
	goto	i1l4879
u331_20:
	line	148
	
i1l4877:	
;number.c: 147: {
;number.c: 148: ledOpen(4,3);
	movlw	low(03h)
	movwf	(ledOpen@hight)
	movlw	low(04h)
	fcall	_ledOpen
	line	150
	
i1l4879:	
;number.c: 149: }
;number.c: 150: if(showNumOpt & 0x02)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumOpt),(1)&7
	goto	u332_21
	goto	u332_20
u332_21:
	goto	i1l4883
u332_20:
	line	152
	
i1l4881:	
;number.c: 151: {
;number.c: 152: ledOpen(5,3);
	movlw	low(03h)
	movwf	(ledOpen@hight)
	movlw	low(05h)
	fcall	_ledOpen
	line	154
	
i1l4883:	
;number.c: 153: }
;number.c: 154: if(showNumOpt & 0x40)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumOpt),(6)&7
	goto	u333_21
	goto	u333_20
u333_21:
	goto	i1l4931
u333_20:
	line	156
	
i1l4885:	
;number.c: 155: {
;number.c: 156: ledOpen(6,3);
	movlw	low(03h)
	movwf	(ledOpen@hight)
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l4931
	line	159
;number.c: 159: case 6:
	
i1l2101:	
	line	160
;number.c: 160: if(showNumBai & 0x04)
	btfss	(_showNumBai),(2)&7
	goto	u334_21
	goto	u334_20
u334_21:
	goto	i1l4889
u334_20:
	line	162
	
i1l4887:	
;number.c: 161: {
;number.c: 162: ledOpen(1,4);
	movlw	low(04h)
	movwf	(ledOpen@hight)
	movlw	low(01h)
	fcall	_ledOpen
	line	164
	
i1l4889:	
;number.c: 163: }
;number.c: 164: if(showNumAShi & 0x01)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAShi),(0)&7
	goto	u335_21
	goto	u335_20
u335_21:
	goto	i1l4931
u335_20:
	line	166
	
i1l4891:	
;number.c: 165: {
;number.c: 166: ledOpen(2,4);
	movlw	low(04h)
	movwf	(ledOpen@hight)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4931
	line	169
;number.c: 169: case 7:
	
i1l2104:	
	line	170
;number.c: 170: if(showNumAShi & 0x20)
	btfss	(_showNumAShi),(5)&7
	goto	u336_21
	goto	u336_20
u336_21:
	goto	i1l4895
u336_20:
	line	172
	
i1l4893:	
;number.c: 171: {
;number.c: 172: ledOpen(3,4);
	movlw	low(04h)
	movwf	(ledOpen@hight)
	movlw	low(03h)
	fcall	_ledOpen
	line	174
	
i1l4895:	
;number.c: 173: }
;number.c: 174: if(showNumOpt & 0x04)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumOpt),(2)&7
	goto	u337_21
	goto	u337_20
u337_21:
	goto	i1l4931
u337_20:
	line	176
	
i1l4897:	
;number.c: 175: {
;number.c: 176: ledOpen(5,4);
	movlw	low(04h)
	movwf	(ledOpen@hight)
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l4931
	line	179
;number.c: 179: case 8:
	
i1l2107:	
	line	180
;number.c: 180: if(showNumBai & 0x08)
	btfss	(_showNumBai),(3)&7
	goto	u338_21
	goto	u338_20
u338_21:
	goto	i1l4901
u338_20:
	line	182
	
i1l4899:	
;number.c: 181: {
;number.c: 182: ledOpen(1,5);
	movlw	low(05h)
	movwf	(ledOpen@hight)
	movlw	low(01h)
	fcall	_ledOpen
	line	184
	
i1l4901:	
;number.c: 183: }
;number.c: 184: if(showNumAShi & 0x02)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAShi),(1)&7
	goto	u339_21
	goto	u339_20
u339_21:
	goto	i1l4931
u339_20:
	line	186
	
i1l4903:	
;number.c: 185: {
;number.c: 186: ledOpen(2,5);
	movlw	low(05h)
	movwf	(ledOpen@hight)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4931
	line	189
;number.c: 189: case 9:
	
i1l2110:	
	line	190
;number.c: 190: if(showNumAShi & 0x40)
	btfss	(_showNumAShi),(6)&7
	goto	u340_21
	goto	u340_20
u340_21:
	goto	i1l4907
u340_20:
	line	192
	
i1l4905:	
;number.c: 191: {
;number.c: 192: ledOpen(3,5);
	movlw	low(05h)
	movwf	(ledOpen@hight)
	movlw	low(03h)
	fcall	_ledOpen
	line	194
	
i1l4907:	
;number.c: 193: }
;number.c: 194: if(showNumAge & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAge),(4)&7
	goto	u341_21
	goto	u341_20
u341_21:
	goto	i1l4931
u341_20:
	line	196
	
i1l4909:	
;number.c: 195: {
;number.c: 196: ledOpen(4,5);
	movlw	low(05h)
	movwf	(ledOpen@hight)
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l4931
	line	199
;number.c: 199: case 10:
	
i1l2113:	
	line	200
;number.c: 200: if(showNumBai & 0x10)
	btfss	(_showNumBai),(4)&7
	goto	u342_21
	goto	u342_20
u342_21:
	goto	i1l4913
u342_20:
	line	202
	
i1l4911:	
;number.c: 201: {
;number.c: 202: ledOpen(1,6);
	movlw	low(06h)
	movwf	(ledOpen@hight)
	movlw	low(01h)
	fcall	_ledOpen
	line	204
	
i1l4913:	
;number.c: 203: }
;number.c: 204: if(showNumAShi & 0x04)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAShi),(2)&7
	goto	u343_21
	goto	u343_20
u343_21:
	goto	i1l4931
u343_20:
	line	206
	
i1l4915:	
;number.c: 205: {
;number.c: 206: ledOpen(2,6);
	movlw	low(06h)
	movwf	(ledOpen@hight)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4931
	line	209
;number.c: 209: case 11:
	
i1l2116:	
	line	210
;number.c: 210: if(showNumAge & 0x01)
	btfss	(_showNumAge),(0)&7
	goto	u344_21
	goto	u344_20
u344_21:
	goto	i1l4919
u344_20:
	line	212
	
i1l4917:	
;number.c: 211: {
;number.c: 212: ledOpen(3,6);
	movlw	low(06h)
	movwf	(ledOpen@hight)
	movlw	low(03h)
	fcall	_ledOpen
	line	214
	
i1l4919:	
;number.c: 213: }
;number.c: 214: if(showNumAge & 0x20)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumAge),(5)&7
	goto	u345_21
	goto	u345_20
u345_21:
	goto	i1l4923
u345_20:
	line	216
	
i1l4921:	
;number.c: 215: {
;number.c: 216: ledOpen(4,6);
	movlw	low(06h)
	movwf	(ledOpen@hight)
	movlw	low(04h)
	fcall	_ledOpen
	line	218
	
i1l4923:	
;number.c: 217: }
;number.c: 218: if(showNumOpt & 0x08)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_showNumOpt),(3)&7
	goto	u346_21
	goto	u346_20
u346_21:
	goto	i1l4931
u346_20:
	line	220
	
i1l4925:	
;number.c: 219: {
;number.c: 220: ledOpen(5,6);
	movlw	low(06h)
	movwf	(ledOpen@hight)
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l4931
	line	85
	
i1l4929:	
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
goto i1l4931
movlw high(i1S6787)
movwf pclath
	clrc
	rlf fsr,w
	addlw low(i1S6787)
	movwf pc
psect	swtext1,local,class=CONST,delta=2
global __pswtext1
__pswtext1:
i1S6787:
	ljmp	i1l2079
	ljmp	i1l2083
	ljmp	i1l2087
	ljmp	i1l2090
	ljmp	i1l2094
	ljmp	i1l2097
	ljmp	i1l2101
	ljmp	i1l2104
	ljmp	i1l2107
	ljmp	i1l2110
	ljmp	i1l2113
	ljmp	i1l2116
psect	text33

	line	226
	
i1l4931:	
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
	goto	i1l2122
u347_20:
	line	228
	
i1l4933:	
;number.c: 227: {
;number.c: 228: ledCnt = 0;
	clrf	(_ledCnt)
	line	230
	
i1l2122:	
	return
	opt stack 0
GLOBAL	__end_of_refreshLed
	__end_of_refreshLed:
	signat	_refreshLed,89
	global	_ledOpen

;; *************** function _ledOpen *****************
;; Defined at:
;;		line 12 in file "C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\number.c"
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
	file	"C:\mcuproject\scm\zdt\D365_8F083_tssop20_\D365_8F083_tssop20_\number.c"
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
	
i1l4423:	
;number.c: 14: switch(hight)
	goto	i1l4427
	line	16
;number.c: 15: {
;number.c: 16: case 1:
	
i1l2058:	
	line	17
;number.c: 17: TRISA &= 0xEF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(4/8),(4)&7	;volatile
	line	18
;number.c: 18: RA4 = 1;
	bsf	(1076/8)^080h,(1076)&7	;volatile
	line	19
;number.c: 19: break;
	goto	i1l4431
	line	20
;number.c: 20: case 2:
	
i1l2060:	
	line	21
;number.c: 21: TRISA &= 0xF7;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(3/8),(3)&7	;volatile
	line	22
;number.c: 22: RA3 = 1;
	bsf	(1075/8)^080h,(1075)&7	;volatile
	line	23
;number.c: 23: break;
	goto	i1l4431
	line	24
;number.c: 24: case 3:
	
i1l2061:	
	line	25
;number.c: 25: TRISA &= 0xFB;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(2/8),(2)&7	;volatile
	line	26
;number.c: 26: RA2 = 1;
	bsf	(1074/8)^080h,(1074)&7	;volatile
	line	27
;number.c: 27: break;
	goto	i1l4431
	line	28
;number.c: 28: case 4:
	
i1l2062:	
	line	29
;number.c: 29: TRISA &= 0xFD;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(1/8),(1)&7	;volatile
	line	30
;number.c: 30: RA1 = 1;
	bsf	(1073/8)^080h,(1073)&7	;volatile
	line	31
;number.c: 31: break;
	goto	i1l4431
	line	32
;number.c: 32: case 5:
	
i1l2063:	
	line	33
;number.c: 33: TRISA &= 0xFE;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(0/8),(0)&7	;volatile
	line	34
;number.c: 34: RA0 = 1;
	bsf	(1072/8)^080h,(1072)&7	;volatile
	line	35
;number.c: 35: break;
	goto	i1l4431
	line	36
;number.c: 36: case 6:
	
i1l2064:	
	line	37
;number.c: 37: TRISC &= 0xFD;
	bsf	status, 6	;RP1=1, select bank2
	bcf	(261)^0100h+(1/8),(1)&7	;volatile
	line	38
;number.c: 38: RC1 = 1;
	bsf	(2097/8)^0100h,(2097)&7	;volatile
	line	39
;number.c: 39: break;
	goto	i1l4431
	line	14
	
i1l4427:	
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
	goto	i1l2058
	xorlw	2^1	; case 2
	skipnz
	goto	i1l2060
	xorlw	3^2	; case 3
	skipnz
	goto	i1l2061
	xorlw	4^3	; case 4
	skipnz
	goto	i1l2062
	xorlw	5^4	; case 5
	skipnz
	goto	i1l2063
	xorlw	6^5	; case 6
	skipnz
	goto	i1l2064
	goto	i1l4431
	opt asmopt_pop

	line	45
;number.c: 44: {
;number.c: 45: case 1:
	
i1l2067:	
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
	goto	i1l2075
	line	49
;number.c: 49: case 2:
	
i1l2069:	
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
	goto	i1l2075
	line	53
;number.c: 53: case 3:
	
i1l2070:	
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
	goto	i1l2075
	line	57
;number.c: 57: case 4:
	
i1l2071:	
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
	goto	i1l2075
	line	61
;number.c: 61: case 5:
	
i1l2072:	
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
	goto	i1l2075
	line	65
;number.c: 65: case 6:
	
i1l2073:	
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
	goto	i1l2075
	line	43
	
i1l4431:	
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
	goto	i1l2067
	xorlw	2^1	; case 2
	skipnz
	goto	i1l2069
	xorlw	3^2	; case 3
	skipnz
	goto	i1l2070
	xorlw	4^3	; case 4
	skipnz
	goto	i1l2071
	xorlw	5^4	; case 5
	skipnz
	goto	i1l2072
	xorlw	6^5	; case 6
	skipnz
	goto	i1l2073
	goto	i1l2075
	opt asmopt_pop

	line	72
	
i1l2075:	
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
