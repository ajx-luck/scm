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
	FNCALL	_main,_ledCtr
	FNCALL	_main,_pwmOff
	FNCALL	_main,_setMode
	FNCALL	_main,_workCtr
	FNCALL	_workCtr,___wmul
	FNCALL	_workCtr,_checkJiecuAD
	FNCALL	_workCtr,_pwmOff
	FNCALL	_workCtr,_pwmOn
	FNCALL	_checkJiecuAD,_ADC_Sample
	FNCALL	_keyCtr,_keyRead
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
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	108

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
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	27
_modeParams:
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

	retlw	02Ch
	retlw	01h

	retlw	096h
	retlw	0

	retlw	064h
	retlw	0

	retlw	018h
	retlw	01h

	retlw	08Ch
	retlw	0

	retlw	06Eh
	retlw	0

	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	retlw	0
	global __end_of_modeParams
__end_of_modeParams:
	global	_modeParams
	global	_ledStep
	global	_dlStep
	global	_B_OnOff
	global	_B_MainLoop
	global	_power_ad
	global	_result
	global	_adresult
	global	_halfTime
	global	_zqMaxTime
	global	_hotData
	global	_zqTime
	global	_tempData
	global	_count900s
	global	_sleepTime
	global	_test_adc
	global	_count100us
	global	_lowBatTime
	global	_chrgPWMFlag
	global	_intCount10
	global	_chrgWaitTime
	global	_chrgFullFlag
	global	_keyCount
	global	_longPressFlag
	global	_count1s
	global	_chrgFlag
	global	_MainTime
	global	_firstShowCount
psect	nvBANK0,class=BANK0,space=1,noexec
global __pnvBANK0
__pnvBANK0:
_firstShowCount:
       ds      2

	global	_beepTime
_beepTime:
       ds      1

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
	global	_RB3
_RB3	set	51
	global	_RB4
_RB4	set	52
	global	_RB6
_RB6	set	54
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
	global	_RA7
_RA7	set	1079
	global	_PORTC
_PORTC	set	262
	global	_TRISC
_TRISC	set	261
	global	_RC1
_RC1	set	2097
; #config settings
	file	"D385_SC8F073AD720NPR_.as"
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
_ledStep:
       ds      1

_dlStep:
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

_hotData:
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

_lowBatTime:
       ds      1

_chrgPWMFlag:
       ds      1

_intCount10:
       ds      1

_chrgWaitTime:
       ds      1

_chrgFullFlag:
       ds      1

_keyCount:
       ds      1

_longPressFlag:
       ds      1

_count1s:
       ds      1

_chrgFlag:
       ds      1

_MainTime:
       ds      1

psect	dataBANK0,class=BANK0,space=1,noexec
global __pdataBANK0
__pdataBANK0:
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	108
_pwmTime:
       ds      2

	file	"D385_SC8F073AD720NPR_.as"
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
	movlw	low((__pbssBANK0)+020h)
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
?_checkJiecuAD:	; 1 bytes @ 0x0
?_pwmOn:	; 1 bytes @ 0x0
?_pwmOff:	; 1 bytes @ 0x0
?_chrgCtr:	; 1 bytes @ 0x0
?_ledCtr:	; 1 bytes @ 0x0
?_workCtr:	; 1 bytes @ 0x0
?_keyRead:	; 1 bytes @ 0x0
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
??_ledCtr:	; 1 bytes @ 0x2
??_keyRead:	; 1 bytes @ 0x2
	global	?___wmul
?___wmul:	; 2 bytes @ 0x2
	global	ADC_Sample@adldo
ADC_Sample@adldo:	; 1 bytes @ 0x2
	global	keyRead@keyStatus
keyRead@keyStatus:	; 1 bytes @ 0x2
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
??_checkJiecuAD:	; 1 bytes @ 0x7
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
??_workCtr:	; 1 bytes @ 0xD
	ds	2
	global	main@basePwmTime
main@basePwmTime:	; 2 bytes @ 0xF
	ds	2
;!
;!Data Sizes:
;!    Strings     0
;!    Constant    48
;!    Data        2
;!    BSS         34
;!    Persistent  3
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMMON           14      8      11
;!    BANK0            80     17      54
;!    BANK1            80      0       0
;!    BANK2            80      0       0

;!
;!Pointer List with Targets:
;!
;!    None.


;!
;!Critical Paths under _main in COMMON
;!
;!    _workCtr->___wmul
;!    _checkJiecuAD->_ADC_Sample
;!    _keyCtr->_keyRead
;!    _checkBatAD->_ADC_Sample
;!
;!Critical Paths under _Isr_Timer in COMMON
;!
;!    None.
;!
;!Critical Paths under _main in BANK0
;!
;!    _main->_workCtr
;!    _checkJiecuAD->_ADC_Sample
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
;! (0) _main                                                 2     2      0    2185
;!                                             15 BANK0      2     2      0
;!                        _Init_System
;!                         _Sleep_Mode
;!                         _checkBatAD
;!                            _chrgCtr
;!                             _keyCtr
;!                             _ledCtr
;!                             _pwmOff
;!                            _setMode
;!                            _workCtr
;! ---------------------------------------------------------------------------------
;! (1) _workCtr                                              2     2      0     873
;!                                             13 BANK0      2     2      0
;!                             ___wmul
;!                       _checkJiecuAD
;!                             _pwmOff
;!                              _pwmOn
;! ---------------------------------------------------------------------------------
;! (2) _pwmOn                                                0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _pwmOff                                               0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _checkJiecuAD                                         0     0      0     675
;!                         _ADC_Sample
;! ---------------------------------------------------------------------------------
;! (2) ___wmul                                               6     2      4     198
;!                                              2 COMMON     6     2      4
;! ---------------------------------------------------------------------------------
;! (1) _setMode                                              9     4      5     536
;!                                              2 COMMON     5     0      5
;!                                              0 BANK0      4     4      0
;! ---------------------------------------------------------------------------------
;! (1) _ledCtr                                               0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _keyCtr                                               1     1      0      67
;!                                              3 COMMON     1     1      0
;!                            _keyRead
;! ---------------------------------------------------------------------------------
;! (2) _keyRead                                              1     1      0      22
;!                                              2 COMMON     1     1      0
;! ---------------------------------------------------------------------------------
;! (1) _chrgCtr                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _checkBatAD                                           0     0      0     675
;!                         _ADC_Sample
;! ---------------------------------------------------------------------------------
;! (3) _ADC_Sample                                          18    17      1     675
;!                                              2 COMMON     5     4      1
;!                                              0 BANK0     13    13      0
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
;! (4) _Isr_Timer                                            2     2      0       0
;!                                              0 COMMON     2     2      0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 4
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
;!   _chrgCtr
;!   _keyCtr
;!     _keyRead
;!   _ledCtr
;!   _pwmOff
;!   _setMode
;!   _workCtr
;!     ___wmul
;!     _checkJiecuAD
;!       _ADC_Sample
;!     _pwmOff
;!     _pwmOn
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
;!BANK0               50     11      36       4       67.5%
;!BITBANK0            50      0       0       3        0.0%
;!SFR0                 0      0       0       1        0.0%
;!BITSFR0              0      0       0       1        0.0%
;!COMMON               E      8       B       1       78.6%
;!BITCOMMON            E      0       1       0        7.1%
;!CODE                 0      0       0       0        0.0%
;!DATA                 0      0      41       9        0.0%
;!ABS                  0      0      41       8        0.0%
;!NULL                 0      0       0       0        0.0%
;!STACK                0      0       0       2        0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 797 in file "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  basePwmTime     2   15[BANK0 ] unsigned int 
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
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_Init_System
;;		_Sleep_Mode
;;		_checkBatAD
;;		_chrgCtr
;;		_keyCtr
;;		_ledCtr
;;		_pwmOff
;;		_setMode
;;		_workCtr
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext,global,class=CODE,delta=2,split=1,group=0
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	797
global __pmaintext
__pmaintext:	;psect for function _main
psect	maintext
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	797
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
;incstack = 0
	opt	stack 4
; Regs used in _main: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	800
	
l3342:	
;main.c: 800: Init_System();
	fcall	_Init_System
	line	801
	
l3344:	
;main.c: 801: beepTime = 50;
	movlw	low(032h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_beepTime)
	line	802
	
l3346:	
;main.c: 802: firstShowCount = 200;
	movlw	0C8h
	movwf	(_firstShowCount)
	clrf	(_firstShowCount+1)
	line	806
	
l3348:	
;main.c: 804: {
;main.c: 806: if(count100us)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_count100us)),w
	btfsc	status,2
	goto	u1721
	goto	u1720
u1721:
	goto	l3366
u1720:
	line	808
	
