opt subtitle "Microchip Technology Omniscient Code Generator v1.45 (PRO mode) build 201711160504"

opt pagewidth 120

	opt pm

	processor	SC8F073
opt include "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\include\sc8f073.cgen.inc"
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
	FNCALL	_main,_Init_System
	FNCALL	_main,_Sleep_Mode
	FNCALL	_main,_checkBatAD
	FNCALL	_main,_chrgCtr
	FNCALL	_main,_keyCtr
	FNCALL	_main,_showCtr
	FNCALL	_main,_workCtr
	FNCALL	_workCtr,___bmul
	FNCALL	_workCtr,___lwdiv
	FNCALL	_workCtr,_checkHotAD
	FNCALL	_workCtr,_pwmOff
	FNCALL	_workCtr,_pwmOn
	FNCALL	_workCtr,_setMode
	FNCALL	_workCtr,_setMode2
	FNCALL	_workCtr,_setMode3
	FNCALL	_workCtr,_setMode4
	FNCALL	_setMode,___wmul
	FNCALL	_pwmOn,___bmul
	FNCALL	_checkHotAD,_ADC_Sample
	FNCALL	_keyCtr,_keyRead
	FNCALL	_keyRead,_checkKeyAD
	FNCALL	_checkKeyAD,_ADC_Sample
	FNCALL	_chrgCtr,___lwdiv
	FNCALL	_checkBatAD,_ADC_Sample
	FNCALL	_checkBatAD,___ftdiv
	FNCALL	_checkBatAD,___fttol
	FNCALL	_checkBatAD,___lwtoft
	FNCALL	___lwtoft,___ftpack
	FNCALL	___ftdiv,___ftpack
	FNCALL	_Sleep_Mode,_Init_System
	FNROOT	_main
	FNCALL	_Isr_Timer,_pwmCtr
	FNCALL	_Isr_Timer,_refreshLed
	FNCALL	_refreshLed,_ledOpen
	FNCALL	intlevel1,_Isr_Timer
	global	intlevel1
	FNROOT	intlevel1
	global	_showModeStep
	global	_showNumAge
	global	_showNumAShi
	global	_showBatStep
psect	idataCOMMON,class=CODE,space=0,delta=2,noexec
global __pidataCOMMON
__pidataCOMMON:
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\number.c"
	line	8

;initializer for _showModeStep
	retlw	03Fh
	line	7

;initializer for _showNumAge
	retlw	07Fh
	line	6

;initializer for _showNumAShi
	retlw	07Fh
psect	idataBANK0,class=CODE,space=0,delta=2,noexec
global __pidataBANK0
__pidataBANK0:
	line	9

;initializer for _showBatStep
	retlw	03h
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
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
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
	retlw	076h
	retlw	050h
	global __end_of_numArray
__end_of_numArray:
	global	_numArray
	global	_adresult
	global	_B_OnOff
	global	_B_MainLoop
	global	_power_ad
	global	_hotData
	global	_workTime
	global	_count900s
	global	_sleepTime
	global	_ledCnt
	global	_test_adc
	global	_lhTime
	global	_batStep
	global	_duty4
	global	_duty3
	global	_duty2
	global	_duty1
	global	_pwmTime
	global	_hotStep
	global	_keyNum
	global	_lowBatFlag
	global	_lowBatTime
	global	_chrgPWMFlag
	global	_beepTime
	global	_chrgFullFlag
	global	_chrgWaitTime
	global	_keyCount
	global	_longPressFlag
	global	_workStep
	global	_count1s
	global	_chrgFlag
	global	_MainTime
	global	_ledStep
	global	_motorStep
	global	_result
	global	_firstShowCount
psect	nvBANK1,class=BANK1,space=1,noexec
global __pnvBANK1
__pnvBANK1:
_firstShowCount:
       ds      2

	global	_PWMCON2
_PWMCON2	set	29
	global	_PWMT4L
_PWMT4L	set	28
	global	_PWMD4L
_PWMD4L	set	27
	global	_PWMTH
_PWMTH	set	24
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
	global	_IOCB
_IOCB	set	9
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
	global	_RBIE
_RBIE	set	91
	global	_PEIE
_PEIE	set	94
	global	_GIE
_GIE	set	95
	global	_RB2
_RB2	set	50
	global	_RB3
_RB3	set	51
	global	_RB4
_RB4	set	52
	global	_RB5
_RB5	set	53
	global	_RB6
_RB6	set	54
	global	_RB7
_RB7	set	55
	global	_ADRESH
_ADRESH	set	153
	global	_ADRESL
_ADRESL	set	152
	global	_ADCON1
_ADCON1	set	150
	global	_ADCON0
_ADCON0	set	149
	global	_IOCA
_IOCA	set	137
	global	_WPUA
_WPUA	set	136
	global	_PORTA
_PORTA	set	134
	global	_TRISA
_TRISA	set	133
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
	global	_RA5
_RA5	set	1077
	global	_PORTC
_PORTC	set	262
	global	_TRISC
_TRISC	set	261
; #config settings
	file	"D375_SC8F073AD720SA_.as"
	line	#
psect cinit,class=CODE,delta=2
global start_initialization
start_initialization:

global __initialization
__initialization:
psect	bitbssCOMMON,class=COMMON,bit,space=1,noexec
global __pbitbssCOMMON
__pbitbssCOMMON:
_B_OnOff:
       ds      1

_B_MainLoop:
       ds      1

psect	bssCOMMON,class=COMMON,space=1,noexec
global __pbssCOMMON
__pbssCOMMON:
_adresult:
       ds      2

psect	dataCOMMON,class=COMMON,space=1,noexec
global __pdataCOMMON
__pdataCOMMON:
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\number.c"
	line	8
_showModeStep:
       ds      1

psect	dataCOMMON
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\number.c"
	line	7
_showNumAge:
       ds      1

psect	dataCOMMON
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\number.c"
	line	6
_showNumAShi:
       ds      1

psect	bssBANK0,class=BANK0,space=1,noexec
global __pbssBANK0
__pbssBANK0:
_power_ad:
       ds      2

_hotData:
       ds      2

_workTime:
       ds      2

_count900s:
       ds      2

_sleepTime:
       ds      2

_ledCnt:
       ds      1

_test_adc:
       ds      1

_lhTime:
       ds      1

_batStep:
       ds      1

_duty4:
       ds      1

_duty3:
       ds      1

_duty2:
       ds      1

_duty1:
       ds      1

_pwmTime:
       ds      1

_hotStep:
       ds      1

_keyNum:
       ds      1

_lowBatFlag:
       ds      1

_lowBatTime:
       ds      1

_chrgPWMFlag:
       ds      1

_beepTime:
       ds      1

_chrgFullFlag:
       ds      1

_chrgWaitTime:
       ds      1

_keyCount:
       ds      1

_longPressFlag:
       ds      1

_workStep:
       ds      1

_count1s:
       ds      1

_chrgFlag:
       ds      1

_MainTime:
       ds      1

_ledStep:
       ds      1

_motorStep:
       ds      1

psect	dataBANK0,class=BANK0,space=1,noexec
global __pdataBANK0
__pdataBANK0:
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\number.c"
	line	9
_showBatStep:
       ds      1

psect	bssBANK1,class=BANK1,space=1,noexec
global __pbssBANK1
__pbssBANK1:
_result:
       ds      2

	file	"D375_SC8F073AD720SA_.as"
	line	#
; Initialize objects allocated to BANK0
	global __pidataBANK0
psect cinit,class=CODE,delta=2,merge=1
	fcall	__pidataBANK0+0		;fetch initializer
	movwf	__pdataBANK0+0&07fh		
; Initialize objects allocated to COMMON
	global __pidataCOMMON
psect cinit,class=CODE,delta=2,merge=1
	fcall	__pidataCOMMON+0		;fetch initializer
	movwf	__pdataCOMMON+0&07fh		
	fcall	__pidataCOMMON+1		;fetch initializer
	movwf	__pdataCOMMON+1&07fh		
	fcall	__pidataCOMMON+2		;fetch initializer
	movwf	__pdataCOMMON+2&07fh		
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
	bsf	status, 5	;RP0=1, select bank1
	clrf	((__pbssBANK1)+0)&07Fh
	clrf	((__pbssBANK1)+1)&07Fh
; Clear objects allocated to BANK0
psect cinit,class=CODE,delta=2,merge=1
	bcf	status, 7	;select IRP bank0
	movlw	low(__pbssBANK0)
	movwf	fsr
	movlw	low((__pbssBANK0)+023h)
	fcall	clear_ram0
; Clear objects allocated to COMMON
psect cinit,class=CODE,delta=2,merge=1
	clrf	((__pbssCOMMON)+0)&07Fh
	clrf	((__pbssCOMMON)+1)&07Fh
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
?_pwmCtr:	; 1 bytes @ 0x0
??_pwmCtr:	; 1 bytes @ 0x0
?_Init_System:	; 1 bytes @ 0x0
?_Isr_Timer:	; 1 bytes @ 0x0
?_Sleep_Mode:	; 1 bytes @ 0x0
?_checkKeyAD:	; 1 bytes @ 0x0
?_checkBatAD:	; 1 bytes @ 0x0
?_checkHotAD:	; 1 bytes @ 0x0
?_pwmOn:	; 1 bytes @ 0x0
?_pwmOff:	; 1 bytes @ 0x0
?_chrgCtr:	; 1 bytes @ 0x0
?_workCtr:	; 1 bytes @ 0x0
?_keyRead:	; 1 bytes @ 0x0
?_keyCtr:	; 1 bytes @ 0x0
?_showCtr:	; 1 bytes @ 0x0
?_main:	; 1 bytes @ 0x0
?_ledOpen:	; 1 bytes @ 0x0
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
??_Sleep_Mode:	; 1 bytes @ 0x0
?_ADC_Sample:	; 1 bytes @ 0x0
??_pwmOff:	; 1 bytes @ 0x0
?_setMode2:	; 1 bytes @ 0x0
?_setMode3:	; 1 bytes @ 0x0
?_setMode4:	; 1 bytes @ 0x0
??_showCtr:	; 1 bytes @ 0x0
?___bmul:	; 1 bytes @ 0x0
	global	?___wmul
?___wmul:	; 2 bytes @ 0x0
	global	?___lwdiv
?___lwdiv:	; 2 bytes @ 0x0
	global	?___ftpack
?___ftpack:	; 3 bytes @ 0x0
	global	ADC_Sample@adldo
ADC_Sample@adldo:	; 1 bytes @ 0x0
	global	___bmul@multiplicand
___bmul@multiplicand:	; 1 bytes @ 0x0
	global	setMode2@maxTime
setMode2@maxTime:	; 2 bytes @ 0x0
	global	setMode3@maxTime
setMode3@maxTime:	; 2 bytes @ 0x0
	global	setMode4@maxTime
setMode4@maxTime:	; 2 bytes @ 0x0
	global	___wmul@multiplier
___wmul@multiplier:	; 2 bytes @ 0x0
	global	___lwdiv@divisor
___lwdiv@divisor:	; 2 bytes @ 0x0
	global	___ftpack@arg
___ftpack@arg:	; 3 bytes @ 0x0
	ds	1
??_ADC_Sample:	; 1 bytes @ 0x1
??___bmul:	; 1 bytes @ 0x1
	global	___bmul@product
___bmul@product:	; 1 bytes @ 0x1
	ds	1
	global	setMode2@halfTime
setMode2@halfTime:	; 1 bytes @ 0x2
	global	setMode3@halfTime
setMode3@halfTime:	; 1 bytes @ 0x2
	global	setMode4@halfTime
setMode4@halfTime:	; 1 bytes @ 0x2
	global	___bmul@multiplier
___bmul@multiplier:	; 1 bytes @ 0x2
	global	___wmul@multiplicand
___wmul@multiplicand:	; 2 bytes @ 0x2
	global	___lwdiv@dividend
___lwdiv@dividend:	; 2 bytes @ 0x2
	ds	1
??_pwmOn:	; 1 bytes @ 0x3
	global	setMode2@curDuty
setMode2@curDuty:	; 1 bytes @ 0x3
	global	setMode3@curDuty
setMode3@curDuty:	; 1 bytes @ 0x3
	global	setMode4@curDuty
setMode4@curDuty:	; 1 bytes @ 0x3
	global	___ftpack@exp
___ftpack@exp:	; 1 bytes @ 0x3
	ds	1
??_setMode2:	; 1 bytes @ 0x4
??_setMode3:	; 1 bytes @ 0x4
??_setMode4:	; 1 bytes @ 0x4
??___wmul:	; 1 bytes @ 0x4
??___lwdiv:	; 1 bytes @ 0x4
	global	___ftpack@sign
___ftpack@sign:	; 1 bytes @ 0x4
	global	___lwdiv@counter
___lwdiv@counter:	; 1 bytes @ 0x4
	global	___wmul@product
___wmul@product:	; 2 bytes @ 0x4
	ds	1
??___ftpack:	; 1 bytes @ 0x5
	global	ADC_Sample@j
ADC_Sample@j:	; 1 bytes @ 0x5
	global	___lwdiv@quotient
___lwdiv@quotient:	; 2 bytes @ 0x5
	ds	1
?_setMode:	; 1 bytes @ 0x6
	global	ADC_Sample@adch
ADC_Sample@adch:	; 1 bytes @ 0x6
	global	setMode@maxTime
setMode@maxTime:	; 2 bytes @ 0x6
	ds	1
??_chrgCtr:	; 1 bytes @ 0x7
	global	ADC_Sample@i
ADC_Sample@i:	; 1 bytes @ 0x7
	ds	1
	global	?___lwtoft
?___lwtoft:	; 3 bytes @ 0x8
	global	setMode@halfTime
setMode@halfTime:	; 1 bytes @ 0x8
	global	___lwtoft@c
___lwtoft@c:	; 2 bytes @ 0x8
	global	ADC_Sample@adsum
ADC_Sample@adsum:	; 4 bytes @ 0x8
	ds	1
	global	setMode@waitTime
setMode@waitTime:	; 1 bytes @ 0x9
	ds	1
	global	setMode@curDuty
setMode@curDuty:	; 1 bytes @ 0xA
	ds	1
??_setMode:	; 1 bytes @ 0xB
??___lwtoft:	; 1 bytes @ 0xB
	global	?___ftdiv
?___ftdiv:	; 3 bytes @ 0xB
	global	___ftdiv@f2
___ftdiv@f2:	; 3 bytes @ 0xB
	ds	1
	global	ADC_Sample@admin
ADC_Sample@admin:	; 2 bytes @ 0xC
	ds	2
	global	ADC_Sample@admax
ADC_Sample@admax:	; 2 bytes @ 0xE
	global	___ftdiv@f1
___ftdiv@f1:	; 3 bytes @ 0xE
	ds	1
	global	setMode@tempTime
setMode@tempTime:	; 2 bytes @ 0xF
	ds	1
	global	ADC_Sample@ad_temp
ADC_Sample@ad_temp:	; 2 bytes @ 0x10
	ds	1
??___ftdiv:	; 1 bytes @ 0x11
	ds	1
??_checkKeyAD:	; 1 bytes @ 0x12
??_checkHotAD:	; 1 bytes @ 0x12
??_workCtr:	; 1 bytes @ 0x12
??_keyRead:	; 1 bytes @ 0x12
	global	keyRead@keyStatus
keyRead@keyStatus:	; 1 bytes @ 0x12
	ds	1
??_keyCtr:	; 1 bytes @ 0x13
	global	keyCtr@kclick
keyCtr@kclick:	; 1 bytes @ 0x13
	ds	1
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
??_checkBatAD:	; 1 bytes @ 0x27
	global	checkBatAD@power_temp
checkBatAD@power_temp:	; 4 bytes @ 0x27
	ds	4
??_main:	; 1 bytes @ 0x2B
;!
;!Data Sizes:
;!    Strings     0
;!    Constant    13
;!    Data        4
;!    BSS         39
;!    Persistent  2
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMMON           14      5      11
;!    BANK0            80     43      79
;!    BANK1            80      0       4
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
;!    _main->_checkBatAD
;!    _setMode->___wmul
;!    _pwmOn->___bmul
;!    _checkHotAD->_ADC_Sample
;!    _keyCtr->_keyRead
;!    _checkKeyAD->_ADC_Sample
;!    _chrgCtr->___lwdiv
;!    _checkBatAD->___fttol
;!    ___lwtoft->___ftpack
;!    ___fttol->___ftdiv
;!    ___ftdiv->___lwtoft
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
;! (0) _main                                                 0     0      0   17648
;!                        _Init_System
;!                         _Sleep_Mode
;!                         _checkBatAD
;!                            _chrgCtr
;!                             _keyCtr
;!                            _showCtr
;!                            _workCtr
;! ---------------------------------------------------------------------------------
;! (1) _workCtr                                              4     4      0   10886
;!                                             18 BANK0      4     4      0
;!                             ___bmul
;!                            ___lwdiv
;!                         _checkHotAD
;!                             _pwmOff
;!                              _pwmOn
;!                            _setMode
;!                           _setMode2
;!                           _setMode3
;!                           _setMode4
;! ---------------------------------------------------------------------------------
;! (2) _setMode4                                             6     2      4    1489
;!                                              0 BANK0      6     2      4
;! ---------------------------------------------------------------------------------
;! (2) _setMode3                                             6     2      4    1489
;!                                              0 BANK0      6     2      4
;! ---------------------------------------------------------------------------------
;! (2) _setMode2                                             6     2      4    2331
;!                                              0 BANK0      6     2      4
;! ---------------------------------------------------------------------------------
;! (2) _setMode                                             11     6      5    3437
;!                                              6 BANK0     11     6      5
;!                             ___wmul
;! ---------------------------------------------------------------------------------
;! (3) ___wmul                                               6     2      4     396
;!                                              0 BANK0      6     2      4
;! ---------------------------------------------------------------------------------
;! (2) _pwmOn                                                0     0      0     266
;!                             ___bmul
;! ---------------------------------------------------------------------------------
;! (3) ___bmul                                               3     2      1     266
;!                                              0 BANK0      3     2      1
;! ---------------------------------------------------------------------------------
;! (2) _pwmOff                                               0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _checkHotAD                                           0     0      0     977
;!                         _ADC_Sample
;! ---------------------------------------------------------------------------------
;! (1) _showCtr                                              1     1      0       0
;!                                              0 BANK0      1     1      0
;! ---------------------------------------------------------------------------------
;! (1) _keyCtr                                               1     1      0    1073
;!                                             19 BANK0      1     1      0
;!                            _keyRead
;! ---------------------------------------------------------------------------------
;! (2) _keyRead                                              1     1      0    1008
;!                                             18 BANK0      1     1      0
;!                         _checkKeyAD
;! ---------------------------------------------------------------------------------
;! (3) _checkKeyAD                                           0     0      0     977
;!                         _ADC_Sample
;! ---------------------------------------------------------------------------------
;! (1) _chrgCtr                                              4     4      0     631
;!                                              7 BANK0      4     4      0
;!                            ___lwdiv
;! ---------------------------------------------------------------------------------
;! (2) ___lwdiv                                              7     3      4     631
;!                                              0 BANK0      7     3      4
;! ---------------------------------------------------------------------------------
;! (1) _checkBatAD                                           4     4      0    5058
;!                                             39 BANK0      4     4      0
;!                         _ADC_Sample
;!                            ___ftdiv
;!                            ___fttol
;!                           ___lwtoft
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
;! (3) _ADC_Sample                                          18    17      1     977
;!                                              0 BANK0     18    17      1
;! ---------------------------------------------------------------------------------
;! (1) _Sleep_Mode                                           0     0      0       0
;!                        _Init_System
;! ---------------------------------------------------------------------------------
;! (2) _Init_System                                          0     0      0       0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 3
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (5) _Isr_Timer                                            3     3      0    1263
;!                                              2 COMMON     3     3      0
;!                             _pwmCtr
;!                         _refreshLed
;! ---------------------------------------------------------------------------------
;! (6) _refreshLed                                           0     0      0    1263
;!                            _ledOpen
;! ---------------------------------------------------------------------------------
;! (7) _ledOpen                                              2     1      1    1263
;!                                              0 COMMON     2     1      1
;! ---------------------------------------------------------------------------------
;! (6) _pwmCtr                                               0     0      0       0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 7
;! ---------------------------------------------------------------------------------
;!
;! Call Graph Graphs:
;!
;! _main (ROOT)
;!   _Init_System
;!   _Sleep_Mode
;!     _Init_System
;!   _checkBatAD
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
;!   _chrgCtr
;!     ___lwdiv
;!   _keyCtr
;!     _keyRead
;!       _checkKeyAD
;!         _ADC_Sample
;!   _showCtr
;!   _workCtr
;!     ___bmul
;!     ___lwdiv
;!     _checkHotAD
;!       _ADC_Sample
;!     _pwmOff
;!     _pwmOn
;!       ___bmul
;!     _setMode
;!       ___wmul
;!     _setMode2
;!     _setMode3
;!     _setMode4
;!
;! _Isr_Timer (ROOT)
;!   _pwmCtr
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
;!BANK1               50      0       4       6        5.0%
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
;!DATA                 0      0      5E       9        0.0%
;!ABS                  0      0      5E       8        0.0%
;!NULL                 0      0       0       0        0.0%
;!STACK                0      0       0       2        0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 1201 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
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
;;		_Init_System
;;		_Sleep_Mode
;;		_checkBatAD
;;		_chrgCtr
;;		_keyCtr
;;		_showCtr
;;		_workCtr
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext,global,class=CODE,delta=2,split=1,group=0
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	1201
global __pmaintext
__pmaintext:	;psect for function _main
psect	maintext
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	1201
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
;incstack = 0
	opt	stack 1
; Regs used in _main: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	1204
	
l5479:	
;main.c: 1204: Init_System();
	fcall	_Init_System
	line	1205
	
l5481:	
;main.c: 1205: beepTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_beepTime)
	line	1206
	
l5483:	
;main.c: 1206: firstShowCount = 200;
	movlw	0C8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_firstShowCount)^080h
	clrf	(_firstShowCount+1)^080h
	line	1211
	
