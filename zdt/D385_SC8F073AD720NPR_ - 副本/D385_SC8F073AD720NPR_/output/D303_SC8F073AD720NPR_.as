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
	FNCALL	_main,___wmul
	FNCALL	_main,_checkBatAD
	FNCALL	_main,_chrgCtr
	FNCALL	_main,_keyCtr
	FNCALL	_main,_pwmOff
	FNCALL	_main,_setMode
	FNCALL	_main,_workCtr
	FNCALL	_setMode,_pwmOff
	FNCALL	_setMode,_pwmOn
	FNCALL	_keyCtr,_keyAdd
	FNCALL	_keyCtr,_keyRead
	FNCALL	_keyCtr,_keyRead2
	FNCALL	_keyCtr,_keySub
	FNCALL	_checkBatAD,_ADC_Sample
	FNCALL	_Sleep_Mode,_Init_System
	FNROOT	_main
	FNCALL	intlevel1,_Isr_Timer
	global	intlevel1
	FNROOT	intlevel1
	global	_pwmTime
psect	idataBANK0,class=CODE,space=0,delta=2,noexec
global __pidataBANK0
__pidataBANK0:
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	106

;initializer for _pwmTime
	retlw	064h
	retlw	0

	global	_modeParams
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
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	21
_modeParams:
	retlw	02Ch
	retlw	01h

	retlw	096h
	retlw	0

	retlw	064h
	retlw	0

	retlw	068h
	retlw	010h

	retlw	034h
	retlw	08h

	retlw	0C8h
	retlw	0

	retlw	0A4h
	retlw	06h

	retlw	052h
	retlw	03h

	retlw	096h
	retlw	0

	retlw	014h
	retlw	05h

	retlw	08Ah
	retlw	02h

	retlw	0D2h
	retlw	0

	retlw	0F4h
	retlw	01h

	retlw	0FAh
	retlw	0

	retlw	0D2h
	retlw	0

	retlw	068h
	retlw	01h

	retlw	0B4h
	retlw	0

	retlw	096h
	retlw	0

	retlw	018h
	retlw	01h

	retlw	08Ch
	retlw	0

	retlw	06Eh
	retlw	0

	retlw	040h
	retlw	06h

	retlw	02Ah
	retlw	03h

	retlw	08Ch
	retlw	0

	global __end_of_modeParams
__end_of_modeParams:
	global	_modeParams
	global	_MainTime
	global	_workStep
	global	_B_OnOff
	global	_B_MainLoop
	global	_power_ad
	global	_result
	global	_adresult
	global	_halfTime
	global	_zqMaxTime
	global	_zqTime
	global	_tempData
	global	_count900s
	global	_sleepTime
	global	_test_adc
	global	_count100us
	global	_hotStep
	global	_dlStep
	global	_motorStep
	global	_lowBatTime
	global	_chrgPWMFlag
	global	_beepTime
	global	_intCount10
	global	_chrgWaitTime
	global	_keyCount2
	global	_keyCount
	global	_longPressFlag
	global	_count1s
	global	_chrgFlag
	global	_firstShowCount
psect	nvBANK0,class=BANK0,space=1,noexec
global __pnvBANK0
__pnvBANK0:
_firstShowCount:
       ds      2

	global	_PWMD01H
_PWMD01H	set	30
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
	global	_PORTC
_PORTC	set	262
	global	_TRISC
_TRISC	set	261
; #config settings
	file	"D303_SC8F073AD720NPR_.as"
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
_MainTime:
       ds      1

_workStep:
       ds      1

psect	bssBANK0,class=BANK0,space=1,noexec
global __pbssBANK0
__pbssBANK0:
_power_ad:
       ds      2

_result:
       ds      2

_adresult:
       ds      2

_halfTime:
       ds      2

_zqMaxTime:
       ds      2

_zqTime:
       ds      2

_tempData:
       ds      2

_count900s:
       ds      2

_sleepTime:
       ds      2

_test_adc:
       ds      1

_count100us:
       ds      1

_hotStep:
       ds      1

_dlStep:
       ds      1

_motorStep:
       ds      1

_lowBatTime:
       ds      1

_chrgPWMFlag:
       ds      1

_beepTime:
       ds      1

_intCount10:
       ds      1

_chrgWaitTime:
       ds      1

_keyCount2:
       ds      1

_keyCount:
       ds      1

_longPressFlag:
       ds      1

_count1s:
       ds      1

_chrgFlag:
       ds      1

psect	dataBANK0,class=BANK0,space=1,noexec
global __pdataBANK0
__pdataBANK0:
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	106
_pwmTime:
       ds      2

	file	"D303_SC8F073AD720NPR_.as"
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

; Clear objects allocated to BANK0
psect cinit,class=CODE,delta=2,merge=1
	bcf	status, 7	;select IRP bank0
	movlw	low(__pbssBANK0)
	movwf	fsr
	movlw	low((__pbssBANK0)+021h)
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
?_Init_System:	; 1 bytes @ 0x0
?_Isr_Timer:	; 1 bytes @ 0x0
??_Isr_Timer:	; 1 bytes @ 0x0
?_Sleep_Mode:	; 1 bytes @ 0x0
?_checkBatAD:	; 1 bytes @ 0x0
?_pwmOn:	; 1 bytes @ 0x0
?_pwmOff:	; 1 bytes @ 0x0
?_chrgCtr:	; 1 bytes @ 0x0
?_workCtr:	; 1 bytes @ 0x0
?_keyRead:	; 1 bytes @ 0x0
?_keyRead2:	; 1 bytes @ 0x0
?_keyAdd:	; 1 bytes @ 0x0
?_keySub:	; 1 bytes @ 0x0
?_keyCtr:	; 1 bytes @ 0x0
?_main:	; 1 bytes @ 0x0
	ds	2
??_Init_System:	; 1 bytes @ 0x2
??_Sleep_Mode:	; 1 bytes @ 0x2
?_ADC_Sample:	; 1 bytes @ 0x2
??_pwmOn:	; 1 bytes @ 0x2
??_pwmOff:	; 1 bytes @ 0x2
??_chrgCtr:	; 1 bytes @ 0x2
?_setMode:	; 1 bytes @ 0x2
??_workCtr:	; 1 bytes @ 0x2
??_keyRead:	; 1 bytes @ 0x2
??_keyRead2:	; 1 bytes @ 0x2
??_keyAdd:	; 1 bytes @ 0x2
??_keySub:	; 1 bytes @ 0x2
	global	?___wmul
?___wmul:	; 2 bytes @ 0x2
	global	ADC_Sample@adldo
ADC_Sample@adldo:	; 1 bytes @ 0x2
	global	keyRead@keyStatus
keyRead@keyStatus:	; 1 bytes @ 0x2
	global	keyRead2@keyStatus
keyRead2@keyStatus:	; 1 bytes @ 0x2
	global	setMode@zqMaxTime
setMode@zqMaxTime:	; 2 bytes @ 0x2
	global	___wmul@multiplier
___wmul@multiplier:	; 2 bytes @ 0x2
	ds	1
??_ADC_Sample:	; 1 bytes @ 0x3
??_keyCtr:	; 1 bytes @ 0x3
	global	keyCtr@kclick
keyCtr@kclick:	; 1 bytes @ 0x3
	ds	1
	global	setMode@halfTime
setMode@halfTime:	; 2 bytes @ 0x4
	global	___wmul@multiplicand
___wmul@multiplicand:	; 2 bytes @ 0x4
	ds	2
??___wmul:	; 1 bytes @ 0x6
	global	setMode@pwmTime
setMode@pwmTime:	; 1 bytes @ 0x6
	global	___wmul@product
___wmul@product:	; 2 bytes @ 0x6
	ds	1
??_checkBatAD:	; 1 bytes @ 0x7
	ds	1
??_main:	; 1 bytes @ 0x8
psect	cstackBANK0,class=BANK0,space=1,noexec
global __pcstackBANK0
__pcstackBANK0:
??_setMode:	; 1 bytes @ 0x0
	global	ADC_Sample@j
ADC_Sample@j:	; 1 bytes @ 0x0
	ds	1
	global	ADC_Sample@adch
ADC_Sample@adch:	; 1 bytes @ 0x1
	ds	1
	global	ADC_Sample@i
ADC_Sample@i:	; 1 bytes @ 0x2
	ds	1
	global	ADC_Sample@adsum
ADC_Sample@adsum:	; 4 bytes @ 0x3
	ds	4
	global	ADC_Sample@admin
ADC_Sample@admin:	; 2 bytes @ 0x7
	ds	2
	global	ADC_Sample@admax
ADC_Sample@admax:	; 2 bytes @ 0x9
	ds	2
	global	ADC_Sample@ad_temp
ADC_Sample@ad_temp:	; 2 bytes @ 0xB
	ds	2
	global	main@basePwmTime
main@basePwmTime:	; 2 bytes @ 0xD
	ds	2
;!
;!Data Sizes:
;!    Strings     0
;!    Constant    48
;!    Data        2
;!    BSS         35
;!    Persistent  2
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMMON           14      8      11
;!    BANK0            80     15      52
;!    BANK1            80      0       0
;!    BANK2            80      0       0

;!
;!Pointer List with Targets:
;!
;!    None.