l3350:	
;main.c: 807: {
;main.c: 808: count100us = 0;
	clrf	(_count100us)
	line	809
	
l3352:	
;main.c: 809: if(dlStep > 0)
	movf	((_dlStep)),w
	btfsc	status,2
	goto	u1731
	goto	u1730
u1731:
	goto	l3360
u1730:
	line	811
	
l3354:	
;main.c: 810: {
;main.c: 811: zqMaxTime = modeParams[0][0];
	movlw	low((_modeParams-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(_zqMaxTime)
	fcall	stringdir
	movwf	(_zqMaxTime+1)
	line	812
;main.c: 812: halfTime = modeParams[0][1];
	movlw	low((((_modeParams+02h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(_halfTime)
	fcall	stringdir
	movwf	(_halfTime+1)
	line	813
;main.c: 813: unsigned int basePwmTime = modeParams[0][2];
	movlw	low((((_modeParams+04h)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(main@basePwmTime)
	fcall	stringdir
	movwf	(main@basePwmTime+1)
	line	814
	
l3356:	
;main.c: 814: pwmTime = basePwmTime;
	movf	(main@basePwmTime+1),w
	movwf	(_pwmTime+1)
	movf	(main@basePwmTime),w
	movwf	(_pwmTime)
	line	815
	
l3358:	
;main.c: 815: setMode(zqMaxTime, halfTime, pwmTime);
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
	line	816
;main.c: 816: }
	goto	l3366
	line	819
	
l3360:	
;main.c: 817: else
;main.c: 818: {
;main.c: 819: pwmOff();
	fcall	_pwmOff
	line	820
	
l3362:	
;main.c: 820: RB3 = 0;
	bcf	(51/8),(51)&7	;volatile
	line	821
	
l3364:	
;main.c: 821: RB4 = 0;
	bcf	(52/8),(52)&7	;volatile
	line	824
	
l3366:	
;main.c: 822: }
;main.c: 823: }
;main.c: 824: if(B_MainLoop)
	btfss	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	goto	u1741
	goto	u1740
u1741:
	goto	l3348
u1740:
	line	826
	
l3368:	
;main.c: 825: {
;main.c: 826: B_MainLoop = 0;
	bcf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	line	827
# 827 "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
clrwdt ;# 
psect	maintext
	line	828
	
l3370:	
;main.c: 828: if(chrgFlag == 0)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u1751
	goto	u1750
u1751:
	goto	l1106
u1750:
	line	829
	
l3372:	
;main.c: 829: keyCtr();
	fcall	_keyCtr
	
l1106:	
	line	830
;main.c: 830: workCtr();
	fcall	_workCtr
	line	831
;main.c: 831: chrgCtr();
	fcall	_chrgCtr
	line	832
	
l3374:	
;main.c: 832: if(firstShowCount == 0)
	movf	((_firstShowCount)),w
iorwf	((_firstShowCount+1)),w
	btfss	status,2
	goto	u1761
	goto	u1760
u1761:
	goto	l3378
u1760:
	line	834
	
l3376:	
;main.c: 833: {
;main.c: 834: ledCtr();
	fcall	_ledCtr
	line	836
	
l3378:	
;main.c: 835: }
;main.c: 836: if(PORTB & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	btfss	(6),(4)&7	;volatile
	goto	u1771
	goto	u1770
u1771:
	goto	l3382
u1770:
	line	838
	
l3380:	
;main.c: 837: {
;main.c: 838: checkBatAD();
	fcall	_checkBatAD
	line	840
	
l3382:	
;main.c: 839: }
;main.c: 840: if(dlStep == 0 && keyCount == 0 && chrgFlag == 0 && firstShowCount == 0)
	movf	((_dlStep)),w
	btfss	status,2
	goto	u1781
	goto	u1780
u1781:
	goto	l3396
u1780:
	
l3384:	
	movf	((_keyCount)),w
	btfss	status,2
	goto	u1791
	goto	u1790
u1791:
	goto	l3396
u1790:
	
l3386:	
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u1801
	goto	u1800
u1801:
	goto	l3396
u1800:
	
l3388:	
	movf	((_firstShowCount)),w
iorwf	((_firstShowCount+1)),w
	btfss	status,2
	goto	u1811
	goto	u1810
u1811:
	goto	l3396
u1810:
	line	843
	
l3390:	
;main.c: 841: {
;main.c: 843: if(++sleepTime > 250)
	incf	(_sleepTime),f
	skipnz
	incf	(_sleepTime+1),f
	movlw	0
	subwf	((_sleepTime+1)),w
	movlw	0FBh
	skipnz
	subwf	((_sleepTime)),w
	skipc
	goto	u1821
	goto	u1820
u1821:
	goto	l1105
u1820:
	line	845
	
l3392:	
;main.c: 844: {
;main.c: 845: sleepTime = 0;
	clrf	(_sleepTime)
	clrf	(_sleepTime+1)
	line	846
	
l3394:	
;main.c: 846: Sleep_Mode();
	fcall	_Sleep_Mode
	goto	l3348
	line	851
	
l3396:	
;main.c: 849: else
;main.c: 850: {
;main.c: 851: sleepTime = 0;
	clrf	(_sleepTime)
	clrf	(_sleepTime+1)
	goto	l3348
	line	855
	
l1105:	
	goto	l3348
	global	start
	ljmp	start
	opt stack 0
	line	857
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_workCtr

;; *************** function _workCtr *****************
;; Defined at:
;;		line 637 in file "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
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
;;      Temps:          0       2       0       0
;;      Totals:         0       2       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		___wmul
;;		_checkJiecuAD
;;		_pwmOff
;;		_pwmOn
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1,local,class=CODE,delta=2,merge=1,group=0
	line	637
global __ptext1
__ptext1:	;psect for function _workCtr
psect	text1
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	637
	global	__size_of_workCtr
	__size_of_workCtr	equ	__end_of_workCtr-_workCtr
	
_workCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _workCtr: [wreg+status,2+status,0+pclath+cstack]
	line	639
	
l3308:	
;main.c: 639: if(beepTime > 0)
	movf	((_beepTime)),w
	btfsc	status,2
	goto	u1651
	goto	u1650
u1651:
	goto	l1053
u1650:
	line	641
	
l3310:	
;main.c: 640: {
;main.c: 641: beepTime--;
	decf	(_beepTime),f
	line	642
;main.c: 642: }
	goto	l3312
	line	643
	
l1053:	
	line	645
;main.c: 643: else
;main.c: 644: {
;main.c: 645: PORTA &= 0xF7;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(134)^080h+(3/8),(3)&7	;volatile
	line	647
	
l3312:	
;main.c: 646: }
;main.c: 647: if(firstShowCount > 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_firstShowCount)),w
iorwf	((_firstShowCount+1)),w
	btfsc	status,2
	goto	u1661
	goto	u1660
u1661:
	goto	l3322
u1660:
	line	649
	
l3314:	
;main.c: 648: {
;main.c: 649: firstShowCount--;
	movlw	01h
	subwf	(_firstShowCount),f
	movlw	0
	skipc
	decf	(_firstShowCount+1),f
	subwf	(_firstShowCount+1),f
	line	650
	
l3316:	
;main.c: 650: PORTA &= 0x08;
	movlw	low(08h)
	bsf	status, 5	;RP0=1, select bank1
	andwf	(134)^080h,f	;volatile
	line	651
	
l3318:	
;main.c: 651: PORTB = 0x00;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(6)	;volatile
	line	652
	
l3320:	
;main.c: 652: PORTC = 0x00;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(262)^0100h	;volatile
	line	655
	
l3322:	
;main.c: 653: }
;main.c: 655: if(dlStep > 0)
	movf	((_dlStep)),w
	btfsc	status,2
	goto	u1671
	goto	u1670
u1671:
	goto	l3330
u1670:
	line	657
	
l3324:	
;main.c: 656: {
;main.c: 657: checkJiecuAD();
	fcall	_checkJiecuAD
	line	658
;main.c: 658: if(hotData > 550 + (dlStep*60))
	movf	(_dlStep),w
	movwf	(___wmul@multiplier)
	clrf	(___wmul@multiplier+1)
	movlw	03Ch
	movwf	(___wmul@multiplicand)
	clrf	(___wmul@multiplicand+1)
	fcall	___wmul
	movf	(0+(?___wmul)),w
	addlw	low(0226h)
	movwf	(??_workCtr+0)+0
	movf	(1+(?___wmul)),w
	skipnc
	addlw	1
	addlw	high(0226h)
	movwf	1+(??_workCtr+0)+0
	movf	(_hotData+1),w
	subwf	1+(??_workCtr+0)+0,w
	skipz
	goto	u1685
	movf	(_hotData),w
	subwf	0+(??_workCtr+0)+0,w
u1685:
	skipnc
	goto	u1681
	goto	u1680
u1681:
	goto	l3328
u1680:
	line	660
	
l3326:	
;main.c: 659: {
;main.c: 660: pwmOff();
	fcall	_pwmOff
	line	661
;main.c: 661: }
	goto	l3330
	line	664
	
l3328:	
;main.c: 662: else
;main.c: 663: {
;main.c: 664: pwmOn();
	fcall	_pwmOn
	line	669
	
l3330:	
;main.c: 665: }
;main.c: 666: }
;main.c: 669: if(count1s == 0)
	bcf	status, 6	;RP1=0, select bank0
	movf	((_count1s)),w
	btfss	status,2
	goto	u1691
	goto	u1690
u1691:
	goto	l1063
u1690:
	line	671
	
l3332:	
;main.c: 670: {
;main.c: 671: if(dlStep)
	movf	((_dlStep)),w
	btfsc	status,2
	goto	u1701
	goto	u1700
u1701:
	goto	l3340
u1700:
	line	673
	
l3334:	
;main.c: 672: {
;main.c: 673: if(++count900s >= 600)
	incf	(_count900s),f
	skipnz
	incf	(_count900s+1),f
	movlw	02h
	subwf	((_count900s+1)),w
	movlw	058h
	skipnz
	subwf	((_count900s)),w
	skipc
	goto	u1711
	goto	u1710
u1711:
	goto	l1063
u1710:
	line	675
	
l3336:	
;main.c: 674: {
;main.c: 675: count900s = 0;
	clrf	(_count900s)
	clrf	(_count900s+1)
	line	676
;main.c: 676: dlStep = 0;
	clrf	(_dlStep)
	line	677
	
l3338:	
;main.c: 677: beepTime = 50;
	movlw	low(032h)
	movwf	(_beepTime)
	goto	l1063
	line	682
	
l3340:	
;main.c: 680: else
;main.c: 681: {
;main.c: 682: count900s = 0;
	clrf	(_count900s)
	clrf	(_count900s+1)
	line	686
	
l1063:	
	return
	opt stack 0
GLOBAL	__end_of_workCtr
	__end_of_workCtr:
	signat	_workCtr,89
	global	_pwmOn

;; *************** function _pwmOn *****************
;; Defined at:
;;		line 443 in file "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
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
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text2,local,class=CODE,delta=2,merge=1,group=0
	line	443
global __ptext2
__ptext2:	;psect for function _pwmOn
psect	text2
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	443
	global	__size_of_pwmOn
	__size_of_pwmOn	equ	__end_of_pwmOn-_pwmOn
	
_pwmOn:	
;incstack = 0
	opt	stack 5
; Regs used in _pwmOn: [wreg+status,2+status,0]
	line	445
	
l2908:	
;main.c: 445: if(chrgPWMFlag)
	movf	((_chrgPWMFlag)),w
	btfsc	status,2
	goto	u951
	goto	u950
u951:
	goto	l996
u950:
	goto	l997
	line	448
	
l996:	
	line	449
;main.c: 448: }
;main.c: 449: chrgPWMFlag = 1;
	clrf	(_chrgPWMFlag)
	incf	(_chrgPWMFlag),f
	line	450
	
l2912:	
;main.c: 450: PWMTH = 0x00;
	clrf	(24)	;volatile
	line	451
	
l2914:	
;main.c: 451: PWMT4L = 133;
	movlw	low(085h)
	movwf	(28)	;volatile
	line	452
	
l2916:	
;main.c: 452: PWMD4L = 100;
	movlw	low(064h)
	movwf	(27)	;volatile
	line	453
	
l2918:	
;main.c: 453: PWMCON1 = 0xC0;
	movlw	low(0C0h)
	movwf	(22)	;volatile
	line	454
	
l2920:	
;main.c: 454: PWMCON2 = 0x00;
	clrf	(29)	;volatile
	line	455
	
l2922:	
;main.c: 455: PWMCON0 |= 0x70;
	movlw	low(070h)
	iorwf	(21),f	;volatile
	line	456
	
l997:	
	return
	opt stack 0
GLOBAL	__end_of_pwmOn
	__end_of_pwmOn:
	signat	_pwmOn,89
	global	_pwmOff

;; *************** function _pwmOff *****************
;; Defined at:
;;		line 458 in file "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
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
;;		_workCtr
;;		_main
;; This function uses a non-reentrant model
;;
psect	text3,local,class=CODE,delta=2,merge=1,group=0
	line	458
global __ptext3
__ptext3:	;psect for function _pwmOff
psect	text3
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	458
	global	__size_of_pwmOff
	__size_of_pwmOff	equ	__end_of_pwmOff-_pwmOff
	
_pwmOff:	
;incstack = 0
	opt	stack 5
; Regs used in _pwmOff: [status,2]
	line	460
	
l2924:	
;main.c: 460: PWMD4L = 0;
	clrf	(27)	;volatile
	line	461
	
l2926:	
;main.c: 461: PWMCON0 &= 0xEF;
	bcf	(21)+(4/8),(4)&7	;volatile
	line	462
	
l2928:	
;main.c: 462: PORTA &= 0xEF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(134)^080h+(4/8),(4)&7	;volatile
	line	463
;main.c: 463: chrgPWMFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgPWMFlag)
	line	464
	
l1000:	
	return
	opt stack 0
GLOBAL	__end_of_pwmOff
	__end_of_pwmOff:
	signat	_pwmOff,89
	global	_checkJiecuAD

;; *************** function _checkJiecuAD *****************
;; Defined at:
;;		line 429 in file "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 100/0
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
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text4,local,class=CODE,delta=2,merge=1,group=0
	line	429
global __ptext4
__ptext4:	;psect for function _checkJiecuAD
psect	text4
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	429
	global	__size_of_checkJiecuAD
	__size_of_checkJiecuAD	equ	__end_of_checkJiecuAD-_checkJiecuAD
	
_checkJiecuAD:	
;incstack = 0
	opt	stack 4
; Regs used in _checkJiecuAD: [wreg+status,2+status,0+pclath+cstack]
	line	431
	
l2902:	
;main.c: 431: test_adc = ADC_Sample(15, 5);
	movlw	low(05h)
	movwf	(ADC_Sample@adldo)
	movlw	low(0Fh)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	432
	
l2904:	
;main.c: 432: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u941
	goto	u940
u941:
	goto	l993
u940:
	line	434
	
l2906:	
;main.c: 433: {
;main.c: 434: hotData = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_hotData+1)
	movf	(_adresult),w	;volatile
	movwf	(_hotData)
	line	438
	
l993:	
	return
	opt stack 0
GLOBAL	__end_of_checkJiecuAD
	__end_of_checkJiecuAD:
	signat	_checkJiecuAD,89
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
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text5,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul16.c"
	line	15
global __ptext5
__ptext5:	;psect for function ___wmul
psect	text5
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul16.c"
	line	15
	global	__size_of___wmul
	__size_of___wmul	equ	__end_of___wmul-___wmul
	
___wmul:	
;incstack = 0
	opt	stack 5
; Regs used in ___wmul: [wreg+status,2+status,0]
	line	43
	
l2970:	
	clrf	(___wmul@product)
	clrf	(___wmul@product+1)
	line	45
	
l2972:	
	btfss	(___wmul@multiplier),(0)&7
	goto	u1011
	goto	u1010
u1011:
	goto	l2976
u1010:
	line	46
	
l2974:	
	movf	(___wmul@multiplicand),w
	addwf	(___wmul@product),f
	skipnc
	incf	(___wmul@product+1),f
	movf	(___wmul@multiplicand+1),w
	addwf	(___wmul@product+1),f
	line	47
	
l2976:	
	clrc
	rlf	(___wmul@multiplicand),f
	rlf	(___wmul@multiplicand+1),f
	line	48
	
l2978:	
	clrc
	rrf	(___wmul@multiplier+1),f
	rrf	(___wmul@multiplier),f
	line	49
	
l2980:	
	movf	((___wmul@multiplier)),w
iorwf	((___wmul@multiplier+1)),w
	btfss	status,2
	goto	u1021
	goto	u1020
u1021:
	goto	l2972
u1020:
	line	52
	
l2982:	
	movf	(___wmul@product+1),w
	movwf	(?___wmul+1)
	movf	(___wmul@product),w
	movwf	(?___wmul)
	line	53
	
l1958:	
	return
	opt stack 0
GLOBAL	__end_of___wmul
	__end_of___wmul:
	signat	___wmul,8314
	global	_setMode

;; *************** function _setMode *****************
;; Defined at:
;;		line 540 in file "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
;; Parameters:    Size  Location     Type
;;  zqMaxTime       2    2[COMMON] unsigned int 
;;  halfTime        2    4[COMMON] unsigned int 
;;  pwmTime         1    6[COMMON] unsigned char 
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
;;      Params:         5       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          0       4       0       0
;;      Totals:         5       4       0       0
;;Total ram usage:        9 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text6,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	540
global __ptext6
__ptext6:	;psect for function _setMode
psect	text6
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	540
	global	__size_of_setMode
	__size_of_setMode	equ	__end_of_setMode-_setMode
	
_setMode:	
;incstack = 0
	opt	stack 6
; Regs used in _setMode: [wreg+status,2+status,0]
	line	543
	
l3276:	
;main.c: 543: if(zqTime < pwmTime)
	movf	(setMode@pwmTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	movf	1+(??_setMode+0)+0,w
	subwf	(_zqTime+1),w
	skipz
	goto	u1575
	movf	0+(??_setMode+0)+0,w
	subwf	(_zqTime),w
u1575:
	skipnc
	goto	u1571
	goto	u1570
u1571:
	goto	l3280
u1570:
	line	546
	
l3278:	
;main.c: 544: {
;main.c: 546: RB3 = 0;
	bcf	(51/8),(51)&7	;volatile
	line	547
;main.c: 547: RB4 = 0;
	bcf	(52/8),(52)&7	;volatile
	line	548
;main.c: 548: }
	goto	l3304
	line	549
	
l3280:	
;main.c: 549: else if(zqTime == pwmTime)
	movf	(setMode@pwmTime),w
	movwf	(??_setMode+0)+0
	clrf	(??_setMode+0)+0+1
	movf	(_zqTime+1),w
	xorwf	1+(??_setMode+0)+0,w
	skipz
	goto	u1585
	movf	(_zqTime),w
	xorwf	0+(??_setMode+0)+0,w
u1585:

	skipz
	goto	u1581
	goto	u1580
u1581:
	goto	l3284
u1580:
	line	552
	
l3282:	
;main.c: 550: {
;main.c: 552: RB3 = 1;
	bsf	(51/8),(51)&7	;volatile
	line	553
;main.c: 553: RB4 = 0;
	bcf	(52/8),(52)&7	;volatile
	line	554
;main.c: 554: }
	goto	l3304
	line	555
	
l3284:	
;main.c: 555: else if(zqTime == (pwmTime+1))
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
	goto	u1595
	movf	(_zqTime),w
	xorwf	0+(??_setMode+0)+0,w
u1595:

	skipz
	goto	u1591
	goto	u1590
u1591:
	goto	l3288
u1590:
	line	557
	
l3286:	
;main.c: 556: {
;main.c: 557: RB3 = 0;
	bcf	(51/8),(51)&7	;volatile
	line	558
;main.c: 558: RB4 = 1;
	bsf	(52/8),(52)&7	;volatile
	line	559
;main.c: 559: }
	goto	l3304
	line	560
	
l3288:	
;main.c: 560: else if(zqTime < halfTime)
	movf	(setMode@halfTime+1),w
	subwf	(_zqTime+1),w
	skipz
	goto	u1605
	movf	(setMode@halfTime),w
	subwf	(_zqTime),w
u1605:
	skipnc
	goto	u1601
	goto	u1600
u1601:
	goto	l3292
u1600:
	goto	l3278
	line	565
	
l3292:	
;main.c: 565: else if(zqTime < halfTime+pwmTime)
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
	goto	u1615
	movf	0+(??_setMode+0)+0,w
	subwf	(_zqTime),w
u1615:
	skipnc
	goto	u1611
	goto	u1610
u1611:
	goto	l3296
u1610:
	goto	l3278
	line	571
	
l3296:	
;main.c: 571: else if(zqTime == (halfTime + pwmTime))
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
	goto	u1625
	movf	(_zqTime),w
	xorwf	0+(??_setMode+0)+0,w
u1625:

	skipz
	goto	u1621
	goto	u1620
u1621:
	goto	l3300
u1620:
	goto	l3286
	line	577
	
l3300:	
;main.c: 577: else if(zqTime == (halfTime + (pwmTime + 1)))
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
	goto	u1635
	movf	(_zqTime),w
	xorwf	0+(??_setMode+2)+0,w
u1635:

	skipz
	goto	u1631
	goto	u1630
u1631:
	goto	l3278
u1630:
	goto	l3282
	line	588
	
l3304:	
;main.c: 586: }
;main.c: 588: if(++zqTime >= zqMaxTime)
	incf	(_zqTime),f
	skipnz
	incf	(_zqTime+1),f
	movf	(setMode@zqMaxTime+1),w
	subwf	((_zqTime+1)),w
	skipz
	goto	u1645
	movf	(setMode@zqMaxTime),w
	subwf	((_zqTime)),w
u1645:
	skipc
	goto	u1641
	goto	u1640
u1641:
	goto	l1039
u1640:
	line	590
	
l3306:	
;main.c: 591: xdTime++;
	clrf	(_zqTime)
	clrf	(_zqTime+1)
	line	593
	
l1039:	
	return
	opt stack 0
GLOBAL	__end_of_setMode
	__end_of_setMode:
	signat	_setMode,12409
	global	_ledCtr

;; *************** function _ledCtr *****************
;; Defined at:
;;		line 595 in file "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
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
;; Hardware stack levels required when called:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text7,local,class=CODE,delta=2,merge=1,group=0
	line	595
global __ptext7
__ptext7:	;psect for function _ledCtr
psect	text7
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	595
	global	__size_of_ledCtr
	__size_of_ledCtr	equ	__end_of_ledCtr-_ledCtr
	
_ledCtr:	
;incstack = 0
	opt	stack 6
; Regs used in _ledCtr: [wreg+status,2+status,0]
	line	597
	
l3126:	
;main.c: 597: if(ledStep >= 3)
	movlw	low(03h)
	subwf	(_ledStep),w
	skipc
	goto	u1251
	goto	u1250
u1251:
	goto	l1042
u1250:
	line	599
	
l3128:	
;main.c: 598: {
;main.c: 599: RC1 = 0;
	bsf	status, 6	;RP1=1, select bank2
	bcf	(2097/8)^0100h,(2097)&7	;volatile
	line	600
;main.c: 600: }
	goto	l3130
	line	601
	
l1042:	
	line	603
;main.c: 601: else
;main.c: 602: {
;main.c: 603: RC1 = 1;
	bsf	status, 6	;RP1=1, select bank2
	bsf	(2097/8)^0100h,(2097)&7	;volatile
	line	605
	
l3130:	
;main.c: 604: }
;main.c: 605: if(ledStep >= 2)
	movlw	low(02h)
	subwf	(_ledStep),w
	skipc
	goto	u1261
	goto	u1260
u1261:
	goto	l1044
u1260:
	line	607
	
l3132:	
;main.c: 606: {
;main.c: 607: RA0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bcf	(1072/8)^080h,(1072)&7	;volatile
	line	608
;main.c: 608: }
	goto	l3134
	line	609
	
l1044:	
	line	611
;main.c: 609: else
;main.c: 610: {
;main.c: 611: RA0 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bsf	(1072/8)^080h,(1072)&7	;volatile
	line	613
	
l3134:	
;main.c: 612: }
;main.c: 613: if(ledStep >= 1)
	movf	((_ledStep)),w
	btfsc	status,2
	goto	u1271
	goto	u1270
u1271:
	goto	l1046
u1270:
	line	615
	
l3136:	
;main.c: 614: {
;main.c: 615: RA1 = 0;
	bcf	(1073/8)^080h,(1073)&7	;volatile
	line	616
;main.c: 616: }
	goto	l3138
	line	617
	
l1046:	
	line	619
;main.c: 617: else
;main.c: 618: {
;main.c: 619: RA1 = 1;
	bsf	(1073/8)^080h,(1073)&7	;volatile
	line	622
	
l3138:	
;main.c: 620: }
;main.c: 622: if(dlStep > 0)
	movf	((_dlStep)),w
	btfsc	status,2
	goto	u1281
	goto	u1280
u1281:
	goto	l1048
u1280:
	line	624
	
l3140:	
;main.c: 623: {
;main.c: 624: RB6 = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(54/8),(54)&7	;volatile
	line	625
;main.c: 625: RA2 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1074/8)^080h,(1074)&7	;volatile
	line	626
;main.c: 626: RA7 = 0;
	bcf	(1079/8)^080h,(1079)&7	;volatile
	line	627
;main.c: 627: }
	goto	l1050
	line	628
	
l1048:	
	line	630
;main.c: 628: else
;main.c: 629: {
;main.c: 630: RB6 = 1;
	bcf	status, 5	;RP0=0, select bank0
	bsf	(54/8),(54)&7	;volatile
	line	631
;main.c: 631: RA2 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1074/8)^080h,(1074)&7	;volatile
	line	632
;main.c: 632: RA7 = 1;
	bsf	(1079/8)^080h,(1079)&7	;volatile
	line	634
	
l1050:	
	return
	opt stack 0
GLOBAL	__end_of_ledCtr
	__end_of_ledCtr:
	signat	_ledCtr,89
	global	_keyCtr

;; *************** function _keyCtr *****************
;; Defined at:
;;		line 768 in file "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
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
;;		_keyRead
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text8,local,class=CODE,delta=2,merge=1,group=0
	line	768
global __ptext8
__ptext8:	;psect for function _keyCtr
psect	text8
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	768
	global	__size_of_keyCtr
	__size_of_keyCtr	equ	__end_of_keyCtr-_keyCtr
	
_keyCtr:	
;incstack = 0
	opt	stack 5
; Regs used in _keyCtr: [wreg+status,2+status,0+pclath+cstack]
	line	770
	
l3176:	
;main.c: 770: char kclick = keyRead(0x20 & (~PORTA));
	bsf	status, 5	;RP0=1, select bank1
	comf	(134)^080h,w	;volatile
	andlw	020h
	fcall	_keyRead
	movwf	(keyCtr@kclick)
	line	771
	
l3178:	
;main.c: 771: if(kclick == 2)
		movlw	2
	xorwf	((keyCtr@kclick)),w
	btfss	status,2
	goto	u1361
	goto	u1360
u1361:
	goto	l3186
u1360:
	line	773
	
l3180:	
;main.c: 772: {
;main.c: 773: beepTime = 50;
	movlw	low(032h)
	movwf	(_beepTime)
	line	774
	
l3182:	
;main.c: 774: if(dlStep > 0)
	movf	((_dlStep)),w
	btfsc	status,2
	goto	u1371
	goto	u1370
u1371:
	goto	l1091
u1370:
	line	776
	
l3184:	
;main.c: 775: {
;main.c: 776: dlStep = 0;
	clrf	(_dlStep)
	line	777
;main.c: 777: }
	goto	l1096
	line	778
	
l1091:	
	line	780
;main.c: 778: else
;main.c: 779: {
;main.c: 780: dlStep = 1;
	clrf	(_dlStep)
	incf	(_dlStep),f
	goto	l1096
	line	783
	
l3186:	
;main.c: 783: else if(kclick == 1 && dlStep > 0)
		decf	((keyCtr@kclick)),w
	btfss	status,2
	goto	u1381
	goto	u1380
u1381:
	goto	l1096
u1380:
	
l3188:	
	movf	((_dlStep)),w
	btfsc	status,2
	goto	u1391
	goto	u1390
u1391:
	goto	l1096
u1390:
	line	785
	
l3190:	
;main.c: 784: {
;main.c: 785: beepTime = 50;
	movlw	low(032h)
	movwf	(_beepTime)
	line	786
	
l3192:	
;main.c: 786: if(++dlStep > 10)
	movlw	low(0Bh)
	incf	(_dlStep),f
	subwf	((_dlStep)),w
	skipc
	goto	u1401
	goto	u1400
u1401:
	goto	l1096
u1400:
	goto	l1091
	line	792
	
l1096:	
	return
	opt stack 0
GLOBAL	__end_of_keyCtr
	__end_of_keyCtr:
	signat	_keyCtr,89
	global	_keyRead

;; *************** function _keyRead *****************
;; Defined at:
;;		line 689 in file "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
;; Parameters:    Size  Location     Type
;;  keyStatus       1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  keyStatus       1    2[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/100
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
psect	text9,local,class=CODE,delta=2,merge=1,group=0
	line	689
global __ptext9
__ptext9:	;psect for function _keyRead
psect	text9
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	689
	global	__size_of_keyRead
	__size_of_keyRead	equ	__end_of_keyRead-_keyRead
	
_keyRead:	
;incstack = 0
	opt	stack 5
; Regs used in _keyRead: [wreg+status,2+status,0]
;keyRead@keyStatus stored from wreg
	movwf	(keyRead@keyStatus)
	line	691
	
l2930:	
;main.c: 691: if(keyStatus)
	movf	((keyRead@keyStatus)),w
	btfsc	status,2
	goto	u961
	goto	u960
u961:
	goto	l2946
u960:
	line	693
	
l2932:	
;main.c: 692: {
;main.c: 693: keyCount++;
	bcf	status, 5	;RP0=0, select bank0
	incf	(_keyCount),f
	line	694
	
l2934:	
;main.c: 694: if(keyCount >= 120)
	movlw	low(078h)
	subwf	(_keyCount),w
	skipc
	goto	u971
	goto	u970
u971:
	goto	l2950
u970:
	line	696
	
l2936:	
;main.c: 695: {
;main.c: 696: keyCount = 120;
	movlw	low(078h)
	movwf	(_keyCount)
	line	697
	
l2938:	
;main.c: 697: if(longPressFlag == 0)
	movf	((_longPressFlag)),w
	btfss	status,2
	goto	u981
	goto	u980
u981:
	goto	l2950
u980:
	line	699
	
l2940:	
;main.c: 698: {
;main.c: 699: longPressFlag = 1;
	clrf	(_longPressFlag)
	incf	(_longPressFlag),f
	line	700
	
l2942:	
;main.c: 700: return 2;
	movlw	low(02h)
	goto	l1069
	line	706
	
l2946:	
;main.c: 704: else
;main.c: 705: {
;main.c: 706: if(keyCount >= 120)
	movlw	low(078h)
	bcf	status, 5	;RP0=0, select bank0
	subwf	(_keyCount),w
	skipc
	goto	u991
	goto	u990
u991:
	goto	l2956
u990:
	line	708
	
l2948:	
;main.c: 707: {
;main.c: 708: keyCount = 0;
	clrf	(_keyCount)
	line	709
;main.c: 709: longPressFlag = 0;
	clrf	(_longPressFlag)
	line	710
	
l2950:	
;main.c: 710: return 0;
	movlw	low(0)
	goto	l1069
	line	712
	
l2956:	
;main.c: 712: else if(keyCount >= 5)
	movlw	low(05h)
	subwf	(_keyCount),w
	skipc
	goto	u1001
	goto	u1000
u1001:
	goto	l2948
u1000:
	line	714
	
l2958:	
;main.c: 713: {
;main.c: 714: keyCount = 0;
	clrf	(_keyCount)
	line	715
	
l2960:	
;main.c: 715: return 1;
	movlw	low(01h)
	line	721
	
l1069:	
	return
	opt stack 0
GLOBAL	__end_of_keyRead
	__end_of_keyRead:
	signat	_keyRead,4217
	global	_chrgCtr

;; *************** function _chrgCtr *****************
;; Defined at:
;;		line 467 in file "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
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
	line	467
global __ptext10
__ptext10:	;psect for function _chrgCtr
psect	text10
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	467
	global	__size_of_chrgCtr
	__size_of_chrgCtr	equ	__end_of_chrgCtr-_chrgCtr
	
_chrgCtr:	
;incstack = 0
	opt	stack 6
; Regs used in _chrgCtr: [wreg+status,2+status,0]
	line	469
	
l3044:	
;main.c: 469: if(0x04 & PORTB)
	btfss	(6),(2)&7	;volatile
	goto	u1061
	goto	u1060
u1061:
	goto	l3070
u1060:
	line	472
	
l3046:	
;main.c: 470: {
;main.c: 472: chrgFlag = 1;
	clrf	(_chrgFlag)
	incf	(_chrgFlag),f
	line	473
	
l3048:	
;main.c: 473: dlStep = 0;
	clrf	(_dlStep)
	line	474
;main.c: 475: lowBatFlag = 0;
	clrf	(_lowBatTime)
	line	476
	
l3050:	
;main.c: 476: if(0x20 & PORTB)
	btfss	(6),(5)&7	;volatile
	goto	u1071
	goto	u1070
u1071:
	goto	l3058
u1070:
	line	478
	
l3052:	
;main.c: 477: {
;main.c: 478: if(++chrgWaitTime > 200)
	movlw	low(0C9h)
	incf	(_chrgWaitTime),f
	subwf	((_chrgWaitTime)),w
	skipc
	goto	u1081
	goto	u1080
u1081:
	goto	l3060
u1080:
	line	480
	
l3054:	
;main.c: 479: {
;main.c: 480: chrgWaitTime = 0;
	clrf	(_chrgWaitTime)
	line	481
	
l3056:	
;main.c: 481: chrgFullFlag = 1;
	clrf	(_chrgFullFlag)
	incf	(_chrgFullFlag),f
	goto	l3060
	line	486
	
l3058:	
;main.c: 484: else
;main.c: 485: {
;main.c: 486: chrgWaitTime = 0;
	clrf	(_chrgWaitTime)
	line	488
	
l3060:	
;main.c: 487: }
;main.c: 488: if(chrgFullFlag)
	movf	((_chrgFullFlag)),w
	btfsc	status,2
	goto	u1091
	goto	u1090
u1091:
	goto	l3064
u1090:
	line	490
	
l3062:	
;main.c: 489: {
;main.c: 490: ledStep = 3;
	movlw	low(03h)
	movwf	(_ledStep)
	line	491
;main.c: 491: }
	goto	l1021
	line	492
	
l3064:	
;main.c: 492: else if(count1s == 0)
	movf	((_count1s)),w
	btfss	status,2
	goto	u1101
	goto	u1100
u1101:
	goto	l1021
u1100:
	line	494
	
l3066:	
;main.c: 493: {
;main.c: 494: if(++ledStep > 3)
	movlw	low(04h)
	incf	(_ledStep),f
	subwf	((_ledStep)),w
	skipc
	goto	u1111
	goto	u1110
u1111:
	goto	l1008
u1110:
	line	496
	
l3068:	
;main.c: 495: {
;main.c: 496: ledStep = 1;
	clrf	(_ledStep)
	incf	(_ledStep),f
	goto	l1021
	line	500
	
l1008:	
;main.c: 497: }
;main.c: 498: }
;main.c: 500: }
	goto	l1021
	line	504
	
l3070:	
;main.c: 501: else
;main.c: 502: {
;main.c: 504: chrgWaitTime = 0;
	clrf	(_chrgWaitTime)
	line	505
;main.c: 505: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	line	506
;main.c: 506: chrgFlag = 0;
	clrf	(_chrgFlag)
	line	507
	
l3072:	
;main.c: 507: if(tempData > 1638)
	movlw	06h
	subwf	(_tempData+1),w
	movlw	067h
	skipnz
	subwf	(_tempData),w
	skipc
	goto	u1121
	goto	u1120
u1121:
	goto	l3076
u1120:
	line	509
	
l3074:	
;main.c: 508: {
;main.c: 509: if(++lowBatTime > 200)
	movlw	low(0C9h)
	incf	(_lowBatTime),f
	subwf	((_lowBatTime)),w
	skipc
	goto	u1131
	goto	u1130
u1131:
	goto	l3080
u1130:
	line	511
	
l3076:	
;main.c: 512: lowBatFlag = 1;
	clrf	(_lowBatTime)
	line	519
	
l3080:	
;main.c: 518: }
;main.c: 519: if(dlStep >= 7)
	movlw	low(07h)
	subwf	(_dlStep),w
	skipc
	goto	u1141
	goto	u1140
u1141:
	goto	l3084
u1140:
	goto	l3062
	line	523
	
l3084:	
;main.c: 523: else if(dlStep >= 4)
	movlw	low(04h)
	subwf	(_dlStep),w
	skipc
	goto	u1151
	goto	u1150
u1151:
	goto	l3088
u1150:
	line	525
	
l3086:	
;main.c: 524: {
;main.c: 525: ledStep = 2;
	movlw	low(02h)
	movwf	(_ledStep)
	line	526
;main.c: 526: }
	goto	l1021
	line	527
	
l3088:	
;main.c: 527: else if(dlStep >= 1)
	movf	((_dlStep)),w
	btfsc	status,2
	goto	u1161
	goto	u1160
u1161:
	goto	l3092
u1160:
	goto	l3068
	line	533
	
l3092:	
;main.c: 531: else
;main.c: 532: {
;main.c: 533: ledStep = 0;
	clrf	(_ledStep)
	line	537
	
l1021:	
	return
	opt stack 0
GLOBAL	__end_of_chrgCtr
	__end_of_chrgCtr:
	signat	_chrgCtr,89
	global	_checkBatAD

;; *************** function _checkBatAD *****************
;; Defined at:
;;		line 416 in file "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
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
	line	416
global __ptext11
__ptext11:	;psect for function _checkBatAD
psect	text11
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	416
	global	__size_of_checkBatAD
	__size_of_checkBatAD	equ	__end_of_checkBatAD-_checkBatAD
	
_checkBatAD:	
;incstack = 0
	opt	stack 5
; Regs used in _checkBatAD: [wreg+status,2+status,0+pclath+cstack]
	line	419
	
l3038:	
;main.c: 419: test_adc = ADC_Sample(31, 0);
	clrf	(ADC_Sample@adldo)
	movlw	low(01Fh)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	420
	
l3040:	
;main.c: 420: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u1051
	goto	u1050
u1051:
	goto	l989
u1050:
	line	422
	
l3042:	
;main.c: 421: {
;main.c: 422: tempData = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_tempData+1)
	movf	(_adresult),w	;volatile
	movwf	(_tempData)
	line	427
	
l989:	
	return
	opt stack 0
GLOBAL	__end_of_checkBatAD
	__end_of_checkBatAD:
	signat	_checkBatAD,89
	global	_ADC_Sample

;; *************** function _ADC_Sample *****************
;; Defined at:
;;		line 323 in file "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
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
;;		On entry : 100/0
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
;;		_checkJiecuAD
;; This function uses a non-reentrant model
;;
psect	text12,local,class=CODE,delta=2,merge=1,group=0
	line	323
global __ptext12
__ptext12:	;psect for function _ADC_Sample
psect	text12
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	323
	global	__size_of_ADC_Sample
	__size_of_ADC_Sample	equ	__end_of_ADC_Sample-_ADC_Sample
	
_ADC_Sample:	
;incstack = 0
	opt	stack 4
; Regs used in _ADC_Sample: [wreg+status,2+status,0]
;ADC_Sample@adch stored from wreg
	bcf	status, 6	;RP1=0, select bank0
	movwf	(ADC_Sample@adch)
	line	325
	
l2804:	
;main.c: 325: volatile unsigned long adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	326
	
l2806:	
;main.c: 326: volatile unsigned int admin = 0, admax = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	327
;main.c: 327: volatile unsigned int ad_temp = 0;
	clrf	(ADC_Sample@ad_temp)	;volatile
	clrf	(ADC_Sample@ad_temp+1)	;volatile
	line	329
	
l2808:	
;main.c: 329: if ((!LDO_EN) && (adldo & 0x04) )
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1202/8)^080h,(1202)&7	;volatile
	goto	u791
	goto	u790
u791:
	goto	l2814
u790:
	
l2810:	
	btfss	(ADC_Sample@adldo),(2)&7
	goto	u801
	goto	u800
u801:
	goto	l2814
u800:
	line	332
	
l2812:	
;main.c: 330: {
;main.c: 332: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	movwf	(150)^080h	;volatile
	line	333
;main.c: 333: _delay((unsigned long)((100)*(8000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	66
movwf	((??_ADC_Sample+0)+0),f
	u1837:
decfsz	(??_ADC_Sample+0)+0,f
	goto	u1837
	nop
opt asmopt_pop

	line	334
;main.c: 334: }
	goto	l2816
	line	336
	
l2814:	
;main.c: 335: else
;main.c: 336: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	movwf	(150)^080h	;volatile
	line	338
	
l2816:	
;main.c: 338: if(adch & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(ADC_Sample@adch),(4)&7
	goto	u811
	goto	u810
u811:
	goto	l2822
u810:
	line	340
	
l2818:	
;main.c: 339: {
;main.c: 340: CHS4 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1206/8)^080h,(1206)&7	;volatile
	line	341
	
l2820:	
;main.c: 341: adch &= 0x0f;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(ADC_Sample@adch),f
	line	343
	
l2822:	
	line	344
	
l2824:	
;main.c: 344: for (i = 0; i < 10; i++)
	clrf	(ADC_Sample@i)
	line	346
	
l2830:	
;main.c: 345: {
;main.c: 346: ADCON0 = (unsigned char)(0X41 | (adch << 2));
	movf	(ADC_Sample@adch),w
	movwf	(??_ADC_Sample+0)+0
	movlw	(02h)-1
u825:
	clrc
	rlf	(??_ADC_Sample+0)+0,f
	addlw	-1
	skipz
	goto	u825
	clrc
	rlf	(??_ADC_Sample+0)+0,w
	iorlw	041h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	347
# 347 "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
nop ;# 
	line	348
# 348 "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
nop ;# 
	line	349
# 349 "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
nop ;# 
	line	350
# 350 "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
nop ;# 
psect	text12
	line	351
	
l2832:	
;main.c: 351: GODONE = 1;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bsf	(1193/8)^080h,(1193)&7	;volatile
	line	353
	
l2834:	
;main.c: 353: unsigned char j = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(ADC_Sample@j)
	line	354
;main.c: 354: while (GODONE)
	goto	l968
	
l969:	
	line	356
;main.c: 355: {
;main.c: 356: _delay((unsigned long)((2)*(8000000/4000000.0)));
		opt asmopt_push
	opt asmopt_off
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	opt asmopt_pop

	line	358
;main.c: 358: if (0 == (--j))
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	decfsz	(ADC_Sample@j),f
	goto	u831
	goto	u830
u831:
	goto	l968
u830:
	line	359
	
l2836:	
;main.c: 359: return 0;
	movlw	low(0)
	goto	l971
	line	360
	
l968:	
	line	354
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1193/8)^080h,(1193)&7	;volatile
	goto	u841
	goto	u840
u841:
	goto	l969
u840:
	line	362
	
l2840:	
;main.c: 360: }
;main.c: 362: ad_temp = (unsigned int)((ADRESH << 4) + (ADRESL >> 4));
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
	
l2842:	
	bsf	status, 5	;RP0=1, select bank1
	swapf	(152)^080h,w	;volatile
	andlw	(0ffh shr 4) & 0ffh
	bcf	status, 5	;RP0=0, select bank0
	addwf	(ADC_Sample@ad_temp),f	;volatile
	skipnc
	incf	(ADC_Sample@ad_temp+1),f	;volatile
	line	364
	
l2844:	
;main.c: 364: if (0 == admax)
	movf	((ADC_Sample@admax)),w	;volatile
iorwf	((ADC_Sample@admax+1)),w	;volatile
	btfss	status,2
	goto	u851
	goto	u850
u851:
	goto	l2848
u850:
	line	366
	
l2846:	
;main.c: 365: {
;main.c: 366: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	line	367
;main.c: 367: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	368
;main.c: 368: }
	goto	l974
	line	369
	
l2848:	
;main.c: 369: else if (ad_temp > admax)
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	subwf	(ADC_Sample@admax+1),w	;volatile
	skipz
	goto	u865
	movf	(ADC_Sample@ad_temp),w	;volatile
	subwf	(ADC_Sample@admax),w	;volatile
u865:
	skipnc
	goto	u861
	goto	u860
u861:
	goto	l2852
u860:
	line	370
	
l2850:	
;main.c: 370: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	goto	l974
	line	371
	
l2852:	
;main.c: 371: else if (ad_temp < admin)
	movf	(ADC_Sample@admin+1),w	;volatile
	subwf	(ADC_Sample@ad_temp+1),w	;volatile
	skipz
	goto	u875
	movf	(ADC_Sample@admin),w	;volatile
	subwf	(ADC_Sample@ad_temp),w	;volatile
u875:
	skipnc
	goto	u871
	goto	u870
u871:
	goto	l974
u870:
	line	372
	
l2854:	
;main.c: 372: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	374
	
l974:	
;main.c: 374: adsum += ad_temp;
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
	goto	u881
	addwf	(ADC_Sample@adsum+1),f	;volatile
u881:
	movf	2+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u882
	addwf	(ADC_Sample@adsum+2),f	;volatile
u882:
	movf	3+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u883
	addwf	(ADC_Sample@adsum+3),f	;volatile
u883:

	line	344
	
l2856:	
	incf	(ADC_Sample@i),f
	
l2858:	
	movlw	low(0Ah)
	subwf	(ADC_Sample@i),w
	skipc
	goto	u891
	goto	u890
u891:
	goto	l2830
u890:
	line	376
	
l2860:	
;main.c: 375: }
;main.c: 376: adsum -= admax;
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
	goto	u905
	goto	u906
u905:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u906:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u907
	goto	u908
u907:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u908:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u909
	goto	u900
u909:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u900:

	line	377
;main.c: 377: if (adsum >= admin)
	movf	(ADC_Sample@admin),w	;volatile
	movwf	((??_ADC_Sample+0)+0)
	movf	(ADC_Sample@admin+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	clrf	((??_ADC_Sample+0)+0+2)
	clrf	((??_ADC_Sample+0)+0+3)
	movf	3+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+3),w	;volatile
	skipz
	goto	u915
	movf	2+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+2),w	;volatile
	skipz
	goto	u915
	movf	1+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+1),w	;volatile
	skipz
	goto	u915
	movf	0+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum),w	;volatile
u915:
	skipc
	goto	u911
	goto	u910
u911:
	goto	l978
u910:
	line	378
	
l2862:	
;main.c: 378: adsum -= admin;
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
	goto	u925
	goto	u926
u925:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u926:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u927
	goto	u928
u927:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u928:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u929
	goto	u920
u929:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u920:

	goto	l2864
	line	379
	
l978:	
	line	380
;main.c: 379: else
;main.c: 380: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	382
	
l2864:	
;main.c: 382: adresult = adsum >> 3;
	movf	(ADC_Sample@adsum),w	;volatile
	movwf	(??_ADC_Sample+0)+0
	movf	(ADC_Sample@adsum+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	movf	(ADC_Sample@adsum+2),w	;volatile
	movwf	((??_ADC_Sample+0)+0+2)
	movf	(ADC_Sample@adsum+3),w	;volatile
	movwf	((??_ADC_Sample+0)+0+3)
	movlw	03h
u935:
	clrc
	rrf	(??_ADC_Sample+0)+3,f
	rrf	(??_ADC_Sample+0)+2,f
	rrf	(??_ADC_Sample+0)+1,f
	rrf	(??_ADC_Sample+0)+0,f
u930:
	addlw	-1
	skipz
	goto	u935
	movf	1+(??_ADC_Sample+0)+0,w
	movwf	(_adresult+1)	;volatile
	movf	0+(??_ADC_Sample+0)+0,w
	movwf	(_adresult)	;volatile
	line	384
	
l2866:	
;main.c: 384: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	385
	
l2868:	
;main.c: 385: admin = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	line	386
	
l2870:	
;main.c: 386: admax = 0;
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	387
	
l2872:	
;main.c: 387: return 0xA5;
	movlw	low(0A5h)
	line	389
	
l971:	
	return
	opt stack 0
GLOBAL	__end_of_ADC_Sample
	__end_of_ADC_Sample:
	signat	_ADC_Sample,8313
	global	_Sleep_Mode

;; *************** function _Sleep_Mode *****************
;; Defined at:
;;		line 255 in file "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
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
psect	text13,local,class=CODE,delta=2,merge=1,group=0
	line	255
global __ptext13
__ptext13:	;psect for function _Sleep_Mode
psect	text13
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	255
	global	__size_of_Sleep_Mode
	__size_of_Sleep_Mode	equ	__end_of_Sleep_Mode-_Sleep_Mode
	
_Sleep_Mode:	
;incstack = 0
	opt	stack 5
; Regs used in _Sleep_Mode: [wreg+status,2+status,0+pclath+cstack]
	line	257
	
l2986:	
;main.c: 257: INTCON = 0;
	clrf	(11)	;volatile
	line	259
;main.c: 259: OPTION_REG = 0;
	clrf	(1)	;volatile
	line	261
	
l2988:	
;main.c: 261: TRISA = 0x60;
	movlw	low(060h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	262
	
l2990:	
;main.c: 262: PORTA = 0x87;
	movlw	low(087h)
	movwf	(134)^080h	;volatile
	line	263
	
l2992:	
;main.c: 263: WPUA = 0x20;
	movlw	low(020h)
	movwf	(136)^080h	;volatile
	line	264
	
l2994:	
;main.c: 264: TRISB = 0xA4;
	movlw	low(0A4h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	265
	
l2996:	
;main.c: 265: PORTB = 0x40;
	movlw	low(040h)
	movwf	(6)	;volatile
	line	266
	
l2998:	
;main.c: 266: WPUB = 0x20;
	movlw	low(020h)
	movwf	(8)	;volatile
	line	267
;main.c: 267: TRISC = 0x00;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(261)^0100h	;volatile
	line	268
	
l3000:	
;main.c: 268: PORTC = 0x02;
	movlw	low(02h)
	movwf	(262)^0100h	;volatile
	line	270
	
l3002:	
;main.c: 270: ADCON0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	clrf	(149)^080h	;volatile
	line	271
	
l3004:	
;main.c: 271: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	273
	
l3006:	
;main.c: 273: PWMCON0 = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(21)	;volatile
	line	275
;main.c: 275: OSCCON = 0X70;
	movlw	low(070h)
	movwf	(20)	;volatile
	line	276
	
l3008:	
;main.c: 276: T2CON = 0;
	clrf	(19)	;volatile
	line	277
	
l3010:	
;main.c: 277: IOCA = 0B00100000;
	movlw	low(020h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(137)^080h	;volatile
	line	278
	
l3012:	
;main.c: 278: IOCB = 0B00100100;
	movlw	low(024h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(9)	;volatile
	line	280
	
l3014:	
;main.c: 280: RAIE = 1;
	bsf	(115/8),(115)&7	;volatile
	line	281
	
l3016:	
;main.c: 281: RBIE = 1;
	bsf	(91/8),(91)&7	;volatile
	line	282
	
l3018:	
;main.c: 282: PEIE = 1;
	bsf	(94/8),(94)&7	;volatile
	line	284
	
l3020:	
;main.c: 284: GIE = 0;
	bcf	(95/8),(95)&7	;volatile
	line	287
	
l3022:	
;main.c: 287: PORTA;
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w	;volatile
	line	288
	
l3024:	
;main.c: 288: RAIF = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(107/8),(107)&7	;volatile
	line	289
	
l3026:	
;main.c: 289: RBIF = 0;
	bcf	(88/8),(88)&7	;volatile
	line	290
	
l3028:	
;main.c: 290: PORTB;
	movf	(6),w	;volatile
	line	292
# 292 "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
clrwdt ;# 
	line	294
# 294 "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
sleep ;# 
	line	296
# 296 "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
nop ;# 
	line	297
# 297 "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
clrwdt ;# 
psect	text13
	line	298
	
l3030:	
;main.c: 298: if(RAIF) RAIF = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(107/8),(107)&7	;volatile
	goto	u1031
	goto	u1030
u1031:
	goto	l958
u1030:
	
l3032:	
	bcf	(107/8),(107)&7	;volatile
	
l958:	
	line	299
;main.c: 299: if(RBIF) RBIF = 0;
	btfss	(88/8),(88)&7	;volatile
	goto	u1041
	goto	u1040
u1041:
	goto	l3036
u1040:
	
l3034:	
	bcf	(88/8),(88)&7	;volatile
	line	300
	
l3036:	
;main.c: 300: Init_System();
	fcall	_Init_System
	line	301
	
l960:	
	return
	opt stack 0
GLOBAL	__end_of_Sleep_Mode
	__end_of_Sleep_Mode:
	signat	_Sleep_Mode,89
	global	_Init_System

;; *************** function _Init_System *****************
;; Defined at:
;;		line 156 in file "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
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
psect	text14,local,class=CODE,delta=2,merge=1,group=0
	line	156
global __ptext14
__ptext14:	;psect for function _Init_System
psect	text14
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	156
	global	__size_of_Init_System
	__size_of_Init_System	equ	__end_of_Init_System-_Init_System
	
_Init_System:	
;incstack = 0
	opt	stack 5
; Regs used in _Init_System: [wreg+status,2]
	line	158
	
l2876:	
# 158 "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
nop ;# 
	line	159
# 159 "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
clrwdt ;# 
psect	text14
	line	160
	
l2878:	
;main.c: 160: INTCON = 0;
	clrf	(11)	;volatile
	line	161
	
l2880:	
;main.c: 161: OSCCON = 0X72;
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	line	162
	
l2882:	
;main.c: 162: OPTION_REG = 0;
	clrf	(1)	;volatile
	line	168
;main.c: 168: TRISA = 0x60;
	movlw	low(060h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	169
;main.c: 169: PORTA = 0x87;
	movlw	low(087h)
	movwf	(134)^080h	;volatile
	line	170
;main.c: 170: WPUA = 0x20;
	movlw	low(020h)
	movwf	(136)^080h	;volatile
	line	171
;main.c: 171: TRISB = 0xA4;
	movlw	low(0A4h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	172
;main.c: 172: PORTB = 0x40;
	movlw	low(040h)
	movwf	(6)	;volatile
	line	173
;main.c: 173: WPUB = 0x20;
	movlw	low(020h)
	movwf	(8)	;volatile
	line	174
	
l2884:	
;main.c: 174: TRISC = 0x00;
	bsf	status, 6	;RP1=1, select bank2
	clrf	(261)^0100h	;volatile
	line	175
	
l2886:	
;main.c: 175: PORTC = 0x02;
	movlw	low(02h)
	movwf	(262)^0100h	;volatile
	line	177
	
l2888:	
;main.c: 177: PIE1 = 2;
	movlw	low(02h)
	bcf	status, 6	;RP1=0, select bank0
	movwf	(14)	;volatile
	line	178
	
l2890:	
;main.c: 178: PR2 = 100;
	movlw	low(064h)
	movwf	(17)	;volatile
	line	180
	
l2892:	
;main.c: 180: T2CON = 5;
	movlw	low(05h)
	movwf	(19)	;volatile
	line	181
	
l2894:	
;main.c: 181: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	182
	
l2896:	
;main.c: 182: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	183
	
l2898:	
;main.c: 183: ADON = 1;
	bsf	(1192/8)^080h,(1192)&7	;volatile
	line	184
	
l2900:	
;main.c: 184: ADCON1 = 0x00;
	clrf	(150)^080h	;volatile
	line	185
	
l939:	
	return
	opt stack 0
GLOBAL	__end_of_Init_System
	__end_of_Init_System:
	signat	_Init_System,89
	global	_Isr_Timer

;; *************** function _Isr_Timer *****************
;; Defined at:
;;		line 209 in file "C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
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
psect	text15,local,class=CODE,delta=2,merge=1,group=0
	line	209
global __ptext15
__ptext15:	;psect for function _Isr_Timer
psect	text15
	file	"C:\mcuproject\scm\zdt\D385_SC8F073AD720NPR_\D385_SC8F073AD720NPR_\main.c"
	line	209
	global	__size_of_Isr_Timer
	__size_of_Isr_Timer	equ	__end_of_Isr_Timer-_Isr_Timer
	
_Isr_Timer:	
;incstack = 0
	opt	stack 4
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
psect	text15
	line	211
	
i1l3196:	
;main.c: 211: if(TMR2IF)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(105/8),(105)&7	;volatile
	goto	u141_21
	goto	u141_20
u141_21:
	goto	i1l3218
u141_20:
	line	213
	
i1l3198:	
;main.c: 212: {
;main.c: 213: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	214
;main.c: 214: count100us = 1;
	clrf	(_count100us)
	incf	(_count100us),f
	line	215
	
i1l3200:	
;main.c: 215: if(++intCount10 >= 3)
	movlw	low(03h)
	incf	(_intCount10),f
	subwf	((_intCount10)),w
	skipc
	goto	u142_21
	goto	u142_20
u142_21:
	goto	i1l3208
u142_20:
	line	217
	
i1l3202:	
;main.c: 216: {
;main.c: 217: intCount10 = 0;
	clrf	(_intCount10)
	line	219
	
i1l3204:	
;main.c: 219: if(beepTime > 0)
	movf	((_beepTime)),w
	btfsc	status,2
	goto	u143_21
	goto	u143_20
u143_21:
	goto	i1l950
u143_20:
	line	221
	
i1l3206:	
;main.c: 220: {
;main.c: 221: PORTA ^= 0x08;
	movlw	low(08h)
	bsf	status, 5	;RP0=1, select bank1
	xorwf	(134)^080h,f	;volatile
	line	222
;main.c: 222: }
	goto	i1l3208
	line	223
	
i1l950:	
	line	225
;main.c: 223: else
;main.c: 224: {
;main.c: 225: PORTA &= 0xF7;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(134)^080h+(3/8),(3)&7	;volatile
	line	229
	
i1l3208:	
;main.c: 226: }
;main.c: 227: }
;main.c: 229: if(++MainTime >= 100)
	movlw	low(064h)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_MainTime),f	;volatile
	subwf	((_MainTime)),w	;volatile
	skipc
	goto	u144_21
	goto	u144_20
u144_21:
	goto	i1l955
u144_20:
	line	231
	
i1l3210:	
;main.c: 230: {
;main.c: 231: MainTime = 0;
	clrf	(_MainTime)	;volatile
	line	232
	
i1l3212:	
;main.c: 232: B_MainLoop = 1;
	bsf	(_B_MainLoop/8),(_B_MainLoop)&7	;volatile
	line	233
	
i1l3214:	
;main.c: 233: if(++count1s >= 100)
	movlw	low(064h)
	incf	(_count1s),f
	subwf	((_count1s)),w
	skipc
	goto	u145_21
	goto	u145_20
u145_21:
	goto	i1l955
u145_20:
	line	235
	
i1l3216:	
;main.c: 234: {
;main.c: 235: count1s = 0;
	clrf	(_count1s)
	goto	i1l955
	line	243
	
i1l3218:	
;main.c: 241: else
;main.c: 242: {
;main.c: 243: PIR1 = 0;
	clrf	(13)	;volatile
	line	246
	
i1l955:	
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