l5485:	
;main.c: 1208: {
;main.c: 1211: if(B_MainLoop)
	btfss	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	goto	u5541
	goto	u5540
u5541:
	goto	l5485
u5540:
	line	1213
	
l5487:	
;main.c: 1212: {
;main.c: 1213: B_MainLoop = 0;
	bcf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	line	1214
# 1214 "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
clrwdt ;# 
psect	maintext
	line	1215
	
l5489:	
;main.c: 1215: if(chrgFlag == 0 && lowBatFlag == 0)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u5551
	goto	u5550
u5551:
	goto	l1193
u5550:
	
l5491:	
	movf	((_lowBatFlag)),w
	btfss	status,2
	goto	u5561
	goto	u5560
u5561:
	goto	l1193
u5560:
	line	1216
	
l5493:	
;main.c: 1216: keyCtr();
	fcall	_keyCtr
	
l1193:	
	line	1217
;main.c: 1217: workCtr();
	fcall	_workCtr
	line	1218
;main.c: 1218: chrgCtr();
	fcall	_chrgCtr
	line	1219
	
l5495:	
;main.c: 1219: if(firstShowCount == 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstShowCount)^080h),w
iorwf	((_firstShowCount+1)^080h),w
	btfss	status,2
	goto	u5571
	goto	u5570
u5571:
	goto	l5499
u5570:
	line	1221
	
l5497:	
;main.c: 1220: {
;main.c: 1221: showCtr();
	fcall	_showCtr
	line	1222
;main.c: 1222: }
	goto	l5501
	line	1225
	
l5499:	
;main.c: 1223: else
;main.c: 1224: {
;main.c: 1225: showNumAShi = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumAShi)
	line	1226
;main.c: 1226: showNumAge = 0x7F;
	movlw	low(07Fh)
	movwf	(_showNumAge)
	line	1227
;main.c: 1227: showModeStep = 0x3F;
	movlw	low(03Fh)
	movwf	(_showModeStep)
	line	1228
;main.c: 1228: showBatStep = 0x03;
	movlw	low(03h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_showBatStep)
	line	1230
	
l5501:	
;main.c: 1229: }
;main.c: 1230: checkBatAD();
	fcall	_checkBatAD
	line	1231
	
l5503:	
;main.c: 1231: if(workStep == 0 && keyCount == 0 && chrgFlag == 0 && firstShowCount == 0)
	movf	((_workStep)),w
	btfss	status,2
	goto	u5581
	goto	u5580
u5581:
	goto	l5517
u5580:
	
l5505:	
	movf	((_keyCount)),w
	btfss	status,2
	goto	u5591
	goto	u5590
u5591:
	goto	l5517
u5590:
	
l5507:	
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u5601
	goto	u5600
u5601:
	goto	l5517
u5600:
	
l5509:	
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstShowCount)^080h),w
iorwf	((_firstShowCount+1)^080h),w
	btfss	status,2
	goto	u5611
	goto	u5610
u5611:
	goto	l5517
u5610:
	line	1234
	
l5511:	
;main.c: 1232: {
;main.c: 1234: if(++sleepTime > 250)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_sleepTime),f
	skipnz
	incf	(_sleepTime+1),f
	movlw	0
	subwf	((_sleepTime+1)),w
	movlw	0FBh
	skipnz
	subwf	((_sleepTime)),w
	skipc
	goto	u5621
	goto	u5620
u5621:
	goto	l1192
u5620:
	line	1236
	