;!
;!Critical Paths under _main in COMMON
;!
;!    _main->___wmul
;!    _keyCtr->_keyRead
;!    _keyCtr->_keyRead2
;!    _checkBatAD->_ADC_Sample
;!
;!Critical Paths under _Isr_Timer in COMMON
;!
;!    None.
;!
;!Critical Paths under _main in BANK0
;!
;!    _checkBatAD->_ADC_Sample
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
;! (0) _main                                                 2     2      0    1726
;!                                             13 BANK0      2     2      0
;!                        _Init_System
;!                         _Sleep_Mode
;!                             ___wmul
;!                         _checkBatAD
;!                            _chrgCtr
;!                             _keyCtr
;!                             _pwmOff
;!                            _setMode
;!                            _workCtr
;! ---------------------------------------------------------------------------------
;! (1) _workCtr                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _setMode                                              9     4      5     536
;!                                              2 COMMON     5     0      5
;!                                              0 BANK0      4     4      0
;!                             _pwmOff
;!                              _pwmOn
;! ---------------------------------------------------------------------------------
;! (2) _pwmOn                                                0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _pwmOff                                               0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _keyCtr                                               1     1      0     112
;!                                              3 COMMON     1     1      0
;!                             _keyAdd
;!                            _keyRead
;!                           _keyRead2
;!                             _keySub
;! ---------------------------------------------------------------------------------
;! (2) _keySub                                               0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _keyRead2                                             1     1      0      22
;!                                              2 COMMON     1     1      0
;! ---------------------------------------------------------------------------------
;! (2) _keyRead                                              1     1      0      22
;!                                              2 COMMON     1     1      0
;! ---------------------------------------------------------------------------------
;! (2) _keyAdd                                               0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _chrgCtr                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _checkBatAD                                           0     0      0     662
;!                         _ADC_Sample
;! ---------------------------------------------------------------------------------
;! (2) _ADC_Sample                                          18    17      1     662
;!                                              2 COMMON     5     4      1
;!                                              0 BANK0     13    13      0
;! ---------------------------------------------------------------------------------
;! (1) ___wmul                                               6     2      4     382
;!                                              2 COMMON     6     2      4
;! ---------------------------------------------------------------------------------
;! (1) _Sleep_Mode                                           0     0      0       0
;!                        _Init_System
;! ---------------------------------------------------------------------------------
;! (2) _Init_System                                          0     0      0       0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 2
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (3) _Isr_Timer                                            2     2      0       0
;!                                              0 COMMON     2     2      0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 3
;! ---------------------------------------------------------------------------------
;!
;! Call Graph Graphs:
;!
;! _main (ROOT)
;!   _Init_System
;!   _Sleep_Mode
;!     _Init_System
;!   ___wmul
;!   _checkBatAD
;!     _ADC_Sample
;!   _chrgCtr
;!   _keyCtr
;!     _keyAdd
;!     _keyRead
;!     _keyRead2
;!     _keySub
;!   _pwmOff
;!   _setMode
;!     _pwmOff
;!     _pwmOn
;!   _workCtr
;!
;! _Isr_Timer (ROOT)
;!

;! Address spaces:

;!Name               Size   Autos  Total    Cost      Usage
;!SFR3                 0      0       0       4        0.0%
;!BITSFR3              0      0       0       4        0.0%
;!BANK2               50      0       0       7        0.0%
;!BITBANK2            50      0       0      10        0.0%
;!SFR2                 0      0       0       5        0.0%
;!BITSFR2              0      0       0       5        0.0%
;!BANK1               50      0       0       6        0.0%
;!BITBANK1            50      0       0       5        0.0%
;!SFR1                 0      0       0       2        0.0%
;!BITSFR1              0      0       0       2        0.0%
;!BANK0               50      F      34       4       65.0%
;!BITBANK0            50      0       0       3        0.0%
;!SFR0                 0      0       0       1        0.0%
;!BITSFR0              0      0       0       1        0.0%
;!COMMON               E      8       B       1       78.6%
;!BITCOMMON            E      0       1       0        7.1%
;!CODE                 0      0       0       0        0.0%
;!DATA                 0      0      3F       9        0.0%
;!ABS                  0      0      3F       8        0.0%
;!NULL                 0      0       0       0        0.0%
;!STACK                0      0       0       2        0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 805 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  basePwmTime     2   13[BANK0 ] unsigned int 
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
;;      Locals:         0       2       0       0
;;      Temps:          0       0       0       0
;;      Totals:         0       2       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels required when called:    3
;; This function calls:
;;		_Init_System
;;		_Sleep_Mode
;;		___wmul
;;		_checkBatAD
;;		_chrgCtr
;;		_keyCtr
;;		_pwmOff
;;		_setMode
;;		_workCtr
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext,global,class=CODE,delta=2,split=1,group=0
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	805
global __pmaintext
__pmaintext:	;psect for function _main
psect	maintext
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	805
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
;incstack = 0
	opt	stack 5
; Regs used in _main: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	808
	
l3425:	
;main.c: 808: Init_System();
	fcall	_Init_System
	line	809
	
l3427:	
;main.c: 809: beepTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_beepTime)
	line	810
	
l3429:	
;main.c: 810: firstShowCount = 200;
	movlw	0C8h
	movwf	(_firstShowCount)
	clrf	(_firstShowCount+1)
	line	814
	
l3431:	
;main.c: 812: {
;main.c: 814: if(count100us)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_count100us)),w
	btfsc	status,2
	goto	u1711
	goto	u1710
u1711:
	goto	l3451
u1710:
	line	816
	