l5513:	
;main.c: 1235: {
;main.c: 1236: sleepTime = 0;
	clrf	(_sleepTime)
	clrf	(_sleepTime+1)
	line	1237
	
l5515:	
;main.c: 1237: Sleep_Mode();
	fcall	_Sleep_Mode
	goto	l5485
	line	1242
	
l5517:	
;main.c: 1240: else
;main.c: 1241: {
;main.c: 1242: sleepTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_sleepTime)
	clrf	(_sleepTime+1)
	goto	l5485
	line	1246
	
l1192:	
	goto	l5485
	global	start
	ljmp	start
	opt stack 0
	line	1248
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_workCtr

;; *************** function _workCtr *****************
;; Defined at:
;;		line 708 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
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
;;      Temps:          0       4       0       0
;;      Totals:         0       4       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		___bmul
;;		___lwdiv
;;		_checkHotAD
;;		_pwmOff
;;		_pwmOn
;;		_setMode
;;		_setMode2
;;		_setMode3
;;		_setMode4
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1,local,class=CODE,delta=2,merge=1,group=0
	line	708
global __ptext1
__ptext1:	;psect for function _workCtr
psect	text1
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	708
	global	__size_of_workCtr
	__size_of_workCtr	equ	__end_of_workCtr-_workCtr
	
_workCtr:	
;incstack = 0
	opt	stack 2
; Regs used in _workCtr: [wreg+status,2+status,0+pclath+cstack]
	line	710
	
l5151:	
;main.c: 710: if(beepTime > 0)
	movf	((_beepTime)),w
	btfsc	status,2
	goto	u4681
	goto	u4680
u4681:
	goto	l1027
u4680:
	line	712
	
l5153:	
;main.c: 711: {
;main.c: 712: beepTime--;
	decf	(_beepTime),f
	line	713
;main.c: 713: }
	goto	l5155
	line	714
	
l1027:	
	line	716
;main.c: 714: else
;main.c: 715: {
;main.c: 716: PORTA &= 0xDF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(134)^080h+(5/8),(5)&7	;volatile
	line	718
	
l5155:	
;main.c: 717: }
;main.c: 718: if(firstShowCount > 0)
	bsf	status, 5	;RP0=1, select bank1
	movf	((_firstShowCount)^080h),w
iorwf	((_firstShowCount+1)^080h),w
	btfsc	status,2
	goto	u4691
	goto	u4690
u4691:
	goto	l5165
u4690:
	line	720
	
l5157:	
;main.c: 719: {
;main.c: 720: firstShowCount--;
	movlw	01h
	subwf	(_firstShowCount)^080h,f
	movlw	0
	skipc
	decf	(_firstShowCount+1)^080h,f
	subwf	(_firstShowCount+1)^080h,f
	line	721
;main.c: 721: if(power_ad > 3000)
	movlw	0Bh
	bcf	status, 5	;RP0=0, select bank0
	subwf	(_power_ad+1),w	;volatile
	movlw	0B9h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipc
	goto	u4701
	goto	u4700
u4701:
	goto	l5163
u4700:
	line	723
	
l5159:	
;main.c: 722: {
;main.c: 723: if(batStep < (1 + ((power_ad-3000)/400)))
	movlw	090h
	movwf	(___lwdiv@divisor)
	movlw	01h
	movwf	((___lwdiv@divisor))+1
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
	addlw	low(01h)
	movwf	(??_workCtr+0)+0
	movf	(1+(?___lwdiv)),w
	skipnc
	addlw	1
	addlw	high(01h)
	movwf	1+(??_workCtr+0)+0
	movf	(_batStep),w
	movwf	(??_workCtr+2)+0
	clrf	(??_workCtr+2)+0+1
	movf	1+(??_workCtr+0)+0,w
	subwf	1+(??_workCtr+2)+0,w
	skipz
	goto	u4715
	movf	0+(??_workCtr+0)+0,w
	subwf	0+(??_workCtr+2)+0,w
u4715:
	skipnc
	goto	u4711
	goto	u4710
u4711:
	goto	l5165
u4710:
	line	725
	
l5161:	
;main.c: 724: {
;main.c: 725: batStep++;
	incf	(_batStep),f
	goto	l5165
	line	730
	
l5163:	
;main.c: 728: else
;main.c: 729: {
;main.c: 730: batStep = 0;
	clrf	(_batStep)
	line	736
	
l5165:	
;main.c: 731: }
;main.c: 732: }
;main.c: 736: if(count1s == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_count1s)),w
	btfss	status,2
	goto	u4721
	goto	u4720
u4721:
	goto	l5175
u4720:
	line	738
	
l5167:	
;main.c: 737: {
;main.c: 738: if(workStep)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u4731
	goto	u4730
u4731:
	goto	l5173
u4730:
	line	740
	
l5169:	
;main.c: 739: {
;main.c: 740: if(++count900s >= 1800)
	incf	(_count900s),f
	skipnz
	incf	(_count900s+1),f
	movlw	07h
	subwf	((_count900s+1)),w
	movlw	08h
	skipnz
	subwf	((_count900s)),w
	skipc
	goto	u4741
	goto	u4740
u4741:
	goto	l5175
u4740:
	line	742
	
l5171:	
;main.c: 741: {
;main.c: 742: count900s = 0;
	clrf	(_count900s)
	clrf	(_count900s+1)
	line	743
;main.c: 743: workStep = 0;
	clrf	(_workStep)
	line	744
;main.c: 744: motorStep = 0;
	clrf	(_motorStep)
	line	745
;main.c: 745: hotStep = 0;
	clrf	(_hotStep)
	line	746
;main.c: 746: ledStep = 0;
	clrf	(_ledStep)
	goto	l5175
	line	751
	
l5173:	
;main.c: 749: else
;main.c: 750: {
;main.c: 751: count900s = 0;
	clrf	(_count900s)
	clrf	(_count900s+1)
	line	754
	
l5175:	
;main.c: 752: }
;main.c: 753: }
;main.c: 754: workTime++;
	incf	(_workTime),f
	skipnz
	incf	(_workTime+1),f
	line	755
	
l5177:	
;main.c: 755: if(motorStep == 1)
		decf	((_motorStep)),w
	btfss	status,2
	goto	u4751
	goto	u4750
u4751:
	goto	l5195
u4750:
	line	758
	
l5179:	
;main.c: 756: {
;main.c: 758: if(lhTime < 3)
	movlw	low(03h)
	subwf	(_lhTime),w
	skipnc
	goto	u4761
	goto	u4760
u4761:
	goto	l5183
u4760:
	line	760
	
l5181:	
;main.c: 759: {
;main.c: 760: setMode(52,26,0,6);
	movlw	034h
	movwf	(setMode@maxTime)
	clrf	(setMode@maxTime+1)
	movlw	low(01Ah)
	movwf	(setMode@halfTime)
	clrf	(setMode@waitTime)
	movlw	low(06h)
	movwf	(setMode@curDuty)
	fcall	_setMode
	line	761
;main.c: 761: }
	goto	l5189
	line	762
	
l5183:	
;main.c: 762: else if(lhTime < 6)
	movlw	low(06h)
	subwf	(_lhTime),w
	skipnc
	goto	u4771
	goto	u4770
u4771:
	goto	l5187
u4770:
	line	764
	
l5185:	
;main.c: 763: {
;main.c: 764: setMode(26,13,0,6);
	movlw	01Ah
	movwf	(setMode@maxTime)
	clrf	(setMode@maxTime+1)
	movlw	low(0Dh)
	movwf	(setMode@halfTime)
	clrf	(setMode@waitTime)
	movlw	low(06h)
	movwf	(setMode@curDuty)
	fcall	_setMode
	line	765
;main.c: 765: }
	goto	l5189
	line	768
	
l5187:	
;main.c: 766: else
;main.c: 767: {
;main.c: 768: setMode(16,8,0,6);
	movlw	010h
	movwf	(setMode@maxTime)
	clrf	(setMode@maxTime+1)
	movlw	low(08h)
	movwf	(setMode@halfTime)
	clrf	(setMode@waitTime)
	movlw	low(06h)
	movwf	(setMode@curDuty)
	fcall	_setMode
	line	770
	
l5189:	
;main.c: 769: }
;main.c: 770: if(workTime == 0 && ++lhTime >= 9)
	movf	((_workTime)),w
iorwf	((_workTime+1)),w
	btfss	status,2
	goto	u4781
	goto	u4780
u4781:
	goto	l5341
u4780:
	
l5191:	
	movlw	low(09h)
	incf	(_lhTime),f
	subwf	((_lhTime)),w
	skipc
	goto	u4791
	goto	u4790
u4791:
	goto	l5341
u4790:
	line	772
	
l5193:	
;main.c: 771: {
;main.c: 772: lhTime = 0;
	clrf	(_lhTime)
	goto	l5341
	line	775
	
l5195:	
;main.c: 775: else if(motorStep == 2)
		movlw	2
	xorwf	((_motorStep)),w
	btfss	status,2
	goto	u4801
	goto	u4800
u4801:
	goto	l5213
u4800:
	line	778
	
l5197:	
;main.c: 776: {
;main.c: 778: if(lhTime < 3)
	movlw	low(03h)
	subwf	(_lhTime),w
	skipnc
	goto	u4811
	goto	u4810
u4811:
	goto	l5201
u4810:
	line	780
	
l5199:	
;main.c: 779: {
;main.c: 780: setMode(50,21,4,6);
	movlw	032h
	movwf	(setMode@maxTime)
	clrf	(setMode@maxTime+1)
	movlw	low(015h)
	movwf	(setMode@halfTime)
	movlw	low(04h)
	movwf	(setMode@waitTime)
	movlw	low(06h)
	movwf	(setMode@curDuty)
	fcall	_setMode
	line	781
;main.c: 781: }
	goto	l5207
	line	782
	
l5201:	
;main.c: 782: else if(lhTime < 6)
	movlw	low(06h)
	subwf	(_lhTime),w
	skipnc
	goto	u4821
	goto	u4820
u4821:
	goto	l5205
u4820:
	line	784
	
l5203:	
;main.c: 783: {
;main.c: 784: setMode(24,10,2,6);
	movlw	018h
	movwf	(setMode@maxTime)
	clrf	(setMode@maxTime+1)
	movlw	low(0Ah)
	movwf	(setMode@halfTime)
	movlw	low(02h)
	movwf	(setMode@waitTime)
	movlw	low(06h)
	movwf	(setMode@curDuty)
	fcall	_setMode
	line	785
;main.c: 785: }
	goto	l5207
	line	788
	
l5205:	
;main.c: 786: else
;main.c: 787: {
;main.c: 788: setMode(16,6,2,6);
	movlw	010h
	movwf	(setMode@maxTime)
	clrf	(setMode@maxTime+1)
	movlw	low(06h)
	movwf	(setMode@halfTime)
	movlw	low(02h)
	movwf	(setMode@waitTime)
	movlw	low(06h)
	movwf	(setMode@curDuty)
	fcall	_setMode
	line	790
	
l5207:	
;main.c: 789: }
;main.c: 790: if(workTime == 0 && ++lhTime >= 9)
	movf	((_workTime)),w
iorwf	((_workTime+1)),w
	btfss	status,2
	goto	u4831
	goto	u4830
u4831:
	goto	l5341
u4830:
	
l5209:	
	movlw	low(09h)
	incf	(_lhTime),f
	subwf	((_lhTime)),w
	skipc
	goto	u4841
	goto	u4840
u4841:
	goto	l5341
u4840:
	goto	l5193
	line	795
	
l5213:	
;main.c: 795: else if(motorStep == 3)
		movlw	3
	xorwf	((_motorStep)),w
	btfss	status,2
	goto	u4851
	goto	u4850
u4851:
	goto	l5235
u4850:
	line	797
	
l5215:	
;main.c: 796: {
;main.c: 797: if(lhTime < 3)
	movlw	low(03h)
	subwf	(_lhTime),w
	skipnc
	goto	u4861
	goto	u4860
u4861:
	goto	l5219
u4860:
	line	799
	
l5217:	
;main.c: 798: {
;main.c: 799: setMode2(310,208,6);
	movlw	036h
	movwf	(setMode2@maxTime)
	movlw	01h
	movwf	((setMode2@maxTime))+1
	movlw	low(0D0h)
	movwf	(setMode2@halfTime)
	movlw	low(06h)
	movwf	(setMode2@curDuty)
	fcall	_setMode2
	line	800
;main.c: 800: }
	goto	l5229
	line	801
	
l5219:	
;main.c: 801: else if(lhTime < 6)
	movlw	low(06h)
	subwf	(_lhTime),w
	skipnc
	goto	u4871
	goto	u4870
u4871:
	goto	l5223
u4870:
	line	803
	
l5221:	
;main.c: 802: {
;main.c: 803: setMode2(260,208,6);
	movlw	04h
	movwf	(setMode2@maxTime)
	movlw	01h
	movwf	((setMode2@maxTime))+1
	movlw	low(0D0h)
	movwf	(setMode2@halfTime)
	movlw	low(06h)
	movwf	(setMode2@curDuty)
	fcall	_setMode2
	line	804
;main.c: 804: }
	goto	l5229
	line	805
	
l5223:	
;main.c: 805: else if(lhTime < 8)
	movlw	low(08h)
	subwf	(_lhTime),w
	skipnc
	goto	u4881
	goto	u4880
u4881:
	goto	l5227
u4880:
	line	807
	
l5225:	
;main.c: 806: {
;main.c: 807: setMode2(104,52,6);
	movlw	068h
	movwf	(setMode2@maxTime)
	clrf	(setMode2@maxTime+1)
	movlw	low(034h)
	movwf	(setMode2@halfTime)
	movlw	low(06h)
	movwf	(setMode2@curDuty)
	fcall	_setMode2
	line	808
;main.c: 808: }
	goto	l5229
	line	811
	
l5227:	
;main.c: 809: else
;main.c: 810: {
;main.c: 811: setMode2(364,260,6);
	movlw	06Ch
	movwf	(setMode2@maxTime)
	movlw	01h
	movwf	((setMode2@maxTime))+1
	movlw	low(04h)
	movwf	(setMode2@halfTime)
	movlw	low(06h)
	movwf	(setMode2@curDuty)
	fcall	_setMode2
	line	813
	
l5229:	
;main.c: 812: }
;main.c: 813: if(workTime == 0 && ++lhTime >= 9)
	movf	((_workTime)),w
iorwf	((_workTime+1)),w
	btfss	status,2
	goto	u4891
	goto	u4890
u4891:
	goto	l5341
u4890:
	
l5231:	
	movlw	low(09h)
	incf	(_lhTime),f
	subwf	((_lhTime)),w
	skipc
	goto	u4901
	goto	u4900
u4901:
	goto	l5341
u4900:
	goto	l5193
	line	818
	
l5235:	
;main.c: 818: else if(motorStep == 4)
		movlw	4
	xorwf	((_motorStep)),w
	btfss	status,2
	goto	u4911
	goto	u4910
u4911:
	goto	l5253
u4910:
	line	820
	
l5237:	
;main.c: 819: {
;main.c: 820: if(lhTime < 3)
	movlw	low(03h)
	subwf	(_lhTime),w
	skipnc
	goto	u4921
	goto	u4920
u4921:
	goto	l5241
u4920:
	line	822
	
l5239:	
;main.c: 821: {
;main.c: 822: setMode2(310,208,6);
	movlw	036h
	movwf	(setMode2@maxTime)
	movlw	01h
	movwf	((setMode2@maxTime))+1
	movlw	low(0D0h)
	movwf	(setMode2@halfTime)
	movlw	low(06h)
	movwf	(setMode2@curDuty)
	fcall	_setMode2
	line	823
;main.c: 823: }
	goto	l5247
	line	824
	
l5241:	
;main.c: 824: else if(lhTime < 6)
	movlw	low(06h)
	subwf	(_lhTime),w
	skipnc
	goto	u4931
	goto	u4930
u4931:
	goto	l5245
u4930:
	line	826
	
l5243:	
;main.c: 825: {
;main.c: 826: setMode3(156,104,6);
	movlw	09Ch
	movwf	(setMode3@maxTime)
	clrf	(setMode3@maxTime+1)
	movlw	low(068h)
	movwf	(setMode3@halfTime)
	movlw	low(06h)
	movwf	(setMode3@curDuty)
	fcall	_setMode3
	line	827
;main.c: 827: }
	goto	l5247
	line	830
	
l5245:	
;main.c: 828: else
;main.c: 829: {
;main.c: 830: setMode4(104,52,6);
	movlw	068h
	movwf	(setMode4@maxTime)
	clrf	(setMode4@maxTime+1)
	movlw	low(034h)
	movwf	(setMode4@halfTime)
	movlw	low(06h)
	movwf	(setMode4@curDuty)
	fcall	_setMode4
	line	832
	
l5247:	
;main.c: 831: }
;main.c: 832: if(workTime == 0 && ++lhTime >= 9)
	movf	((_workTime)),w
iorwf	((_workTime+1)),w
	btfss	status,2
	goto	u4941
	goto	u4940
u4941:
	goto	l5341
u4940:
	
l5249:	
	movlw	low(09h)
	incf	(_lhTime),f
	subwf	((_lhTime)),w
	skipc
	goto	u4951
	goto	u4950
u4951:
	goto	l5341
u4950:
	goto	l5193
	line	837
	
l5253:	
;main.c: 837: else if(motorStep == 5)
		movlw	5
	xorwf	((_motorStep)),w
	btfss	status,2
	goto	u4961
	goto	u4960
u4961:
	goto	l5321
u4960:
	line	839
	
l5255:	
;main.c: 838: {
;main.c: 839: if(lhTime < 1)
	movf	((_lhTime)),w
	btfss	status,2
	goto	u4971
	goto	u4970
u4971:
	goto	l5259
u4970:
	line	841
	
l5257:	
;main.c: 840: {
;main.c: 841: setMode2(240,156,6);
	movlw	0F0h
	movwf	(setMode2@maxTime)
	clrf	(setMode2@maxTime+1)
	movlw	low(09Ch)
	movwf	(setMode2@halfTime)
	movlw	low(06h)
	movwf	(setMode2@curDuty)
	fcall	_setMode2
	line	842
;main.c: 842: }
	goto	l5315
	line	843
	
l5259:	
;main.c: 843: else if(lhTime < 2)
	movlw	low(02h)
	subwf	(_lhTime),w
	skipnc
	goto	u4981
	goto	u4980
u4981:
	goto	l5263
u4980:
	line	845
	
l5261:	
;main.c: 844: {
;main.c: 845: setMode2(168,84,6);
	movlw	0A8h
	movwf	(setMode2@maxTime)
	clrf	(setMode2@maxTime+1)
	movlw	low(054h)
	movwf	(setMode2@halfTime)
	movlw	low(06h)
	movwf	(setMode2@curDuty)
	fcall	_setMode2
	line	846
;main.c: 846: }
	goto	l5315
	line	847
	
l5263:	
;main.c: 847: else if(lhTime < 3)
	movlw	low(03h)
	subwf	(_lhTime),w
	skipnc
	goto	u4991
	goto	u4990
u4991:
	goto	l5267
u4990:
	goto	l5257
	line	851
	
l5267:	
;main.c: 851: else if(lhTime < 4)
	movlw	low(04h)
	subwf	(_lhTime),w
	skipnc
	goto	u5001
	goto	u5000
u5001:
	goto	l5271
u5000:
	line	853
	
l5269:	
;main.c: 852: {
;main.c: 853: setMode3(240,156,6);
	movlw	0F0h
	movwf	(setMode3@maxTime)
	clrf	(setMode3@maxTime+1)
	movlw	low(09Ch)
	movwf	(setMode3@halfTime)
	movlw	low(06h)
	movwf	(setMode3@curDuty)
	fcall	_setMode3
	line	854
;main.c: 854: }
	goto	l5315
	line	855
	
l5271:	
;main.c: 855: else if(lhTime < 5)
	movlw	low(05h)
	subwf	(_lhTime),w
	skipnc
	goto	u5011
	goto	u5010
u5011:
	goto	l5275
u5010:
	line	857
	
l5273:	
;main.c: 856: {
;main.c: 857: setMode3(168,84,6);
	movlw	0A8h
	movwf	(setMode3@maxTime)
	clrf	(setMode3@maxTime+1)
	movlw	low(054h)
	movwf	(setMode3@halfTime)
	movlw	low(06h)
	movwf	(setMode3@curDuty)
	fcall	_setMode3
	line	858
;main.c: 858: }
	goto	l5315
	line	859
	
l5275:	
;main.c: 859: else if(lhTime < 6)
	movlw	low(06h)
	subwf	(_lhTime),w
	skipnc
	goto	u5021
	goto	u5020
u5021:
	goto	l5279
u5020:
	goto	l5269
	line	863
	
l5279:	
;main.c: 863: else if(lhTime < 7)
	movlw	low(07h)
	subwf	(_lhTime),w
	skipnc
	goto	u5031
	goto	u5030
u5031:
	goto	l5283
u5030:
	line	865
	
l5281:	
;main.c: 864: {
;main.c: 865: setMode4(240,156,6);
	movlw	0F0h
	movwf	(setMode4@maxTime)
	clrf	(setMode4@maxTime+1)
	movlw	low(09Ch)
	movwf	(setMode4@halfTime)
	movlw	low(06h)
	movwf	(setMode4@curDuty)
	fcall	_setMode4
	line	866
;main.c: 866: }
	goto	l5315
	line	867
	
l5283:	
;main.c: 867: else if(lhTime < 8)
	movlw	low(08h)
	subwf	(_lhTime),w
	skipnc
	goto	u5041
	goto	u5040
u5041:
	goto	l5287
u5040:
	line	869
	
l5285:	
;main.c: 868: {
;main.c: 869: setMode4(168,84,6);
	movlw	0A8h
	movwf	(setMode4@maxTime)
	clrf	(setMode4@maxTime+1)
	movlw	low(054h)
	movwf	(setMode4@halfTime)
	movlw	low(06h)
	movwf	(setMode4@curDuty)
	fcall	_setMode4
	line	870
;main.c: 870: }
	goto	l5315
	line	871
	
l5287:	
;main.c: 871: else if(lhTime < 9)
	movlw	low(09h)
	subwf	(_lhTime),w
	skipnc
	goto	u5051
	goto	u5050
u5051:
	goto	l5291
u5050:
	goto	l5281
	line	875
	
l5291:	
;main.c: 875: else if(lhTime < 10)
	movlw	low(0Ah)
	subwf	(_lhTime),w
	skipnc
	goto	u5061
	goto	u5060
u5061:
	goto	l5295
u5060:
	line	877
	
l5293:	
;main.c: 876: {
;main.c: 877: setMode4(84,84,6);
	movlw	054h
	movwf	(setMode4@maxTime)
	clrf	(setMode4@maxTime+1)
	movlw	low(054h)
	movwf	(setMode4@halfTime)
	movlw	low(06h)
	movwf	(setMode4@curDuty)
	fcall	_setMode4
	line	878
;main.c: 878: }
	goto	l5315
	line	879
	
l5295:	
;main.c: 879: else if(lhTime < 11)
	movlw	low(0Bh)
	subwf	(_lhTime),w
	skipnc
	goto	u5071
	goto	u5070
u5071:
	goto	l5299
u5070:
	line	881
	
l5297:	
;main.c: 880: {
;main.c: 881: setMode3(84,84,6);
	movlw	054h
	movwf	(setMode3@maxTime)
	clrf	(setMode3@maxTime+1)
	movlw	low(054h)
	movwf	(setMode3@halfTime)
	movlw	low(06h)
	movwf	(setMode3@curDuty)
	fcall	_setMode3
	line	882
;main.c: 882: }
	goto	l5315
	line	883
	
l5299:	
;main.c: 883: else if(lhTime < 12)
	movlw	low(0Ch)
	subwf	(_lhTime),w
	skipnc
	goto	u5081
	goto	u5080
u5081:
	goto	l5303
u5080:
	goto	l5293
	line	887
	
l5303:	
;main.c: 887: else if(lhTime < 13)
	movlw	low(0Dh)
	subwf	(_lhTime),w
	skipnc
	goto	u5091
	goto	u5090
u5091:
	goto	l5307
u5090:
	goto	l5297
	line	891
	
l5307:	
;main.c: 891: else if(lhTime < 14)
	movlw	low(0Eh)
	subwf	(_lhTime),w
	skipnc
	goto	u5101
	goto	u5100
u5101:
	goto	l5311
u5100:
	goto	l5293
	line	895
	
l5311:	
;main.c: 895: else if(lhTime < 15)
	movlw	low(0Fh)
	subwf	(_lhTime),w
	skipnc
	goto	u5111
	goto	u5110
u5111:
	goto	l1091
u5110:
	goto	l5297
	line	899
	
l1091:	
	
l5315:	
;main.c: 898: }
;main.c: 899: if(workTime == 0 && ++lhTime >= 15)
	movf	((_workTime)),w
iorwf	((_workTime+1)),w
	btfss	status,2
	goto	u5121
	goto	u5120
u5121:
	goto	l5341
u5120:
	
l5317:	
	movlw	low(0Fh)
	incf	(_lhTime),f
	subwf	((_lhTime)),w
	skipc
	goto	u5131
	goto	u5130
u5131:
	goto	l5341
u5130:
	goto	l5193
	line	904
	
l5321:	
;main.c: 904: else if(motorStep == 6)
		movlw	6
	xorwf	((_motorStep)),w
	btfss	status,2
	goto	u5141
	goto	u5140
u5141:
	goto	l5339
u5140:
	line	906
	
l5323:	
;main.c: 905: {
;main.c: 906: if(lhTime < 3)
	movlw	low(03h)
	subwf	(_lhTime),w
	skipnc
	goto	u5151
	goto	u5150
u5151:
	goto	l5327
u5150:
	line	908
	
l5325:	
;main.c: 907: {
;main.c: 908: setMode2(280,73,6);
	movlw	018h
	movwf	(setMode2@maxTime)
	movlw	01h
	movwf	((setMode2@maxTime))+1
	movlw	low(049h)
	movwf	(setMode2@halfTime)
	movlw	low(06h)
	movwf	(setMode2@curDuty)
	fcall	_setMode2
	line	909
;main.c: 909: }
	goto	l5333
	line	910
	
l5327:	
;main.c: 910: else if(lhTime < 6)
	movlw	low(06h)
	subwf	(_lhTime),w
	skipnc
	goto	u5161
	goto	u5160
u5161:
	goto	l5331
u5160:
	line	912
	
l5329:	
;main.c: 911: {
;main.c: 912: setMode2(210,73,6);
	movlw	0D2h
	movwf	(setMode2@maxTime)
	clrf	(setMode2@maxTime+1)
	movlw	low(049h)
	movwf	(setMode2@halfTime)
	movlw	low(06h)
	movwf	(setMode2@curDuty)
	fcall	_setMode2
	line	913
;main.c: 913: }
	goto	l5333
	line	916
	
l5331:	
;main.c: 914: else
;main.c: 915: {
;main.c: 916: setMode2(104,73,6);
	movlw	068h
	movwf	(setMode2@maxTime)
	clrf	(setMode2@maxTime+1)
	movlw	low(049h)
	movwf	(setMode2@halfTime)
	movlw	low(06h)
	movwf	(setMode2@curDuty)
	fcall	_setMode2
	line	918
	
l5333:	
;main.c: 917: }
;main.c: 918: if(workTime == 0 && ++lhTime >= 10)
	movf	((_workTime)),w
iorwf	((_workTime+1)),w
	btfss	status,2
	goto	u5171
	goto	u5170
u5171:
	goto	l5341
u5170:
	
l5335:	
	movlw	low(0Ah)
	incf	(_lhTime),f
	subwf	((_lhTime)),w
	skipc
	goto	u5181
	goto	u5180
u5181:
	goto	l5341
u5180:
	goto	l5193
	line	925
	
l5339:	
;main.c: 923: else
;main.c: 924: {
;main.c: 925: duty1 = 0;
	clrf	(_duty1)
	line	926
;main.c: 926: duty2 = 0;
	clrf	(_duty2)
	line	927
;main.c: 927: duty3 = 0;
	clrf	(_duty3)
	line	928
;main.c: 928: duty4 = 0;
	clrf	(_duty4)
	line	931
	
l5341:	
;main.c: 929: }
;main.c: 931: if(ledStep > 0)
	movf	((_ledStep)),w
	btfsc	status,2
	goto	u5191
	goto	u5190
u5191:
	goto	l5349
u5190:
	line	934
	
l5343:	
;main.c: 932: {
;main.c: 934: PWMD4L = 25*ledStep;
	movlw	low(019h)
	movwf	(___bmul@multiplicand)
	movf	(_ledStep),w
	fcall	___bmul
	movwf	(27)	;volatile
	line	935
	
l5345:	
;main.c: 935: if(ledStep == 4 && count1s < 50)
		movlw	4
	xorwf	((_ledStep)),w
	btfss	status,2
	goto	u5201
	goto	u5200
u5201:
	goto	l5351
u5200:
	
l5347:	
	movlw	low(032h)
	subwf	(_count1s),w
	skipnc
	goto	u5211
	goto	u5210
u5211:
	goto	l5351
u5210:
	line	937
	
l5349:	
;main.c: 936: {
;main.c: 937: pwmOff();
	fcall	_pwmOff
	line	938
;main.c: 938: }
	goto	l5355
	line	941
	
l5351:	
;main.c: 939: else
;main.c: 940: {
;main.c: 941: pwmOn();
	fcall	_pwmOn
	line	948
	
l5355:	
;main.c: 947: }
;main.c: 948: if(hotStep == 1)
		decf	((_hotStep)),w
	btfss	status,2
	goto	u5221
	goto	u5220
u5221:
	goto	l5363
u5220:
	line	950
	
l5357:	
;main.c: 949: {
;main.c: 950: checkHotAD();
	fcall	_checkHotAD
	line	951
	
l5359:	
;main.c: 951: if(hotData > 3364)
	movlw	0Dh
	subwf	(_hotData+1),w
	movlw	025h
	skipnz
	subwf	(_hotData),w
	skipc
	goto	u5231
	goto	u5230
u5231:
	goto	l1111
u5230:
	line	953
	
l5361:	
;main.c: 952: {
;main.c: 953: RA3 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1075/8)^080h,(1075)&7	;volatile
	line	954
;main.c: 954: }
	goto	l1122
	line	955
	
l1111:	
	line	957
;main.c: 955: else
;main.c: 956: {
;main.c: 957: RA3 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1075/8)^080h,(1075)&7	;volatile
	goto	l1122
	line	960
	
l5363:	
;main.c: 960: else if(hotStep == 2)
		movlw	2
	xorwf	((_hotStep)),w
	btfss	status,2
	goto	u5241
	goto	u5240
u5241:
	goto	l5371
u5240:
	line	962
	
l5365:	
;main.c: 961: {
;main.c: 962: checkHotAD();
	fcall	_checkHotAD
	line	963
	
l5367:	
;main.c: 963: if(hotData > 3473)
	movlw	0Dh
	subwf	(_hotData+1),w
	movlw	092h
	skipnz
	subwf	(_hotData),w
	skipc
	goto	u5251
	goto	u5250
u5251:
	goto	l1111
u5250:
	goto	l5361
	line	972
	
l5371:	
;main.c: 972: else if(hotStep == 3)
		movlw	3
	xorwf	((_hotStep)),w
	btfss	status,2
	goto	u5261
	goto	u5260
u5261:
	goto	l5361
u5260:
	line	974
	
l5373:	
;main.c: 973: {
;main.c: 974: checkHotAD();
	fcall	_checkHotAD
	line	975
	
l5375:	
;main.c: 975: if(hotData > 3565)
	movlw	0Dh
	subwf	(_hotData+1),w
	movlw	0EEh
	skipnz
	subwf	(_hotData),w
	skipc
	goto	u5271
	goto	u5270
u5271:
	goto	l1111
u5270:
	goto	l5361
	line	988
	
l1122:	
	return
	opt stack 0
GLOBAL	__end_of_workCtr
	__end_of_workCtr:
	signat	_workCtr,89
	global	_setMode4

;; *************** function _setMode4 *****************
;; Defined at:
;;		line 681 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
;; Parameters:    Size  Location     Type
;;  maxTime         2    0[BANK0 ] unsigned int 
;;  halfTime        1    2[BANK0 ] unsigned char 
;;  curDuty         1    3[BANK0 ] unsigned char 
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
;;      Params:         0       4       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       2       0       0
;;      Totals:         0       6       0       0
;;Total ram usage:        6 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text2,local,class=CODE,delta=2,merge=1,group=0
	line	681
global __ptext2
__ptext2:	;psect for function _setMode4
psect	text2
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	681
	global	__size_of_setMode4
	__size_of_setMode4	equ	__end_of_setMode4-_setMode4
	
_setMode4:	
;incstack = 0
	opt	stack 3
; Regs used in _setMode4: [wreg+status,2]
	line	683
	
l4967:	
;main.c: 683: if(workTime < maxTime)
	movf	(setMode4@maxTime+1),w
	subwf	(_workTime+1),w
	skipz
	goto	u4475
	movf	(setMode4@maxTime),w
	subwf	(_workTime),w
u4475:
	skipnc
	goto	u4471
	goto	u4470
u4471:
	goto	l4979
u4470:
	line	685
	
l4969:	
;main.c: 684: {
;main.c: 685: if(workTime < halfTime)
	movf	(setMode4@halfTime),w
	movwf	(??_setMode4+0)+0
	clrf	(??_setMode4+0)+0+1
	movf	1+(??_setMode4+0)+0,w
	subwf	(_workTime+1),w
	skipz
	goto	u4485
	movf	0+(??_setMode4+0)+0,w
	subwf	(_workTime),w
u4485:
	skipnc
	goto	u4481
	goto	u4480
u4481:
	goto	l4977
u4480:
	line	687
	
l4971:	
;main.c: 686: {
;main.c: 687: duty1 = curDuty;
	movf	(setMode4@curDuty),w
	movwf	(_duty1)
	line	688
	
l4973:	
;main.c: 688: duty2 = 0;
	clrf	(_duty2)
	line	689
	
l4975:	
;main.c: 689: duty3 = curDuty;
	movf	(setMode4@curDuty),w
	movwf	(_duty3)
	line	690
;main.c: 690: duty4 = 0;
	clrf	(_duty4)
	line	691
;main.c: 691: }
	goto	l1024
	line	694
	
l4977:	
;main.c: 692: else
;main.c: 693: {
;main.c: 694: duty1 = 0;
	clrf	(_duty1)
	line	695
;main.c: 695: duty2 = 0;
	clrf	(_duty2)
	line	696
;main.c: 696: duty3 = 0;
	clrf	(_duty3)
	line	697
;main.c: 697: duty4 = 0;
	clrf	(_duty4)
	goto	l1024
	line	702
	
l4979:	
;main.c: 700: else
;main.c: 701: {
;main.c: 702: workTime = 0;
	clrf	(_workTime)
	clrf	(_workTime+1)
	line	704
	
l1024:	
	return
	opt stack 0
GLOBAL	__end_of_setMode4
	__end_of_setMode4:
	signat	_setMode4,12409
	global	_setMode3

;; *************** function _setMode3 *****************
;; Defined at:
;;		line 656 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
;; Parameters:    Size  Location     Type
;;  maxTime         2    0[BANK0 ] unsigned int 
;;  halfTime        1    2[BANK0 ] unsigned char 
;;  curDuty         1    3[BANK0 ] unsigned char 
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
;;      Params:         0       4       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       2       0       0
;;      Totals:         0       6       0       0
;;Total ram usage:        6 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text3,local,class=CODE,delta=2,merge=1,group=0
	line	656
global __ptext3
__ptext3:	;psect for function _setMode3
psect	text3
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	656
	global	__size_of_setMode3
	__size_of_setMode3	equ	__end_of_setMode3-_setMode3
	
_setMode3:	
;incstack = 0
	opt	stack 3
; Regs used in _setMode3: [wreg+status,2]
	line	658
	
l4953:	
;main.c: 658: if(workTime < maxTime)
	movf	(setMode3@maxTime+1),w
	subwf	(_workTime+1),w
	skipz
	goto	u4455
	movf	(setMode3@maxTime),w
	subwf	(_workTime),w
u4455:
	skipnc
	goto	u4451
	goto	u4450
u4451:
	goto	l4965
u4450:
	line	660
	
l4955:	
;main.c: 659: {
;main.c: 660: if(workTime < halfTime)
	movf	(setMode3@halfTime),w
	movwf	(??_setMode3+0)+0
	clrf	(??_setMode3+0)+0+1
	movf	1+(??_setMode3+0)+0,w
	subwf	(_workTime+1),w
	skipz
	goto	u4465
	movf	0+(??_setMode3+0)+0,w
	subwf	(_workTime),w
u4465:
	skipnc
	goto	u4461
	goto	u4460
u4461:
	goto	l4963
u4460:
	line	662
	
l4957:	
;main.c: 661: {
;main.c: 662: duty1 = 0;
	clrf	(_duty1)
	line	663
	
l4959:	
;main.c: 663: duty2 = curDuty;
	movf	(setMode3@curDuty),w
	movwf	(_duty2)
	line	664
	
l4961:	
;main.c: 664: duty3 = 0;
	clrf	(_duty3)
	line	665
;main.c: 665: duty4 = curDuty;
	movf	(setMode3@curDuty),w
	movwf	(_duty4)
	line	666
;main.c: 666: }
	goto	l1017
	line	669
	
l4963:	
;main.c: 667: else
;main.c: 668: {
;main.c: 669: duty1 = 0;
	clrf	(_duty1)
	line	670
;main.c: 670: duty2 = 0;
	clrf	(_duty2)
	line	671
;main.c: 671: duty3 = 0;
	clrf	(_duty3)
	line	672
;main.c: 672: duty4 = 0;
	clrf	(_duty4)
	goto	l1017
	line	677
	
l4965:	
;main.c: 675: else
;main.c: 676: {
;main.c: 677: workTime = 0;
	clrf	(_workTime)
	clrf	(_workTime+1)
	line	679
	
l1017:	
	return
	opt stack 0
GLOBAL	__end_of_setMode3
	__end_of_setMode3:
	signat	_setMode3,12409
	global	_setMode2

;; *************** function _setMode2 *****************
;; Defined at:
;;		line 631 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
;; Parameters:    Size  Location     Type
;;  maxTime         2    0[BANK0 ] unsigned int 
;;  halfTime        1    2[BANK0 ] unsigned char 
;;  curDuty         1    3[BANK0 ] unsigned char 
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
;;      Params:         0       4       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       2       0       0
;;      Totals:         0       6       0       0
;;Total ram usage:        6 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text4,local,class=CODE,delta=2,merge=1,group=0
	line	631
global __ptext4
__ptext4:	;psect for function _setMode2
psect	text4
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	631
	global	__size_of_setMode2
	__size_of_setMode2	equ	__end_of_setMode2-_setMode2
	
_setMode2:	
;incstack = 0
	opt	stack 3
; Regs used in _setMode2: [wreg+status,2]
	line	633
	
l4943:	
;main.c: 633: if(workTime < maxTime)
	movf	(setMode2@maxTime+1),w
	subwf	(_workTime+1),w
	skipz
	goto	u4435
	movf	(setMode2@maxTime),w
	subwf	(_workTime),w
u4435:
	skipnc
	goto	u4431
	goto	u4430
u4431:
	goto	l4951
u4430:
	line	635
	
l4945:	
;main.c: 634: {
;main.c: 635: if(workTime < halfTime)
	movf	(setMode2@halfTime),w
	movwf	(??_setMode2+0)+0
	clrf	(??_setMode2+0)+0+1
	movf	1+(??_setMode2+0)+0,w
	subwf	(_workTime+1),w
	skipz
	goto	u4445
	movf	0+(??_setMode2+0)+0,w
	subwf	(_workTime),w
u4445:
	skipnc
	goto	u4441
	goto	u4440
u4441:
	goto	l4949
u4440:
	line	637
	
l4947:	
;main.c: 636: {
;main.c: 637: duty1 = curDuty;
	movf	(setMode2@curDuty),w
	movwf	(_duty1)
	line	638
;main.c: 638: duty2 = curDuty;
	movf	(setMode2@curDuty),w
	movwf	(_duty2)
	line	639
;main.c: 639: duty3 = curDuty;
	movf	(setMode2@curDuty),w
	movwf	(_duty3)
	line	640
;main.c: 640: duty4 = curDuty;
	movf	(setMode2@curDuty),w
	movwf	(_duty4)
	line	641
;main.c: 641: }
	goto	l1010
	line	644
	
l4949:	
;main.c: 642: else
;main.c: 643: {
;main.c: 644: duty1 = 0;
	clrf	(_duty1)
	line	645
;main.c: 645: duty2 = 0;
	clrf	(_duty2)
	line	646
;main.c: 646: duty3 = 0;
	clrf	(_duty3)
	line	647
;main.c: 647: duty4 = 0;
	clrf	(_duty4)
	goto	l1010
	line	652
	
l4951:	
;main.c: 650: else
;main.c: 651: {
;main.c: 652: workTime = 0;
	clrf	(_workTime)
	clrf	(_workTime+1)
	line	654
	
l1010:	
	return
	opt stack 0
GLOBAL	__end_of_setMode2
	__end_of_setMode2:
	signat	_setMode2,12409
	global	_setMode

;; *************** function _setMode *****************
;; Defined at:
;;		line 494 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
;; Parameters:    Size  Location     Type
;;  maxTime         2    6[BANK0 ] unsigned int 
;;  halfTime        1    8[BANK0 ] unsigned char 
;;  waitTime        1    9[BANK0 ] unsigned char 
;;  curDuty         1   10[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;  tempTime        2   15[BANK0 ] unsigned int 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       5       0       0
;;      Locals:         0       2       0       0
;;      Temps:          0       4       0       0
;;      Totals:         0      11       0       0
;;Total ram usage:       11 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		___wmul
;; This function is called by:
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text5,local,class=CODE,delta=2,merge=1,group=0
	line	494
global __ptext5
__ptext5:	;psect for function _setMode
psect	text5
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	494
	global	__size_of_setMode
	__size_of_setMode	equ	__end_of_setMode-_setMode
	
_setMode:	
;incstack = 0
	opt	stack 2
; Regs used in _setMode: [wreg+status,2+status,0+pclath+cstack]
	line	496
	
l4831:	
	line	497
	
l4833:	
;main.c: 497: if(workTime < maxTime)
	movf	(setMode@maxTime+1),w
	subwf	(_workTime+1),w
	skipz
	goto	u4275
	movf	(setMode@maxTime),w
	subwf	(_workTime),w
u4275:
	skipnc
	goto	u4271
	goto	u4270
u4271:
	goto	l4861
u4270:
	line	499
	
l4835:	
;main.c: 498: {
;main.c: 499: tempTime = workTime;
	movf	(_workTime+1),w
	movwf	(setMode@tempTime+1)
	movf	(_workTime),w
	movwf	(setMode@tempTime)
	line	500
;main.c: 500: if(tempTime < halfTime)
	movf	(setMode@halfTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	movf	1+(??_setMode+0)+0,w
	subwf	(setMode@tempTime+1),w
	skipz
	goto	u4285
	movf	0+(??_setMode+0)+0,w
	subwf	(setMode@tempTime),w
u4285:
	skipnc
	goto	u4281
	goto	u4280
u4281:
	goto	l4845
u4280:
	line	502
	
l4837:	
;main.c: 501: {
;main.c: 502: duty1 = 0;
	clrf	(_duty1)
	line	503
	
l4839:	
;main.c: 503: duty2 = curDuty;
	movf	(setMode@curDuty),w
	movwf	(_duty2)
	line	504
	
l4841:	
;main.c: 504: duty3 = 0;
	clrf	(_duty3)
	line	505
	
l4843:	
;main.c: 505: duty4 = 0;
	clrf	(_duty4)
	line	506
;main.c: 506: }
	goto	l1003
	line	507
	
l4845:	
;main.c: 507: else if(tempTime < (halfTime + waitTime))
	movf	(setMode@halfTime),w
	addwf	(setMode@waitTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	rlf	1+(??_setMode+0)+0,f
	
	movf	1+(??_setMode+0)+0,w
	subwf	(setMode@tempTime+1),w
	skipz
	goto	u4295
	movf	0+(??_setMode+0)+0,w
	subwf	(setMode@tempTime),w
u4295:
	skipnc
	goto	u4291
	goto	u4290
u4291:
	goto	l4849
u4290:
	line	509
	
l4847:	
;main.c: 508: {
;main.c: 509: duty1 = 0;
	clrf	(_duty1)
	line	510
;main.c: 510: duty2 = 0;
	clrf	(_duty2)
	line	511
;main.c: 511: duty3 = 0;
	clrf	(_duty3)
	line	512
;main.c: 512: duty4 = 0;
	clrf	(_duty4)
	line	513
;main.c: 513: }
	goto	l1003
	line	514
	
l4849:	
;main.c: 514: else if(tempTime < ((halfTime*2) + waitTime))
	movf	(setMode@halfTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	clrc
	rlf	(??_setMode+0)+0,f
	rlf	(??_setMode+0)+1,f
	movf	(setMode@waitTime),w
	addwf	0+(??_setMode+0)+0,w
	movwf	(??_setMode+2)+0
	movlw	0
	skipnc
	movlw	1
	addwf	1+(??_setMode+0)+0,w
	movwf	1+(??_setMode+2)+0
	movf	1+(??_setMode+2)+0,w
	subwf	(setMode@tempTime+1),w
	skipz
	goto	u4305
	movf	0+(??_setMode+2)+0,w
	subwf	(setMode@tempTime),w
u4305:
	skipnc
	goto	u4301
	goto	u4300
u4301:
	goto	l4847
u4300:
	goto	l4837
	line	529
	
l4861:	
;main.c: 529: else if(workTime < maxTime*2)
	movf	(setMode@maxTime+1),w
	movwf	(??_setMode+0)+0+1
	movf	(setMode@maxTime),w
	movwf	(??_setMode+0)+0
	clrc
	rlf	(??_setMode+0)+0,f
	rlf	(??_setMode+0)+1,f
	movf	1+(??_setMode+0)+0,w
	subwf	(_workTime+1),w
	skipz
	goto	u4315
	movf	0+(??_setMode+0)+0,w
	subwf	(_workTime),w
u4315:
	skipnc
	goto	u4311
	goto	u4310
u4311:
	goto	l4885
u4310:
	line	531
	
l4863:	
;main.c: 530: {
;main.c: 531: tempTime = workTime - maxTime;
	movf	(_workTime+1),w
	movwf	(setMode@tempTime+1)
	movf	(_workTime),w
	movwf	(setMode@tempTime)
	movf	(setMode@maxTime),w
	subwf	(setMode@tempTime),f
	movf	(setMode@maxTime+1),w
	skipc
	decf	(setMode@tempTime+1),f
	subwf	(setMode@tempTime+1),f
	line	532
;main.c: 532: if(tempTime < halfTime)
	movf	(setMode@halfTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	movf	1+(??_setMode+0)+0,w
	subwf	(setMode@tempTime+1),w
	skipz
	goto	u4325
	movf	0+(??_setMode+0)+0,w
	subwf	(setMode@tempTime),w
u4325:
	skipnc
	goto	u4321
	goto	u4320
u4321:
	goto	l4871
u4320:
	line	534
	
l4865:	
;main.c: 533: {
;main.c: 534: duty1 = 0;
	clrf	(_duty1)
	line	535
;main.c: 535: duty2 = 0;
	clrf	(_duty2)
	line	536
	
l4867:	
;main.c: 536: duty3 = curDuty;
	movf	(setMode@curDuty),w
	movwf	(_duty3)
	goto	l4843
	line	539
	
l4871:	
;main.c: 539: else if(tempTime < (halfTime + waitTime))
	movf	(setMode@halfTime),w
	addwf	(setMode@waitTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	rlf	1+(??_setMode+0)+0,f
	
	movf	1+(??_setMode+0)+0,w
	subwf	(setMode@tempTime+1),w
	skipz
	goto	u4335
	movf	0+(??_setMode+0)+0,w
	subwf	(setMode@tempTime),w
u4335:
	skipnc
	goto	u4331
	goto	u4330
u4331:
	goto	l4875
u4330:
	goto	l4847
	line	546
	
l4875:	
;main.c: 546: else if(tempTime < ((halfTime*2) + waitTime))
	movf	(setMode@halfTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	clrc
	rlf	(??_setMode+0)+0,f
	rlf	(??_setMode+0)+1,f
	movf	(setMode@waitTime),w
	addwf	0+(??_setMode+0)+0,w
	movwf	(??_setMode+2)+0
	movlw	0
	skipnc
	movlw	1
	addwf	1+(??_setMode+0)+0,w
	movwf	1+(??_setMode+2)+0
	movf	1+(??_setMode+2)+0,w
	subwf	(setMode@tempTime+1),w
	skipz
	goto	u4345
	movf	0+(??_setMode+2)+0,w
	subwf	(setMode@tempTime),w
u4345:
	skipnc
	goto	u4341
	goto	u4340
u4341:
	goto	l4847
u4340:
	goto	l4865
	line	561
	
l4885:	
;main.c: 561: else if(workTime < maxTime*3)
	movf	(setMode@maxTime+1),w
	movwf	(___wmul@multiplier+1)
	movf	(setMode@maxTime),w
	movwf	(___wmul@multiplier)
	movlw	03h
	movwf	(___wmul@multiplicand)
	clrf	(___wmul@multiplicand+1)
	fcall	___wmul
	movf	(1+(?___wmul)),w
	subwf	(_workTime+1),w
	skipz
	goto	u4355
	movf	(0+(?___wmul)),w
	subwf	(_workTime),w
u4355:
	skipnc
	goto	u4351
	goto	u4350
u4351:
	goto	l4917
u4350:
	line	563
	
l4887:	
;main.c: 562: {
;main.c: 563: tempTime = workTime - (maxTime*2);
	movf	(_workTime+1),w
	movwf	(setMode@tempTime+1)
	movf	(_workTime),w
	movwf	(setMode@tempTime)
	
l4889:	
	movf	(setMode@maxTime+1),w
	movwf	(??_setMode+0)+0+1
	movf	(setMode@maxTime),w
	movwf	(??_setMode+0)+0
	clrc
	rlf	(??_setMode+0)+0,f
	rlf	(??_setMode+0)+1,f
	movf	0+(??_setMode+0)+0,w
	subwf	(setMode@tempTime),f
	movf	1+(??_setMode+0)+0,w
	skipc
	decf	(setMode@tempTime+1),f
	subwf	(setMode@tempTime+1),f
	line	564
	
l4891:	
;main.c: 564: if(tempTime < halfTime)
	movf	(setMode@halfTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	movf	1+(??_setMode+0)+0,w
	subwf	(setMode@tempTime+1),w
	skipz
	goto	u4365
	movf	0+(??_setMode+0)+0,w
	subwf	(setMode@tempTime),w
u4365:
	skipnc
	goto	u4361
	goto	u4360
u4361:
	goto	l4901
u4360:
	line	566
	
l4893:	
;main.c: 565: {
;main.c: 566: duty1 = curDuty;
	movf	(setMode@curDuty),w
	movwf	(_duty1)
	line	567
	
l4895:	
;main.c: 567: duty2 = 0;
	clrf	(_duty2)
	goto	l4841
	line	571
	
l4901:	
;main.c: 571: else if(tempTime < (halfTime + waitTime))
	movf	(setMode@halfTime),w
	addwf	(setMode@waitTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	rlf	1+(??_setMode+0)+0,f
	
	movf	1+(??_setMode+0)+0,w
	subwf	(setMode@tempTime+1),w
	skipz
	goto	u4375
	movf	0+(??_setMode+0)+0,w
	subwf	(setMode@tempTime),w
u4375:
	skipnc
	goto	u4371
	goto	u4370
u4371:
	goto	l4905
u4370:
	goto	l4847
	line	578
	
l4905:	
;main.c: 578: else if(tempTime < ((halfTime*2) + waitTime))
	movf	(setMode@halfTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	clrc
	rlf	(??_setMode+0)+0,f
	rlf	(??_setMode+0)+1,f
	movf	(setMode@waitTime),w
	addwf	0+(??_setMode+0)+0,w
	movwf	(??_setMode+2)+0
	movlw	0
	skipnc
	movlw	1
	addwf	1+(??_setMode+0)+0,w
	movwf	1+(??_setMode+2)+0
	movf	1+(??_setMode+2)+0,w
	subwf	(setMode@tempTime+1),w
	skipz
	goto	u4385
	movf	0+(??_setMode+2)+0,w
	subwf	(setMode@tempTime),w
u4385:
	skipnc
	goto	u4381
	goto	u4380
u4381:
	goto	l4847
u4380:
	goto	l4893
	line	593
	
l4917:	
;main.c: 593: else if(workTime < maxTime*4)
	movf	(setMode@maxTime+1),w
	movwf	(??_setMode+0)+0+1
	movf	(setMode@maxTime),w
	movwf	(??_setMode+0)+0
	clrc
	rlf	(??_setMode+0)+0,f
	rlf	(??_setMode+0)+1,f
	clrc
	rlf	(??_setMode+0)+0,f
	rlf	(??_setMode+0)+1,f
	movf	1+(??_setMode+0)+0,w
	subwf	(_workTime+1),w
	skipz
	goto	u4395
	movf	0+(??_setMode+0)+0,w
	subwf	(_workTime),w
u4395:
	skipnc
	goto	u4391
	goto	u4390
u4391:
	goto	l4941
u4390:
	line	595
	
l4919:	
;main.c: 594: {
;main.c: 595: tempTime = workTime - (maxTime*3);
	movf	(setMode@maxTime+1),w
	movwf	(___wmul@multiplier+1)
	movf	(setMode@maxTime),w
	movwf	(___wmul@multiplier)
	movlw	0FDh
	movwf	(___wmul@multiplicand)
	movlw	0FFh
	movwf	((___wmul@multiplicand))+1
	fcall	___wmul
	movf	(1+(?___wmul)),w
	movwf	(setMode@tempTime+1)
	movf	(0+(?___wmul)),w
	movwf	(setMode@tempTime)
	
l4921:	
	movf	(_workTime),w
	addwf	(setMode@tempTime),f
	skipnc
	incf	(setMode@tempTime+1),f
	movf	(_workTime+1),w
	addwf	(setMode@tempTime+1),f
	line	596
	
l4923:	
;main.c: 596: if(tempTime < halfTime)
	movf	(setMode@halfTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	movf	1+(??_setMode+0)+0,w
	subwf	(setMode@tempTime+1),w
	skipz
	goto	u4405
	movf	0+(??_setMode+0)+0,w
	subwf	(setMode@tempTime),w
u4405:
	skipnc
	goto	u4401
	goto	u4400
u4401:
	goto	l4929
u4400:
	line	598
	
l4925:	
;main.c: 597: {
;main.c: 598: duty1 = 0;
	clrf	(_duty1)
	line	599
;main.c: 599: duty2 = 0;
	clrf	(_duty2)
	line	600
;main.c: 600: duty3 = 0;
	clrf	(_duty3)
	line	601
	
l4927:	
;main.c: 601: duty4 = curDuty;
	movf	(setMode@curDuty),w
	movwf	(_duty4)
	line	602
;main.c: 602: }
	goto	l1003
	line	603
	
l4929:	
;main.c: 603: else if(tempTime < (halfTime + waitTime))
	movf	(setMode@halfTime),w
	addwf	(setMode@waitTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	rlf	1+(??_setMode+0)+0,f
	
	movf	1+(??_setMode+0)+0,w
	subwf	(setMode@tempTime+1),w
	skipz
	goto	u4415
	movf	0+(??_setMode+0)+0,w
	subwf	(setMode@tempTime),w
u4415:
	skipnc
	goto	u4411
	goto	u4410
u4411:
	goto	l4933
u4410:
	goto	l4847
	line	610
	
l4933:	
;main.c: 610: else if(tempTime < ((halfTime*2) + waitTime))
	movf	(setMode@halfTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	clrc
	rlf	(??_setMode+0)+0,f
	rlf	(??_setMode+0)+1,f
	movf	(setMode@waitTime),w
	addwf	0+(??_setMode+0)+0,w
	movwf	(??_setMode+2)+0
	movlw	0
	skipnc
	movlw	1
	addwf	1+(??_setMode+0)+0,w
	movwf	1+(??_setMode+2)+0
	movf	1+(??_setMode+2)+0,w
	subwf	(setMode@tempTime+1),w
	skipz
	goto	u4425
	movf	0+(??_setMode+2)+0,w
	subwf	(setMode@tempTime),w
u4425:
	skipnc
	goto	u4421
	goto	u4420
u4421:
	goto	l4847
u4420:
	goto	l4925
	line	627
	
l4941:	
;main.c: 625: else
;main.c: 626: {
;main.c: 627: workTime = 0;
	clrf	(_workTime)
	clrf	(_workTime+1)
	line	629
	
l1003:	
	return
	opt stack 0
GLOBAL	__end_of_setMode
	__end_of_setMode:
	signat	_setMode,16505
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
;;		_setMode
;; This function uses a non-reentrant model
;;
psect	text6,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul16.c"
	line	15
global __ptext6
__ptext6:	;psect for function ___wmul
psect	text6
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul16.c"
	line	15
	global	__size_of___wmul
	__size_of___wmul	equ	__end_of___wmul-___wmul
	
___wmul:	
;incstack = 0
	opt	stack 2
; Regs used in ___wmul: [wreg+status,2+status,0]
	line	43
	
l4739:	
	clrf	(___wmul@product)
	clrf	(___wmul@product+1)
	line	45
	
l4741:	
	btfss	(___wmul@multiplier),(0)&7
	goto	u4211
	goto	u4210
u4211:
	goto	l4745
u4210:
	line	46
	
l4743:	
	movf	(___wmul@multiplicand),w
	addwf	(___wmul@product),f
	skipnc
	incf	(___wmul@product+1),f
	movf	(___wmul@multiplicand+1),w
	addwf	(___wmul@product+1),f
	line	47
	
l4745:	
	clrc
	rlf	(___wmul@multiplicand),f
	rlf	(___wmul@multiplicand+1),f
	line	48
	
l4747:	
	clrc
	rrf	(___wmul@multiplier+1),f
	rrf	(___wmul@multiplier),f
	line	49
	
l4749:	
	movf	((___wmul@multiplier)),w
iorwf	((___wmul@multiplier+1)),w
	btfss	status,2
	goto	u4221
	goto	u4220
u4221:
	goto	l4741
u4220:
	line	52
	
l4751:	
	movf	(___wmul@product+1),w
	movwf	(?___wmul+1)
	movf	(___wmul@product),w
	movwf	(?___wmul)
	line	53
	
l2079:	
	return
	opt stack 0
GLOBAL	__end_of___wmul
	__end_of___wmul:
	signat	___wmul,8314
	global	_pwmOn

;; *************** function _pwmOn *****************
;; Defined at:
;;		line 400 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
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
;;		___bmul
;; This function is called by:
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text7,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	400
global __ptext7
__ptext7:	;psect for function _pwmOn
psect	text7
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	400
	global	__size_of_pwmOn
	__size_of_pwmOn	equ	__end_of_pwmOn-_pwmOn
	
_pwmOn:	
;incstack = 0
	opt	stack 2
; Regs used in _pwmOn: [wreg+status,2+status,0+pclath+cstack]
	line	402
	
l4809:	
;main.c: 402: if(chrgPWMFlag)
	movf	((_chrgPWMFlag)),w
	btfsc	status,2
	goto	u4261
	goto	u4260
u4261:
	goto	l949
u4260:
	goto	l950
	line	405
	
l949:	
	line	406
;main.c: 405: }
;main.c: 406: chrgPWMFlag = 1;
	clrf	(_chrgPWMFlag)
	incf	(_chrgPWMFlag),f
	line	407
	
l4813:	
;main.c: 407: PWMTH = 0x00;
	clrf	(24)	;volatile
	line	408
	
l4815:	
;main.c: 408: PWMT4L = 100;
	movlw	low(064h)
	movwf	(28)	;volatile
	line	410
	
l4817:	
;main.c: 410: PWMD4L = 25*ledStep;
	movlw	low(019h)
	movwf	(___bmul@multiplicand)
	movf	(_ledStep),w
	fcall	___bmul
	movwf	(27)	;volatile
	line	411
	
l4819:	
;main.c: 411: PWMCON1 = 0xC0;
	movlw	low(0C0h)
	movwf	(22)	;volatile
	line	412
	
l4821:	
;main.c: 412: PWMCON2 = 0x00;
	clrf	(29)	;volatile
	line	413
	
l4823:	
;main.c: 413: PWMCON0 |= 0x90;
	movlw	low(090h)
	iorwf	(21),f	;volatile
	line	414
	
l950:	
	return
	opt stack 0
GLOBAL	__end_of_pwmOn
	__end_of_pwmOn:
	signat	_pwmOn,89
	global	___bmul

;; *************** function ___bmul *****************
;; Defined at:
;;		line 4 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul8.c"
;; Parameters:    Size  Location     Type
;;  multiplier      1    wreg     unsigned char 
;;  multiplicand    1    0[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;  multiplier      1    2[BANK0 ] unsigned char 
;;  product         1    1[BANK0 ] unsigned char 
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
;;      Locals:         0       2       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       3       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_pwmOn
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text8,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul8.c"
	line	4
global __ptext8
__ptext8:	;psect for function ___bmul
psect	text8
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul8.c"
	line	4
	global	__size_of___bmul
	__size_of___bmul	equ	__end_of___bmul-___bmul
	
___bmul:	
;incstack = 0
	opt	stack 2
; Regs used in ___bmul: [wreg+status,2+status,0]
;___bmul@multiplier stored from wreg
	movwf	(___bmul@multiplier)
	line	6
	
l4755:	
	clrf	(___bmul@product)
	line	43
	
l4757:	
	btfss	(___bmul@multiplier),(0)&7
	goto	u4231
	goto	u4230
u4231:
	goto	l4761
u4230:
	line	44
	
l4759:	
	movf	(___bmul@multiplicand),w
	addwf	(___bmul@product),f
	line	45
	
l4761:	
	clrc
	rlf	(___bmul@multiplicand),f
	line	46
	
l4763:	
	clrc
	rrf	(___bmul@multiplier),f
	line	47
	movf	((___bmul@multiplier)),w
	btfss	status,2
	goto	u4241
	goto	u4240
u4241:
	goto	l4757
u4240:
	line	50
	
l4765:	
	movf	(___bmul@product),w
	line	51
	
l2097:	
	return
	opt stack 0
GLOBAL	__end_of___bmul
	__end_of___bmul:
	signat	___bmul,8313
	global	_pwmOff

;; *************** function _pwmOff *****************
;; Defined at:
;;		line 416 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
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
psect	text9,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	416
global __ptext9
__ptext9:	;psect for function _pwmOff
psect	text9
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	416
	global	__size_of_pwmOff
	__size_of_pwmOff	equ	__end_of_pwmOff-_pwmOff
	
_pwmOff:	
;incstack = 0
	opt	stack 3
; Regs used in _pwmOff: [status,2]
	line	418
	
l4825:	
;main.c: 418: PWMD4L = 0;
	clrf	(27)	;volatile
	line	419
	
l4827:	
;main.c: 419: PWMCON0 &= 0xEF;
	bcf	(21)+(4/8),(4)&7	;volatile
	line	420
	
l4829:	
;main.c: 420: PORTA &= 0xEF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(134)^080h+(4/8),(4)&7	;volatile
	line	421
;main.c: 421: chrgPWMFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgPWMFlag)
	line	422
	
l953:	
	return
	opt stack 0
GLOBAL	__end_of_pwmOff
	__end_of_pwmOff:
	signat	_pwmOff,89
	global	_checkHotAD

;; *************** function _checkHotAD *****************
;; Defined at:
;;		line 386 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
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
psect	text10,local,class=CODE,delta=2,merge=1,group=0
	line	386
global __ptext10
__ptext10:	;psect for function _checkHotAD
psect	text10
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	386
	global	__size_of_checkHotAD
	__size_of_checkHotAD	equ	__end_of_checkHotAD-_checkHotAD
	
_checkHotAD:	
;incstack = 0
	opt	stack 2
; Regs used in _checkHotAD: [wreg+status,2+status,0+pclath+cstack]
	line	388
	
l4803:	
;main.c: 388: test_adc = ADC_Sample(7, 0);
	clrf	(ADC_Sample@adldo)
	movlw	low(07h)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	389
	
l4805:	
;main.c: 389: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u4251
	goto	u4250
u4251:
	goto	l946
u4250:
	line	391
	
l4807:	
;main.c: 390: {
;main.c: 391: hotData = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_hotData+1)
	movf	(_adresult),w	;volatile
	movwf	(_hotData)
	line	395
	
l946:	
	return
	opt stack 0
GLOBAL	__end_of_checkHotAD
	__end_of_checkHotAD:
	signat	_checkHotAD,89
	global	_showCtr

;; *************** function _showCtr *****************
;; Defined at:
;;		line 1121 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath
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
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text11,local,class=CODE,delta=2,merge=1,group=0
	line	1121
global __ptext11
__ptext11:	;psect for function _showCtr
psect	text11
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	1121
	global	__size_of_showCtr
	__size_of_showCtr	equ	__end_of_showCtr-_showCtr
	
_showCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _showCtr: [wreg-fsr0h+status,2+status,0+pclath]
	line	1123
	
l5415:	
;main.c: 1123: if(chrgFlag)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u5381
	goto	u5380
u5381:
	goto	l5437
u5380:
	line	1125
	
l5417:	
;main.c: 1124: {
;main.c: 1125: showNumAShi = 0;
	clrf	(_showNumAShi)
	line	1126
;main.c: 1126: showNumAge = 0;
	clrf	(_showNumAge)
	line	1127
;main.c: 1127: showModeStep = 0;
	clrf	(_showModeStep)
	line	1128
	
l5419:	
;main.c: 1128: if(count1s == 0 && ++ showBatStep > 3)
	movf	((_count1s)),w
	btfss	status,2
	goto	u5391
	goto	u5390
u5391:
	goto	l1186
u5390:
	
l5421:	
	movlw	low(04h)
	incf	(_showBatStep),f
	subwf	((_showBatStep)),w
	skipc
	goto	u5401
	goto	u5400
u5401:
	goto	l1186
u5400:
	line	1130
	
l5423:	
;main.c: 1129: {
;main.c: 1130: if(batStep >= 3)
	movlw	low(03h)
	subwf	(_batStep),w
	skipc
	goto	u5411
	goto	u5410
u5411:
	goto	l5427
u5410:
	line	1132
	
l5425:	
;main.c: 1131: {
;main.c: 1132: batStep = 3;
	movlw	low(03h)
	movwf	(_batStep)
	line	1134
	
l5427:	
;main.c: 1133: }
;main.c: 1134: if(chrgFullFlag)
	movf	((_chrgFullFlag)),w
	btfsc	status,2
	goto	u5421
	goto	u5420
u5421:
	goto	l5431
u5420:
	line	1136
	
l5429:	
;main.c: 1135: {
;main.c: 1136: showBatStep = 3;
	movlw	low(03h)
	movwf	(_showBatStep)
	line	1137
;main.c: 1137: }
	goto	l1186
	line	1138
	
l5431:	
;main.c: 1138: else if(batStep == 0)
	movf	((_batStep)),w
	btfss	status,2
	goto	u5431
	goto	u5430
u5431:
	goto	l5435
u5430:
	line	1140
	
l5433:	
;main.c: 1139: {
;main.c: 1140: showBatStep = 0;
	clrf	(_showBatStep)
	line	1141
;main.c: 1141: }
	goto	l1186
	line	1144
	
l5435:	
;main.c: 1142: else
;main.c: 1143: {
;main.c: 1144: showBatStep = batStep - 1;
	movf	(_batStep),w
	addlw	0FFh
	movwf	(_showBatStep)
	goto	l1186
	line	1146
	
l1164:	
	line	1147
;main.c: 1145: }
;main.c: 1146: }
;main.c: 1147: }
	goto	l1186
	line	1148
	
l5437:	
;main.c: 1148: else if(workStep == 0)
	movf	((_workStep)),w
	btfss	status,2
	goto	u5441
	goto	u5440
u5441:
	goto	l5441
u5440:
	line	1150
	
l5439:	
;main.c: 1149: {
;main.c: 1150: showNumAShi = 0;
	clrf	(_showNumAShi)
	line	1151
;main.c: 1151: showNumAge = 0;
	clrf	(_showNumAge)
	line	1152
;main.c: 1152: showModeStep = 0;
	clrf	(_showModeStep)
	line	1153
;main.c: 1153: showBatStep = 0;
	clrf	(_showBatStep)
	line	1154
;main.c: 1154: }
	goto	l1186
	line	1155
	
l5441:	
;main.c: 1155: else if(workStep == 1)
		decf	((_workStep)),w
	btfss	status,2
	goto	u5451
	goto	u5450
u5451:
	goto	l5451
u5450:
	line	1157
	
l5443:	
;main.c: 1156: {
;main.c: 1157: if(showNumAShi == 0)
	movf	((_showNumAShi)),w
	btfss	status,2
	goto	u5461
	goto	u5460
u5461:
	goto	l5447
u5460:
	line	1159
	
l5445:	
;main.c: 1158: {
;main.c: 1159: showNumAShi = numArray[0];
	movlw	low((_numArray-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	1160
;main.c: 1160: showNumAge = numArray[0];
	movlw	low((_numArray-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	1162
	
l5447:	
;main.c: 1161: }
;main.c: 1162: showModeStep = 0x01 << (motorStep-1);
	movlw	low(01h)
	movwf	(??_showCtr+0)+0
	movf	(_motorStep),w
	addlw	-1
	addlw	1
	goto	u5474
u5475:
	clrc
	rlf	(??_showCtr+0)+0,f
u5474:
	addlw	-1
	skipz
	goto	u5475
	movf	0+(??_showCtr+0)+0,w
	movwf	(_showModeStep)
	line	1163
	
l5449:	
;main.c: 1163: showBatStep = batStep;
	movf	(_batStep),w
	movwf	(_showBatStep)
	line	1164
;main.c: 1164: }
	goto	l1186
	line	1165
	
l5451:	
;main.c: 1165: else if(workStep == 2)
		movlw	2
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u5481
	goto	u5480
u5481:
	goto	l5459
u5480:
	line	1167
	
l5453:	
;main.c: 1166: {
;main.c: 1167: showNumAShi = numArray[11];
	movlw	low((((_numArray+0Bh)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	1168
	
l5455:	
;main.c: 1168: showNumAge = numArray[ledStep];
	movf	(_ledStep),w
	addlw	low((((_numArray)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	goto	l5449
	line	1171
	
l5459:	
;main.c: 1171: else if(workStep == 3)
		movlw	3
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u5491
	goto	u5490
u5491:
	goto	l1164
u5490:
	line	1173
	
l5461:	
;main.c: 1172: {
;main.c: 1173: if(hotStep == 0)
	movf	((_hotStep)),w
	btfss	status,2
	goto	u5501
	goto	u5500
u5501:
	goto	l5465
u5500:
	line	1175
	
l5463:	
;main.c: 1174: {
;main.c: 1175: showNumAShi = numArray[0];
	movlw	low((_numArray-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	1176
;main.c: 1176: showNumAge = numArray[0];
	movlw	low((_numArray-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	1177
;main.c: 1177: }
	goto	l5449
	line	1178
	
l5465:	
;main.c: 1178: else if(hotStep == 1)
		decf	((_hotStep)),w
	btfss	status,2
	goto	u5511
	goto	u5510
u5511:
	goto	l5469
u5510:
	line	1180
	
l5467:	
;main.c: 1179: {
;main.c: 1180: showNumAShi = numArray[4];
	movlw	low((((_numArray+04h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	1181
;main.c: 1181: showNumAge = numArray[5];
	movlw	low((((_numArray+05h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	1182
;main.c: 1182: }
	goto	l5449
	line	1183
	
l5469:	
;main.c: 1183: else if(hotStep == 2)
		movlw	2
	xorwf	((_hotStep)),w
	btfss	status,2
	goto	u5521
	goto	u5520
u5521:
	goto	l5473
u5520:
	line	1185
	
l5471:	
;main.c: 1184: {
;main.c: 1185: showNumAShi = numArray[5];
	movlw	low((((_numArray+05h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	1186
;main.c: 1186: showNumAge = numArray[0];
	movlw	low((_numArray-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	line	1187
;main.c: 1187: }
	goto	l5449
	line	1188
	
l5473:	
;main.c: 1188: else if(hotStep == 3)
		movlw	3
	xorwf	((_hotStep)),w
	btfss	status,2
	goto	u5531
	goto	u5530
u5531:
	goto	l1182
u5530:
	line	1190
	
l5475:	
;main.c: 1189: {
;main.c: 1190: showNumAShi = numArray[5];
	movlw	low((((_numArray+05h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAShi)
	line	1191
;main.c: 1191: showNumAge = numArray[5];
	movlw	low((((_numArray+05h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_showNumAge)
	goto	l5449
	line	1193
	
l1182:	
	goto	l5449
	line	1196
	
l1186:	
	return
	opt stack 0
GLOBAL	__end_of_showCtr
	__end_of_showCtr:
	signat	_showCtr,89
	global	_keyCtr

;; *************** function _keyCtr *****************
;; Defined at:
;;		line 1029 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  kclick          1   19[BANK0 ] unsigned char 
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
;;      Locals:         0       1       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       1       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    6
;; This function calls:
;;		_keyRead
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text12,local,class=CODE,delta=2,merge=1,group=0
	line	1029
global __ptext12
__ptext12:	;psect for function _keyCtr
psect	text12
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	1029
	global	__size_of_keyCtr
	__size_of_keyCtr	equ	__end_of_keyCtr-_keyCtr
	
_keyCtr:	
;incstack = 0
	opt	stack 1
; Regs used in _keyCtr: [wreg+status,2+status,0+pclath+cstack]
	line	1031
	
l5379:	
;main.c: 1031: char kclick = keyRead(0x40 & (~PORTA));
	bsf	status, 5	;RP0=1, select bank1
	comf	(134)^080h,w	;volatile
	andlw	040h
	fcall	_keyRead
	movwf	(keyCtr@kclick)
	line	1032
	
l5381:	
;main.c: 1032: if(kclick == 2)
		movlw	2
	xorwf	((keyCtr@kclick)),w
	btfss	status,2
	goto	u5281
	goto	u5280
u5281:
	goto	l5387
u5280:
	line	1034
	
l5383:	
;main.c: 1033: {
;main.c: 1034: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u5291
	goto	u5290
u5291:
	goto	l1136
u5290:
	line	1036
	
l5385:	
;main.c: 1035: {
;main.c: 1036: workStep = 0;
	clrf	(_workStep)
	line	1037
;main.c: 1037: motorStep = 0;
	clrf	(_motorStep)
	line	1038
;main.c: 1038: hotStep = 0;
	clrf	(_hotStep)
	line	1039
;main.c: 1039: ledStep = 0;
	clrf	(_ledStep)
	line	1040
;main.c: 1040: }
	goto	l1148
	line	1041
	
l1136:	
	line	1043
;main.c: 1041: else
;main.c: 1042: {
;main.c: 1043: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	line	1044
;main.c: 1044: motorStep = 1;
	clrf	(_motorStep)
	incf	(_motorStep),f
	goto	l1148
	line	1045
	
l1137:	
	line	1046
;main.c: 1045: }
;main.c: 1046: }
	goto	l1148
	line	1047
	
l5387:	
;main.c: 1047: else if(kclick == 1 && workStep > 0)
		decf	((keyCtr@kclick)),w
	btfss	status,2
	goto	u5301
	goto	u5300
u5301:
	goto	l1148
u5300:
	
l5389:	
	movf	((_workStep)),w
	btfsc	status,2
	goto	u5311
	goto	u5310
u5311:
	goto	l1148
u5310:
	line	1050
	
l5391:	
;main.c: 1048: {
;main.c: 1050: if(keyNum == 1)
		decf	((_keyNum)),w
	btfss	status,2
	goto	u5321
	goto	u5320
u5321:
	goto	l5399
u5320:
	line	1052
	
l5393:	
;main.c: 1051: {
;main.c: 1052: if(++motorStep > 6)
	movlw	low(07h)
	incf	(_motorStep),f
	subwf	((_motorStep)),w
	skipc
	goto	u5331
	goto	u5330
u5331:
	goto	l1141
u5330:
	line	1054
	
l5395:	
;main.c: 1053: {
;main.c: 1054: motorStep = 0;
	clrf	(_motorStep)
	line	1055
	
l1141:	
	line	1056
;main.c: 1055: }
;main.c: 1056: lhTime = 0;
	clrf	(_lhTime)
	line	1057
;main.c: 1057: workTime = 0;
	clrf	(_workTime)
	clrf	(_workTime+1)
	line	1058
	
l5397:	
;main.c: 1058: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	line	1059
;main.c: 1059: }
	goto	l1148
	line	1060
	
l5399:	
;main.c: 1060: else if(keyNum == 2)
		movlw	2
	xorwf	((_keyNum)),w
	btfss	status,2
	goto	u5341
	goto	u5340
u5341:
	goto	l5407
u5340:
	line	1062
	
l5401:	
;main.c: 1061: {
;main.c: 1062: if(++ledStep > 4)
	movlw	low(05h)
	incf	(_ledStep),f
	subwf	((_ledStep)),w
	skipc
	goto	u5351
	goto	u5350
u5351:
	goto	l5405
u5350:
	line	1064
	
l5403:	
;main.c: 1063: {
;main.c: 1064: ledStep = 0;
	clrf	(_ledStep)
	line	1066
	
l5405:	
;main.c: 1065: }
;main.c: 1066: workStep = 2;
	movlw	low(02h)
	movwf	(_workStep)
	line	1067
;main.c: 1067: }
	goto	l1148
	line	1068
	
l5407:	
;main.c: 1068: else if(keyNum == 3)
		movlw	3
	xorwf	((_keyNum)),w
	btfss	status,2
	goto	u5361
	goto	u5360
u5361:
	goto	l1137
u5360:
	line	1070
	
l5409:	
;main.c: 1069: {
;main.c: 1070: if(++hotStep > 3)
	movlw	low(04h)
	incf	(_hotStep),f
	subwf	((_hotStep)),w
	skipc
	goto	u5371
	goto	u5370
u5371:
	goto	l5413
u5370:
	line	1072
	
l5411:	
;main.c: 1071: {
;main.c: 1072: hotStep = 0;
	clrf	(_hotStep)
	line	1074
	
l5413:	
;main.c: 1073: }
;main.c: 1074: workStep = 3;
	movlw	low(03h)
	movwf	(_workStep)
	line	1078
	
l1148:	
	return
	opt stack 0
GLOBAL	__end_of_keyCtr
	__end_of_keyCtr:
	signat	_keyCtr,89
	global	_keyRead

;; *************** function _keyRead *****************
;; Defined at:
;;		line 991 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
;; Parameters:    Size  Location     Type
;;  keyStatus       1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  keyStatus       1   18[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 300/100
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       1       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       1       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_checkKeyAD
;; This function is called by:
;;		_keyCtr
;; This function uses a non-reentrant model
;;
psect	text13,local,class=CODE,delta=2,merge=1,group=0
	line	991
global __ptext13
__ptext13:	;psect for function _keyRead
psect	text13
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	991
	global	__size_of_keyRead
	__size_of_keyRead	equ	__end_of_keyRead-_keyRead
	
_keyRead:	
;incstack = 0
	opt	stack 1
; Regs used in _keyRead: [wreg+status,2+status,0+pclath+cstack]
;keyRead@keyStatus stored from wreg
	bcf	status, 5	;RP0=0, select bank0
	movwf	(keyRead@keyStatus)
	line	993
	
l4981:	
;main.c: 993: if(keyStatus)
	movf	((keyRead@keyStatus)),w
	btfsc	status,2
	goto	u4491
	goto	u4490
u4491:
	goto	l4999
u4490:
	line	995
	
l4983:	
;main.c: 994: {
;main.c: 995: checkKeyAD();
	fcall	_checkKeyAD
	line	996
	
l4985:	
;main.c: 996: keyCount++;
	incf	(_keyCount),f
	line	997
	
l4987:	
;main.c: 997: if(keyCount >= 120)
	movlw	low(078h)
	subwf	(_keyCount),w
	skipc
	goto	u4501
	goto	u4500
u4501:
	goto	l5003
u4500:
	line	999
	
l4989:	
;main.c: 998: {
;main.c: 999: keyCount = 120;
	movlw	low(078h)
	movwf	(_keyCount)
	line	1000
	
l4991:	
;main.c: 1000: if(longPressFlag == 0)
	movf	((_longPressFlag)),w
	btfss	status,2
	goto	u4511
	goto	u4510
u4511:
	goto	l5003
u4510:
	line	1002
	
l4993:	
;main.c: 1001: {
;main.c: 1002: longPressFlag = 1;
	clrf	(_longPressFlag)
	incf	(_longPressFlag),f
	line	1003
	
l4995:	
;main.c: 1003: return 2;
	movlw	low(02h)
	goto	l1128
	line	1009
	
l4999:	
;main.c: 1007: else
;main.c: 1008: {
;main.c: 1009: if(keyCount >= 120)
	movlw	low(078h)
	subwf	(_keyCount),w
	skipc
	goto	u4521
	goto	u4520
u4521:
	goto	l5009
u4520:
	line	1011
	
l5001:	
;main.c: 1010: {
;main.c: 1011: keyCount = 0;
	clrf	(_keyCount)
	line	1012
;main.c: 1012: longPressFlag = 0;
	clrf	(_longPressFlag)
	line	1013
	
l5003:	
;main.c: 1013: return 0;
	movlw	low(0)
	goto	l1128
	line	1015
	
l5009:	
;main.c: 1015: else if(keyCount >= 5)
	movlw	low(05h)
	subwf	(_keyCount),w
	skipc
	goto	u4531
	goto	u4530
u4531:
	goto	l5001
u4530:
	line	1017
	
l5011:	
;main.c: 1016: {
;main.c: 1017: keyCount = 0;
	clrf	(_keyCount)
	line	1018
	
l5013:	
;main.c: 1018: return 1;
	movlw	low(01h)
	line	1024
	
l1128:	
	return
	opt stack 0
GLOBAL	__end_of_keyRead
	__end_of_keyRead:
	signat	_keyRead,4217
	global	_checkKeyAD

;; *************** function _checkKeyAD *****************
;; Defined at:
;;		line 345 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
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
;;		_keyRead
;; This function uses a non-reentrant model
;;
psect	text14,local,class=CODE,delta=2,merge=1,group=0
	line	345
global __ptext14
__ptext14:	;psect for function _checkKeyAD
psect	text14
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	345
	global	__size_of_checkKeyAD
	__size_of_checkKeyAD	equ	__end_of_checkKeyAD-_checkKeyAD
	
_checkKeyAD:	
;incstack = 0
	opt	stack 1
; Regs used in _checkKeyAD: [wreg+status,2+status,0+pclath+cstack]
	line	348
	
l4723:	
;main.c: 348: test_adc = ADC_Sample(6, 0);
	clrf	(ADC_Sample@adldo)
	movlw	low(06h)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	349
	
l4725:	
;main.c: 349: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u4171
	goto	u4170
u4171:
	goto	l938
u4170:
	line	351
	
l4727:	
;main.c: 350: {
;main.c: 351: if(adresult < 150)
	movlw	0
	subwf	(_adresult+1),w	;volatile
	movlw	096h
	skipnz
	subwf	(_adresult),w	;volatile
	skipnc
	goto	u4181
	goto	u4180
u4181:
	goto	l4731
u4180:
	line	353
	
l4729:	
;main.c: 352: {
;main.c: 353: keyNum = 1;
	clrf	(_keyNum)
	incf	(_keyNum),f
	line	354
;main.c: 354: }
	goto	l938
	line	355
	
l4731:	
;main.c: 355: else if(adresult < 450)
	movlw	01h
	subwf	(_adresult+1),w	;volatile
	movlw	0C2h
	skipnz
	subwf	(_adresult),w	;volatile
	skipnc
	goto	u4191
	goto	u4190
u4191:
	goto	l4735
u4190:
	line	357
	
l4733:	
;main.c: 356: {
;main.c: 357: keyNum = 2;
	movlw	low(02h)
	movwf	(_keyNum)
	line	358
;main.c: 358: }
	goto	l938
	line	359
	
l4735:	
;main.c: 359: else if(adresult < 800)
	movlw	03h
	subwf	(_adresult+1),w	;volatile
	movlw	020h
	skipnz
	subwf	(_adresult),w	;volatile
	skipnc
	goto	u4201
	goto	u4200
u4201:
	goto	l934
u4200:
	line	361
	
l4737:	
;main.c: 360: {
;main.c: 361: keyNum = 3;
	movlw	low(03h)
	movwf	(_keyNum)
	goto	l938
	line	364
	
l934:	
	line	366
	
l938:	
	return
	opt stack 0
GLOBAL	__end_of_checkKeyAD
	__end_of_checkKeyAD:
	signat	_checkKeyAD,89
	global	_chrgCtr

;; *************** function _chrgCtr *****************
;; Defined at:
;;		line 425 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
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
;;      Locals:         0       0       0       0
;;      Temps:          0       4       0       0
;;      Totals:         0       4       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		___lwdiv
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text15,local,class=CODE,delta=2,merge=1,group=0
	line	425
global __ptext15
__ptext15:	;psect for function _chrgCtr
psect	text15
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	425
	global	__size_of_chrgCtr
	__size_of_chrgCtr	equ	__end_of_chrgCtr-_chrgCtr
	
_chrgCtr:	
;incstack = 0
	opt	stack 3
; Regs used in _chrgCtr: [wreg+status,2+status,0+pclath+cstack]
	line	427
	
l5111:	
;main.c: 427: if(0x01 & PORTC)
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	btfss	(262)^0100h,(0)&7	;volatile
	goto	u4601
	goto	u4600
u4601:
	goto	l5135
u4600:
	line	430
	
l5113:	
;main.c: 428: {
;main.c: 430: chrgFlag = 1;
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_chrgFlag)
	incf	(_chrgFlag),f
	line	431
	
l5115:	
;main.c: 431: workStep = 0;
	clrf	(_workStep)
	line	432
;main.c: 432: motorStep = 0;
	clrf	(_motorStep)
	line	433
;main.c: 433: hotStep = 0;
	clrf	(_hotStep)
	line	434
;main.c: 434: ledStep = 0;
	clrf	(_ledStep)
	line	435
;main.c: 435: lowBatTime = 0;
	clrf	(_lowBatTime)
	line	436
;main.c: 436: lowBatFlag = 0;
	clrf	(_lowBatFlag)
	line	437
	
l5117:	
;main.c: 437: if(power_ad > 4150)
	movlw	010h
	subwf	(_power_ad+1),w	;volatile
	movlw	037h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipc
	goto	u4611
	goto	u4610
u4611:
	goto	l5125
u4610:
	line	439
	
l5119:	
;main.c: 438: {
;main.c: 439: if(++chrgWaitTime > 200)
	movlw	low(0C9h)
	incf	(_chrgWaitTime),f
	subwf	((_chrgWaitTime)),w
	skipc
	goto	u4621
	goto	u4620
u4621:
	goto	l5127
u4620:
	line	441
	
l5121:	
;main.c: 440: {
;main.c: 441: chrgWaitTime = 0;
	clrf	(_chrgWaitTime)
	line	442
	
l5123:	
;main.c: 442: chrgFullFlag = 1;
	clrf	(_chrgFullFlag)
	incf	(_chrgFullFlag),f
	goto	l5127
	line	447
	
l5125:	
;main.c: 445: else
;main.c: 446: {
;main.c: 447: chrgWaitTime = 0;
	clrf	(_chrgWaitTime)
	line	449
	
l5127:	
;main.c: 448: }
;main.c: 449: if(power_ad > 3000)
	movlw	0Bh
	subwf	(_power_ad+1),w	;volatile
	movlw	0B9h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipc
	goto	u4631
	goto	u4630
u4631:
	goto	l5133
u4630:
	line	451
	
l5129:	
;main.c: 450: {
;main.c: 451: if(batStep < (1 + ((power_ad-3000)/400)))
	movlw	090h
	movwf	(___lwdiv@divisor)
	movlw	01h
	movwf	((___lwdiv@divisor))+1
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
	addlw	low(01h)
	movwf	(??_chrgCtr+0)+0
	movf	(1+(?___lwdiv)),w
	skipnc
	addlw	1
	addlw	high(01h)
	movwf	1+(??_chrgCtr+0)+0
	movf	(_batStep),w
	movwf	(??_chrgCtr+2)+0
	clrf	(??_chrgCtr+2)+0+1
	movf	1+(??_chrgCtr+0)+0,w
	subwf	1+(??_chrgCtr+2)+0,w
	skipz
	goto	u4645
	movf	0+(??_chrgCtr+0)+0,w
	subwf	0+(??_chrgCtr+2)+0,w
u4645:
	skipnc
	goto	u4641
	goto	u4640
u4641:
	goto	l968
u4640:
	line	453
	
l5131:	
;main.c: 452: {
;main.c: 453: batStep++;
	incf	(_batStep),f
	goto	l968
	line	458
	
l5133:	
;main.c: 456: else
;main.c: 457: {
;main.c: 458: batStep = 0;
	clrf	(_batStep)
	goto	l968
	line	465
	
l5135:	
;main.c: 462: else
;main.c: 463: {
;main.c: 465: chrgWaitTime = 0;
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_chrgWaitTime)
	line	466
;main.c: 466: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	line	467
;main.c: 467: chrgFlag = 0;
	clrf	(_chrgFlag)
	line	469
	
l5137:	
;main.c: 469: if(power_ad < 3000)
	movlw	0Bh
	subwf	(_power_ad+1),w	;volatile
	movlw	0B8h
	skipnz
	subwf	(_power_ad),w	;volatile
	skipnc
	goto	u4651
	goto	u4650
u4651:
	goto	l5145
u4650:
	line	471
	
l5139:	
;main.c: 470: {
;main.c: 471: if(++lowBatTime > 200)
	movlw	low(0C9h)
	incf	(_lowBatTime),f
	subwf	((_lowBatTime)),w
	skipc
	goto	u4661
	goto	u4660
u4661:
	goto	l5147
u4660:
	line	473
	
l5141:	
;main.c: 472: {
;main.c: 473: lowBatTime = 0;
	clrf	(_lowBatTime)
	line	474
	
l5143:	
;main.c: 474: lowBatFlag = 1;
	clrf	(_lowBatFlag)
	incf	(_lowBatFlag),f
	line	475
;main.c: 475: workStep = 0;
	clrf	(_workStep)
	line	476
;main.c: 476: motorStep = 0;
	clrf	(_motorStep)
	line	477
;main.c: 477: hotStep = 0;
	clrf	(_hotStep)
	line	478
;main.c: 478: ledStep = 0;
	clrf	(_ledStep)
	goto	l5147
	line	483
	
l5145:	
;main.c: 481: else
;main.c: 482: {
;main.c: 483: lowBatTime = 0;
	clrf	(_lowBatTime)
	line	485
	
l5147:	
;main.c: 484: }
;main.c: 485: if(batStep > (1 + ((power_ad-3000)/400)))
	movf	(_batStep),w
	movwf	(??_chrgCtr+0)+0
	clrf	(??_chrgCtr+0)+0+1
	movlw	090h
	movwf	(___lwdiv@divisor)
	movlw	01h
	movwf	((___lwdiv@divisor))+1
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
	addlw	low(01h)
	movwf	(??_chrgCtr+2)+0
	movf	(1+(?___lwdiv)),w
	skipnc
	addlw	1
	addlw	high(01h)
	movwf	1+(??_chrgCtr+2)+0
	movf	1+(??_chrgCtr+0)+0,w
	subwf	1+(??_chrgCtr+2)+0,w
	skipz
	goto	u4675
	movf	0+(??_chrgCtr+0)+0,w
	subwf	0+(??_chrgCtr+2)+0,w
u4675:
	skipnc
	goto	u4671
	goto	u4670
u4671:
	goto	l968
u4670:
	line	487
	
l5149:	
;main.c: 486: {
;main.c: 487: batStep--;
	decf	(_batStep),f
	line	491
	
l968:	
	return
	opt stack 0
GLOBAL	__end_of_chrgCtr
	__end_of_chrgCtr:
	signat	_chrgCtr,89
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
;;		_chrgCtr
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text16,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwdiv.c"
	line	6
global __ptext16
__ptext16:	;psect for function ___lwdiv
psect	text16
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwdiv.c"
	line	6
	global	__size_of___lwdiv
	__size_of___lwdiv	equ	__end_of___lwdiv-___lwdiv
	
___lwdiv:	
;incstack = 0
	opt	stack 3
; Regs used in ___lwdiv: [wreg+status,2+status,0]
	line	14
	
l5023:	
	clrf	(___lwdiv@quotient)
	clrf	(___lwdiv@quotient+1)
	line	15
	
l5025:	
	movf	((___lwdiv@divisor)),w
iorwf	((___lwdiv@divisor+1)),w
	btfsc	status,2
	goto	u4541
	goto	u4540
u4541:
	goto	l5045
u4540:
	line	16
	
l5027:	
	clrf	(___lwdiv@counter)
	incf	(___lwdiv@counter),f
	line	17
	goto	l5031
	line	18
	
l5029:	
	clrc
	rlf	(___lwdiv@divisor),f
	rlf	(___lwdiv@divisor+1),f
	line	19
	incf	(___lwdiv@counter),f
	line	17
	
l5031:	
	btfss	(___lwdiv@divisor+1),(15)&7
	goto	u4551
	goto	u4550
u4551:
	goto	l5029
u4550:
	line	22
	
l5033:	
	clrc
	rlf	(___lwdiv@quotient),f
	rlf	(___lwdiv@quotient+1),f
	line	23
	
l5035:	
	movf	(___lwdiv@divisor+1),w
	subwf	(___lwdiv@dividend+1),w
	skipz
	goto	u4565
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),w
u4565:
	skipc
	goto	u4561
	goto	u4560
u4561:
	goto	l5041
u4560:
	line	24
	
l5037:	
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),f
	movf	(___lwdiv@divisor+1),w
	skipc
	decf	(___lwdiv@dividend+1),f
	subwf	(___lwdiv@dividend+1),f
	line	25
	
l5039:	
	bsf	(___lwdiv@quotient)+(0/8),(0)&7
	line	27
	
l5041:	
	clrc
	rrf	(___lwdiv@divisor+1),f
	rrf	(___lwdiv@divisor),f
	line	28
	
l5043:	
	decfsz	(___lwdiv@counter),f
	goto	u4571
	goto	u4570
u4571:
	goto	l5033
u4570:
	line	30
	
l5045:	
	movf	(___lwdiv@quotient+1),w
	movwf	(?___lwdiv+1)
	movf	(___lwdiv@quotient),w
	movwf	(?___lwdiv)
	line	31
	
l2416:	
	return
	opt stack 0
GLOBAL	__end_of___lwdiv
	__end_of___lwdiv:
	signat	___lwdiv,8314
	global	_checkBatAD

;; *************** function _checkBatAD *****************
;; Defined at:
;;		line 370 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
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
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text17,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	370
global __ptext17
__ptext17:	;psect for function _checkBatAD
psect	text17
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	370
	global	__size_of_checkBatAD
	__size_of_checkBatAD	equ	__end_of_checkBatAD-_checkBatAD
	
_checkBatAD:	
;incstack = 0
	opt	stack 2
; Regs used in _checkBatAD: [wreg+status,2+status,0+pclath+cstack]
	line	373
	
l5103:	
;main.c: 373: test_adc = ADC_Sample(31, 0);
	clrf	(ADC_Sample@adldo)
	movlw	low(01Fh)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	374
	
l5105:	
;main.c: 375: {
;main.c: 376: tempData = adresult;
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u4591
	goto	u4590
u4591:
	goto	l942
u4590:
	line	379
	
l5107:	
;main.c: 377: volatile unsigned long power_temp;
;main.c: 379: power_temp = (unsigned long)(((4096UL*1.2*1000))/adresult);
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
	movwf	(checkBatAD@power_temp+3)	;volatile
	movf	(2+(?___fttol)),w
	movwf	(checkBatAD@power_temp+2)	;volatile
	movf	(1+(?___fttol)),w
	movwf	(checkBatAD@power_temp+1)	;volatile
	movf	(0+(?___fttol)),w
	movwf	(checkBatAD@power_temp)	;volatile

	line	380
	
l5109:	
;main.c: 380: power_ad = (unsigned int)(power_temp);
	movf	(checkBatAD@power_temp+1),w	;volatile
	movwf	(_power_ad+1)	;volatile
	movf	(checkBatAD@power_temp),w	;volatile
	movwf	(_power_ad)	;volatile
	line	384
	
l942:	
	return
	opt stack 0
GLOBAL	__end_of_checkBatAD
	__end_of_checkBatAD:
	signat	_checkBatAD,89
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
;;		_checkBatAD
;; This function uses a non-reentrant model
;;
psect	text18,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwtoft.c"
	line	28
global __ptext18
__ptext18:	;psect for function ___lwtoft
psect	text18
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwtoft.c"
	line	28
	global	__size_of___lwtoft
	__size_of___lwtoft	equ	__end_of___lwtoft-___lwtoft
	
___lwtoft:	
;incstack = 0
	opt	stack 2
; Regs used in ___lwtoft: [wreg+status,2+status,0+pclath+cstack]
	line	30
	
l5049:	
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
	
l2431:	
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
;;		_checkBatAD
;; This function uses a non-reentrant model
;;
psect	text19,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\fttol.c"
	line	44
global __ptext19
__ptext19:	;psect for function ___fttol
psect	text19
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\fttol.c"
	line	44
	global	__size_of___fttol
	__size_of___fttol	equ	__end_of___fttol-___fttol
	
___fttol:	
;incstack = 0
	opt	stack 3
; Regs used in ___fttol: [wreg+status,2+status,0]
	line	49
	
l3989:	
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
	goto	u2531
	goto	u2530
u2531:
	goto	l3993
u2530:
	line	50
	
l3991:	
	clrf	(?___fttol)
	clrf	(?___fttol+1)
	clrf	(?___fttol+2)
	clrf	(?___fttol+3)
	goto	l2322
	line	51
	
l3993:	
	movf	(___fttol@f1),w
	movwf	((??___fttol+0)+0)
	movf	(___fttol@f1+1),w
	movwf	((??___fttol+0)+0+1)
	movf	(___fttol@f1+2),w
	movwf	((??___fttol+0)+0+2)
	movlw	017h
u2545:
	clrc
	rrf	(??___fttol+0)+2,f
	rrf	(??___fttol+0)+1,f
	rrf	(??___fttol+0)+0,f
u2540:
	addlw	-1
	skipz
	goto	u2545
	movf	0+(??___fttol+0)+0,w
	movwf	(___fttol@sign1)
	line	52
	
l3995:	
	bsf	(___fttol@f1)+(15/8),(15)&7
	line	53
	
l3997:	
	movlw	0FFh
	andwf	(___fttol@f1),f
	movlw	0FFh
	andwf	(___fttol@f1+1),f
	movlw	0
	andwf	(___fttol@f1+2),f
	line	54
	
l3999:	
	movf	(___fttol@f1),w
	movwf	(___fttol@lval)
	movf	(___fttol@f1+1),w
	movwf	((___fttol@lval))+1
	movf	(___fttol@f1+2),w
	movwf	((___fttol@lval))+2
	clrf	((___fttol@lval))+3
	line	55
	
l4001:	
	movlw	08Eh
	subwf	(___fttol@exp1),f
	line	56
	
l4003:	
	btfss	(___fttol@exp1),7
	goto	u2551
	goto	u2550
u2551:
	goto	l4013
u2550:
	line	57
	
l4005:	
	movf	(___fttol@exp1),w
	xorlw	80h
	addlw	-((-15)^80h)
	skipnc
	goto	u2561
	goto	u2560
u2561:
	goto	l4009
u2560:
	goto	l3991
	line	60
	
l4009:	
	clrc
	rrf	(___fttol@lval+3),f
	rrf	(___fttol@lval+2),f
	rrf	(___fttol@lval+1),f
	rrf	(___fttol@lval),f
	line	61
	
l4011:	
	incfsz	(___fttol@exp1),f
	goto	u2571
	goto	u2570
u2571:
	goto	l4009
u2570:
	goto	l4021
	line	63
	
l4013:	
	movlw	low(018h)
	subwf	(___fttol@exp1),w
	skipc
	goto	u2581
	goto	u2580
u2581:
	goto	l4019
u2580:
	goto	l3991
	line	66
	
l4017:	
	clrc
	rlf	(___fttol@lval),f
	rlf	(___fttol@lval+1),f
	rlf	(___fttol@lval+2),f
	rlf	(___fttol@lval+3),f
	line	67
	decf	(___fttol@exp1),f
	line	65
	
l4019:	
	movf	((___fttol@exp1)),w
	btfss	status,2
	goto	u2591
	goto	u2590
u2591:
	goto	l4017
u2590:
	line	70
	
l4021:	
	movf	((___fttol@sign1)),w
	btfsc	status,2
	goto	u2601
	goto	u2600
u2601:
	goto	l4025
u2600:
	line	71
	
l4023:	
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
	
l4025:	
	movf	(___fttol@lval+3),w
	movwf	(?___fttol+3)
	movf	(___fttol@lval+2),w
	movwf	(?___fttol+2)
	movf	(___fttol@lval+1),w
	movwf	(?___fttol+1)
	movf	(___fttol@lval),w
	movwf	(?___fttol)

	line	73
	
l2322:	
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
;;		_checkBatAD
;; This function uses a non-reentrant model
;;
psect	text20,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\ftdiv.c"
	line	56
global __ptext20
__ptext20:	;psect for function ___ftdiv
psect	text20
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\ftdiv.c"
	line	56
	global	__size_of___ftdiv
	__size_of___ftdiv	equ	__end_of___ftdiv-___ftdiv
	
___ftdiv:	
;incstack = 0
	opt	stack 2
; Regs used in ___ftdiv: [wreg+status,2+status,0+pclath+cstack]
	line	63
	
l3949:	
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
	goto	u2491
	goto	u2490
u2491:
	goto	l3953
u2490:
	line	64
	
l3951:	
	clrf	(?___ftdiv)
	clrf	(?___ftdiv+1)
	clrf	(?___ftdiv+2)
	goto	l2286
	line	65
	
l3953:	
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
	goto	u2501
	goto	u2500
u2501:
	goto	l2287
u2500:
	line	66
	
l3955:	
	clrf	(?___ftdiv)
	clrf	(?___ftdiv+1)
	clrf	(?___ftdiv+2)
	goto	l2286
	
l2287:	
	line	67
	clrf	(___ftdiv@f3)
	clrf	(___ftdiv@f3+1)
	clrf	(___ftdiv@f3+2)
	line	68
	
l3957:	
	movlw	low(089h)
	addwf	(___ftdiv@sign),w
	movwf	(??___ftdiv+0)+0
	movf	0+(??___ftdiv+0)+0,w
	subwf	(___ftdiv@exp),f
	line	69
	
l3959:	
	movf	0+(___ftdiv@f1)+02h,w
	movwf	(___ftdiv@sign)
	line	70
	
l3961:	
	movf	0+(___ftdiv@f2)+02h,w
	xorwf	(___ftdiv@sign),f
	line	71
	
l3963:	
	movlw	low(080h)
	andwf	(___ftdiv@sign),f
	line	72
	
l3965:	
	bsf	(___ftdiv@f1)+(15/8),(15)&7
	line	73
	
l3967:	
	movlw	0FFh
	andwf	(___ftdiv@f1),f
	movlw	0FFh
	andwf	(___ftdiv@f1+1),f
	movlw	0
	andwf	(___ftdiv@f1+2),f
	line	74
	
l3969:	
	bsf	(___ftdiv@f2)+(15/8),(15)&7
	line	75
	
l3971:	
	movlw	0FFh
	andwf	(___ftdiv@f2),f
	movlw	0FFh
	andwf	(___ftdiv@f2+1),f
	movlw	0
	andwf	(___ftdiv@f2+2),f
	line	76
	
l3973:	
	movlw	low(018h)
	movwf	(___ftdiv@cntr)
	line	78
	
l3975:	
	clrc
	rlf	(___ftdiv@f3),f
	rlf	(___ftdiv@f3+1),f
	rlf	(___ftdiv@f3+2),f
	line	79
	movf	(___ftdiv@f2+2),w
	subwf	(___ftdiv@f1+2),w
	skipz
	goto	u2515
	movf	(___ftdiv@f2+1),w
	subwf	(___ftdiv@f1+1),w
	skipz
	goto	u2515
	movf	(___ftdiv@f2),w
	subwf	(___ftdiv@f1),w
u2515:
	skipc
	goto	u2511
	goto	u2510
u2511:
	goto	l3981
u2510:
	line	80
	
l3977:	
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
	
l3979:	
	bsf	(___ftdiv@f3)+(0/8),(0)&7
	line	83
	
l3981:	
	clrc
	rlf	(___ftdiv@f1),f
	rlf	(___ftdiv@f1+1),f
	rlf	(___ftdiv@f1+2),f
	line	84
	
l3983:	
	decfsz	(___ftdiv@cntr),f
	goto	u2521
	goto	u2520
u2521:
	goto	l3975
u2520:
	line	85
	
l3985:	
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
	
l2286:	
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
psect	text21,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\float.c"
	line	62
global __ptext21
__ptext21:	;psect for function ___ftpack
psect	text21
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\float.c"
	line	62
	global	__size_of___ftpack
	__size_of___ftpack	equ	__end_of___ftpack-___ftpack
	
___ftpack:	
;incstack = 0
	opt	stack 2
; Regs used in ___ftpack: [wreg+status,2+status,0]
	line	64
	
l3661:	
	movf	((___ftpack@exp)),w
	btfsc	status,2
	goto	u2121
	goto	u2120
u2121:
	goto	l2233
u2120:
	
l3663:	
	movf	(___ftpack@arg+2),w
	iorwf	(___ftpack@arg+1),w
	iorwf	(___ftpack@arg),w
	skipz
	goto	u2131
	goto	u2130
u2131:
	goto	l3667
u2130:
	
l2233:	
	line	65
	clrf	(?___ftpack)
	clrf	(?___ftpack+1)
	clrf	(?___ftpack+2)
	goto	l2234
	line	67
	
l3665:	
	incf	(___ftpack@exp),f
	line	68
	clrc
	rrf	(___ftpack@arg+2),f
	rrf	(___ftpack@arg+1),f
	rrf	(___ftpack@arg),f
	line	66
	
l3667:	
	movlw	low highword(0FE0000h)
	andwf	(___ftpack@arg+2),w
	btfss	status,2
	goto	u2141
	goto	u2140
u2141:
	goto	l3665
u2140:
	goto	l3671
	line	71
	
l3669:	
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
	
l3671:	
	movlw	low highword(0FF0000h)
	andwf	(___ftpack@arg+2),w
	btfss	status,2
	goto	u2151
	goto	u2150
u2151:
	goto	l3669
u2150:
	goto	l3675
	line	76
	
l3673:	
	decf	(___ftpack@exp),f
	line	77
	clrc
	rlf	(___ftpack@arg),f
	rlf	(___ftpack@arg+1),f
	rlf	(___ftpack@arg+2),f
	line	75
	
l3675:	
	btfsc	(___ftpack@arg+1),(15)&7
	goto	u2161
	goto	u2160
u2161:
	goto	l2245
u2160:
	
l3677:	
	movlw	low(02h)
	subwf	(___ftpack@exp),w
	skipnc
	goto	u2171
	goto	u2170
u2171:
	goto	l3673
u2170:
	
l2245:	
	line	79
	btfsc	(___ftpack@exp),(0)&7
	goto	u2181
	goto	u2180
u2181:
	goto	l2246
u2180:
	line	80
	
l3679:	
	bcf	(___ftpack@arg)+(15/8),(15)&7
	
l2246:	
	line	81
	clrc
	rrf	(___ftpack@exp),f
	line	82
	
l3681:	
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
	goto	u2191
	goto	u2190
u2191:
	goto	l2247
u2190:
	line	84
	
l3683:	
	bsf	(___ftpack@arg)+(23/8),(23)&7
	
l2247:	
	line	85
	line	86
	
l2234:	
	return
	opt stack 0
GLOBAL	__end_of___ftpack
	__end_of___ftpack:
	signat	___ftpack,12411
	global	_ADC_Sample

;; *************** function _ADC_Sample *****************
;; Defined at:
;;		line 274 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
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
;;		_checkKeyAD
;;		_checkBatAD
;;		_checkHotAD
;; This function uses a non-reentrant model
;;
psect	text22,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	274
global __ptext22
__ptext22:	;psect for function _ADC_Sample
psect	text22
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	274
	global	__size_of_ADC_Sample
	__size_of_ADC_Sample	equ	__end_of_ADC_Sample-_ADC_Sample
	
_ADC_Sample:	
;incstack = 0
	opt	stack 2
; Regs used in _ADC_Sample: [wreg+status,2+status,0]
;ADC_Sample@adch stored from wreg
	movwf	(ADC_Sample@adch)
	line	276
	
l4651:	
;main.c: 276: volatile unsigned long adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	277
	
l4653:	
;main.c: 277: volatile unsigned int admin = 0, admax = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	278
;main.c: 278: volatile unsigned int ad_temp = 0;
	clrf	(ADC_Sample@ad_temp)	;volatile
	clrf	(ADC_Sample@ad_temp+1)	;volatile
	line	280
	
l4655:	
;main.c: 280: if ((!LDO_EN) && (adldo & 0x04) )
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1202/8)^080h,(1202)&7	;volatile
	goto	u4021
	goto	u4020
u4021:
	goto	l4661
u4020:
	
l4657:	
	bcf	status, 5	;RP0=0, select bank0
	btfss	(ADC_Sample@adldo),(2)&7
	goto	u4031
	goto	u4030
u4031:
	goto	l4661
u4030:
	line	283
	
l4659:	
;main.c: 281: {
;main.c: 283: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	line	284
;main.c: 284: _delay((unsigned long)((100)*(8000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	66
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
movwf	((??_ADC_Sample+0)+0),f
	u5637:
decfsz	(??_ADC_Sample+0)+0,f
	goto	u5637
opt asmopt_pop

	line	285
;main.c: 285: }
	goto	l4663
	line	287
	
l4661:	
;main.c: 286: else
;main.c: 287: ADCON1 = adldo;
	bcf	status, 5	;RP0=0, select bank0
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	line	289
	
l4663:	
;main.c: 289: if(adch & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(ADC_Sample@adch),(4)&7
	goto	u4041
	goto	u4040
u4041:
	goto	l4669
u4040:
	line	291
	
l4665:	
;main.c: 290: {
;main.c: 291: CHS4 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1206/8)^080h,(1206)&7	;volatile
	line	292
	
l4667:	
;main.c: 292: adch &= 0x0f;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(ADC_Sample@adch),f
	line	294
	
l4669:	
	line	295
	
l4671:	
;main.c: 295: for (i = 0; i < 10; i++)
	clrf	(ADC_Sample@i)
	line	297
	
l4677:	
;main.c: 296: {
;main.c: 297: ADCON0 = (unsigned char)(0X41 | (adch << 2));
	movf	(ADC_Sample@adch),w
	movwf	(??_ADC_Sample+0)+0
	movlw	(02h)-1
u4055:
	clrc
	rlf	(??_ADC_Sample+0)+0,f
	addlw	-1
	skipz
	goto	u4055
	clrc
	rlf	(??_ADC_Sample+0)+0,w
	iorlw	041h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	298
# 298 "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
nop ;# 
	line	299
# 299 "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
nop ;# 
	line	300
# 300 "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
nop ;# 
	line	301
# 301 "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
nop ;# 
psect	text22
	line	302
	
l4679:	
;main.c: 302: GODONE = 1;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bsf	(1193/8)^080h,(1193)&7	;volatile
	line	304
	
l4681:	
;main.c: 304: unsigned char j = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(ADC_Sample@j)
	line	305
;main.c: 305: while (GODONE)
	goto	l918
	
l919:	
	line	307
;main.c: 306: {
;main.c: 307: _delay((unsigned long)((2)*(8000000/4000000.0)));
		opt asmopt_push
	opt asmopt_off
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	opt asmopt_pop

	line	309
;main.c: 309: if (0 == (--j))
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	decfsz	(ADC_Sample@j),f
	goto	u4061
	goto	u4060
u4061:
	goto	l918
u4060:
	line	310
	
l4683:	
;main.c: 310: return 0;
	movlw	low(0)
	goto	l921
	line	311
	
l918:	
	line	305
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1193/8)^080h,(1193)&7	;volatile
	goto	u4071
	goto	u4070
u4071:
	goto	l919
u4070:
	line	313
	
l4687:	
;main.c: 311: }
;main.c: 313: ad_temp = (unsigned int)((ADRESH << 4) + (ADRESL >> 4));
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
	
l4689:	
	bsf	status, 5	;RP0=1, select bank1
	swapf	(152)^080h,w	;volatile
	andlw	(0ffh shr 4) & 0ffh
	bcf	status, 5	;RP0=0, select bank0
	addwf	(ADC_Sample@ad_temp),f	;volatile
	skipnc
	incf	(ADC_Sample@ad_temp+1),f	;volatile
	line	315
	
l4691:	
;main.c: 315: if (0 == admax)
	movf	((ADC_Sample@admax)),w	;volatile
iorwf	((ADC_Sample@admax+1)),w	;volatile
	btfss	status,2
	goto	u4081
	goto	u4080
u4081:
	goto	l4695
u4080:
	line	317
	
l4693:	
;main.c: 316: {
;main.c: 317: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	line	318
;main.c: 318: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	319
;main.c: 319: }
	goto	l924
	line	320
	
l4695:	
;main.c: 320: else if (ad_temp > admax)
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	subwf	(ADC_Sample@admax+1),w	;volatile
	skipz
	goto	u4095
	movf	(ADC_Sample@ad_temp),w	;volatile
	subwf	(ADC_Sample@admax),w	;volatile
u4095:
	skipnc
	goto	u4091
	goto	u4090
u4091:
	goto	l4699
u4090:
	line	321
	
l4697:	
;main.c: 321: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	goto	l924
	line	322
	
l4699:	
;main.c: 322: else if (ad_temp < admin)
	movf	(ADC_Sample@admin+1),w	;volatile
	subwf	(ADC_Sample@ad_temp+1),w	;volatile
	skipz
	goto	u4105
	movf	(ADC_Sample@admin),w	;volatile
	subwf	(ADC_Sample@ad_temp),w	;volatile
u4105:
	skipnc
	goto	u4101
	goto	u4100
u4101:
	goto	l924
u4100:
	line	323
	
l4701:	
;main.c: 323: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	325
	
l924:	
;main.c: 325: adsum += ad_temp;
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
	goto	u4111
	addwf	(ADC_Sample@adsum+1),f	;volatile
u4111:
	movf	2+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u4112
	addwf	(ADC_Sample@adsum+2),f	;volatile
u4112:
	movf	3+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u4113
	addwf	(ADC_Sample@adsum+3),f	;volatile
u4113:

	line	295
	
l4703:	
	incf	(ADC_Sample@i),f
	
l4705:	
	movlw	low(0Ah)
	subwf	(ADC_Sample@i),w
	skipc
	goto	u4121
	goto	u4120
u4121:
	goto	l4677
u4120:
	line	327
	
l4707:	
;main.c: 326: }
;main.c: 327: adsum -= admax;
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
	goto	u4135
	goto	u4136
u4135:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u4136:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u4137
	goto	u4138
u4137:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u4138:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u4139
	goto	u4130
u4139:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u4130:

	line	328
;main.c: 328: if (adsum >= admin)
	movf	(ADC_Sample@admin),w	;volatile
	movwf	((??_ADC_Sample+0)+0)
	movf	(ADC_Sample@admin+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	clrf	((??_ADC_Sample+0)+0+2)
	clrf	((??_ADC_Sample+0)+0+3)
	movf	3+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+3),w	;volatile
	skipz
	goto	u4145
	movf	2+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+2),w	;volatile
	skipz
	goto	u4145
	movf	1+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+1),w	;volatile
	skipz
	goto	u4145
	movf	0+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum),w	;volatile
u4145:
	skipc
	goto	u4141
	goto	u4140
u4141:
	goto	l928
u4140:
	line	329
	
l4709:	
;main.c: 329: adsum -= admin;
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
	goto	u4155
	goto	u4156
u4155:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u4156:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u4157
	goto	u4158
u4157:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u4158:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u4159
	goto	u4150
u4159:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u4150:

	goto	l4711
	line	330
	
l928:	
	line	331
;main.c: 330: else
;main.c: 331: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	333
	
l4711:	
;main.c: 333: adresult = adsum >> 3;
	movf	(ADC_Sample@adsum),w	;volatile
	movwf	(??_ADC_Sample+0)+0
	movf	(ADC_Sample@adsum+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	movf	(ADC_Sample@adsum+2),w	;volatile
	movwf	((??_ADC_Sample+0)+0+2)
	movf	(ADC_Sample@adsum+3),w	;volatile
	movwf	((??_ADC_Sample+0)+0+3)
	movlw	03h
u4165:
	clrc
	rrf	(??_ADC_Sample+0)+3,f
	rrf	(??_ADC_Sample+0)+2,f
	rrf	(??_ADC_Sample+0)+1,f
	rrf	(??_ADC_Sample+0)+0,f
u4160:
	addlw	-1
	skipz
	goto	u4165
	movf	1+(??_ADC_Sample+0)+0,w
	movwf	(_adresult+1)	;volatile
	movf	0+(??_ADC_Sample+0)+0,w
	movwf	(_adresult)	;volatile
	line	335
	
l4713:	
;main.c: 335: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	336
	
l4715:	
;main.c: 336: admin = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	line	337
	
l4717:	
;main.c: 337: admax = 0;
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	338
	
l4719:	
;main.c: 338: return 0xA5;
	movlw	low(0A5h)
	line	340
	
l921:	
	return
	opt stack 0
GLOBAL	__end_of_ADC_Sample
	__end_of_ADC_Sample:
	signat	_ADC_Sample,8313
	global	_Sleep_Mode

;; *************** function _Sleep_Mode *****************
;; Defined at:
;;		line 206 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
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
;;      Temps:          0       0       0       0
;;      Totals:         0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_Init_System
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text23,local,class=CODE,delta=2,merge=1,group=0
	line	206
global __ptext23
__ptext23:	;psect for function _Sleep_Mode
psect	text23
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	206
	global	__size_of_Sleep_Mode
	__size_of_Sleep_Mode	equ	__end_of_Sleep_Mode-_Sleep_Mode
	
_Sleep_Mode:	
;incstack = 0
	opt	stack 3
; Regs used in _Sleep_Mode: [wreg+status,2+status,0+pclath+cstack]
	line	208
	
l5053:	
;main.c: 208: INTCON = 0;
	clrf	(11)	;volatile
	line	210
;main.c: 210: OPTION_REG = 0;
	clrf	(1)	;volatile
	line	212
	
l5055:	
;main.c: 212: TRISA = 0xC0;
	movlw	low(0C0h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	213
	
l5057:	
;main.c: 213: PORTA = 0x00;
	clrf	(134)^080h	;volatile
	line	214
	
l5059:	
;main.c: 214: WPUA = 0x00;
	clrf	(136)^080h	;volatile
	line	215
	
l5061:	
;main.c: 215: TRISB = 0x00;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(5)	;volatile
	line	216
	
l5063:	
;main.c: 216: PORTB = 0;
	clrf	(6)	;volatile
	line	217
	
l5065:	
;main.c: 217: WPUB = 0x00;
	clrf	(8)	;volatile
	line	218
;main.c: 218: TRISC = 0x01;
	movlw	low(01h)
	bsf	status, 6	;RP1=1, select bank2
	movwf	(261)^0100h	;volatile
	line	219
	
l5067:	
;main.c: 219: PORTC = 0;
	clrf	(262)^0100h	;volatile
	line	221
	
l5069:	
;main.c: 221: ADCON0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	clrf	(149)^080h	;volatile
	line	222
	
l5071:	
;main.c: 222: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	224
	
l5073:	
;main.c: 224: PWMCON0 = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(21)	;volatile
	line	226
;main.c: 226: OSCCON = 0X70;
	movlw	low(070h)
	movwf	(20)	;volatile
	line	227
	
l5075:	
;main.c: 227: T2CON = 0;
	clrf	(19)	;volatile
	line	228
	
l5077:	
;main.c: 228: IOCA = 0B01000000;
	movlw	low(040h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(137)^080h	;volatile
	line	229
	
l5079:	
;main.c: 229: IOCB = 0B00000001;
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(9)	;volatile
	line	231
	
l5081:	
;main.c: 231: RAIE = 1;
	bsf	(115/8),(115)&7	;volatile
	line	232
	
l5083:	
;main.c: 232: RBIE = 1;
	bsf	(91/8),(91)&7	;volatile
	line	233
	
l5085:	
;main.c: 233: PEIE = 1;
	bsf	(94/8),(94)&7	;volatile
	line	235
	
l5087:	
;main.c: 235: GIE = 0;
	bcf	(95/8),(95)&7	;volatile
	line	238
	
l5089:	
;main.c: 238: PORTA;
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w	;volatile
	line	239
	
l5091:	
;main.c: 239: RAIF = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(107/8),(107)&7	;volatile
	line	240
	
l5093:	
;main.c: 240: RBIF = 0;
	bcf	(88/8),(88)&7	;volatile
	line	241
	
l5095:	
;main.c: 241: PORTB;
	movf	(6),w	;volatile
	line	243
# 243 "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
clrwdt ;# 
	line	245
# 245 "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
sleep ;# 
	line	247
# 247 "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
nop ;# 
	line	248
# 248 "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
clrwdt ;# 
psect	text23
	line	249
	
l5097:	
;main.c: 249: if(RAIF) RAIF = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(107/8),(107)&7	;volatile
	goto	u4581
	goto	u4580
u4581:
	goto	l5101
u4580:
	
l5099:	
	bcf	(107/8),(107)&7	;volatile
	line	251
	
l5101:	
;main.c: 251: Init_System();
	fcall	_Init_System
	line	252
	
l910:	
	return
	opt stack 0
GLOBAL	__end_of_Sleep_Mode
	__end_of_Sleep_Mode:
	signat	_Sleep_Mode,89
	global	_Init_System

;; *************** function _Init_System *****************
;; Defined at:
;;		line 122 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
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
;;		_Sleep_Mode
;;		_main
;; This function uses a non-reentrant model
;;
psect	text24,local,class=CODE,delta=2,merge=1,group=0
	line	122
global __ptext24
__ptext24:	;psect for function _Init_System
psect	text24
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	122
	global	__size_of_Init_System
	__size_of_Init_System	equ	__end_of_Init_System-_Init_System
	
_Init_System:	
;incstack = 0
	opt	stack 3
; Regs used in _Init_System: [wreg+status,2]
	line	124
	
l4769:	
# 124 "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
nop ;# 
	line	125
# 125 "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
clrwdt ;# 
psect	text24
	line	126
	
l4771:	
;main.c: 126: INTCON = 0;
	clrf	(11)	;volatile
	line	127
	
l4773:	
;main.c: 127: OSCCON = 0X72;
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	line	128
	
l4775:	
;main.c: 128: OPTION_REG = 0;
	clrf	(1)	;volatile
	line	133
;main.c: 133: TRISA = 0xC0;
	movlw	low(0C0h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	134
	
l4777:	
;main.c: 134: PORTA = 0x00;
	clrf	(134)^080h	;volatile
	line	135
	
l4779:	
;main.c: 135: WPUA = 0x00;
	clrf	(136)^080h	;volatile
	line	136
	
l4781:	
;main.c: 136: TRISB = 0x00;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(5)	;volatile
	line	137
	
l4783:	
;main.c: 137: PORTB = 0;
	clrf	(6)	;volatile
	line	138
	
l4785:	
;main.c: 138: WPUB = 0x00;
	clrf	(8)	;volatile
	line	139
	
l4787:	
;main.c: 139: TRISC = 0x01;
	movlw	low(01h)
	bsf	status, 6	;RP1=1, select bank2
	movwf	(261)^0100h	;volatile
	line	140
;main.c: 140: PORTC = 0x00;
	clrf	(262)^0100h	;volatile
	line	142
	
l4789:	
;main.c: 142: PIE1 = 2;
	movlw	low(02h)
	bcf	status, 6	;RP1=0, select bank0
	movwf	(14)	;volatile
	line	143
	
l4791:	
;main.c: 143: PR2 = 100;
	movlw	low(064h)
	movwf	(17)	;volatile
	line	145
	
l4793:	
;main.c: 145: T2CON = 5;
	movlw	low(05h)
	movwf	(19)	;volatile
	line	146
	
l4795:	
;main.c: 146: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	147
	
l4797:	
;main.c: 147: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	148
	
l4799:	
;main.c: 148: ADON = 1;
	bsf	(1192/8)^080h,(1192)&7	;volatile
	line	149
	
l4801:	
;main.c: 149: ADCON1 = 0x00;
	clrf	(150)^080h	;volatile
	line	150
	
l893:	
	return
	opt stack 0
GLOBAL	__end_of_Init_System
	__end_of_Init_System:
	signat	_Init_System,89
	global	_Isr_Timer

;; *************** function _Isr_Timer *****************
;; Defined at:
;;		line 174 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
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
;;		On exit  : 200/0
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
;;		_pwmCtr
;;		_refreshLed
;; This function is called by:
;;		Interrupt level 1
;; This function uses a non-reentrant model
;;
psect	text25,local,class=CODE,delta=2,merge=1,group=0
	line	174
global __ptext25
__ptext25:	;psect for function _Isr_Timer
psect	text25
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	174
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
psect	text25
	line	176
	
i1l4571:	
;main.c: 176: if(TMR2IF)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(105/8),(105)&7	;volatile
	goto	u390_21
	goto	u390_20
u390_21:
	goto	i1l4589
u390_20:
	line	178
	
i1l4573:	
;main.c: 177: {
;main.c: 178: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	180
	
i1l4575:	
;main.c: 180: if(++MainTime >= 100)
	movlw	low(064h)
	incf	(_MainTime),f	;volatile
	subwf	((_MainTime)),w	;volatile
	skipc
	goto	u391_21
	goto	u391_20
u391_21:
	goto	i1l4585
u391_20:
	line	182
	
i1l4577:	
;main.c: 181: {
;main.c: 182: MainTime = 0;
	clrf	(_MainTime)	;volatile
	line	183
	
i1l4579:	
;main.c: 183: B_MainLoop = 1;
	bsf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	line	184
	
i1l4581:	
;main.c: 184: if(++count1s >= 100)
	movlw	low(064h)
	incf	(_count1s),f
	subwf	((_count1s)),w
	skipc
	goto	u392_21
	goto	u392_20
u392_21:
	goto	i1l4585
u392_20:
	line	186
	
i1l4583:	
;main.c: 185: {
;main.c: 186: count1s = 0;
	clrf	(_count1s)
	line	189
	
i1l4585:	
;main.c: 187: }
;main.c: 188: }
;main.c: 189: refreshLed();
	fcall	_refreshLed
	line	190
	
i1l4587:	
;main.c: 190: pwmCtr();
	fcall	_pwmCtr
	line	191
;main.c: 191: }
	goto	i1l906
	line	194
	
i1l4589:	
;main.c: 192: else
;main.c: 193: {
;main.c: 194: PIR1 = 0;
	clrf	(13)	;volatile
	line	197
	
i1l906:	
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
;;		line 76 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\number.c"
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
psect	text26,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\number.c"
	line	76
global __ptext26
__ptext26:	;psect for function _refreshLed
psect	text26
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\number.c"
	line	76
	global	__size_of_refreshLed
	__size_of_refreshLed	equ	__end_of_refreshLed-_refreshLed
	
_refreshLed:	
;incstack = 0
	opt	stack 1
; Regs used in _refreshLed: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	80
	
i1l4059:	
;number.c: 80: TRISB |= 0xFC;
	movlw	low(0FCh)
	iorwf	(5),f	;volatile
	line	81
;number.c: 81: PORTB &= 0x03;
	movlw	low(03h)
	andwf	(6),f	;volatile
	line	82
;number.c: 82: switch(ledCnt)
	goto	i1l4115
	line	84
;number.c: 83: {
;number.c: 84: case 0:
	
i1l2002:	
	line	85
;number.c: 85: if(showNumAShi & 0x01)
	btfss	(_showNumAShi),(0)&7
	goto	u265_21
	goto	u265_20
u265_21:
	goto	i1l4117
u265_20:
	line	87
	
i1l4061:	
;number.c: 86: {
;number.c: 87: ledOpen(1,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l4117
	line	90
;number.c: 90: case 1:
	
i1l2005:	
	line	91
;number.c: 91: if(showNumAShi & 0x02)
	btfss	(_showNumAShi),(1)&7
	goto	u266_21
	goto	u266_20
u266_21:
	goto	i1l4117
u266_20:
	line	93
	
i1l4063:	
;number.c: 92: {
;number.c: 93: ledOpen(1,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l4117
	line	96
;number.c: 96: case 2:
	
i1l2007:	
	line	97
;number.c: 97: if(showNumAShi & 0x04)
	btfss	(_showNumAShi),(2)&7
	goto	u267_21
	goto	u267_20
u267_21:
	goto	i1l4117
u267_20:
	line	99
	
i1l4065:	
;number.c: 98: {
;number.c: 99: ledOpen(1,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l4117
	line	102
;number.c: 102: case 3:
	
i1l2009:	
	line	103
;number.c: 103: if(showNumAShi & 0x08)
	btfss	(_showNumAShi),(3)&7
	goto	u268_21
	goto	u268_20
u268_21:
	goto	i1l4117
u268_20:
	line	105
	
i1l4067:	
;number.c: 104: {
;number.c: 105: ledOpen(1,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(01h)
	fcall	_ledOpen
	goto	i1l4117
	line	108
;number.c: 108: case 4:
	
i1l2011:	
	line	109
;number.c: 109: if(showNumAShi & 0x10)
	btfss	(_showNumAShi),(4)&7
	goto	u269_21
	goto	u269_20
u269_21:
	goto	i1l4117
u269_20:
	line	111
	
i1l4069:	
;number.c: 110: {
;number.c: 111: ledOpen(2,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4117
	line	114
;number.c: 114: case 5:
	
i1l2013:	
	line	115
;number.c: 115: if(showNumAShi & 0x20)
	btfss	(_showNumAShi),(5)&7
	goto	u270_21
	goto	u270_20
u270_21:
	goto	i1l4117
u270_20:
	line	117
	
i1l4071:	
;number.c: 116: {
;number.c: 117: ledOpen(2,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4117
	line	120
;number.c: 120: case 6:
	
i1l2015:	
	line	121
;number.c: 121: if(showNumAShi & 0x40)
	btfss	(_showNumAShi),(6)&7
	goto	u271_21
	goto	u271_20
u271_21:
	goto	i1l4117
u271_20:
	line	123
	
i1l4073:	
;number.c: 122: {
;number.c: 123: ledOpen(2,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4117
	line	126
;number.c: 126: case 7:
	
i1l2017:	
	line	127
;number.c: 127: if(showNumAge & 0x01)
	btfss	(_showNumAge),(0)&7
	goto	u272_21
	goto	u272_20
u272_21:
	goto	i1l4117
u272_20:
	line	129
	
i1l4075:	
;number.c: 128: {
;number.c: 129: ledOpen(2,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(02h)
	fcall	_ledOpen
	goto	i1l4117
	line	132
;number.c: 132: case 8:
	
i1l2019:	
	line	133
;number.c: 133: if(showNumAge & 0x02)
	btfss	(_showNumAge),(1)&7
	goto	u273_21
	goto	u273_20
u273_21:
	goto	i1l4117
u273_20:
	line	135
	
i1l4077:	
;number.c: 134: {
;number.c: 135: ledOpen(3,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l4117
	line	138
;number.c: 138: case 9:
	
i1l2021:	
	line	139
;number.c: 139: if(showNumAge & 0x04)
	btfss	(_showNumAge),(2)&7
	goto	u274_21
	goto	u274_20
u274_21:
	goto	i1l4117
u274_20:
	line	141
	
i1l4079:	
;number.c: 140: {
;number.c: 141: ledOpen(3,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l4117
	line	144
;number.c: 144: case 10:
	
i1l2023:	
	line	145
;number.c: 145: if(showNumAge & 0x08)
	btfss	(_showNumAge),(3)&7
	goto	u275_21
	goto	u275_20
u275_21:
	goto	i1l4117
u275_20:
	line	147
	
i1l4081:	
;number.c: 146: {
;number.c: 147: ledOpen(3,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l4117
	line	150
;number.c: 150: case 11:
	
i1l2025:	
	line	151
;number.c: 151: if(showNumAge & 0x10)
	btfss	(_showNumAge),(4)&7
	goto	u276_21
	goto	u276_20
u276_21:
	goto	i1l4117
u276_20:
	line	153
	
i1l4083:	
;number.c: 152: {
;number.c: 153: ledOpen(3,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(03h)
	fcall	_ledOpen
	goto	i1l4117
	line	156
;number.c: 156: case 12:
	
i1l2027:	
	line	157
;number.c: 157: if(showNumAge & 0x20)
	btfss	(_showNumAge),(5)&7
	goto	u277_21
	goto	u277_20
u277_21:
	goto	i1l4117
u277_20:
	line	159
	
i1l4085:	
;number.c: 158: {
;number.c: 159: ledOpen(4,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l4117
	line	162
;number.c: 162: case 13:
	
i1l2029:	
	line	163
;number.c: 163: if(showNumAge & 0x40)
	btfss	(_showNumAge),(6)&7
	goto	u278_21
	goto	u278_20
u278_21:
	goto	i1l4117
u278_20:
	line	165
	
i1l4087:	
;number.c: 164: {
;number.c: 165: ledOpen(4,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l4117
	line	168
;number.c: 168: case 14:
	
i1l2031:	
	line	169
;number.c: 169: if(showModeStep & 0x01)
	btfss	(_showModeStep),(0)&7
	goto	u279_21
	goto	u279_20
u279_21:
	goto	i1l4117
u279_20:
	line	171
	
i1l4089:	
;number.c: 170: {
;number.c: 171: ledOpen(4,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l4117
	line	174
;number.c: 174: case 15:
	
i1l2033:	
	line	175
;number.c: 175: if(showModeStep & 0x02)
	btfss	(_showModeStep),(1)&7
	goto	u280_21
	goto	u280_20
u280_21:
	goto	i1l4117
u280_20:
	line	177
	
i1l4091:	
;number.c: 176: {
;number.c: 177: ledOpen(4,5);
	movlw	low(05h)
	movwf	(ledOpen@low)
	movlw	low(04h)
	fcall	_ledOpen
	goto	i1l4117
	line	180
;number.c: 180: case 16:
	
i1l2035:	
	line	181
;number.c: 181: if(showModeStep & 0x04)
	btfss	(_showModeStep),(2)&7
	goto	u281_21
	goto	u281_20
u281_21:
	goto	i1l4117
u281_20:
	line	183
	
i1l4093:	
;number.c: 182: {
;number.c: 183: ledOpen(5,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l4117
	line	186
;number.c: 186: case 17:
	
i1l2037:	
	line	187
;number.c: 187: if(showModeStep & 0x08)
	btfss	(_showModeStep),(3)&7
	goto	u282_21
	goto	u282_20
u282_21:
	goto	i1l4117
u282_20:
	line	189
	
i1l4095:	
;number.c: 188: {
;number.c: 189: ledOpen(6,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l4117
	line	192
;number.c: 192: case 18:
	
i1l2039:	
	line	193
;number.c: 193: if(showModeStep & 0x10)
	btfss	(_showModeStep),(4)&7
	goto	u283_21
	goto	u283_20
u283_21:
	goto	i1l4117
u283_20:
	line	195
	
i1l4097:	
;number.c: 194: {
;number.c: 195: ledOpen(6,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l4117
	line	198
;number.c: 198: case 19:
	
i1l2041:	
	line	199
;number.c: 199: if(showModeStep & 0x20)
	btfss	(_showModeStep),(5)&7
	goto	u284_21
	goto	u284_20
u284_21:
	goto	i1l4117
u284_20:
	line	201
	
i1l4099:	
;number.c: 200: {
;number.c: 201: ledOpen(6,1);
	clrf	(ledOpen@low)
	incf	(ledOpen@low),f
	movlw	low(06h)
	fcall	_ledOpen
	goto	i1l4117
	line	205
	
i1l4101:	
;number.c: 205: if(showBatStep > 0)
	movf	((_showBatStep)),w
	btfsc	status,2
	goto	u285_21
	goto	u285_20
u285_21:
	goto	i1l4117
u285_20:
	line	207
	
i1l4103:	
;number.c: 206: {
;number.c: 207: ledOpen(5,2);
	movlw	low(02h)
	movwf	(ledOpen@low)
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l4117
	line	211
	
i1l4105:	
;number.c: 211: if(showBatStep > 1)
	movlw	low(02h)
	subwf	(_showBatStep),w
	skipc
	goto	u286_21
	goto	u286_20
u286_21:
	goto	i1l4117
u286_20:
	line	213
	
i1l4107:	
;number.c: 212: {
;number.c: 213: ledOpen(5,3);
	movlw	low(03h)
	movwf	(ledOpen@low)
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l4117
	line	217
	
i1l4109:	
;number.c: 217: if(showBatStep > 2)
	movlw	low(03h)
	subwf	(_showBatStep),w
	skipc
	goto	u287_21
	goto	u287_20
u287_21:
	goto	i1l4117
u287_20:
	line	219
	
i1l4111:	
;number.c: 218: {
;number.c: 219: ledOpen(5,4);
	movlw	low(04h)
	movwf	(ledOpen@low)
	movlw	low(05h)
	fcall	_ledOpen
	goto	i1l4117
	line	82
	
i1l4115:	
	movf	(_ledCnt),w
	; Switch size 1, requested type "space"
; Number of cases is 23, Range of values is 0 to 22
; switch strategies available:
; Name         Instructions Cycles
; direct_byte           53     7 (fixed)
; simple_byte           70    36 (average)
; jumptable            260     6 (fixed)
;	Chosen strategy is direct_byte

	movwf fsr
	movlw	23
	subwf	fsr,w
skipnc
goto i1l4117
movlw high(i1S5539)
movwf pclath
	clrc
	rlf fsr,w
	addlw low(i1S5539)
	movwf pc
psect	swtext1,local,class=CONST,delta=2
global __pswtext1
__pswtext1:
i1S5539:
	ljmp	i1l2002
	ljmp	i1l2005
	ljmp	i1l2007
	ljmp	i1l2009
	ljmp	i1l2011
	ljmp	i1l2013
	ljmp	i1l2015
	ljmp	i1l2017
	ljmp	i1l2019
	ljmp	i1l2021
	ljmp	i1l2023
	ljmp	i1l2025
	ljmp	i1l2027
	ljmp	i1l2029
	ljmp	i1l2031
	ljmp	i1l2033
	ljmp	i1l2035
	ljmp	i1l2037
	ljmp	i1l2039
	ljmp	i1l2041
	ljmp	i1l4101
	ljmp	i1l4105
	ljmp	i1l4109
psect	text26

	line	225
	
i1l4117:	
;number.c: 225: if(++ledCnt > 22)
	movlw	low(017h)
	incf	(_ledCnt),f
	subwf	((_ledCnt)),w
	skipc
	goto	u288_21
	goto	u288_20
u288_21:
	goto	i1l2051
u288_20:
	line	227
	
i1l4119:	
;number.c: 226: {
;number.c: 227: ledCnt = 0;
	clrf	(_ledCnt)
	line	229
	
i1l2051:	
	return
	opt stack 0
GLOBAL	__end_of_refreshLed
	__end_of_refreshLed:
	signat	_refreshLed,89
	global	_ledOpen

;; *************** function _ledOpen *****************
;; Defined at:
;;		line 11 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\number.c"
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
;;		On exit  : 300/0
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
psect	text27,local,class=CODE,delta=2,merge=1,group=0
	line	11
global __ptext27
__ptext27:	;psect for function _ledOpen
psect	text27
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\number.c"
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
	
i1l3939:	
;number.c: 13: switch(hight)
	goto	i1l3943
	line	15
;number.c: 14: {
;number.c: 15: case 1:
	
i1l1981:	
	line	16
;number.c: 16: TRISB &= 0xFB;
	bcf	(5)+(2/8),(2)&7	;volatile
	line	17
;number.c: 17: RB2 = 1;
	bsf	(50/8),(50)&7	;volatile
	line	18
;number.c: 18: break;
	goto	i1l3947
	line	19
;number.c: 19: case 2:
	
i1l1983:	
	line	20
;number.c: 20: TRISB &= 0xF7;
	bcf	(5)+(3/8),(3)&7	;volatile
	line	21
;number.c: 21: RB3 = 1;
	bsf	(51/8),(51)&7	;volatile
	line	22
;number.c: 22: break;
	goto	i1l3947
	line	23
;number.c: 23: case 3:
	
i1l1984:	
	line	24
;number.c: 24: TRISB &= 0xEF;
	bcf	(5)+(4/8),(4)&7	;volatile
	line	25
;number.c: 25: RB4 = 1;
	bsf	(52/8),(52)&7	;volatile
	line	26
;number.c: 26: break;
	goto	i1l3947
	line	27
;number.c: 27: case 4:
	
i1l1985:	
	line	28
;number.c: 28: TRISB &= 0xDF;
	bcf	(5)+(5/8),(5)&7	;volatile
	line	29
;number.c: 29: RB5 = 1;
	bsf	(53/8),(53)&7	;volatile
	line	30
;number.c: 30: break;
	goto	i1l3947
	line	31
;number.c: 31: case 5:
	
i1l1986:	
	line	32
;number.c: 32: TRISB &= 0xBF;
	bcf	(5)+(6/8),(6)&7	;volatile
	line	33
;number.c: 33: RB6 = 1;
	bsf	(54/8),(54)&7	;volatile
	line	34
;number.c: 34: break;
	goto	i1l3947
	line	35
;number.c: 35: case 6:
	
i1l1987:	
	line	36
;number.c: 36: TRISB &= 0x7F;
	bcf	(5)+(7/8),(7)&7	;volatile
	line	37
;number.c: 37: RB7 = 1;
	bsf	(55/8),(55)&7	;volatile
	line	38
;number.c: 38: break;
	goto	i1l3947
	line	13
	
i1l3943:	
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
	goto	i1l1981
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1983
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1984
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1985
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1986
	xorlw	6^5	; case 6
	skipnz
	goto	i1l1987
	goto	i1l3947
	opt asmopt_pop

	line	44
;number.c: 43: {
;number.c: 44: case 1:
	
i1l1990:	
	line	45
;number.c: 45: TRISB &= 0xFB;
	bcf	(5)+(2/8),(2)&7	;volatile
	line	46
;number.c: 46: RB2 = 0;
	bcf	(50/8),(50)&7	;volatile
	line	47
;number.c: 47: break;
	goto	i1l1998
	line	48
;number.c: 48: case 2:
	
i1l1992:	
	line	49
;number.c: 49: TRISB &= 0xF7;
	bcf	(5)+(3/8),(3)&7	;volatile
	line	50
;number.c: 50: RB3 = 0;
	bcf	(51/8),(51)&7	;volatile
	line	51
;number.c: 51: break;
	goto	i1l1998
	line	52
;number.c: 52: case 3:
	
i1l1993:	
	line	53
;number.c: 53: TRISB &= 0xEF;
	bcf	(5)+(4/8),(4)&7	;volatile
	line	54
;number.c: 54: RB4 = 0;
	bcf	(52/8),(52)&7	;volatile
	line	55
;number.c: 55: break;
	goto	i1l1998
	line	56
;number.c: 56: case 4:
	
i1l1994:	
	line	57
;number.c: 57: TRISB &= 0xDF;
	bcf	(5)+(5/8),(5)&7	;volatile
	line	58
;number.c: 58: RB5 = 0;
	bcf	(53/8),(53)&7	;volatile
	line	59
;number.c: 59: break;
	goto	i1l1998
	line	60
;number.c: 60: case 5:
	
i1l1995:	
	line	61
;number.c: 61: TRISB &= 0xBF;
	bcf	(5)+(6/8),(6)&7	;volatile
	line	62
;number.c: 62: RB6 = 0;
	bcf	(54/8),(54)&7	;volatile
	line	63
;number.c: 63: break;
	goto	i1l1998
	line	64
;number.c: 64: case 6:
	
i1l1996:	
	line	65
;number.c: 65: TRISB &= 0x7F;
	bcf	(5)+(7/8),(7)&7	;volatile
	line	66
;number.c: 66: RB7 = 0;
	bcf	(55/8),(55)&7	;volatile
	line	67
;number.c: 67: break;
	goto	i1l1998
	line	42
	
i1l3947:	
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
	goto	i1l1990
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1992
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1993
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1994
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1995
	xorlw	6^5	; case 6
	skipnz
	goto	i1l1996
	goto	i1l1998
	opt asmopt_pop

	line	71
	
i1l1998:	
	return
	opt stack 0
GLOBAL	__end_of_ledOpen
	__end_of_ledOpen:
	signat	_ledOpen,8313
	global	_pwmCtr

;; *************** function _pwmCtr *****************
;; Defined at:
;;		line 1080 in file "C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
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
;;		On exit  : 300/100
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Isr_Timer
;; This function uses a non-reentrant model
;;
psect	text28,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	1080
global __ptext28
__ptext28:	;psect for function _pwmCtr
psect	text28
	file	"C:\mcuproject\scm\zdt\D375_SC8F073AD720SA_\D375_SC8F073AD720SA_\main.c"
	line	1080
	global	__size_of_pwmCtr
	__size_of_pwmCtr	equ	__end_of_pwmCtr-_pwmCtr
	
_pwmCtr:	
;incstack = 0
	opt	stack 2
; Regs used in _pwmCtr: [wreg+status,2+status,0]
	line	1082
	
i1l4125:	
;main.c: 1082: if(++pwmTime >= 10)
	movlw	low(0Ah)
	incf	(_pwmTime),f
	subwf	((_pwmTime)),w
	skipc
	goto	u289_21
	goto	u289_20
u289_21:
	goto	i1l4129
u289_20:
	line	1084
	
i1l4127:	
;main.c: 1083: {
;main.c: 1084: pwmTime = 0;
	clrf	(_pwmTime)
	line	1086
	
i1l4129:	
;main.c: 1085: }
;main.c: 1086: if(duty3 > pwmTime)
	movf	(_duty3),w
	subwf	(_pwmTime),w
	skipnc
	goto	u290_21
	goto	u290_20
u290_21:
	goto	i1l1152
u290_20:
	line	1088
	
i1l4131:	
;main.c: 1087: {
;main.c: 1088: RA5 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1077/8)^080h,(1077)&7	;volatile
	line	1089
;main.c: 1089: }
	goto	i1l4133
	line	1090
	
i1l1152:	
	line	1092
;main.c: 1090: else
;main.c: 1091: {
;main.c: 1092: RA5 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1077/8)^080h,(1077)&7	;volatile
	line	1094
	
i1l4133:	
;main.c: 1093: }
;main.c: 1094: if(duty2 > pwmTime)
	bcf	status, 5	;RP0=0, select bank0
	movf	(_duty2),w
	subwf	(_pwmTime),w
	skipnc
	goto	u291_21
	goto	u291_20
u291_21:
	goto	i1l1154
u291_20:
	line	1096
	
i1l4135:	
;main.c: 1095: {
;main.c: 1096: RA0 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1072/8)^080h,(1072)&7	;volatile
	line	1097
;main.c: 1097: }
	goto	i1l4137
	line	1098
	
i1l1154:	
	line	1100
;main.c: 1098: else
;main.c: 1099: {
;main.c: 1100: RA0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1072/8)^080h,(1072)&7	;volatile
	line	1102
	
i1l4137:	
;main.c: 1101: }
;main.c: 1102: if(duty1 > pwmTime)
	bcf	status, 5	;RP0=0, select bank0
	movf	(_duty1),w
	subwf	(_pwmTime),w
	skipnc
	goto	u292_21
	goto	u292_20
u292_21:
	goto	i1l1156
u292_20:
	line	1104
	
i1l4139:	
;main.c: 1103: {
;main.c: 1104: RA1 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1073/8)^080h,(1073)&7	;volatile
	line	1105
;main.c: 1105: }
	goto	i1l4141
	line	1106
	
i1l1156:	
	line	1108
;main.c: 1106: else
;main.c: 1107: {
;main.c: 1108: RA1 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1073/8)^080h,(1073)&7	;volatile
	line	1110
	
i1l4141:	
;main.c: 1109: }
;main.c: 1110: if(duty4 > pwmTime)
	bcf	status, 5	;RP0=0, select bank0
	movf	(_duty4),w
	subwf	(_pwmTime),w
	skipnc
	goto	u293_21
	goto	u293_20
u293_21:
	goto	i1l1158
u293_20:
	line	1112
	
i1l4143:	
;main.c: 1111: {
;main.c: 1112: RA2 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1074/8)^080h,(1074)&7	;volatile
	line	1113
;main.c: 1113: }
	goto	i1l1160
	line	1114
	
i1l1158:	
	line	1116
;main.c: 1114: else
;main.c: 1115: {
;main.c: 1116: RA2 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1074/8)^080h,(1074)&7	;volatile
	line	1119
	
i1l1160:	
	return
	opt stack 0
GLOBAL	__end_of_pwmCtr
	__end_of_pwmCtr:
	signat	_pwmCtr,89
global	___latbits
___latbits	equ	1
	global	btemp
	btemp set 07Eh

	DABS	1,126,2	;btemp
	global	wtemp0
	wtemp0 set btemp+0
	end