l3433:	
;main.c: 815: {
;main.c: 816: count100us = 0;
	clrf	(_count100us)
	line	817
	
l3435:	
;main.c: 817: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u1721
	goto	u1720
u1721:
	goto	l3445
u1720:
	line	819
	
l3437:	
;main.c: 818: {
;main.c: 819: zqMaxTime = modeParams[workMode - 1][0];
	movlw	low((((_modeParams+0FAh)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_zqMaxTime)
	fcall	stringdir
	movwf	(_zqMaxTime+1)
	line	820
;main.c: 820: halfTime = modeParams[workMode - 1][1];
	movlw	low((((_modeParams+0FCh)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_halfTime)
	fcall	stringdir
	movwf	(_halfTime+1)
	line	821
;main.c: 821: unsigned int basePwmTime = modeParams[workMode - 1][2];
	movlw	low((((_modeParams+0FEh)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(main@basePwmTime)
	fcall	stringdir
	movwf	(main@basePwmTime+1)
	line	822
	
l3439:	
;main.c: 822: pwmTime = basePwmTime + (workStep - 1) * 5;
	movf	(_workStep),w
	movwf	(___wmul@multiplier)
	clrf	(___wmul@multiplier+1)
	movlw	0FFh
	addwf	(___wmul@multiplier),f
	skipnc
	incf	(___wmul@multiplier+1),f
	movlw	0FFh
	addwf	(___wmul@multiplier+1),f
	movlw	05h
	movwf	(___wmul@multiplicand)
	clrf	(___wmul@multiplicand+1)
	fcall	___wmul
	movf	(1+(?___wmul)),w
	movwf	(_pwmTime+1)
	movf	(0+(?___wmul)),w
	movwf	(_pwmTime)
	
l3441:	
	movf	(main@basePwmTime),w
	addwf	(_pwmTime),f
	skipnc
	incf	(_pwmTime+1),f
	movf	(main@basePwmTime+1),w
	addwf	(_pwmTime+1),f
	line	823
	
l3443:	
;main.c: 823: setMode(zqMaxTime, halfTime, pwmTime);
	movf	(_zqMaxTime+1),w
	movwf	(setMode@zqMaxTime+1)
	movf	(_zqMaxTime),w
	movwf	(setMode@zqMaxTime)
	movf	(_halfTime+1),w
	movwf	(setMode@halfTime+1)
	movf	(_halfTime),w
	movwf	(setMode@halfTime)
	movf	(_pwmTime),w
	movwf	(setMode@pwmTime)
	fcall	_setMode
	line	824
;main.c: 824: }
	goto	l3451
	line	827
	
l3445:	
;main.c: 825: else
;main.c: 826: {
;main.c: 827: pwmOff();
	fcall	_pwmOff
	line	828
	
l3447:	
;main.c: 828: RB6 = 0;
	bcf	(54/8),(54)&7	;volatile
	line	829
	
l3449:	
;main.c: 829: RB7 = 0;
	bcf	(55/8),(55)&7	;volatile
	line	832
	
l3451:	
;main.c: 830: }
;main.c: 831: }
;main.c: 832: if(B_MainLoop)
	btfss	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	goto	u1731
	goto	u1730
u1731:
	goto	l3431
u1730:
	line	834
	
l3453:	
;main.c: 833: {
;main.c: 834: B_MainLoop = 0;
	bcf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	line	835
# 835 "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
clrwdt ;# 
psect	maintext
	line	836
	
l3455:	
;main.c: 836: if(chrgFlag == 0)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u1741
	goto	u1740
u1741:
	goto	l1108
u1740:
	line	837
	
l3457:	
;main.c: 837: keyCtr();
	fcall	_keyCtr
	
l1108:	
	line	838
;main.c: 838: workCtr();
	fcall	_workCtr
	line	839
;main.c: 839: chrgCtr();
	fcall	_chrgCtr
	line	840
	
l3459:	
;main.c: 840: if(PORTB & 0x10)
	btfss	(6),(4)&7	;volatile
	goto	u1751
	goto	u1750
u1751:
	goto	l3463
u1750:
	line	842
	
l3461:	
;main.c: 841: {
;main.c: 842: checkBatAD();
	fcall	_checkBatAD
	line	844
	
l3463:	
;main.c: 843: }
;main.c: 844: if(workStep == 0 && keyCount == 0 && chrgFlag == 0 && firstShowCount == 0)
	movf	((_workStep)),w
	btfss	status,2
	goto	u1761
	goto	u1760
u1761:
	goto	l3477
u1760:
	
l3465:	
	movf	((_keyCount)),w
	btfss	status,2
	goto	u1771
	goto	u1770
u1771:
	goto	l3477
u1770:
	
l3467:	
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u1781
	goto	u1780
u1781:
	goto	l3477
u1780:
	
l3469:	
	movf	((_firstShowCount)),w
iorwf	((_firstShowCount+1)),w
	btfss	status,2
	goto	u1791
	goto	u1790
u1791:
	goto	l3477
u1790:
	line	847
	
l3471:	
;main.c: 845: {
;main.c: 847: if(++sleepTime > 250)
	incf	(_sleepTime),f
	skipnz
	incf	(_sleepTime+1),f
	movlw	0
	subwf	((_sleepTime+1)),w
	movlw	0FBh
	skipnz
	subwf	((_sleepTime)),w
	skipc
	goto	u1801
	goto	u1800
u1801:
	goto	l1107
u1800:
	line	849
	
l3473:	
;main.c: 848: {
;main.c: 849: sleepTime = 0;
	clrf	(_sleepTime)
	clrf	(_sleepTime+1)
	line	850
	
l3475:	
;main.c: 850: Sleep_Mode();
	fcall	_Sleep_Mode
	goto	l3431
	line	855
	
l3477:	
;main.c: 853: else
;main.c: 854: {
;main.c: 855: sleepTime = 0;
	clrf	(_sleepTime)
	clrf	(_sleepTime+1)
	goto	l3431
	line	859
	
l1107:	
	goto	l3431
	global	start
	ljmp	start
	opt stack 0
	line	861
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_workCtr

;; *************** function _workCtr *****************
;; Defined at:
;;		line 587 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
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
;; Hardware stack levels required when called:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1,local,class=CODE,delta=2,merge=1,group=0
	line	587
global __ptext1
__ptext1:	;psect for function _workCtr
psect	text1
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	587
	global	__size_of_workCtr
	__size_of_workCtr	equ	__end_of_workCtr-_workCtr
	
_workCtr:	
;incstack = 0
	opt	stack 6
; Regs used in _workCtr: [wreg+status,2+status,0]
	line	589
	
l3207:	
;main.c: 589: if(beepTime > 0)
	movf	((_beepTime)),w
	btfsc	status,2
	goto	u1331
	goto	u1330
u1331:
	goto	l1031
u1330:
	line	591
	
l3209:	
;main.c: 590: {
;main.c: 591: beepTime--;
	decf	(_beepTime),f
	line	592
;main.c: 592: }
	goto	l3211
	line	593
	
l1031:	
	line	595
;main.c: 593: else
;main.c: 594: {
;main.c: 595: PORTA &= 0xDF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(134)^080h+(5/8),(5)&7	;volatile
	line	597
	
l3211:	
;main.c: 596: }
;main.c: 597: if(firstShowCount > 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_firstShowCount)),w
iorwf	((_firstShowCount+1)),w
	btfsc	status,2
	goto	u1341
	goto	u1340
u1341:
	goto	l3215
u1340:
	line	599
	
l3213:	
;main.c: 598: {
;main.c: 599: firstShowCount--;
	movlw	01h
	subwf	(_firstShowCount),f
	movlw	0
	skipc
	decf	(_firstShowCount+1),f
	subwf	(_firstShowCount+1),f
	line	604
	
l3215:	
;main.c: 600: }
;main.c: 604: if(workStep == 0)
	movf	((_workStep)),w
	btfss	status,2
	goto	u1351
	goto	u1350
u1351:
	goto	l3221
u1350:
	line	606
	
l3217:	
;main.c: 605: {
;main.c: 606: motorStep = 0;
	clrf	(_motorStep)
	line	607
;main.c: 607: dlStep = 0;
	clrf	(_dlStep)
	line	608
;main.c: 609: motorDuty = 0;
	clrf	(_hotStep)
	line	610
	
l3219:	
;main.c: 610: PORTA &= 0xE0;
	movlw	low(0E0h)
	bsf	status, 5	;RP0=1, select bank1
	andwf	(134)^080h,f	;volatile
	line	612
	
l3221:	
;main.c: 611: }
;main.c: 612: if(count1s == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_count1s)),w
	btfss	status,2
	goto	u1361
	goto	u1360
u1361:
	goto	l1039
u1360:
	line	614
	
l3223:	
;main.c: 613: {
;main.c: 614: if(workStep)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u1371
	goto	u1370
u1371:
	goto	l3229
u1370:
	line	616
	
l3225:	
;main.c: 615: {
;main.c: 616: if(++count900s >= 1800)
	incf	(_count900s),f
	skipnz
	incf	(_count900s+1),f
	movlw	07h
	subwf	((_count900s+1)),w
	movlw	08h
	skipnz
	subwf	((_count900s)),w
	skipc
	goto	u1381
	goto	u1380
u1381:
	goto	l1039
u1380:
	line	618
	
l3227:	
;main.c: 617: {
;main.c: 618: count900s = 0;
	clrf	(_count900s)
	clrf	(_count900s+1)
	line	619
;main.c: 619: workStep = 0;
	clrf	(_workStep)
	goto	l1039
	line	624
	
l3229:	
;main.c: 622: else
;main.c: 623: {
;main.c: 624: count900s = 0;
	clrf	(_count900s)
	clrf	(_count900s+1)
	line	628
	
l1039:	
	return
	opt stack 0
GLOBAL	__end_of_workCtr
	__end_of_workCtr:
	signat	_workCtr,89
	global	_setMode

;; *************** function _setMode *****************
;; Defined at:
;;		line 513 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
;; Parameters:    Size  Location     Type
;;  zqMaxTime       2    2[COMMON] unsigned int 
;;  halfTime        2    4[COMMON] unsigned int 
;;  pwmTime         1    6[COMMON] unsigned char 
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
;;      Params:         5       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       4       0       0
;;      Totals:         5       4       0       0
;;Total ram usage:        9 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		_pwmOff
;;		_pwmOn
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text2,local,class=CODE,delta=2,merge=1,group=0
	line	513
global __ptext2
__ptext2:	;psect for function _setMode
psect	text2
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	513
	global	__size_of_setMode
	__size_of_setMode	equ	__end_of_setMode-_setMode
	
_setMode:	
;incstack = 0
	opt	stack 5
; Regs used in _setMode: [wreg+status,2+status,0+pclath+cstack]
	line	516
	
l3373:	
;main.c: 516: if(zqTime < pwmTime)
	movf	(setMode@pwmTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	movf	1+(??_setMode+0)+0,w
	subwf	(_zqTime+1),w
	skipz
	goto	u1635
	movf	0+(??_setMode+0)+0,w
	subwf	(_zqTime),w
u1635:
	skipnc
	goto	u1631
	goto	u1630
u1631:
	goto	l3381
u1630:
	line	518
	
l3375:	
;main.c: 517: {
;main.c: 518: pwmOn();
	fcall	_pwmOn
	line	519
	
l3377:	
;main.c: 519: RB6 = 0;
	bcf	(54/8),(54)&7	;volatile
	line	520
	
l3379:	
;main.c: 520: RB7 = 0;
	bcf	(55/8),(55)&7	;volatile
	line	521
;main.c: 521: }
	goto	l3421
	line	522
	
l3381:	
;main.c: 522: else if(zqTime == pwmTime)
	movf	(setMode@pwmTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	movf	(_zqTime+1),w
	xorwf	1+(??_setMode+0)+0,w
	skipz
	goto	u1645
	movf	(_zqTime),w
	xorwf	0+(??_setMode+0)+0,w
u1645:

	skipz
	goto	u1641
	goto	u1640
u1641:
	goto	l3389
u1640:
	line	524
	
l3383:	
;main.c: 523: {
;main.c: 524: pwmOff();
	fcall	_pwmOff
	line	525
	
l3385:	
;main.c: 525: RB6 = 1;
	bsf	(54/8),(54)&7	;volatile
	goto	l3379
	line	528
	
l3389:	
;main.c: 528: else if(zqTime == (pwmTime+1))
	movf	(setMode@pwmTime),w
	addlw	low(01h)
	movwf	(??_setMode+0)+0
	movlw	high(01h)
	skipnc
	movlw	(high(01h)+1)&0ffh
	movwf	((??_setMode+0)+0)+1
	movf	(_zqTime+1),w
	xorwf	1+(??_setMode+0)+0,w
	skipz
	goto	u1655
	movf	(_zqTime),w
	xorwf	0+(??_setMode+0)+0,w
u1655:

	skipz
	goto	u1651
	goto	u1650
u1651:
	goto	l3395
u1650:
	line	530
	
l3391:	
;main.c: 531: {
;main.c: 532: stopFlag = 0;
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w	;volatile
	line	537
	
l1015:	
	line	538
;main.c: 537: }
;main.c: 538: RB6 = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(54/8),(54)&7	;volatile
	line	539
;main.c: 539: RB7 = 1;
	bsf	(55/8),(55)&7	;volatile
	line	540
;main.c: 540: }
	goto	l3421
	line	541
	
l3395:	
;main.c: 541: else if(zqTime < halfTime)
	movf	(setMode@halfTime+1),w
	subwf	(_zqTime+1),w
	skipz
	goto	u1665
	movf	(setMode@halfTime),w
	subwf	(_zqTime),w
u1665:
	skipnc
	goto	u1661
	goto	u1660
u1661:
	goto	l3399
u1660:
	line	543
	
l3397:	
;main.c: 542: {
;main.c: 543: RB6 = 0;
	bcf	(54/8),(54)&7	;volatile
	line	544
;main.c: 544: RB7 = 0;
	bcf	(55/8),(55)&7	;volatile
	line	545
;main.c: 545: }
	goto	l3421
	line	546
	
l3399:	
;main.c: 546: else if(zqTime < halfTime+pwmTime)
	movf	(setMode@pwmTime),w
	addwf	(setMode@halfTime),w
	movwf	(??_setMode+0)+0
	movf	(setMode@halfTime+1),w
	skipnc
	incf	(setMode@halfTime+1),w
	movwf	((??_setMode+0)+0)+1
	movf	1+(??_setMode+0)+0,w
	subwf	(_zqTime+1),w
	skipz
	goto	u1675
	movf	0+(??_setMode+0)+0,w
	subwf	(_zqTime),w
u1675:
	skipnc
	goto	u1671
	goto	u1670
u1671:
	goto	l3407
u1670:
	goto	l3375
	line	552
	
l3407:	
;main.c: 552: else if(zqTime == (halfTime + pwmTime))
	movf	(setMode@pwmTime),w
	addwf	(setMode@halfTime),w
	movwf	(??_setMode+0)+0
	movf	(setMode@halfTime+1),w
	skipnc
	incf	(setMode@halfTime+1),w
	movwf	((??_setMode+0)+0)+1
	movf	(_zqTime+1),w
	xorwf	1+(??_setMode+0)+0,w
	skipz
	goto	u1685
	movf	(_zqTime),w
	xorwf	0+(??_setMode+0)+0,w
u1685:

	skipz
	goto	u1681
	goto	u1680
u1681:
	goto	l3415
u1680:
	line	554
	
l3409:	
;main.c: 553: {
;main.c: 554: pwmOff();
	fcall	_pwmOff
	line	555
	
l3411:	
;main.c: 555: RB6 = 0;
	bcf	(54/8),(54)&7	;volatile
	line	556
	
l3413:	
;main.c: 556: RB7 = 1;
	bsf	(55/8),(55)&7	;volatile
	line	557
;main.c: 557: }
	goto	l3421
	line	558
	
l3415:	
;main.c: 558: else if(zqTime == (halfTime + (pwmTime + 1)))
	movf	(setMode@pwmTime),w
	addwf	(setMode@halfTime),w
	movwf	(??_setMode+0)+0
	movf	(setMode@halfTime+1),w
	skipnc
	incf	(setMode@halfTime+1),w
	movwf	((??_setMode+0)+0)+1
	movf	0+(??_setMode+0)+0,w
	addlw	low(01h)
	movwf	(??_setMode+2)+0
	movf	1+(??_setMode+0)+0,w
	skipnc
	addlw	1
	addlw	high(01h)
	movwf	1+(??_setMode+2)+0
	movf	(_zqTime+1),w
	xorwf	1+(??_setMode+2)+0,w
	skipz
	goto	u1695
	movf	(_zqTime),w
	xorwf	0+(??_setMode+2)+0,w
u1695:

	skipz
	goto	u1691
	goto	u1690
u1691:
	goto	l3397
u1690:
	line	560
	
l3417:	
;main.c: 561: {
;main.c: 562: stopFlag = 0;
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w	;volatile
	line	567
	
l1025:	
	line	568
;main.c: 567: }
;main.c: 568: RB6 = 1;
	bcf	status, 5	;RP0=0, select bank0
	bsf	(54/8),(54)&7	;volatile
	line	569
;main.c: 569: RB7 = 0;
	bcf	(55/8),(55)&7	;volatile
	line	577
;main.c: 570: }
	
l3421:	
;main.c: 575: }
;main.c: 577: if(++zqTime >= zqMaxTime)
	incf	(_zqTime),f
	skipnz
	incf	(_zqTime+1),f
	movf	(setMode@zqMaxTime+1),w
	subwf	((_zqTime+1)),w
	skipz
	goto	u1705
	movf	(setMode@zqMaxTime),w
	subwf	((_zqTime)),w
u1705:
	skipc
	goto	u1701
	goto	u1700
u1701:
	goto	l1028
u1700:
	line	579
	
l3423:	
;main.c: 580: xdTime++;
	clrf	(_zqTime)
	clrf	(_zqTime+1)
	line	582
	
l1028:	
	return
	opt stack 0
GLOBAL	__end_of_setMode
	__end_of_setMode:
	signat	_setMode,12409
	global	_pwmOn

;; *************** function _pwmOn *****************
;; Defined at:
;;		line 439 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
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
;; Hardware stack levels required when called:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_setMode
;; This function uses a non-reentrant model
;;
psect	text3,local,class=CODE,delta=2,merge=1,group=0
	line	439
global __ptext3
__ptext3:	;psect for function _pwmOn
psect	text3
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	439
	global	__size_of_pwmOn
	__size_of_pwmOn	equ	__end_of_pwmOn-_pwmOn
	
_pwmOn:	
;incstack = 0
	opt	stack 5
; Regs used in _pwmOn: [wreg+status,2+status,0]
	line	441
	
l2955:	
;main.c: 441: if(chrgPWMFlag)
	movf	((_chrgPWMFlag)),w
	btfsc	status,2
	goto	u971
	goto	u970
u971:
	goto	l991
u970:
	goto	l992
	line	444
	
l991:	
	line	445
;main.c: 444: }
;main.c: 445: chrgPWMFlag = 1;
	clrf	(_chrgPWMFlag)
	incf	(_chrgPWMFlag),f
	line	446
	
l2959:	
;main.c: 446: PWMTH = 0x00;
	clrf	(24)	;volatile
	line	447
	
l2961:	
;main.c: 447: PWMTL = 90;
	movlw	low(05Ah)
	movwf	(23)	;volatile
	line	448
	
l2963:	
;main.c: 448: PWMD01H = 0x00;
	clrf	(30)	;volatile
	line	449
	
l2965:	
;main.c: 449: PWMD0L = 9 + (workStep - 1) * 3;
	movf	(_workStep),w
	addwf	(_workStep),w
	addwf	(_workStep),w
	addlw	06h
	movwf	(25)	;volatile
	line	450
	
l2967:	
;main.c: 450: PWMCON1 = 0x40;
	movlw	low(040h)
	movwf	(22)	;volatile
	line	451
	
l2969:	
;main.c: 451: PWMCON2 = 0x00;
	clrf	(29)	;volatile
	line	452
	
l2971:	
;main.c: 452: PWMCON0 |= 0x81;
	movlw	low(081h)
	iorwf	(21),f	;volatile
	line	453
	
l992:	
	return
	opt stack 0
GLOBAL	__end_of_pwmOn
	__end_of_pwmOn:
	signat	_pwmOn,89
	global	_pwmOff

;; *************** function _pwmOff *****************
;; Defined at:
;;		line 455 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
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
;; Hardware stack levels required when called:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_setMode
;;		_main
;; This function uses a non-reentrant model
;;
psect	text4,local,class=CODE,delta=2,merge=1,group=0
	line	455
global __ptext4
__ptext4:	;psect for function _pwmOff
psect	text4
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	455
	global	__size_of_pwmOff
	__size_of_pwmOff	equ	__end_of_pwmOff-_pwmOff
	
_pwmOff:	
;incstack = 0
	opt	stack 5
; Regs used in _pwmOff: [status,2]
	line	457
	
l2973:	
;main.c: 457: PWMD0L = 0;
	clrf	(25)	;volatile
	line	458
	
l2975:	
;main.c: 458: PWMCON0 &= 0xFE;
	bcf	(21)+(0/8),(0)&7	;volatile
	line	459
	
l2977:	
;main.c: 459: PORTA &= 0xDF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(134)^080h+(5/8),(5)&7	;volatile
	line	460
;main.c: 460: chrgPWMFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgPWMFlag)
	line	461
	
l995:	
	return
	opt stack 0
GLOBAL	__end_of_pwmOff
	__end_of_pwmOff:
	signat	_pwmOff,89
	global	_keyCtr

;; *************** function _keyCtr *****************
;; Defined at:
;;		line 762 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  kclick          1    3[COMMON] unsigned char 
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
;;      Locals:         1       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         1       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		_keyAdd
;;		_keyRead
;;		_keyRead2
;;		_keySub
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text5,local,class=CODE,delta=2,merge=1,group=0
	line	762
global __ptext5
__ptext5:	;psect for function _keyCtr
psect	text5
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	762
	global	__size_of_keyCtr
	__size_of_keyCtr	equ	__end_of_keyCtr-_keyCtr
	
_keyCtr:	
;incstack = 0
	opt	stack 5
; Regs used in _keyCtr: [wreg+status,2+status,0+pclath+cstack]
	line	764
	
l3231:	
;main.c: 764: char kclick = keyRead(0x40 & (~PORTB));
	comf	(6),w	;volatile
	andlw	040h
	fcall	_keyRead
	movwf	(keyCtr@kclick)
	line	765
	
l3233:	
;main.c: 765: if(kclick == 2)
		movlw	2
	xorwf	((keyCtr@kclick)),w
	btfss	status,2
	goto	u1391
	goto	u1390
u1391:
	goto	l3243
u1390:
	line	767
	
l3235:	
;main.c: 766: {
;main.c: 767: beepTime = 50;
	movlw	low(032h)
	movwf	(_beepTime)
	line	768
	
l3237:	
;main.c: 768: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u1401
	goto	u1400
u1401:
	goto	l3241
u1400:
	line	770
	
l3239:	
;main.c: 769: {
;main.c: 770: workStep = 0;
	clrf	(_workStep)
	line	771
;main.c: 771: }
	goto	l3253
	line	774
	
l3241:	
;main.c: 772: else
;main.c: 773: {
;main.c: 774: workStep = 3;
	movlw	low(03h)
	movwf	(_workStep)
	goto	l3253
	line	777
	
l3243:	
;main.c: 777: else if(kclick == 1 && workStep > 0)
		decf	((keyCtr@kclick)),w
	btfss	status,2
	goto	u1411
	goto	u1410
u1411:
	goto	l3253
u1410:
	
l3245:	
	movf	((_workStep)),w
	btfsc	status,2
	goto	u1421
	goto	u1420
u1421:
	goto	l3253
u1420:
	line	779
	
l3247:	
;main.c: 778: {
;main.c: 779: beepTime = 50;
	movlw	low(032h)
	movwf	(_beepTime)
	line	780
	
l3249:	
;main.c: 780: if(++workStep > 3)
	movlw	low(04h)
	incf	(_workStep),f
	subwf	((_workStep)),w
	skipc
	goto	u1431
	goto	u1430
u1431:
	goto	l3253
u1430:
	line	782
	
l3251:	
;main.c: 781: {
;main.c: 782: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	line	785
	
l3253:	
	comf	(6),w	;volatile
	andlw	010h
	fcall	_keyRead2
	line	798
	
l1098:	
	return
	opt stack 0
GLOBAL	__end_of_keyCtr
	__end_of_keyCtr:
	signat	_keyCtr,89
	global	_keySub

;; *************** function _keySub *****************
;; Defined at:
;;		line 735 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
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
;;		Nothing
;; This function is called by:
;;		_keyCtr
;; This function uses a non-reentrant model
;;
psect	text6,local,class=CODE,delta=2,merge=1,group=0
	line	735
global __ptext6
__ptext6:	;psect for function _keySub
psect	text6
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	735
	global	__size_of_keySub
	__size_of_keySub	equ	__end_of_keySub-_keySub
	
_keySub:	
;incstack = 0
	opt	stack 5
; Regs used in _keySub: [wreg+status,2+status,0]
	line	737
	
l3061:	
;main.c: 737: beepTime = 30;
	movlw	low(01Eh)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(_beepTime)
	line	738
	
l3063:	
;main.c: 738: if(workStep == 1)
		decf	((_workStep)),w
	btfss	status,2
	goto	u1121
	goto	u1120
u1121:
	goto	l3069
u1120:
	line	740
	
l3065:	
;main.c: 739: {
;main.c: 740: if(dlStep > 0)
	movf	((_dlStep)),w
	btfsc	status,2
	goto	u1131
	goto	u1130
u1131:
	goto	l1085
u1130:
	line	742
	
l3067:	
;main.c: 741: {
;main.c: 742: dlStep--;
	decf	(_dlStep),f
	goto	l1085
	line	745
	
l3069:	
;main.c: 745: else if(workStep == 2)
		movlw	2
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u1141
	goto	u1140
u1141:
	goto	l3075
u1140:
	line	747
	
l3071:	
;main.c: 746: {
;main.c: 747: if(hotStep > 0)
	movf	((_hotStep)),w
	btfsc	status,2
	goto	u1151
	goto	u1150
u1151:
	goto	l1085
u1150:
	line	749
	
l3073:	
;main.c: 748: {
;main.c: 749: hotStep--;
	decf	(_hotStep),f
	goto	l1085
	line	752
	
l3075:	
;main.c: 752: else if(workStep == 3)
		movlw	3
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u1161
	goto	u1160
u1161:
	goto	l1085
u1160:
	line	754
	
l3077:	
;main.c: 753: {
;main.c: 754: if(motorStep > 0)
	movf	((_motorStep)),w
	btfsc	status,2
	goto	u1171
	goto	u1170
u1171:
	goto	l1085
u1170:
	line	756
	
l3079:	
;main.c: 755: {
;main.c: 756: motorStep--;
	decf	(_motorStep),f
	line	759
	
l1085:	
	return
	opt stack 0
GLOBAL	__end_of_keySub
	__end_of_keySub:
	signat	_keySub,89
	global	_keyRead2

;; *************** function _keyRead2 *****************
;; Defined at:
;;		line 665 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
;; Parameters:    Size  Location     Type
;;  keyStatus       1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  keyStatus       1    2[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         1       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         1       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_keyCtr
;; This function uses a non-reentrant model
;;
psect	text7,local,class=CODE,delta=2,merge=1,group=0
	line	665
global __ptext7
__ptext7:	;psect for function _keyRead2
psect	text7
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	665
	global	__size_of_keyRead2
	__size_of_keyRead2	equ	__end_of_keyRead2-_keyRead2
	
_keyRead2:	
;incstack = 0
	opt	stack 5
; Regs used in _keyRead2: [wreg+status,2+status,0]
;keyRead2@keyStatus stored from wreg
	movwf	(keyRead2@keyStatus)
	line	667
	
l3019:	
;main.c: 667: if(keyStatus)
	movf	((keyRead2@keyStatus)),w
	btfsc	status,2
	goto	u1031
	goto	u1030
u1031:
	goto	l3027
u1030:
	line	669
	
l3021:	
;main.c: 668: {
;main.c: 669: keyCount2++;
	incf	(_keyCount2),f
	line	670
	
l3023:	
;main.c: 670: if(keyCount2 >= 120)
	movlw	low(078h)
	subwf	(_keyCount2),w
	skipc
	goto	u1041
	goto	u1040
u1041:
	goto	l3037
u1040:
	line	672
	
l3025:	
;main.c: 671: {
;main.c: 672: keyCount2 = 120;
	movlw	low(078h)
	movwf	(_keyCount2)
	goto	l3037
	line	677
	
l3027:	
;main.c: 675: else
;main.c: 676: {
;main.c: 677: if(keyCount2 >= 5)
	movlw	low(05h)
	subwf	(_keyCount2),w
	skipc
	goto	u1051
	goto	u1050
u1051:
	goto	l3035
u1050:
	line	679
	
l3029:	
;main.c: 678: {
;main.c: 679: keyCount2 = 0;
	clrf	(_keyCount2)
	line	680
	
l3031:	
;main.c: 680: return 1;
	movlw	low(01h)
	goto	l1056
	line	682
	
l3035:	
;main.c: 681: }
;main.c: 682: keyCount2 = 0;
	clrf	(_keyCount2)
	line	684
	
l3037:	
;main.c: 683: }
;main.c: 684: return 0;
	movlw	low(0)
	line	685
	
l1056:	
	return
	opt stack 0
GLOBAL	__end_of_keyRead2
	__end_of_keyRead2:
	signat	_keyRead2,4217
	global	_keyRead

;; *************** function _keyRead *****************
;; Defined at:
;;		line 631 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
;; Parameters:    Size  Location     Type
;;  keyStatus       1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  keyStatus       1    2[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         1       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         1       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_keyCtr
;; This function uses a non-reentrant model
;;
psect	text8,local,class=CODE,delta=2,merge=1,group=0
	line	631
global __ptext8
__ptext8:	;psect for function _keyRead
psect	text8
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	631
	global	__size_of_keyRead
	__size_of_keyRead	equ	__end_of_keyRead-_keyRead
	
_keyRead:	
;incstack = 0
	opt	stack 5
; Regs used in _keyRead: [wreg+status,2+status,0]
;keyRead@keyStatus stored from wreg
	movwf	(keyRead@keyStatus)
	line	633
	
l2979:	
;main.c: 633: if(keyStatus)
	movf	((keyRead@keyStatus)),w
	btfsc	status,2
	goto	u981
	goto	u980
u981:
	goto	l2995
u980:
	line	635
	
l2981:	
;main.c: 634: {
;main.c: 635: keyCount++;
	incf	(_keyCount),f
	line	636
	
l2983:	
;main.c: 636: if(keyCount >= 120)
	movlw	low(078h)
	subwf	(_keyCount),w
	skipc
	goto	u991
	goto	u990
u991:
	goto	l2999
u990:
	line	638
	
l2985:	
;main.c: 637: {
;main.c: 638: keyCount = 120;
	movlw	low(078h)
	movwf	(_keyCount)
	line	639
	
l2987:	
;main.c: 639: if(longPressFlag == 0)
	movf	((_longPressFlag)),w
	btfss	status,2
	goto	u1001
	goto	u1000
u1001:
	goto	l2999
u1000:
	line	641
	
l2989:	
;main.c: 640: {
;main.c: 641: longPressFlag = 1;
	clrf	(_longPressFlag)
	incf	(_longPressFlag),f
	line	642
	
l2991:	
;main.c: 642: return 2;
	movlw	low(02h)
	goto	l1045
	line	648
	
l2995:	
;main.c: 646: else
;main.c: 647: {
;main.c: 648: if(keyCount >= 120)
	movlw	low(078h)
	subwf	(_keyCount),w
	skipc
	goto	u1011
	goto	u1010
u1011:
	goto	l3005
u1010:
	line	650
	
l2997:	
;main.c: 649: {
;main.c: 650: keyCount = 0;
	clrf	(_keyCount)
	line	651
;main.c: 651: longPressFlag = 0;
	clrf	(_longPressFlag)
	line	652
	
l2999:	
;main.c: 652: return 0;
	movlw	low(0)
	goto	l1045
	line	654
	
l3005:	
;main.c: 654: else if(keyCount >= 5)
	movlw	low(05h)
	subwf	(_keyCount),w
	skipc
	goto	u1021
	goto	u1020
u1021:
	goto	l2997
u1020:
	line	656
	
l3007:	
;main.c: 655: {
;main.c: 656: keyCount = 0;
	clrf	(_keyCount)
	line	657
	
l3009:	
;main.c: 657: return 1;
	movlw	low(01h)
	line	663
	
l1045:	
	return
	opt stack 0
GLOBAL	__end_of_keyRead
	__end_of_keyRead:
	signat	_keyRead,4217
	global	_keyAdd

;; *************** function _keyAdd *****************
;; Defined at:
;;		line 709 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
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
;;		Nothing
;; This function is called by:
;;		_keyCtr
;; This function uses a non-reentrant model
;;
psect	text9,local,class=CODE,delta=2,merge=1,group=0
	line	709
global __ptext9
__ptext9:	;psect for function _keyAdd
psect	text9
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	709
	global	__size_of_keyAdd
	__size_of_keyAdd	equ	__end_of_keyAdd-_keyAdd
	
_keyAdd:	
;incstack = 0
	opt	stack 5
; Regs used in _keyAdd: [wreg+status,2+status,0]
	line	711
	
l3041:	
;main.c: 711: beepTime = 30;
	movlw	low(01Eh)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(_beepTime)
	line	712
	
l3043:	
;main.c: 712: if(workStep == 1)
		decf	((_workStep)),w
	btfss	status,2
	goto	u1061
	goto	u1060
u1061:
	goto	l3049
u1060:
	line	714
	
l3045:	
;main.c: 713: {
;main.c: 714: if(++dlStep > 6)
	movlw	low(07h)
	incf	(_dlStep),f
	subwf	((_dlStep)),w
	skipc
	goto	u1071
	goto	u1070
u1071:
	goto	l1074
u1070:
	line	716
	
l3047:	
;main.c: 715: {
;main.c: 716: dlStep = 6;
	movlw	low(06h)
	movwf	(_dlStep)
	goto	l1074
	line	719
	
l3049:	
;main.c: 719: else if(workStep == 2)
		movlw	2
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u1081
	goto	u1080
u1081:
	goto	l3055
u1080:
	line	721
	
l3051:	
;main.c: 720: {
;main.c: 721: if(++hotStep > 3)
	movlw	low(04h)
	incf	(_hotStep),f
	subwf	((_hotStep)),w
	skipc
	goto	u1091
	goto	u1090
u1091:
	goto	l1074
u1090:
	line	723
	
l3053:	
;main.c: 722: {
;main.c: 723: hotStep = 3;
	movlw	low(03h)
	movwf	(_hotStep)
	goto	l1074
	line	726
	
l3055:	
;main.c: 726: else if(workStep == 3)
		movlw	3
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u1101
	goto	u1100
u1101:
	goto	l1074
u1100:
	line	728
	
l3057:	
;main.c: 727: {
;main.c: 728: if(++motorStep > 3)
	movlw	low(04h)
	incf	(_motorStep),f
	subwf	((_motorStep)),w
	skipc
	goto	u1111
	goto	u1110
u1111:
	goto	l1074
u1110:
	line	730
	
l3059:	
;main.c: 729: {
;main.c: 730: motorStep = 3;
	movlw	low(03h)
	movwf	(_motorStep)
	line	733
	
l1074:	
	return
	opt stack 0
GLOBAL	__end_of_keyAdd
	__end_of_keyAdd:
	signat	_keyAdd,89
	global	_chrgCtr

;; *************** function _chrgCtr *****************
;; Defined at:
;;		line 464 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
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
;; Hardware stack levels required when called:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text10,local,class=CODE,delta=2,merge=1,group=0
	line	464
global __ptext10
__ptext10:	;psect for function _chrgCtr
psect	text10
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	464
	global	__size_of_chrgCtr
	__size_of_chrgCtr	equ	__end_of_chrgCtr-_chrgCtr
	
_chrgCtr:	
;incstack = 0
	opt	stack 6
; Regs used in _chrgCtr: [wreg+status,2+status,0]
	line	466
	
l3131:	
;main.c: 466: if(0x04 & PORTB)
	btfss	(6),(2)&7	;volatile
	goto	u1201
	goto	u1200
u1201:
	goto	l3145
u1200:
	line	469
	
l3133:	
;main.c: 467: {
;main.c: 469: chrgFlag = 1;
	clrf	(_chrgFlag)
	incf	(_chrgFlag),f
	line	470
	
l3135:	
;main.c: 470: workStep = 0;
	clrf	(_workStep)
	line	471
;main.c: 472: lowBatFlag = 0;
	clrf	(_lowBatTime)
	line	473
	
l3137:	
;main.c: 473: if(tempData < 1181)
	movlw	04h
	subwf	(_tempData+1),w
	movlw	09Dh
	skipnz
	subwf	(_tempData),w
	skipnc
	goto	u1211
	goto	u1210
u1211:
	goto	l3141
u1210:
	line	475
	
l3139:	
;main.c: 474: {
;main.c: 475: if(++chrgWaitTime > 200)
	movlw	low(0C9h)
	incf	(_chrgWaitTime),f
	subwf	((_chrgWaitTime)),w
	skipc
	goto	u1221
	goto	u1220
u1221:
	goto	l1006
u1220:
	line	477
	
l3141:	
;main.c: 478: chrgFullFlag = 1;
	clrf	(_chrgWaitTime)
	goto	l1006
	line	491
	
l3145:	
;main.c: 492: chrgFullFlag = 0;
	clrf	(_chrgWaitTime)
	line	493
;main.c: 493: chrgFlag = 0;
	clrf	(_chrgFlag)
	line	495
	
l3147:	
;main.c: 495: if(tempData > 1755)
	movlw	06h
	subwf	(_tempData+1),w
	movlw	0DCh
	skipnz
	subwf	(_tempData),w
	skipc
	goto	u1231
	goto	u1230
u1231:
	goto	l3151
u1230:
	line	497
	
l3149:	
;main.c: 496: {
;main.c: 497: if(++lowBatTime > 200)
	movlw	low(0C9h)
	incf	(_lowBatTime),f
	subwf	((_lowBatTime)),w
	skipc
	goto	u1241
	goto	u1240
u1241:
	goto	l1006
u1240:
	line	499
	
l3151:	
;main.c: 500: lowBatFlag = 1;
	clrf	(_lowBatTime)
	line	510
	
l1006:	
	return
	opt stack 0
GLOBAL	__end_of_chrgCtr
	__end_of_chrgCtr:
	signat	_chrgCtr,89
	global	_checkBatAD

;; *************** function _checkBatAD *****************
;; Defined at:
;;		line 412 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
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
;; Hardware stack levels required when called:    2
;; This function calls:
;;		_ADC_Sample
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text11,local,class=CODE,delta=2,merge=1,group=0
	line	412
global __ptext11
__ptext11:	;psect for function _checkBatAD
psect	text11
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	412
	global	__size_of_checkBatAD
	__size_of_checkBatAD	equ	__end_of_checkBatAD-_checkBatAD
	
_checkBatAD:	
;incstack = 0
	opt	stack 5
; Regs used in _checkBatAD: [wreg+status,2+status,0+pclath+cstack]
	line	415
	
l3125:	
;main.c: 415: test_adc = ADC_Sample(31, 0);
	clrf	(ADC_Sample@adldo)
	movlw	low(01Fh)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	416
	
l3127:	
;main.c: 416: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u1191
	goto	u1190
u1191:
	goto	l984
u1190:
	line	418
	
l3129:	
;main.c: 417: {
;main.c: 418: tempData = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_tempData+1)
	movf	(_adresult),w	;volatile
	movwf	(_tempData)
	line	423
	
l984:	
	return
	opt stack 0
GLOBAL	__end_of_checkBatAD
	__end_of_checkBatAD:
	signat	_checkBatAD,89
	global	_ADC_Sample

;; *************** function _ADC_Sample *****************
;; Defined at:
;;		line 319 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
;; Parameters:    Size  Location     Type
;;  adch            1    wreg     unsigned char 
;;  adldo           1    2[COMMON] unsigned char 
;; Auto vars:     Size  Location     Type
;;  adch            1    1[BANK0 ] unsigned char 
;;  j               1    0[BANK0 ] unsigned char 
;;  adsum           4    3[BANK0 ] volatile unsigned long 
;;  ad_temp         2   11[BANK0 ] volatile unsigned int 
;;  admax           2    9[BANK0 ] volatile unsigned int 
;;  admin           2    7[BANK0 ] volatile unsigned int 
;;  i               1    2[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         1       0       0       0
;;      Locals:         0      13       0       0
;;      Temps:          4       0       0       0
;;      Totals:         5      13       0       0
;;Total ram usage:       18 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_checkBatAD
;; This function uses a non-reentrant model
;;
psect	text12,local,class=CODE,delta=2,merge=1,group=0
	line	319
global __ptext12
__ptext12:	;psect for function _ADC_Sample
psect	text12
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	319
	global	__size_of_ADC_Sample
	__size_of_ADC_Sample	equ	__end_of_ADC_Sample-_ADC_Sample
	
_ADC_Sample:	
;incstack = 0
	opt	stack 5
; Regs used in _ADC_Sample: [wreg+status,2+status,0]
;ADC_Sample@adch stored from wreg
	movwf	(ADC_Sample@adch)
	line	321
	
l2883:	
;main.c: 321: volatile unsigned long adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	322
	
l2885:	
;main.c: 322: volatile unsigned int admin = 0, admax = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	323
;main.c: 323: volatile unsigned int ad_temp = 0;
	clrf	(ADC_Sample@ad_temp)	;volatile
	clrf	(ADC_Sample@ad_temp+1)	;volatile
	line	325
	
l2887:	
;main.c: 325: if ((!LDO_EN) && (adldo & 0x04) )
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1202/8)^080h,(1202)&7	;volatile
	goto	u821
	goto	u820
u821:
	goto	l2893
u820:
	
l2889:	
	btfss	(ADC_Sample@adldo),(2)&7
	goto	u831
	goto	u830
u831:
	goto	l2893
u830:
	line	328
	
l2891:	
;main.c: 326: {
;main.c: 328: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	movwf	(150)^080h	;volatile
	line	329
;main.c: 329: _delay((unsigned long)((100)*(8000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	66
movwf	((??_ADC_Sample+0)+0),f
	u1817:
decfsz	(??_ADC_Sample+0)+0,f
	goto	u1817
	nop
opt asmopt_pop

	line	330
;main.c: 330: }
	goto	l2895
	line	332
	
l2893:	
;main.c: 331: else
;main.c: 332: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	movwf	(150)^080h	;volatile
	line	334
	
l2895:	
;main.c: 334: if(adch & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(ADC_Sample@adch),(4)&7
	goto	u841
	goto	u840
u841:
	goto	l2901
u840:
	line	336
	
l2897:	
;main.c: 335: {
;main.c: 336: CHS4 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1206/8)^080h,(1206)&7	;volatile
	line	337
	
l2899:	
;main.c: 337: adch &= 0x0f;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(ADC_Sample@adch),f
	line	339
	
l2901:	
	line	340
	
l2903:	
;main.c: 340: for (i = 0; i < 10; i++)
	clrf	(ADC_Sample@i)
	line	342
	
l2909:	
;main.c: 341: {
;main.c: 342: ADCON0 = (unsigned char)(0X41 | (adch << 2));
	movf	(ADC_Sample@adch),w
	movwf	(??_ADC_Sample+0)+0
	movlw	(02h)-1
u855:
	clrc
	rlf	(??_ADC_Sample+0)+0,f
	addlw	-1
	skipz
	goto	u855
	clrc
	rlf	(??_ADC_Sample+0)+0,w
	iorlw	041h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	343
# 343 "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
nop ;# 
	line	344
# 344 "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
nop ;# 
	line	345
# 345 "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
nop ;# 
	line	346
# 346 "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
nop ;# 
psect	text12
	line	347
	
l2911:	
;main.c: 347: GODONE = 1;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bsf	(1193/8)^080h,(1193)&7	;volatile
	line	349
	
l2913:	
;main.c: 349: unsigned char j = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(ADC_Sample@j)
	line	350
;main.c: 350: while (GODONE)
	goto	l963
	
l964:	
	line	352
;main.c: 351: {
;main.c: 352: _delay((unsigned long)((2)*(8000000/4000000.0)));
		opt asmopt_push
	opt asmopt_off
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	opt asmopt_pop

	line	354
;main.c: 354: if (0 == (--j))
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	decfsz	(ADC_Sample@j),f
	goto	u861
	goto	u860
u861:
	goto	l963
u860:
	line	355
	
l2915:	
;main.c: 355: return 0;
	movlw	low(0)
	goto	l966
	line	356
	
l963:	
	line	350
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1193/8)^080h,(1193)&7	;volatile
	goto	u871
	goto	u870
u871:
	goto	l964
u870:
	line	358
	
l2919:	
;main.c: 356: }
;main.c: 358: ad_temp = (unsigned int)((ADRESH << 4) + (ADRESL >> 4));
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
	
l2921:	
	bsf	status, 5	;RP0=1, select bank1
	swapf	(152)^080h,w	;volatile
	andlw	(0ffh shr 4) & 0ffh
	bcf	status, 5	;RP0=0, select bank0
	addwf	(ADC_Sample@ad_temp),f	;volatile
	skipnc
	incf	(ADC_Sample@ad_temp+1),f	;volatile
	line	360
	
l2923:	
;main.c: 360: if (0 == admax)
	movf	((ADC_Sample@admax)),w	;volatile
iorwf	((ADC_Sample@admax+1)),w	;volatile
	btfss	status,2
	goto	u881
	goto	u880
u881:
	goto	l2927
u880:
	line	362
	
l2925:	
;main.c: 361: {
;main.c: 362: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	line	363
;main.c: 363: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	364
;main.c: 364: }
	goto	l969
	line	365
	
l2927:	
;main.c: 365: else if (ad_temp > admax)
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	subwf	(ADC_Sample@admax+1),w	;volatile
	skipz
	goto	u895
	movf	(ADC_Sample@ad_temp),w	;volatile
	subwf	(ADC_Sample@admax),w	;volatile
u895:
	skipnc
	goto	u891
	goto	u890
u891:
	goto	l2931
u890:
	line	366
	
l2929:	
;main.c: 366: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	goto	l969
	line	367
	
l2931:	
;main.c: 367: else if (ad_temp < admin)
	movf	(ADC_Sample@admin+1),w	;volatile
	subwf	(ADC_Sample@ad_temp+1),w	;volatile
	skipz
	goto	u905
	movf	(ADC_Sample@admin),w	;volatile
	subwf	(ADC_Sample@ad_temp),w	;volatile
u905:
	skipnc
	goto	u901
	goto	u900
u901:
	goto	l969
u900:
	line	368
	
l2933:	
;main.c: 368: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	370
	
l969:	
;main.c: 370: adsum += ad_temp;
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
	goto	u911
	addwf	(ADC_Sample@adsum+1),f	;volatile
u911:
	movf	2+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u912
	addwf	(ADC_Sample@adsum+2),f	;volatile
u912:
	movf	3+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u913
	addwf	(ADC_Sample@adsum+3),f	;volatile
u913:

	line	340
	
l2935:	
	incf	(ADC_Sample@i),f
	
l2937:	
	movlw	low(0Ah)
	subwf	(ADC_Sample@i),w
	skipc
	goto	u921
	goto	u920
u921:
	goto	l2909
u920:
	line	372
	
l2939:	
;main.c: 371: }
;main.c: 372: adsum -= admax;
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
	goto	u935
	goto	u936
u935:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u936:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u937
	goto	u938
u937:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u938:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u939
	goto	u930
u939:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u930:

	line	373
;main.c: 373: if (adsum >= admin)
	movf	(ADC_Sample@admin),w	;volatile
	movwf	((??_ADC_Sample+0)+0)
	movf	(ADC_Sample@admin+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	clrf	((??_ADC_Sample+0)+0+2)
	clrf	((??_ADC_Sample+0)+0+3)
	movf	3+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+3),w	;volatile
	skipz
	goto	u945
	movf	2+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+2),w	;volatile
	skipz
	goto	u945
	movf	1+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+1),w	;volatile
	skipz
	goto	u945
	movf	0+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum),w	;volatile
u945:
	skipc
	goto	u941
	goto	u940
u941:
	goto	l973
u940:
	line	374
	
l2941:	
;main.c: 374: adsum -= admin;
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
	goto	u955
	goto	u956
u955:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u956:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u957
	goto	u958
u957:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u958:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u959
	goto	u950
u959:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u950:

	goto	l2943
	line	375
	
l973:	
	line	376
;main.c: 375: else
;main.c: 376: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	378
	
l2943:	
;main.c: 378: adresult = adsum >> 3;
	movf	(ADC_Sample@adsum),w	;volatile
	movwf	(??_ADC_Sample+0)+0
	movf	(ADC_Sample@adsum+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	movf	(ADC_Sample@adsum+2),w	;volatile
	movwf	((??_ADC_Sample+0)+0+2)
	movf	(ADC_Sample@adsum+3),w	;volatile
	movwf	((??_ADC_Sample+0)+0+3)
	movlw	03h
u965:
	clrc
	rrf	(??_ADC_Sample+0)+3,f
	rrf	(??_ADC_Sample+0)+2,f
	rrf	(??_ADC_Sample+0)+1,f
	rrf	(??_ADC_Sample+0)+0,f
u960:
	addlw	-1
	skipz
	goto	u965
	movf	1+(??_ADC_Sample+0)+0,w
	movwf	(_adresult+1)	;volatile
	movf	0+(??_ADC_Sample+0)+0,w
	movwf	(_adresult)	;volatile
	line	380
	
l2945:	
;main.c: 380: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	381
	
l2947:	
;main.c: 381: admin = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	line	382
	
l2949:	
;main.c: 382: admax = 0;
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	383
	
l2951:	
;main.c: 383: return 0xA5;
	movlw	low(0A5h)
	line	385
	
l966:	
	return
	opt stack 0
GLOBAL	__end_of_ADC_Sample
	__end_of_ADC_Sample:
	signat	_ADC_Sample,8313
	global	___wmul

;; *************** function ___wmul *****************
;; Defined at:
;;		line 15 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul16.c"
;; Parameters:    Size  Location     Type
;;  multiplier      2    2[COMMON] unsigned int 
;;  multiplicand    2    4[COMMON] unsigned int 
;; Auto vars:     Size  Location     Type
;;  product         2    6[COMMON] unsigned int 
;; Return value:  Size  Location     Type
;;                  2    2[COMMON] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 300/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         4       0       0       0
;;      Locals:         2       0       0       0
;;      Temps:          0       0       0       0
;;      Totals:         6       0       0       0
;;Total ram usage:        6 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text13,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul16.c"
	line	15
global __ptext13
__ptext13:	;psect for function ___wmul
psect	text13
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul16.c"
	line	15
	global	__size_of___wmul
	__size_of___wmul	equ	__end_of___wmul-___wmul
	
___wmul:	
;incstack = 0
	opt	stack 6
; Regs used in ___wmul: [wreg+status,2+status,0]
	line	43
	
l3265:	
	clrf	(___wmul@product)
	clrf	(___wmul@product+1)
	line	45
	
l3267:	
	btfss	(___wmul@multiplier),(0)&7
	goto	u1441
	goto	u1440
u1441:
	goto	l3271
u1440:
	line	46
	
l3269:	
	movf	(___wmul@multiplicand),w
	addwf	(___wmul@product),f
	skipnc
	incf	(___wmul@product+1),f
	movf	(___wmul@multiplicand+1),w
	addwf	(___wmul@product+1),f
	line	47
	
l3271:	
	clrc
	rlf	(___wmul@multiplicand),f
	rlf	(___wmul@multiplicand+1),f
	line	48
	
l3273:	
	clrc
	rrf	(___wmul@multiplier+1),f
	rrf	(___wmul@multiplier),f
	line	49
	
l3275:	
	movf	((___wmul@multiplier)),w
iorwf	((___wmul@multiplier+1)),w
	btfss	status,2
	goto	u1451
	goto	u1450
u1451:
	goto	l3267
u1450:
	line	52
	
l3277:	
	movf	(___wmul@product+1),w
	movwf	(?___wmul+1)
	movf	(___wmul@product),w
	movwf	(?___wmul)
	line	53
	
l1959:	
	return
	opt stack 0
GLOBAL	__end_of___wmul
	__end_of___wmul:
	signat	___wmul,8314
	global	_Sleep_Mode

;; *************** function _Sleep_Mode *****************
;; Defined at:
;;		line 251 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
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
;; Hardware stack levels required when called:    2
;; This function calls:
;;		_Init_System
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text14,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	251
global __ptext14
__ptext14:	;psect for function _Sleep_Mode
psect	text14
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	251
	global	__size_of_Sleep_Mode
	__size_of_Sleep_Mode	equ	__end_of_Sleep_Mode-_Sleep_Mode
	
_Sleep_Mode:	
;incstack = 0
	opt	stack 5
; Regs used in _Sleep_Mode: [wreg+status,2+status,0+pclath+cstack]
	line	253
	
l3081:	
;main.c: 253: INTCON = 0;
	clrf	(11)	;volatile
	line	255
;main.c: 255: OPTION_REG = 0;
	clrf	(1)	;volatile
	line	257
	
l3083:	
;main.c: 257: TRISA = 0xC0;
	movlw	low(0C0h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	258
	
l3085:	
;main.c: 258: PORTA = 0x00;
	clrf	(134)^080h	;volatile
	line	259
	
l3087:	
;main.c: 259: WPUA = 0x00;
	clrf	(136)^080h	;volatile
	line	260
	
l3089:	
;main.c: 260: TRISB = 0x54;
	movlw	low(054h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	261
;main.c: 261: PORTB = 0;
	clrf	(6)	;volatile
	line	262
	
l3091:	
;main.c: 262: WPUB = 0x40;
	movlw	low(040h)
	movwf	(8)	;volatile
	line	263
	
l3093:	
;main.c: 263: TRISC = 0x00;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(261)^0100h	;volatile
	line	264
	
l3095:	
;main.c: 264: PORTC = 0;
	clrf	(262)^0100h	;volatile
	line	266
	
l3097:	
;main.c: 266: ADCON0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	clrf	(149)^080h	;volatile
	line	267
	
l3099:	
;main.c: 267: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	269
	
l3101:	
;main.c: 269: PWMCON0 = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(21)	;volatile
	line	271
;main.c: 271: OSCCON = 0X70;
	movlw	low(070h)
	movwf	(20)	;volatile
	line	272
	
l3103:	
;main.c: 272: T2CON = 0;
	clrf	(19)	;volatile
	line	273
	
l3105:	
;main.c: 273: IOCA = 0B00000000;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(137)^080h	;volatile
	line	274
;main.c: 274: IOCB = 0B01000100;
	movlw	low(044h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(9)	;volatile
	line	276
	
l3107:	
;main.c: 276: RAIE = 0;
	bcf	(115/8),(115)&7	;volatile
	line	277
	
l3109:	
;main.c: 277: RBIE = 1;
	bsf	(91/8),(91)&7	;volatile
	line	278
	
l3111:	
;main.c: 278: PEIE = 1;
	bsf	(94/8),(94)&7	;volatile
	line	280
	
l3113:	
;main.c: 280: GIE = 0;
	bcf	(95/8),(95)&7	;volatile
	line	283
;main.c: 283: PORTA;
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w	;volatile
	line	284
	
l3115:	
;main.c: 284: RAIF = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(107/8),(107)&7	;volatile
	line	285
	
l3117:	
;main.c: 285: RBIF = 0;
	bcf	(88/8),(88)&7	;volatile
	line	286
;main.c: 286: PORTB;
	movf	(6),w	;volatile
	line	288
# 288 "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
clrwdt ;# 
	line	290
# 290 "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
sleep ;# 
	line	292
# 292 "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
nop ;# 
	line	293
# 293 "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
clrwdt ;# 
psect	text14
	line	294
	
l3119:	
;main.c: 294: if(RAIF) RAIF = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(107/8),(107)&7	;volatile
	goto	u1181
	goto	u1180
u1181:
	goto	l3123
u1180:
	
l3121:	
	bcf	(107/8),(107)&7	;volatile
	line	296
	
l3123:	
;main.c: 296: Init_System();
	fcall	_Init_System
	line	297
	
l955:	
	return
	opt stack 0
GLOBAL	__end_of_Sleep_Mode
	__end_of_Sleep_Mode:
	signat	_Sleep_Mode,89
	global	_Init_System

;; *************** function _Init_System *****************
;; Defined at:
;;		line 153 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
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
;; Hardware stack levels required when called:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Sleep_Mode
;;		_main
;; This function uses a non-reentrant model
;;
psect	text15,local,class=CODE,delta=2,merge=1,group=0
	line	153
global __ptext15
__ptext15:	;psect for function _Init_System
psect	text15
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	153
	global	__size_of_Init_System
	__size_of_Init_System	equ	__end_of_Init_System-_Init_System
	
_Init_System:	
;incstack = 0
	opt	stack 5
; Regs used in _Init_System: [wreg+status,2]
	line	155
	
l2853:	
# 155 "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
nop ;# 
	line	156
# 156 "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
clrwdt ;# 
psect	text15
	line	157
	
l2855:	
;main.c: 157: INTCON = 0;
	clrf	(11)	;volatile
	line	158
	
l2857:	
;main.c: 158: OSCCON = 0X72;
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	line	159
	
l2859:	
;main.c: 159: OPTION_REG = 0;
	clrf	(1)	;volatile
	line	164
;main.c: 164: TRISA = 0xC0;
	movlw	low(0C0h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	165
	
l2861:	
;main.c: 165: PORTA = 0x00;
	clrf	(134)^080h	;volatile
	line	166
	
l2863:	
;main.c: 166: WPUA = 0x00;
	clrf	(136)^080h	;volatile
	line	167
;main.c: 167: TRISB = 0x5C;
	movlw	low(05Ch)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	168
	
l2865:	
;main.c: 168: PORTB = 0;
	clrf	(6)	;volatile
	line	169
	
l2867:	
;main.c: 169: WPUB = 0x40;
	movlw	low(040h)
	movwf	(8)	;volatile
	line	170
;main.c: 170: TRISC = 0x00;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(261)^0100h	;volatile
	line	171
	
l2869:	
;main.c: 171: PORTC = 0x02;
	movlw	low(02h)
	movwf	(262)^0100h	;volatile
	line	173
	
l2871:	
;main.c: 173: PIE1 = 2;
	movlw	low(02h)
	bcf	status, 6	;RP1=0, select bank0
	movwf	(14)	;volatile
	line	174
	
l2873:	
;main.c: 174: PR2 = 100;
	movlw	low(064h)
	movwf	(17)	;volatile
	line	176
	
l2875:	
;main.c: 176: T2CON = 5;
	movlw	low(05h)
	movwf	(19)	;volatile
	line	177
	
l2877:	
;main.c: 177: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	178
	
l2879:	
;main.c: 178: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	179
	
l2881:	
;main.c: 179: ADON = 1;
	bsf	(1192/8)^080h,(1192)&7	;volatile
	line	180
;main.c: 180: ADCON1 = 0x00;
	clrf	(150)^080h	;volatile
	line	181
	
l935:	
	return
	opt stack 0
GLOBAL	__end_of_Init_System
	__end_of_Init_System:
	signat	_Init_System,89
	global	_Isr_Timer

;; *************** function _Isr_Timer *****************
;; Defined at:
;;		line 205 in file "C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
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
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          2       0       0       0
;;      Totals:         2       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		Interrupt level 1
;; This function uses a non-reentrant model
;;
psect	text16,local,class=CODE,delta=2,merge=1,group=0
	line	205
global __ptext16
__ptext16:	;psect for function _Isr_Timer
psect	text16
	file	"C:\mcuproject\scm\zdt\D303_SC8F073AD720NPR_\D303_SC8F073AD720NPR_\main.c"
	line	205
	global	__size_of_Isr_Timer
	__size_of_Isr_Timer	equ	__end_of_Isr_Timer-_Isr_Timer
	
_Isr_Timer:	
;incstack = 0
	opt	stack 5
; Regs used in _Isr_Timer: [wreg+status,2+status,0]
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
	movf	pclath,w
	movwf	(??_Isr_Timer+1)
	ljmp	_Isr_Timer
psect	text16
	line	207
	
i1l3281:	
;main.c: 207: if(TMR2IF)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(105/8),(105)&7	;volatile
	goto	u146_21
	goto	u146_20
u146_21:
	goto	i1l3303
u146_20:
	line	209
	
i1l3283:	
;main.c: 208: {
;main.c: 209: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	210
;main.c: 210: count100us = 1;
	clrf	(_count100us)
	incf	(_count100us),f
	line	211
	
i1l3285:	
;main.c: 211: if(++intCount10 >= 3)
	movlw	low(03h)
	incf	(_intCount10),f
	subwf	((_intCount10)),w
	skipc
	goto	u147_21
	goto	u147_20
u147_21:
	goto	i1l3293
u147_20:
	line	213
	
i1l3287:	
;main.c: 212: {
;main.c: 213: intCount10 = 0;
	clrf	(_intCount10)
	line	215
	
i1l3289:	
;main.c: 215: if(beepTime > 0)
	movf	((_beepTime)),w
	btfsc	status,2
	goto	u148_21
	goto	u148_20
u148_21:
	goto	i1l946
u148_20:
	line	217
	
i1l3291:	
;main.c: 216: {
;main.c: 217: PORTB ^= 0x20;
	movlw	low(020h)
	xorwf	(6),f	;volatile
	line	218
;main.c: 218: }
	goto	i1l3293
	line	219
	
i1l946:	
	line	221
;main.c: 219: else
;main.c: 220: {
;main.c: 221: PORTB &= 0xDF;
	bcf	(6)+(5/8),(5)&7	;volatile
	line	225
	
i1l3293:	
;main.c: 222: }
;main.c: 223: }
;main.c: 225: if(++MainTime >= 100)
	movlw	low(064h)
	incf	(_MainTime),f	;volatile
	subwf	((_MainTime)),w	;volatile
	skipc
	goto	u149_21
	goto	u149_20
u149_21:
	goto	i1l951
u149_20:
	line	227
	
i1l3295:	
;main.c: 226: {
;main.c: 227: MainTime = 0;
	clrf	(_MainTime)	;volatile
	line	228
	
i1l3297:	
;main.c: 228: B_MainLoop = 1;
	bsf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	line	229
	
i1l3299:	
;main.c: 229: if(++count1s >= 100)
	movlw	low(064h)
	incf	(_count1s),f
	subwf	((_count1s)),w
	skipc
	goto	u150_21
	goto	u150_20
u150_21:
	goto	i1l951
u150_20:
	line	231
	
i1l3301:	
;main.c: 230: {
;main.c: 231: count1s = 0;
	clrf	(_count1s)
	goto	i1l951
	line	239
	
i1l3303:	
;main.c: 237: else
;main.c: 238: {
;main.c: 239: PIR1 = 0;
	clrf	(13)	;volatile
	line	242
	
i1l951:	
	movf	(??_Isr_Timer+1),w
	movwf	pclath
	swapf	(??_Isr_Timer+0)^0FFFFFF80h,w
	movwf	status
	swapf	saved_w,f
	swapf	saved_w,w
	retfie
	opt stack 0
GLOBAL	__end_of_Isr_Timer
	__end_of_Isr_Timer:
	signat	_Isr_Timer,89
global	___latbits
___latbits	equ	1
	global	btemp
	btemp set 07Eh

	DABS	1,126,2	;btemp
	global	wtemp0
	wtemp0 set btemp+0
	end
