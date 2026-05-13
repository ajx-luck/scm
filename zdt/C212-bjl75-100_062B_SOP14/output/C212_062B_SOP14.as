opt subtitle "Microchip Technology Omniscient Code Generator v1.45 (PRO mode) build 201711160504"

opt pagewidth 120

	opt pm

	processor	SC8P062BD
opt include "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\include\sc8p062bd.cgen.inc"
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
	FNCALL	_main,_AD_Init
	FNCALL	_main,_Init_System
	FNCALL	_main,_Sleep_Mode
	FNCALL	_main,_checkBatAD
	FNCALL	_main,_checkOutA
	FNCALL	_main,_chrgCtr
	FNCALL	_main,_keyCtr
	FNCALL	_main,_ledCtr
	FNCALL	_main,_workCtr
	FNCALL	_workCtr,___bmul
	FNCALL	_workCtr,_pwmInit
	FNCALL	_workCtr,_pwmStop
	FNCALL	_ledCtr,___lbdiv
	FNCALL	_ledCtr,___lbmod
	FNCALL	_ledCtr,___lwmod
	FNCALL	_keyCtr,_keyRead
	FNCALL	_chrgCtr,___lbdiv
	FNCALL	_chrgCtr,_chrgPwmInit
	FNCALL	_chrgCtr,_chrgPwmStop
	FNCALL	_checkOutA,_ADC_Sample
	FNCALL	_checkBatAD,_ADC_Sample
	FNCALL	_Sleep_Mode,_AD_Init
	FNCALL	_Sleep_Mode,_Init_System
	FNROOT	_main
	FNCALL	_Isr_Timer,_ledShow
	FNCALL	intlevel1,_Isr_Timer
	global	intlevel1
	FNROOT	intlevel1
	global	_batADValue
	global	_prePwStep
	global	_workStep
	global	_count900s
	global	_count8s
	global	_overWorkTime
	global	_count5s
	global	_fullCount
	global	_count50s
	global	_outADValue
	global	_power_ad
	global	_result
	global	_adresult
	global	_sleepTime
	global	_lowBatFlag
	global	_preLedStep
	global	_ledCntTime
	global	_chrgMaxDuty
	global	_chrgWaitTime
	global	_subTime
	global	_addTime
	global	_lockCount
	global	_chrgMaxAD
	global	_chrgMode
	global	_showBatTime
	global	_lockLedStep
	global	_reChrgCount
	global	_pwStep
	global	_overChrgTime
	global	_startTime
	global	_tempDuty
	global	_addPowerCount
	global	_overCount
	global	_maxDuty
	global	_longPressFlag
	global	_keyCount
	global	_ledStep
	global	_ledCnt
	global	_workOverOutTime
	global	_protectFlag
	global	_countHalfFull
	global	_intCount10
	global	_chrgFullFlag
	global	_chrgFlag
	global	_IntFlag
	global	_count1s
	global	_intCount
	global	_test_adc
	global	_firstTime
psect	nvBANK0,class=BANK0,space=1,noexec
global __pnvBANK0
__pnvBANK0:
_firstTime:
       ds      1

	global	_PWM01DT
_PWM01DT	set	31
	global	_PWMD01H
_PWMD01H	set	30
	global	_PWMCON2
_PWMCON2	set	29
	global	_PWMD1L
_PWMD1L	set	26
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
	global	_TMR2IE
_TMR2IE	set	113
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
	global	_RB0
_RB0	set	48
	global	_RB1
_RB1	set	49
	global	_ADRESH
_ADRESH	set	153
	global	_ADRESL
_ADRESL	set	152
	global	_ADCON1
_ADCON1	set	150
	global	_ADCON0
_ADCON0	set	149
	global	_ANSEL0
_ANSEL0	set	147
	global	_IOCA
_IOCA	set	137
	global	_WPUA
_WPUA	set	136
	global	_WPDA
_WPDA	set	135
	global	_PORTA
_PORTA	set	134
	global	_TRISA
_TRISA	set	133
	global	_LDO_EN
_LDO_EN	set	1202
	global	_CHS4
_CHS4	set	1206
	global	_GODONE
_GODONE	set	1193
; #config settings
	file	"C212_062B_SOP14.as"
	line	#
psect cinit,class=CODE,delta=2
global start_initialization
start_initialization:

global __initialization
__initialization:
psect	bssCOMMON,class=COMMON,space=1,noexec
global __pbssCOMMON
__pbssCOMMON:
_batADValue:
       ds      2

_prePwStep:
       ds      1

_workStep:
       ds      1

psect	bssBANK0,class=BANK0,space=1,noexec
global __pbssBANK0
__pbssBANK0:
_count900s:
       ds      2

_count8s:
       ds      2

_overWorkTime:
       ds      2

_count5s:
       ds      2

_fullCount:
       ds      2

_count50s:
       ds      2

_outADValue:
       ds      2

_power_ad:
       ds      2

_result:
       ds      2

_adresult:
       ds      2

_sleepTime:
       ds      1

_lowBatFlag:
       ds      1

_preLedStep:
       ds      1

_ledCntTime:
       ds      1

_chrgMaxDuty:
       ds      1

_chrgWaitTime:
       ds      1

_subTime:
       ds      1

_addTime:
       ds      1

_lockCount:
       ds      1

_chrgMaxAD:
       ds      1

_chrgMode:
       ds      1

_showBatTime:
       ds      1

_lockLedStep:
       ds      1

_reChrgCount:
       ds      1

_pwStep:
       ds      1

_overChrgTime:
       ds      1

_startTime:
       ds      1

_tempDuty:
       ds      1

_addPowerCount:
       ds      1

_overCount:
       ds      1

_maxDuty:
       ds      1

_longPressFlag:
       ds      1

_keyCount:
       ds      1

_ledStep:
       ds      1

_ledCnt:
       ds      1

_workOverOutTime:
       ds      1

_protectFlag:
       ds      1

_countHalfFull:
       ds      1

_intCount10:
       ds      1

_chrgFullFlag:
       ds      1

_chrgFlag:
       ds      1

_IntFlag:
       ds      1

_count1s:
       ds      1

_intCount:
       ds      1

_test_adc:
       ds      1

	file	"C212_062B_SOP14.as"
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

; Clear objects allocated to COMMON
psect cinit,class=CODE,delta=2,merge=1
	movlw	low(__pbssCOMMON)
	movwf	fsr
	movlw	low((__pbssCOMMON)+04h)
	fcall	clear_ram0
; Clear objects allocated to BANK0
psect cinit,class=CODE,delta=2,merge=1
	bcf	status, 7	;select IRP bank0
	movlw	low(__pbssBANK0)
	movwf	fsr
	movlw	low((__pbssBANK0)+037h)
	fcall	clear_ram0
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
?_ledShow:	; 1 bytes @ 0x0
??_ledShow:	; 1 bytes @ 0x0
?_Init_System:	; 1 bytes @ 0x0
?_AD_Init:	; 1 bytes @ 0x0
?_checkOutA:	; 1 bytes @ 0x0
?_chrgCtr:	; 1 bytes @ 0x0
?_checkBatAD:	; 1 bytes @ 0x0
?_keyCtr:	; 1 bytes @ 0x0
?_workCtr:	; 1 bytes @ 0x0
?_ledCtr:	; 1 bytes @ 0x0
?_Sleep_Mode:	; 1 bytes @ 0x0
?_chrgPwmStop:	; 1 bytes @ 0x0
?_chrgPwmInit:	; 1 bytes @ 0x0
?_pwmInit:	; 1 bytes @ 0x0
?_pwmStop:	; 1 bytes @ 0x0
?_Isr_Timer:	; 1 bytes @ 0x0
??_Isr_Timer:	; 1 bytes @ 0x0
?_main:	; 1 bytes @ 0x0
?_keyRead:	; 1 bytes @ 0x0
	ds	3
??_Init_System:	; 1 bytes @ 0x3
??_AD_Init:	; 1 bytes @ 0x3
??_Sleep_Mode:	; 1 bytes @ 0x3
??_chrgPwmStop:	; 1 bytes @ 0x3
??_chrgPwmInit:	; 1 bytes @ 0x3
??_pwmInit:	; 1 bytes @ 0x3
??_pwmStop:	; 1 bytes @ 0x3
?_ADC_Sample:	; 1 bytes @ 0x3
??_keyRead:	; 1 bytes @ 0x3
?___bmul:	; 1 bytes @ 0x3
?___lbdiv:	; 1 bytes @ 0x3
?___lbmod:	; 1 bytes @ 0x3
	global	?___lwmod
?___lwmod:	; 2 bytes @ 0x3
	global	keyRead@keyStatus
keyRead@keyStatus:	; 1 bytes @ 0x3
	global	ADC_Sample@adldo
ADC_Sample@adldo:	; 1 bytes @ 0x3
	global	___bmul@multiplicand
___bmul@multiplicand:	; 1 bytes @ 0x3
	global	___lbdiv@divisor
___lbdiv@divisor:	; 1 bytes @ 0x3
	global	___lbmod@divisor
___lbmod@divisor:	; 1 bytes @ 0x3
	global	___lwmod@divisor
___lwmod@divisor:	; 2 bytes @ 0x3
	ds	1
??_checkOutA:	; 1 bytes @ 0x4
??_checkBatAD:	; 1 bytes @ 0x4
??_keyCtr:	; 1 bytes @ 0x4
??___bmul:	; 1 bytes @ 0x4
??___lbdiv:	; 1 bytes @ 0x4
??___lbmod:	; 1 bytes @ 0x4
	global	keyCtr@kclick
keyCtr@kclick:	; 1 bytes @ 0x4
	global	___bmul@product
___bmul@product:	; 1 bytes @ 0x4
	global	___lbdiv@dividend
___lbdiv@dividend:	; 1 bytes @ 0x4
	ds	1
	global	___bmul@multiplier
___bmul@multiplier:	; 1 bytes @ 0x5
	global	___lbdiv@counter
___lbdiv@counter:	; 1 bytes @ 0x5
	global	___lwmod@dividend
___lwmod@dividend:	; 2 bytes @ 0x5
	ds	1
??_workCtr:	; 1 bytes @ 0x6
	global	___lbdiv@quotient
___lbdiv@quotient:	; 1 bytes @ 0x6
	ds	1
??_ledCtr:	; 1 bytes @ 0x7
??_main:	; 1 bytes @ 0x7
??___lwmod:	; 1 bytes @ 0x7
psect	cstackBANK0,class=BANK0,space=1,noexec
global __pcstackBANK0
__pcstackBANK0:
??_chrgCtr:	; 1 bytes @ 0x0
??_ADC_Sample:	; 1 bytes @ 0x0
	global	___lbmod@dividend
___lbmod@dividend:	; 1 bytes @ 0x0
	global	___lwmod@counter
___lwmod@counter:	; 1 bytes @ 0x0
	ds	1
	global	___lbmod@counter
___lbmod@counter:	; 1 bytes @ 0x1
	ds	1
	global	___lbmod@rem
___lbmod@rem:	; 1 bytes @ 0x2
	ds	2
	global	ADC_Sample@j
ADC_Sample@j:	; 1 bytes @ 0x4
	ds	1
	global	ADC_Sample@adch
ADC_Sample@adch:	; 1 bytes @ 0x5
	ds	1
	global	ADC_Sample@i
ADC_Sample@i:	; 1 bytes @ 0x6
	ds	1
	global	ADC_Sample@adsum
ADC_Sample@adsum:	; 4 bytes @ 0x7
	ds	4
	global	ADC_Sample@admin
ADC_Sample@admin:	; 2 bytes @ 0xB
	ds	2
	global	ADC_Sample@admax
ADC_Sample@admax:	; 2 bytes @ 0xD
	ds	2
	global	ADC_Sample@ad_temp
ADC_Sample@ad_temp:	; 2 bytes @ 0xF
	ds	3
	global	checkOutA@maxAout
checkOutA@maxAout:	; 1 bytes @ 0x12
	ds	1
;!
;!Data Sizes:
;!    Strings     0
;!    Constant    0
;!    Data        0
;!    BSS         59
;!    Persistent  1
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMMON           14      7      11
;!    BANK0            80     19      75
;!    BANK1            80      0       0

;!
;!Pointer List with Targets:
;!
;!    None.


;!
;!Critical Paths under _main in COMMON
;!
;!    _workCtr->___bmul
;!    _ledCtr->___lbdiv
;!    _ledCtr->___lwmod
;!    _keyCtr->_keyRead
;!    _chrgCtr->___lbdiv
;!    _checkOutA->_ADC_Sample
;!    _checkBatAD->_ADC_Sample
;!
;!Critical Paths under _Isr_Timer in COMMON
;!
;!    None.
;!
;!Critical Paths under _main in BANK0
;!
;!    _main->_checkOutA
;!    _ledCtr->___lbmod
;!    _checkOutA->_ADC_Sample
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

;;
;;Main: autosize = 0, tempsize = 0, incstack = 0, save=0
;;

;!
;!Call Graph Tables:
;!
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (0) _main                                                 0     0      0    3714
;!                            _AD_Init
;!                        _Init_System
;!                         _Sleep_Mode
;!                         _checkBatAD
;!                          _checkOutA
;!                            _chrgCtr
;!                             _keyCtr
;!                             _ledCtr
;!                            _workCtr
;! ---------------------------------------------------------------------------------
;! (1) _workCtr                                              0     0      0     145
;!                             ___bmul
;!                            _pwmInit
;!                            _pwmStop
;! ---------------------------------------------------------------------------------
;! (2) _pwmStop                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _pwmInit                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) ___bmul                                               3     2      1     145
;!                                              3 COMMON     3     2      1
;! ---------------------------------------------------------------------------------
;! (1) _ledCtr                                               0     0      0     980
;!                            ___lbdiv
;!                            ___lbmod
;!                            ___lwmod
;! ---------------------------------------------------------------------------------
;! (2) ___lwmod                                              5     1      4     362
;!                                              3 COMMON     4     0      4
;!                                              0 BANK0      1     1      0
;! ---------------------------------------------------------------------------------
;! (2) ___lbmod                                              5     4      1     297
;!                                              3 COMMON     2     1      1
;!                                              0 BANK0      3     3      0
;! ---------------------------------------------------------------------------------
;! (1) _keyCtr                                               1     1      0      67
;!                                              4 COMMON     1     1      0
;!                            _keyRead
;! ---------------------------------------------------------------------------------
;! (2) _keyRead                                              1     1      0      22
;!                                              3 COMMON     1     1      0
;! ---------------------------------------------------------------------------------
;! (1) _chrgCtr                                              2     2      0     321
;!                                              0 BANK0      2     2      0
;!                            ___lbdiv
;!                        _chrgPwmInit
;!                        _chrgPwmStop
;! ---------------------------------------------------------------------------------
;! (2) _chrgPwmStop                                          0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _chrgPwmInit                                          0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) ___lbdiv                                              4     3      1     321
;!                                              3 COMMON     4     3      1
;! ---------------------------------------------------------------------------------
;! (1) _checkOutA                                            4     4      0    1159
;!                                              4 COMMON     2     2      0
;!                                             17 BANK0      2     2      0
;!                         _ADC_Sample
;! ---------------------------------------------------------------------------------
;! (1) _checkBatAD                                           2     2      0    1042
;!                                              4 COMMON     2     2      0
;!                         _ADC_Sample
;! ---------------------------------------------------------------------------------
;! (2) _ADC_Sample                                          18    17      1    1042
;!                                              3 COMMON     1     0      1
;!                                              0 BANK0     17    17      0
;! ---------------------------------------------------------------------------------
;! (1) _Sleep_Mode                                           0     0      0       0
;!                            _AD_Init
;!                        _Init_System
;! ---------------------------------------------------------------------------------
;! (2) _Init_System                                          0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _AD_Init                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 2
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (3) _Isr_Timer                                            3     3      0       0
;!                                              0 COMMON     3     3      0
;!                            _ledShow
;! ---------------------------------------------------------------------------------
;! (4) _ledShow                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 4
;! ---------------------------------------------------------------------------------
;!
;! Call Graph Graphs:
;!
;! _main (ROOT)
;!   _AD_Init
;!   _Init_System
;!   _Sleep_Mode
;!     _AD_Init
;!     _Init_System
;!   _checkBatAD
;!     _ADC_Sample
;!   _checkOutA
;!     _ADC_Sample
;!   _chrgCtr
;!     ___lbdiv
;!     _chrgPwmInit
;!     _chrgPwmStop
;!   _keyCtr
;!     _keyRead
;!   _ledCtr
;!     ___lbdiv
;!     ___lbmod
;!     ___lwmod
;!   _workCtr
;!     ___bmul
;!     _pwmInit
;!     _pwmStop
;!
;! _Isr_Timer (ROOT)
;!   _ledShow
;!

;! Address spaces:

;!Name               Size   Autos  Total    Cost      Usage
;!BITCOMMON            E      0       0       0        0.0%
;!NULL                 0      0       0       0        0.0%
;!CODE                 0      0       0       0        0.0%
;!COMMON               E      7       B       1       78.6%
;!BITSFR0              0      0       0       1        0.0%
;!SFR0                 0      0       0       1        0.0%
;!BITSFR1              0      0       0       2        0.0%
;!SFR1                 0      0       0       2        0.0%
;!STACK                0      0       0       2        0.0%
;!BITBANK0            50      0       0       3        0.0%
;!BANK0               50     13      4B       4       93.8%
;!BITBANK1            50      0       0       5        0.0%
;!BANK1               50      0       0       6        0.0%
;!ABS                  0      0      56       7        0.0%
;!DATA                 0      0      56       8        0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 126 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : B00/0
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       0       0
;;      Totals:         0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_AD_Init
;;		_Init_System
;;		_Sleep_Mode
;;		_checkBatAD
;;		_checkOutA
;;		_chrgCtr
;;		_keyCtr
;;		_ledCtr
;;		_workCtr
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext,global,class=CODE,delta=2,split=1,group=0
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	126
global __pmaintext
__pmaintext:	;psect for function _main
psect	maintext
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	126
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
;incstack = 0
	opt	stack 4
; Regs used in _main: [wreg+status,2+status,0+pclath+cstack]
	line	128
	
l3563:	
;main.c: 128: Init_System();
	fcall	_Init_System
	line	129
;main.c: 129: AD_Init();
	fcall	_AD_Init
	line	130
	
l3565:	
;main.c: 130: firstTime = 100;
	movlw	low(064h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_firstTime)
	line	131
;main.c: 131: while (1)
	
l663:	
	line	133
# 133 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
clrwdt ;# 
psect	maintext
	line	134
	
l3567:	
;main.c: 134: if(intCount10 > 10)
	movlw	low(0Bh)
	bcf	status, 5	;RP0=0, select bank0
	subwf	(_intCount10),w
	skipc
	goto	u4221
	goto	u4220
u4221:
	goto	l3573
u4220:
	line	136
	
l3569:	
;main.c: 135: {
;main.c: 136: intCount10 = 0;
	clrf	(_intCount10)
	line	137
	
l3571:	
;main.c: 137: checkOutA();
	fcall	_checkOutA
	line	139
	
l3573:	
;main.c: 138: }
;main.c: 139: if(!IntFlag)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_IntFlag)),w
	btfss	status,2
	goto	u4231
	goto	u4230
u4231:
	goto	l3577
u4230:
	goto	l663
	line	141
	
l3577:	
;main.c: 141: IntFlag = 0;
	clrf	(_IntFlag)
	line	142
	
l3579:	
;main.c: 142: chrgCtr();
	fcall	_chrgCtr
	line	143
	
l3581:	
;main.c: 143: checkBatAD();
	fcall	_checkBatAD
	line	144
	
l3583:	
;main.c: 144: if(chrgFlag == 0 && lowBatFlag == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u4241
	goto	u4240
u4241:
	goto	l667
u4240:
	
l3585:	
	movf	((_lowBatFlag)),w
	btfss	status,2
	goto	u4251
	goto	u4250
u4251:
	goto	l667
u4250:
	line	146
	
l3587:	
;main.c: 145: {
;main.c: 146: keyCtr();
	fcall	_keyCtr
	line	147
	
l667:	
	line	148
;main.c: 147: }
;main.c: 148: workCtr();
	fcall	_workCtr
	line	149
;main.c: 149: ledCtr();
	fcall	_ledCtr
	line	150
	
l3589:	
;main.c: 150: if(chrgFlag == 0 && workStep == 0 && keyCount == 0 && firstTime == 0 && showBatTime == 0 && overWorkTime == 0)
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u4261
	goto	u4260
u4261:
	goto	l3607
u4260:
	
l3591:	
	movf	((_workStep)),w
	btfss	status,2
	goto	u4271
	goto	u4270
u4271:
	goto	l3607
u4270:
	
l3593:	
	movf	((_keyCount)),w
	btfss	status,2
	goto	u4281
	goto	u4280
u4281:
	goto	l3607
u4280:
	
l3595:	
	movf	((_firstTime)),w
	btfss	status,2
	goto	u4291
	goto	u4290
u4291:
	goto	l3607
u4290:
	
l3597:	
	movf	((_showBatTime)),w
	btfss	status,2
	goto	u4301
	goto	u4300
u4301:
	goto	l3607
u4300:
	
l3599:	
	movf	((_overWorkTime)),w
iorwf	((_overWorkTime+1)),w
	btfss	status,2
	goto	u4311
	goto	u4310
u4311:
	goto	l3607
u4310:
	line	152
	
l3601:	
;main.c: 151: {
;main.c: 152: if(++sleepTime >= 200)
	movlw	low(0C8h)
	incf	(_sleepTime),f
	subwf	((_sleepTime)),w
	skipc
	goto	u4321
	goto	u4320
u4321:
	goto	l663
u4320:
	line	154
	
l3603:	
;main.c: 153: {
;main.c: 154: sleepTime = 0;
	clrf	(_sleepTime)
	line	155
	
l3605:	
;main.c: 155: Sleep_Mode();
	fcall	_Sleep_Mode
	goto	l663
	line	160
	
l3607:	
;main.c: 158: else
;main.c: 159: {
;main.c: 160: sleepTime = 0;
	clrf	(_sleepTime)
	goto	l663
	global	start
	ljmp	start
	opt stack 0
	line	163
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_workCtr

;; *************** function _workCtr *****************
;; Defined at:
;;		line 552 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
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
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       0       0
;;      Totals:         0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		___bmul
;;		_pwmInit
;;		_pwmStop
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1,local,class=CODE,delta=2,merge=1,group=0
	line	552
global __ptext1
__ptext1:	;psect for function _workCtr
psect	text1
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	552
	global	__size_of_workCtr
	__size_of_workCtr	equ	__end_of_workCtr-_workCtr
	
_workCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _workCtr: [wreg+status,2+status,0+pclath+cstack]
	line	555
	
l2837:	
;main.c: 555: if(startTime > 0)
	movf	((_startTime)),w
	btfsc	status,2
	goto	u2791
	goto	u2790
u2791:
	goto	l2841
u2790:
	line	557
	
l2839:	
;main.c: 556: {
;main.c: 557: startTime--;
	decf	(_startTime),f
	line	559
	
l2841:	
;main.c: 558: }
;main.c: 559: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u2801
	goto	u2800
u2801:
	goto	l2865
u2800:
	line	561
	
l2843:	
;main.c: 560: {
;main.c: 561: if((PWMCON0 & 0x02) == 0)
	btfsc	(21),(1)&7	;volatile
	goto	u2811
	goto	u2810
u2811:
	goto	l791
u2810:
	line	563
	
l2845:	
;main.c: 562: {
;main.c: 563: pwmInit();
	fcall	_pwmInit
	line	564
	
l791:	
	line	565
;main.c: 564: }
;main.c: 565: maxDuty = 64 + (workStep*6);
	movlw	low(06h)
	movwf	(___bmul@multiplicand)
	movf	(_workStep),w
	fcall	___bmul
	addlw	040h
	movwf	(_maxDuty)
	line	566
	
l2847:	
;main.c: 566: if(overCount >= 5)
	movlw	low(05h)
	subwf	(_overCount),w
	skipc
	goto	u2821
	goto	u2820
u2821:
	goto	l2857
u2820:
	line	568
	
l2849:	
;main.c: 567: {
;main.c: 568: if(++count5s > 500)
	incf	(_count5s),f
	skipnz
	incf	(_count5s+1),f
	movlw	01h
	subwf	((_count5s+1)),w
	movlw	0F5h
	skipnz
	subwf	((_count5s)),w
	skipc
	goto	u2831
	goto	u2830
u2831:
	goto	l2859
u2830:
	line	570
	
l2851:	
;main.c: 569: {
;main.c: 570: count5s = 0;
	clrf	(_count5s)
	clrf	(_count5s+1)
	line	571
	
l2853:	
;main.c: 571: overWorkTime = 1000;
	movlw	0E8h
	movwf	(_overWorkTime)
	movlw	03h
	movwf	((_overWorkTime))+1
	line	572
	
l2855:	
;main.c: 572: preLedStep = workStep;
	movf	(_workStep),w
	movwf	(_preLedStep)
	line	573
;main.c: 573: workStep = 0;
	clrf	(_workStep)
	goto	l2859
	line	579
	
l2857:	
;main.c: 577: else
;main.c: 578: {
;main.c: 579: count5s = 0;
	clrf	(_count5s)
	clrf	(_count5s+1)
	line	581
	
l2859:	
;main.c: 580: }
;main.c: 581: if(count1s == 0 && ++count900s >= 900)
	movf	((_count1s)),w
	btfss	status,2
	goto	u2841
	goto	u2840
u2841:
	goto	l797
u2840:
	
l2861:	
	incf	(_count900s),f
	skipnz
	incf	(_count900s+1),f
	movlw	03h
	subwf	((_count900s+1)),w
	movlw	084h
	skipnz
	subwf	((_count900s)),w
	skipc
	goto	u2851
	goto	u2850
u2851:
	goto	l797
u2850:
	line	583
	
l2863:	
;main.c: 582: {
;main.c: 583: workStep = 0;
	clrf	(_workStep)
	goto	l797
	line	588
	
l2865:	
;main.c: 586: else
;main.c: 587: {
;main.c: 588: pwmStop();
	fcall	_pwmStop
	line	589
	
l2867:	
;main.c: 589: count900s = 0;
	clrf	(_count900s)
	clrf	(_count900s+1)
	line	591
	
l797:	
	return
	opt stack 0
GLOBAL	__end_of_workCtr
	__end_of_workCtr:
	signat	_workCtr,89
	global	_pwmStop

;; *************** function _pwmStop *****************
;; Defined at:
;;		line 949 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		None
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       0       0
;;      Totals:         0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text2,local,class=CODE,delta=2,merge=1,group=0
	line	949
global __ptext2
__ptext2:	;psect for function _pwmStop
psect	text2
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	949
	global	__size_of_pwmStop
	__size_of_pwmStop	equ	__end_of_pwmStop-_pwmStop
	
_pwmStop:	
;incstack = 0
	opt	stack 4
; Regs used in _pwmStop: []
	line	951
	
l2255:	
;main.c: 951: PWMCON0 &= 0XFD;
	bcf	(21)+(1/8),(1)&7	;volatile
	line	952
;main.c: 952: RB1 = 0;
	bcf	(49/8),(49)&7	;volatile
	line	953
	
l876:	
	return
	opt stack 0
GLOBAL	__end_of_pwmStop
	__end_of_pwmStop:
	signat	_pwmStop,89
	global	_pwmInit

;; *************** function _pwmInit *****************
;; Defined at:
;;		line 934 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       0       0
;;      Totals:         0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text3,local,class=CODE,delta=2,merge=1,group=0
	line	934
global __ptext3
__ptext3:	;psect for function _pwmInit
psect	text3
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	934
	global	__size_of_pwmInit
	__size_of_pwmInit	equ	__end_of_pwmInit-_pwmInit
	
_pwmInit:	
;incstack = 0
	opt	stack 4
; Regs used in _pwmInit: [wreg+status,2]
	line	936
	
l2245:	
;main.c: 936: PWMCON1 = 0B00000000;
	clrf	(22)	;volatile
	line	937
;main.c: 937: PWMTH = 0X00;
	clrf	(24)	;volatile
	line	938
	
l2247:	
;main.c: 938: PWMTL = 100;
	movlw	low(064h)
	movwf	(23)	;volatile
	line	941
	
l2249:	
;main.c: 941: PWMD01H = 0;
	clrf	(30)	;volatile
	line	942
;main.c: 942: PWMD1L = 50;
	movlw	low(032h)
	movwf	(26)	;volatile
	line	943
	
l2251:	
;main.c: 943: PWM01DT = 0X00;
	clrf	(31)	;volatile
	line	945
	
l2253:	
;main.c: 945: PWMCON0 = 0X62;
	movlw	low(062h)
	movwf	(21)	;volatile
	line	946
;main.c: 946: PWMCON2 =0X00;
	clrf	(29)	;volatile
	line	947
	
l873:	
	return
	opt stack 0
GLOBAL	__end_of_pwmInit
	__end_of_pwmInit:
	signat	_pwmInit,89
	global	___bmul

;; *************** function ___bmul *****************
;; Defined at:
;;		line 4 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul8.c"
;; Parameters:    Size  Location     Type
;;  multiplier      1    wreg     unsigned char 
;;  multiplicand    1    3[COMMON] unsigned char 
;; Auto vars:     Size  Location     Type
;;  multiplier      1    5[COMMON] unsigned char 
;;  product         1    4[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 100/0
;;		Unchanged: 100/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         1       0       0
;;      Locals:         2       0       0
;;      Temps:          0       0       0
;;      Totals:         3       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text4,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul8.c"
	line	4
global __ptext4
__ptext4:	;psect for function ___bmul
psect	text4
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul8.c"
	line	4
	global	__size_of___bmul
	__size_of___bmul	equ	__end_of___bmul-___bmul
	
___bmul:	
;incstack = 0
	opt	stack 4
; Regs used in ___bmul: [wreg+status,2+status,0]
;___bmul@multiplier stored from wreg
	movwf	(___bmul@multiplier)
	line	6
	
l2329:	
	clrf	(___bmul@product)
	line	43
	
l2331:	
	btfss	(___bmul@multiplier),(0)&7
	goto	u1781
	goto	u1780
u1781:
	goto	l2335
u1780:
	line	44
	
l2333:	
	movf	(___bmul@multiplicand),w
	addwf	(___bmul@product),f
	line	45
	
l2335:	
	clrc
	rlf	(___bmul@multiplicand),f
	line	46
	
l2337:	
	clrc
	rrf	(___bmul@multiplier),f
	line	47
	movf	((___bmul@multiplier)),w
	btfss	status,2
	goto	u1791
	goto	u1790
u1791:
	goto	l2331
u1790:
	line	50
	
l2339:	
	movf	(___bmul@product),w
	line	51
	
l925:	
	return
	opt stack 0
GLOBAL	__end_of___bmul
	__end_of___bmul:
	signat	___bmul,8313
	global	_ledCtr

;; *************** function _ledCtr *****************
;; Defined at:
;;		line 233 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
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
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       0       0
;;      Totals:         0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		___lbdiv
;;		___lbmod
;;		___lwmod
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text5,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	233
global __ptext5
__ptext5:	;psect for function _ledCtr
psect	text5
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	233
	global	__size_of_ledCtr
	__size_of_ledCtr	equ	__end_of_ledCtr-_ledCtr
	
_ledCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _ledCtr: [wreg+status,2+status,0+pclath+cstack]
	line	235
	
l3511:	
;main.c: 235: if(firstTime > 0)
	movf	((_firstTime)),w
	btfsc	status,2
	goto	u4101
	goto	u4100
u4101:
	goto	l3521
u4100:
	line	237
	
l3513:	
;main.c: 236: {
;main.c: 237: firstTime--;
	decf	(_firstTime),f
	line	238
	
l3515:	
;main.c: 238: ledStep = 6;
	movlw	low(06h)
	movwf	(_ledStep)
	line	239
	
l3517:	
;main.c: 239: if(prePwStep < pwStep)
	movf	(_pwStep),w
	subwf	(_prePwStep),w
	skipnc
	goto	u4111
	goto	u4110
u4111:
	goto	l716
u4110:
	line	241
	
l3519:	
;main.c: 240: {
;main.c: 241: prePwStep = pwStep;
	movf	(_pwStep),w
	movwf	(_prePwStep)
	goto	l716
	line	244
	
l3521:	
;main.c: 244: else if(overWorkTime > 0)
	movf	((_overWorkTime)),w
iorwf	((_overWorkTime+1)),w
	btfsc	status,2
	goto	u4121
	goto	u4120
u4121:
	goto	l3531
u4120:
	line	246
	
l3523:	
;main.c: 245: {
;main.c: 246: overWorkTime--;
	movlw	01h
	subwf	(_overWorkTime),f
	movlw	0
	skipc
	decf	(_overWorkTime+1),f
	subwf	(_overWorkTime+1),f
	line	247
	
l3525:	
;main.c: 247: if(overWorkTime % 40 < 20)
	movlw	028h
	movwf	(___lwmod@divisor)
	clrf	(___lwmod@divisor+1)
	movf	(_overWorkTime+1),w
	movwf	(___lwmod@dividend+1)
	movf	(_overWorkTime),w
	movwf	(___lwmod@dividend)
	fcall	___lwmod
	movlw	0
	subwf	(1+(?___lwmod)),w
	movlw	014h
	skipnz
	subwf	(0+(?___lwmod)),w
	skipnc
	goto	u4131
	goto	u4130
u4131:
	goto	l3529
u4130:
	line	249
	
l3527:	
;main.c: 248: {
;main.c: 249: ledStep = preLedStep;
	movf	(_preLedStep),w
	movwf	(_ledStep)
	line	250
;main.c: 250: }
	goto	l716
	line	253
	
l3529:	
;main.c: 251: else
;main.c: 252: {
;main.c: 253: ledStep = 0;
	clrf	(_ledStep)
	goto	l716
	line	256
	
l3531:	
;main.c: 256: else if(showBatTime > 0)
	movf	((_showBatTime)),w
	btfsc	status,2
	goto	u4141
	goto	u4140
u4141:
	goto	l3549
u4140:
	line	258
	
l3533:	
;main.c: 257: {
;main.c: 258: showBatTime--;
	decf	(_showBatTime),f
	line	259
	
l3535:	
;main.c: 259: if(prePwStep >= 14)
	movlw	low(0Eh)
	subwf	(_prePwStep),w
	skipc
	goto	u4151
	goto	u4150
u4151:
	goto	l3539
u4150:
	line	261
	
l3537:	
;main.c: 260: {
;main.c: 261: ledStep = prePwStep/14;
	movlw	low(0Eh)
	movwf	(___lbdiv@divisor)
	movf	(_prePwStep),w
	fcall	___lbdiv
	movwf	(_ledStep)
	line	262
;main.c: 262: }
	goto	l716
	line	263
	
l3539:	
;main.c: 263: else if(prePwStep > 5)
	movlw	low(06h)
	subwf	(_prePwStep),w
	skipc
	goto	u4161
	goto	u4160
u4161:
	goto	l3543
u4160:
	line	265
	
l3541:	
;main.c: 264: {
;main.c: 265: ledStep = 1;
	clrf	(_ledStep)
	incf	(_ledStep),f
	line	266
;main.c: 266: }
	goto	l716
	line	269
	
l3543:	
;main.c: 267: else
;main.c: 268: {
;main.c: 269: if(count1s < 50)
	movlw	low(032h)
	subwf	(_count1s),w
	skipnc
	goto	u4171
	goto	u4170
u4171:
	goto	l3529
u4170:
	goto	l3541
	line	277
	
l704:	
	line	278
;main.c: 276: }
;main.c: 277: }
;main.c: 278: }
	goto	l716
	line	279
	
l3549:	
;main.c: 279: else if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u4181
	goto	u4180
u4181:
	goto	l3553
u4180:
	line	281
	
l3551:	
;main.c: 280: {
;main.c: 281: ledStep = workStep;
	movf	(_workStep),w
	movwf	(_ledStep)
	line	282
;main.c: 282: }
	goto	l716
	line	283
	
l3553:	
;main.c: 283: else if(chrgFlag)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u4191
	goto	u4190
u4191:
	goto	l3529
u4190:
	line	285
	
l3555:	
;main.c: 284: {
;main.c: 285: if(count1s % 50 == 0)
	movlw	low(032h)
	movwf	(___lbmod@divisor)
	movf	(_count1s),w
	fcall	___lbmod
	xorlw	0
	skipz
	goto	u4201
	goto	u4200
u4201:
	goto	l716
u4200:
	line	287
	
l3557:	
;main.c: 286: {
;main.c: 287: if(++ledStep > 6)
	movlw	low(07h)
	incf	(_ledStep),f
	subwf	((_ledStep)),w
	skipc
	goto	u4211
	goto	u4210
u4211:
	goto	l704
u4210:
	line	289
	
l3559:	
;main.c: 288: {
;main.c: 289: ledStep = lockLedStep;
	movf	(_lockLedStep),w
	movwf	(_ledStep)
	line	297
	
l716:	
	return
	opt stack 0
GLOBAL	__end_of_ledCtr
	__end_of_ledCtr:
	signat	_ledCtr,89
	global	___lwmod

;; *************** function ___lwmod *****************
;; Defined at:
;;		line 6 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwmod.c"
;; Parameters:    Size  Location     Type
;;  divisor         2    3[COMMON] unsigned int 
;;  dividend        2    5[COMMON] unsigned int 
;; Auto vars:     Size  Location     Type
;;  counter         1    0[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    3[COMMON] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         4       0       0
;;      Locals:         0       1       0
;;      Temps:          0       0       0
;;      Totals:         4       1       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_ledCtr
;; This function uses a non-reentrant model
;;
psect	text6,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwmod.c"
	line	6
global __ptext6
__ptext6:	;psect for function ___lwmod
psect	text6
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lwmod.c"
	line	6
	global	__size_of___lwmod
	__size_of___lwmod	equ	__end_of___lwmod-___lwmod
	
___lwmod:	
;incstack = 0
	opt	stack 4
; Regs used in ___lwmod: [wreg+status,2+status,0]
	line	13
	
l3149:	
	movf	((___lwmod@divisor)),w
iorwf	((___lwmod@divisor+1)),w
	btfsc	status,2
	goto	u3331
	goto	u3330
u3331:
	goto	l3165
u3330:
	line	14
	
l3151:	
	clrf	(___lwmod@counter)
	incf	(___lwmod@counter),f
	line	15
	goto	l3155
	line	16
	
l3153:	
	clrc
	rlf	(___lwmod@divisor),f
	rlf	(___lwmod@divisor+1),f
	line	17
	incf	(___lwmod@counter),f
	line	15
	
l3155:	
	btfss	(___lwmod@divisor+1),(15)&7
	goto	u3341
	goto	u3340
u3341:
	goto	l3153
u3340:
	line	20
	
l3157:	
	movf	(___lwmod@divisor+1),w
	subwf	(___lwmod@dividend+1),w
	skipz
	goto	u3355
	movf	(___lwmod@divisor),w
	subwf	(___lwmod@dividend),w
u3355:
	skipc
	goto	u3351
	goto	u3350
u3351:
	goto	l3161
u3350:
	line	21
	
l3159:	
	movf	(___lwmod@divisor),w
	subwf	(___lwmod@dividend),f
	movf	(___lwmod@divisor+1),w
	skipc
	decf	(___lwmod@dividend+1),f
	subwf	(___lwmod@dividend+1),f
	line	22
	
l3161:	
	clrc
	rrf	(___lwmod@divisor+1),f
	rrf	(___lwmod@divisor),f
	line	23
	
l3163:	
	decfsz	(___lwmod@counter),f
	goto	u3361
	goto	u3360
u3361:
	goto	l3157
u3360:
	line	25
	
l3165:	
	movf	(___lwmod@dividend+1),w
	movwf	(?___lwmod+1)
	movf	(___lwmod@dividend),w
	movwf	(?___lwmod)
	line	26
	
l1254:	
	return
	opt stack 0
GLOBAL	__end_of___lwmod
	__end_of___lwmod:
	signat	___lwmod,8314
	global	___lbmod

;; *************** function ___lbmod *****************
;; Defined at:
;;		line 4 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbmod.c"
;; Parameters:    Size  Location     Type
;;  dividend        1    wreg     unsigned char 
;;  divisor         1    3[COMMON] unsigned char 
;; Auto vars:     Size  Location     Type
;;  dividend        1    0[BANK0 ] unsigned char 
;;  rem             1    2[BANK0 ] unsigned char 
;;  counter         1    1[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         1       0       0
;;      Locals:         0       3       0
;;      Temps:          1       0       0
;;      Totals:         2       3       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_ledCtr
;; This function uses a non-reentrant model
;;
psect	text7,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbmod.c"
	line	4
global __ptext7
__ptext7:	;psect for function ___lbmod
psect	text7
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbmod.c"
	line	4
	global	__size_of___lbmod
	__size_of___lbmod	equ	__end_of___lbmod-___lbmod
	
___lbmod:	
;incstack = 0
	opt	stack 4
; Regs used in ___lbmod: [wreg+status,2+status,0]
;___lbmod@dividend stored from wreg
	movwf	(___lbmod@dividend)
	line	9
	
l3131:	
	movlw	low(08h)
	movwf	(___lbmod@counter)
	line	10
	
l3133:	
	clrf	(___lbmod@rem)
	line	12
	
l3135:	
	movf	(___lbmod@dividend),w
	movwf	(??___lbmod+0)+0
	movlw	07h
u3305:
	clrc
	rrf	(??___lbmod+0)+0,f
	addlw	-1
	skipz
	goto	u3305
	clrc
	rlf	(___lbmod@rem),w
	iorwf	0+(??___lbmod+0)+0,w
	movwf	(___lbmod@rem)
	line	13
	
l3137:	
	clrc
	rlf	(___lbmod@dividend),f
	line	14
	
l3139:	
	movf	(___lbmod@divisor),w
	subwf	(___lbmod@rem),w
	skipc
	goto	u3311
	goto	u3310
u3311:
	goto	l3143
u3310:
	line	15
	
l3141:	
	movf	(___lbmod@divisor),w
	subwf	(___lbmod@rem),f
	line	16
	
l3143:	
	decfsz	(___lbmod@counter),f
	goto	u3321
	goto	u3320
u3321:
	goto	l3135
u3320:
	line	17
	
l3145:	
	movf	(___lbmod@rem),w
	line	18
	
l1176:	
	return
	opt stack 0
GLOBAL	__end_of___lbmod
	__end_of___lbmod:
	signat	___lbmod,8313
	global	_keyCtr

;; *************** function _keyCtr *****************
;; Defined at:
;;		line 510 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  kclick          1    4[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         1       0       0
;;      Temps:          0       0       0
;;      Totals:         1       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		_keyRead
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text8,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	510
global __ptext8
__ptext8:	;psect for function _keyCtr
psect	text8
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	510
	global	__size_of_keyCtr
	__size_of_keyCtr	equ	__end_of_keyCtr-_keyCtr
	
_keyCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _keyCtr: [wreg+status,2+status,0+pclath+cstack]
	line	512
	
l2803:	
;main.c: 512: char kclick = keyRead(0x04 & (~PORTB));
	comf	(6),w	;volatile
	andlw	04h
	fcall	_keyRead
	movwf	(keyCtr@kclick)
	line	513
	
l2805:	
;main.c: 513: if(kclick == 1)
		decf	((keyCtr@kclick)),w
	btfss	status,2
	goto	u2721
	goto	u2720
u2721:
	goto	l2827
u2720:
	line	515
	
l2807:	
;main.c: 514: {
;main.c: 515: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u2731
	goto	u2730
u2731:
	goto	l2813
u2730:
	line	517
	
l2809:	
;main.c: 516: {
;main.c: 517: if(++workStep > 6)
	movlw	low(07h)
	incf	(_workStep),f
	subwf	((_workStep)),w
	skipc
	goto	u2741
	goto	u2740
u2741:
	goto	l786
u2740:
	line	519
	
l2811:	
;main.c: 518: {
;main.c: 519: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	goto	l786
	line	522
	
l2813:	
;main.c: 522: else if(overWorkTime > 0)
	movf	((_overWorkTime)),w
iorwf	((_overWorkTime+1)),w
	btfsc	status,2
	goto	u2751
	goto	u2750
u2751:
	goto	l2819
u2750:
	line	524
	
l2815:	
;main.c: 523: {
;main.c: 524: overWorkTime = 0;
	clrf	(_overWorkTime)
	clrf	(_overWorkTime+1)
	line	525
	
l2817:	
;main.c: 525: workStep = preLedStep;
	movf	(_preLedStep),w
	movwf	(_workStep)
	line	526
;main.c: 526: }
	goto	l786
	line	527
	
l2819:	
;main.c: 527: else if(showBatTime > 0)
	movf	((_showBatTime)),w
	btfsc	status,2
	goto	u2761
	goto	u2760
u2761:
	goto	l2823
u2760:
	line	529
	
l2821:	
;main.c: 528: {
;main.c: 529: showBatTime = 0;
	clrf	(_showBatTime)
	line	530
;main.c: 530: }
	goto	l786
	line	533
	
l2823:	
;main.c: 531: else
;main.c: 532: {
;main.c: 533: showBatTime = 200;
	movlw	low(0C8h)
	movwf	(_showBatTime)
	line	534
	
l2825:	
;main.c: 534: count1s = 0;
	clrf	(_count1s)
	goto	l786
	line	537
	
l2827:	
;main.c: 537: else if(kclick == 2)
		movlw	2
	xorwf	((keyCtr@kclick)),w
	btfss	status,2
	goto	u2771
	goto	u2770
u2771:
	goto	l786
u2770:
	line	539
	
l2829:	
;main.c: 538: {
;main.c: 539: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u2781
	goto	u2780
u2781:
	goto	l784
u2780:
	line	541
	
l2831:	
;main.c: 540: {
;main.c: 541: workStep = 0;
	clrf	(_workStep)
	line	542
;main.c: 542: }
	goto	l786
	line	543
	
l784:	
	line	545
;main.c: 543: else
;main.c: 544: {
;main.c: 545: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	line	546
	
l2833:	
;main.c: 546: startTime = 30;
	movlw	low(01Eh)
	movwf	(_startTime)
	goto	l2821
	line	550
	
l786:	
	return
	opt stack 0
GLOBAL	__end_of_keyCtr
	__end_of_keyCtr:
	signat	_keyCtr,89
	global	_keyRead

;; *************** function _keyRead *****************
;; Defined at:
;;		line 477 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;  keyStatus       1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  keyStatus       1    3[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         1       0       0
;;      Temps:          0       0       0
;;      Totals:         1       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_keyCtr
;; This function uses a non-reentrant model
;;
psect	text9,local,class=CODE,delta=2,merge=1,group=0
	line	477
global __ptext9
__ptext9:	;psect for function _keyRead
psect	text9
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	477
	global	__size_of_keyRead
	__size_of_keyRead	equ	__end_of_keyRead-_keyRead
	
_keyRead:	
;incstack = 0
	opt	stack 4
; Regs used in _keyRead: [wreg+status,2+status,0]
;keyRead@keyStatus stored from wreg
	movwf	(keyRead@keyStatus)
	line	479
	
l2205:	
;main.c: 479: if(keyStatus)
	movf	((keyRead@keyStatus)),w
	btfsc	status,2
	goto	u1581
	goto	u1580
u1581:
	goto	l2221
u1580:
	line	481
	
l2207:	
;main.c: 480: {
;main.c: 481: keyCount++;
	incf	(_keyCount),f
	line	482
	
l2209:	
;main.c: 482: if(keyCount >= 100)
	movlw	low(064h)
	subwf	(_keyCount),w
	skipc
	goto	u1591
	goto	u1590
u1591:
	goto	l2225
u1590:
	line	484
	
l2211:	
;main.c: 483: {
;main.c: 484: keyCount = 100;
	movlw	low(064h)
	movwf	(_keyCount)
	line	485
	
l2213:	
;main.c: 485: if(!longPressFlag)
	movf	((_longPressFlag)),w
	btfss	status,2
	goto	u1601
	goto	u1600
u1601:
	goto	l2225
u1600:
	line	487
	
l2215:	
;main.c: 486: {
;main.c: 487: longPressFlag = 1;
	clrf	(_longPressFlag)
	incf	(_longPressFlag),f
	line	488
	
l2217:	
;main.c: 488: return 2;
	movlw	low(02h)
	goto	l767
	line	494
	
l2221:	
;main.c: 492: else
;main.c: 493: {
;main.c: 494: if(keyCount >= 100)
	movlw	low(064h)
	subwf	(_keyCount),w
	skipc
	goto	u1611
	goto	u1610
u1611:
	goto	l2231
u1610:
	line	496
	
l2223:	
;main.c: 495: {
;main.c: 496: keyCount = 0;
	clrf	(_keyCount)
	line	497
;main.c: 497: longPressFlag = 0;
	clrf	(_longPressFlag)
	line	498
	
l2225:	
;main.c: 498: return 0;
	movlw	low(0)
	goto	l767
	line	500
	
l2231:	
;main.c: 500: else if(keyCount >= 6)
	movlw	low(06h)
	subwf	(_keyCount),w
	skipc
	goto	u1621
	goto	u1620
u1621:
	goto	l2239
u1620:
	line	502
	
l2233:	
;main.c: 501: {
;main.c: 502: keyCount = 0;
	clrf	(_keyCount)
	line	503
	
l2235:	
;main.c: 503: return 1;
	movlw	low(01h)
	goto	l767
	line	505
	
l2239:	
;main.c: 504: }
;main.c: 505: keyCount = 0;
	clrf	(_keyCount)
	goto	l2225
	line	508
	
l767:	
	return
	opt stack 0
GLOBAL	__end_of_keyRead
	__end_of_keyRead:
	signat	_keyRead,4217
	global	_chrgCtr

;; *************** function _chrgCtr *****************
;; Defined at:
;;		line 301 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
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
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       2       0
;;      Totals:         0       2       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		___lbdiv
;;		_chrgPwmInit
;;		_chrgPwmStop
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text10,local,class=CODE,delta=2,merge=1,group=0
	line	301
global __ptext10
__ptext10:	;psect for function _chrgCtr
psect	text10
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	301
	global	__size_of_chrgCtr
	__size_of_chrgCtr	equ	__end_of_chrgCtr-_chrgCtr
	
_chrgCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _chrgCtr: [wreg+status,2+status,0+pclath+cstack]
	line	303
	
l3273:	
;main.c: 303: if(PORTA & 0x02)
	bsf	status, 5	;RP0=1, select bank1
	btfss	(134)^080h,(1)&7	;volatile
	goto	u3611
	goto	u3610
u3611:
	goto	l3421
u3610:
	line	305
	
l3275:	
;main.c: 304: {
;main.c: 305: if(chrgFlag == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u3621
	goto	u3620
u3621:
	goto	l3283
u3620:
	line	307
	
l3277:	
;main.c: 306: {
;main.c: 307: chrgFlag = 1;
	clrf	(_chrgFlag)
	incf	(_chrgFlag),f
	line	308
	
l3279:	
;main.c: 308: ledStep = 0;
	clrf	(_ledStep)
	line	309
;main.c: 309: chrgMaxDuty = 0;
	clrf	(_chrgMaxDuty)
	line	310
	
l3281:	
;main.c: 310: chrgPwmStop();
	fcall	_chrgPwmStop
	line	312
	
l3283:	
;main.c: 311: }
;main.c: 312: workStep = 0;
	clrf	(_workStep)
	line	313
	
l3285:	
;main.c: 313: lowBatFlag = 0;
	clrf	(_lowBatFlag)
	line	314
	
l3287:	
;main.c: 314: if(prePwStep < pwStep)
	movf	(_pwStep),w
	subwf	(_prePwStep),w
	skipnc
	goto	u3631
	goto	u3630
u3631:
	goto	l3295
u3630:
	line	316
	
l3289:	
;main.c: 315: {
;main.c: 316: if(++count50s > 2000)
	incf	(_count50s),f
	skipnz
	incf	(_count50s+1),f
	movlw	07h
	subwf	((_count50s+1)),w
	movlw	0D1h
	skipnz
	subwf	((_count50s)),w
	skipc
	goto	u3641
	goto	u3640
u3641:
	goto	l3297
u3640:
	line	318
	
l3291:	
;main.c: 317: {
;main.c: 318: count50s = 0;
	clrf	(_count50s)
	clrf	(_count50s+1)
	line	319
	
l3293:	
;main.c: 319: prePwStep++;
	incf	(_prePwStep),f
	goto	l3297
	line	324
	
l3295:	
;main.c: 322: else
;main.c: 323: {
;main.c: 324: count50s = 0;
	clrf	(_count50s)
	clrf	(_count50s+1)
	line	326
	
l3297:	
;main.c: 325: }
;main.c: 326: if(protectFlag)
	movf	((_protectFlag)),w
	btfsc	status,2
	goto	u3651
	goto	u3650
u3651:
	goto	l3321
u3650:
	line	328
	
l3299:	
;main.c: 327: {
;main.c: 328: chrgPwmStop();
	fcall	_chrgPwmStop
	line	329
	
l3301:	
;main.c: 329: ledStep = 6;
	movlw	low(06h)
	movwf	(_ledStep)
	line	330
	
l3303:	
;main.c: 330: if(prePwStep < 99 && protectFlag == 1)
	movlw	low(063h)
	subwf	(_prePwStep),w
	skipnc
	goto	u3661
	goto	u3660
u3661:
	goto	l3317
u3660:
	
l3305:	
		decf	((_protectFlag)),w
	btfss	status,2
	goto	u3671
	goto	u3670
u3671:
	goto	l3317
u3670:
	line	332
	
l3307:	
;main.c: 331: {
;main.c: 332: if(++reChrgCount > 250)
	movlw	low(0FBh)
	incf	(_reChrgCount),f
	subwf	((_reChrgCount)),w
	skipc
	goto	u3681
	goto	u3680
u3681:
	goto	l730
u3680:
	line	334
	
l3309:	
;main.c: 333: {
;main.c: 334: reChrgCount = 0;
	clrf	(_reChrgCount)
	line	335
;main.c: 335: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	line	336
;main.c: 336: protectFlag = 0;
	clrf	(_protectFlag)
	line	337
	
l3311:	
;main.c: 337: if(prePwStep > 14)
	movlw	low(0Fh)
	subwf	(_prePwStep),w
	skipc
	goto	u3691
	goto	u3690
u3691:
	goto	l3315
u3690:
	line	339
	
l3313:	
;main.c: 338: {
;main.c: 339: lockLedStep = (prePwStep/14) - 1;
	movlw	low(0Eh)
	movwf	(___lbdiv@divisor)
	movf	(_prePwStep),w
	fcall	___lbdiv
	addlw	0FFh
	movwf	(_lockLedStep)
	line	340
;main.c: 340: }
	goto	l730
	line	343
	
l3315:	
;main.c: 341: else
;main.c: 342: {
;main.c: 343: lockLedStep = 0;
	clrf	(_lockLedStep)
	goto	l730
	line	349
	
l3317:	
;main.c: 347: else
;main.c: 348: {
;main.c: 349: reChrgCount = 0;
	clrf	(_reChrgCount)
	goto	l730
	line	353
	
l3321:	
;main.c: 352: }
;main.c: 353: if(batADValue < 1200)
	movlw	04h
	subwf	(_batADValue+1),w
	movlw	0B0h
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u3701
	goto	u3700
u3701:
	goto	l3327
u3700:
	line	355
	
l3323:	
;main.c: 354: {
;main.c: 355: chrgMode = 0;
	clrf	(_chrgMode)
	line	356
	
l3325:	
;main.c: 356: chrgMaxAD = 10;
	movlw	low(0Ah)
	movwf	(_chrgMaxAD)
	line	357
;main.c: 357: }
	goto	l3359
	line	358
	
l3327:	
;main.c: 358: else if(batADValue < 1300)
	movlw	05h
	subwf	(_batADValue+1),w
	movlw	014h
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u3711
	goto	u3710
u3711:
	goto	l3333
u3710:
	line	360
	
l3329:	
;main.c: 359: {
;main.c: 360: chrgMode = 0;
	clrf	(_chrgMode)
	line	361
	
l3331:	
;main.c: 361: chrgMaxAD = 12;
	movlw	low(0Ch)
	movwf	(_chrgMaxAD)
	line	362
;main.c: 362: }
	goto	l3359
	line	363
	
l3333:	
;main.c: 363: else if(batADValue < 1400)
	movlw	05h
	subwf	(_batADValue+1),w
	movlw	078h
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u3721
	goto	u3720
u3721:
	goto	l3341
u3720:
	line	365
	
l3335:	
;main.c: 364: {
;main.c: 365: chrgMode = 1;
	clrf	(_chrgMode)
	incf	(_chrgMode),f
	line	366
	
l3337:	
;main.c: 366: chrgMaxAD = 25;
	movlw	low(019h)
	movwf	(_chrgMaxAD)
	line	367
	
l3339:	
;main.c: 367: lockCount = 0;
	clrf	(_lockCount)
	line	368
;main.c: 368: }
	goto	l3359
	line	369
	
l3341:	
;main.c: 369: else if(batADValue < 1530)
	movlw	05h
	subwf	(_batADValue+1),w
	movlw	0FAh
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u3731
	goto	u3730
u3731:
	goto	l3349
u3730:
	line	371
	
l3343:	
;main.c: 370: {
;main.c: 371: chrgMode = 1;
	clrf	(_chrgMode)
	incf	(_chrgMode),f
	line	372
	
l3345:	
;main.c: 372: chrgMaxAD = 30;
	movlw	low(01Eh)
	movwf	(_chrgMaxAD)
	goto	l3339
	line	375
	
l3349:	
;main.c: 375: else if(count1s == 0)
	movf	((_count1s)),w
	btfss	status,2
	goto	u3741
	goto	u3740
u3741:
	goto	l734
u3740:
	line	377
	
l3351:	
;main.c: 376: {
;main.c: 377: if(++lockCount > 200)
	movlw	low(0C9h)
	incf	(_lockCount),f
	subwf	((_lockCount)),w
	skipc
	goto	u3751
	goto	u3750
u3751:
	goto	l3357
u3750:
	line	379
	
l3353:	
;main.c: 378: {
;main.c: 379: lockCount = 0;
	clrf	(_lockCount)
	line	380
	
l3355:	
;main.c: 380: chrgMode = 2;
	movlw	low(02h)
	movwf	(_chrgMode)
	line	383
	
l3357:	
;main.c: 381: }
;main.c: 383: chrgMaxAD = 40;
	movlw	low(028h)
	movwf	(_chrgMaxAD)
	goto	l3359
	line	385
	
l734:	
	
l3359:	
;main.c: 384: }
;main.c: 385: if(chrgMode == 2 && outADValue < 8)
		movlw	2
	xorwf	((_chrgMode)),w
	btfss	status,2
	goto	u3761
	goto	u3760
u3761:
	goto	l3369
u3760:
	
l3361:	
	movlw	0
	subwf	(_outADValue+1),w
	movlw	08h
	skipnz
	subwf	(_outADValue),w
	skipnc
	goto	u3771
	goto	u3770
u3771:
	goto	l3369
u3770:
	line	387
	
l3363:	
;main.c: 386: {
;main.c: 387: if(++fullCount >= 200)
	incf	(_fullCount),f
	skipnz
	incf	(_fullCount+1),f
	movlw	0
	subwf	((_fullCount+1)),w
	movlw	0C8h
	skipnz
	subwf	((_fullCount)),w
	skipc
	goto	u3781
	goto	u3780
u3781:
	goto	l3371
u3780:
	line	389
	
l3365:	
;main.c: 388: {
;main.c: 389: fullCount = 0;
	clrf	(_fullCount)
	clrf	(_fullCount+1)
	line	390
	
l3367:	
;main.c: 390: chrgFullFlag = 1;
	clrf	(_chrgFullFlag)
	incf	(_chrgFullFlag),f
	goto	l3371
	line	395
	
l3369:	
;main.c: 393: else
;main.c: 394: {
;main.c: 395: fullCount = 0;
	clrf	(_fullCount)
	clrf	(_fullCount+1)
	line	397
	
l3371:	
;main.c: 396: }
;main.c: 397: if(chrgFullFlag)
	movf	((_chrgFullFlag)),w
	btfsc	status,2
	goto	u3791
	goto	u3790
u3791:
	goto	l3377
u3790:
	line	399
	
l3373:	
;main.c: 398: {
;main.c: 399: lockLedStep = 6;
	movlw	low(06h)
	movwf	(_lockLedStep)
	line	400
	
l3375:	
;main.c: 400: chrgPwmStop();
	fcall	_chrgPwmStop
	line	401
;main.c: 401: }
	goto	l730
	line	404
	
l3377:	
;main.c: 402: else
;main.c: 403: {
;main.c: 404: if(prePwStep < 15)
	movlw	low(0Fh)
	subwf	(_prePwStep),w
	skipnc
	goto	u3801
	goto	u3800
u3801:
	goto	l3381
u3800:
	line	406
	
l3379:	
;main.c: 405: {
;main.c: 406: lockLedStep = 0;
	clrf	(_lockLedStep)
	line	407
;main.c: 407: }
	goto	l3383
	line	410
	
l3381:	
;main.c: 408: else
;main.c: 409: {
;main.c: 410: lockLedStep = (prePwStep/14) - 1;
	movlw	low(0Eh)
	movwf	(___lbdiv@divisor)
	movf	(_prePwStep),w
	fcall	___lbdiv
	addlw	0FFh
	movwf	(_lockLedStep)
	line	412
	
l3383:	
;main.c: 411: }
;main.c: 412: if(batADValue > 1545 || outADValue > (chrgMaxAD + 2))
	movlw	06h
	subwf	(_batADValue+1),w
	movlw	0Ah
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u3811
	goto	u3810
u3811:
	goto	l3387
u3810:
	
l3385:	
	movf	(_chrgMaxAD),w
	addlw	low(02h)
	movwf	(??_chrgCtr+0)+0
	movlw	high(02h)
	skipnc
	movlw	(high(02h)+1)&0ffh
	movwf	((??_chrgCtr+0)+0)+1
	movf	(_outADValue+1),w
	subwf	1+(??_chrgCtr+0)+0,w
	skipz
	goto	u3825
	movf	(_outADValue),w
	subwf	0+(??_chrgCtr+0)+0,w
u3825:
	skipnc
	goto	u3821
	goto	u3820
u3821:
	goto	l3399
u3820:
	line	414
	
l3387:	
;main.c: 413: {
;main.c: 414: if(++subTime > chrgWaitTime)
	incf	(_subTime),f
	movf	((_subTime)),w
	subwf	(_chrgWaitTime),w
	skipnc
	goto	u3831
	goto	u3830
u3831:
	goto	l3397
u3830:
	line	416
	
l3389:	
;main.c: 415: {
;main.c: 416: if(chrgMaxDuty > 1)
	movlw	low(02h)
	subwf	(_chrgMaxDuty),w
	skipc
	goto	u3841
	goto	u3840
u3841:
	goto	l3393
u3840:
	line	418
	
l3391:	
;main.c: 417: {
;main.c: 418: chrgMaxDuty--;
	decf	(_chrgMaxDuty),f
	line	420
	
l3393:	
;main.c: 419: }
;main.c: 420: subTime = 0;
	clrf	(_subTime)
	line	421
	
l3395:	
;main.c: 421: chrgWaitTime = 50;
	movlw	low(032h)
	movwf	(_chrgWaitTime)
	line	423
	
l3397:	
;main.c: 422: }
;main.c: 423: addTime = 0;
	clrf	(_addTime)
	line	424
;main.c: 424: }
	goto	l3413
	line	425
	
l3399:	
;main.c: 425: else if(batADValue < 1545 && outADValue < (chrgMaxAD - 4))
	movlw	06h
	subwf	(_batADValue+1),w
	movlw	09h
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u3851
	goto	u3850
u3851:
	goto	l3413
u3850:
	
l3401:	
	movf	(_chrgMaxAD),w
	addlw	low(0FFFCh)
	movwf	(??_chrgCtr+0)+0
	movlw	high(0FFFCh)
	skipnc
	movlw	(high(0FFFCh)+1)&0ffh
	movwf	((??_chrgCtr+0)+0)+1
	movf	1+(??_chrgCtr+0)+0,w
	subwf	(_outADValue+1),w
	skipz
	goto	u3865
	movf	0+(??_chrgCtr+0)+0,w
	subwf	(_outADValue),w
u3865:
	skipnc
	goto	u3861
	goto	u3860
u3861:
	goto	l3413
u3860:
	line	427
	
l3403:	
;main.c: 426: {
;main.c: 427: if(++addTime > chrgWaitTime)
	incf	(_addTime),f
	movf	((_addTime)),w
	subwf	(_chrgWaitTime),w
	skipnc
	goto	u3871
	goto	u3870
u3871:
	goto	l3411
u3870:
	line	429
	
l3405:	
;main.c: 428: {
;main.c: 429: addTime = 0;
	clrf	(_addTime)
	line	430
	
l3407:	
;main.c: 430: if(chrgMaxDuty < 75)
	movlw	low(04Bh)
	subwf	(_chrgMaxDuty),w
	skipnc
	goto	u3881
	goto	u3880
u3881:
	goto	l3411
u3880:
	line	432
	
l3409:	
;main.c: 431: {
;main.c: 432: chrgMaxDuty++;
	incf	(_chrgMaxDuty),f
	line	435
	
l3411:	
;main.c: 433: }
;main.c: 434: }
;main.c: 435: subTime = 0;
	clrf	(_subTime)
	line	439
	
l3413:	
;main.c: 436: }
;main.c: 439: if((PWMCON0 & 0x01) == 0)
	btfsc	(21),(0)&7	;volatile
	goto	u3891
	goto	u3890
u3891:
	goto	l3417
u3890:
	line	441
	
l3415:	
;main.c: 440: {
;main.c: 441: chrgPwmInit();
	fcall	_chrgPwmInit
	line	443
	
l3417:	
;main.c: 442: }
;main.c: 443: PWMD01H = 0X00;
	clrf	(30)	;volatile
	line	444
	
l3419:	
;main.c: 444: PWMD0L = chrgMaxDuty;
	movf	(_chrgMaxDuty),w
	movwf	(25)	;volatile
	goto	l730
	line	450
	
l3421:	
;main.c: 450: chrgFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgFlag)
	line	451
;main.c: 451: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	line	452
;main.c: 452: protectFlag = 0;
	clrf	(_protectFlag)
	line	453
;main.c: 453: chrgMode = 0;
	clrf	(_chrgMode)
	line	454
;main.c: 454: chrgMaxAD = 0;
	clrf	(_chrgMaxAD)
	line	455
;main.c: 455: chrgMaxDuty = 0;
	clrf	(_chrgMaxDuty)
	line	456
;main.c: 456: lockCount = 0;
	clrf	(_lockCount)
	line	457
;main.c: 457: lockLedStep = 0;
	clrf	(_lockLedStep)
	line	458
	
l3423:	
;main.c: 458: chrgWaitTime = 20;
	movlw	low(014h)
	movwf	(_chrgWaitTime)
	line	459
	
l3425:	
;main.c: 459: chrgPwmStop();
	fcall	_chrgPwmStop
	line	460
	
l3427:	
;main.c: 460: if(prePwStep > 0 && prePwStep > pwStep)
	movf	((_prePwStep)),w
	btfsc	status,2
	goto	u3901
	goto	u3900
u3901:
	goto	l3437
u3900:
	
l3429:	
	movf	(_prePwStep),w
	subwf	(_pwStep),w
	skipnc
	goto	u3911
	goto	u3910
u3911:
	goto	l3437
u3910:
	line	462
	
l3431:	
;main.c: 461: {
;main.c: 462: if(++count50s > 2000)
	incf	(_count50s),f
	skipnz
	incf	(_count50s+1),f
	movlw	07h
	subwf	((_count50s+1)),w
	movlw	0D1h
	skipnz
	subwf	((_count50s)),w
	skipc
	goto	u3921
	goto	u3920
u3921:
	goto	l730
u3920:
	line	464
	
l3433:	
;main.c: 463: {
;main.c: 464: count50s = 0;
	clrf	(_count50s)
	clrf	(_count50s+1)
	line	465
	
l3435:	
;main.c: 465: prePwStep--;
	decf	(_prePwStep),f
	goto	l730
	line	470
	
l3437:	
;main.c: 468: else
;main.c: 469: {
;main.c: 470: count50s = 0;
	clrf	(_count50s)
	clrf	(_count50s+1)
	line	473
	
l730:	
	return
	opt stack 0
GLOBAL	__end_of_chrgCtr
	__end_of_chrgCtr:
	signat	_chrgCtr,89
	global	_chrgPwmStop

;; *************** function _chrgPwmStop *****************
;; Defined at:
;;		line 928 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		None
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       0       0
;;      Totals:         0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_chrgCtr
;; This function uses a non-reentrant model
;;
psect	text11,local,class=CODE,delta=2,merge=1,group=0
	line	928
global __ptext11
__ptext11:	;psect for function _chrgPwmStop
psect	text11
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	928
	global	__size_of_chrgPwmStop
	__size_of_chrgPwmStop	equ	__end_of_chrgPwmStop-_chrgPwmStop
	
_chrgPwmStop:	
;incstack = 0
	opt	stack 4
; Regs used in _chrgPwmStop: []
	line	930
	
l2193:	
;main.c: 930: PWMCON0 &= 0xFE;
	bcf	(21)+(0/8),(0)&7	;volatile
	line	931
;main.c: 931: RB0 = 0;
	bcf	(48/8),(48)&7	;volatile
	line	932
	
l870:	
	return
	opt stack 0
GLOBAL	__end_of_chrgPwmStop
	__end_of_chrgPwmStop:
	signat	_chrgPwmStop,89
	global	_chrgPwmInit

;; *************** function _chrgPwmInit *****************
;; Defined at:
;;		line 911 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       0       0
;;      Totals:         0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_chrgCtr
;; This function uses a non-reentrant model
;;
psect	text12,local,class=CODE,delta=2,merge=1,group=0
	line	911
global __ptext12
__ptext12:	;psect for function _chrgPwmInit
psect	text12
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	911
	global	__size_of_chrgPwmInit
	__size_of_chrgPwmInit	equ	__end_of_chrgPwmInit-_chrgPwmInit
	
_chrgPwmInit:	
;incstack = 0
	opt	stack 4
; Regs used in _chrgPwmInit: [wreg+status,2]
	line	913
	
l2195:	
;main.c: 913: PWMCON1 = 0B00000000;
	clrf	(22)	;volatile
	line	915
;main.c: 915: PWMTH = 0X00;
	clrf	(24)	;volatile
	line	916
	
l2197:	
;main.c: 916: PWMTL = 100;
	movlw	low(064h)
	movwf	(23)	;volatile
	line	920
	
l2199:	
;main.c: 920: PWMD01H = 0;
	clrf	(30)	;volatile
	line	921
;main.c: 921: PWMD0L = 1;
	movlw	low(01h)
	movwf	(25)	;volatile
	line	922
	
l2201:	
;main.c: 922: PWM01DT = 0X00;
	clrf	(31)	;volatile
	line	924
	
l2203:	
;main.c: 924: PWMCON0 = 0X01;
	movlw	low(01h)
	movwf	(21)	;volatile
	line	925
;main.c: 925: PWMCON2 =0X00;
	clrf	(29)	;volatile
	line	926
	
l867:	
	return
	opt stack 0
GLOBAL	__end_of_chrgPwmInit
	__end_of_chrgPwmInit:
	signat	_chrgPwmInit,89
	global	___lbdiv

;; *************** function ___lbdiv *****************
;; Defined at:
;;		line 4 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbdiv.c"
;; Parameters:    Size  Location     Type
;;  dividend        1    wreg     unsigned char 
;;  divisor         1    3[COMMON] unsigned char 
;; Auto vars:     Size  Location     Type
;;  dividend        1    4[COMMON] unsigned char 
;;  quotient        1    6[COMMON] unsigned char 
;;  counter         1    5[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 100/0
;;		Unchanged: 100/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         1       0       0
;;      Locals:         3       0       0
;;      Temps:          0       0       0
;;      Totals:         4       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_ledCtr
;;		_chrgCtr
;; This function uses a non-reentrant model
;;
psect	text13,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbdiv.c"
	line	4
global __ptext13
__ptext13:	;psect for function ___lbdiv
psect	text13
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbdiv.c"
	line	4
	global	__size_of___lbdiv
	__size_of___lbdiv	equ	__end_of___lbdiv-___lbdiv
	
___lbdiv:	
;incstack = 0
	opt	stack 4
; Regs used in ___lbdiv: [wreg+status,2+status,0]
;___lbdiv@dividend stored from wreg
	movwf	(___lbdiv@dividend)
	line	9
	
l2343:	
	clrf	(___lbdiv@quotient)
	line	10
	
l2345:	
	movf	((___lbdiv@divisor)),w
	btfsc	status,2
	goto	u1801
	goto	u1800
u1801:
	goto	l2363
u1800:
	line	11
	
l2347:	
	clrf	(___lbdiv@counter)
	incf	(___lbdiv@counter),f
	line	12
	goto	l2351
	
l1165:	
	line	13
	clrc
	rlf	(___lbdiv@divisor),f
	line	14
	
l2349:	
	incf	(___lbdiv@counter),f
	line	12
	
l2351:	
	btfss	(___lbdiv@divisor),(7)&7
	goto	u1811
	goto	u1810
u1811:
	goto	l1165
u1810:
	line	16
	
l1167:	
	line	17
	clrc
	rlf	(___lbdiv@quotient),f
	line	18
	
l2353:	
	movf	(___lbdiv@divisor),w
	subwf	(___lbdiv@dividend),w
	skipc
	goto	u1821
	goto	u1820
u1821:
	goto	l2359
u1820:
	line	19
	
l2355:	
	movf	(___lbdiv@divisor),w
	subwf	(___lbdiv@dividend),f
	line	20
	
l2357:	
	bsf	(___lbdiv@quotient)+(0/8),(0)&7
	line	22
	
l2359:	
	clrc
	rrf	(___lbdiv@divisor),f
	line	23
	
l2361:	
	decfsz	(___lbdiv@counter),f
	goto	u1831
	goto	u1830
u1831:
	goto	l1167
u1830:
	line	25
	
l2363:	
	movf	(___lbdiv@quotient),w
	line	26
	
l1170:	
	return
	opt stack 0
GLOBAL	__end_of___lbdiv
	__end_of___lbdiv:
	signat	___lbdiv,8313
	global	_checkOutA

;; *************** function _checkOutA *****************
;; Defined at:
;;		line 593 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  maxAout         1   18[BANK0 ] unsigned char 
;;  maxtempV        1    0        unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       2       0
;;      Temps:          2       0       0
;;      Totals:         2       2       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		_ADC_Sample
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text14,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	593
global __ptext14
__ptext14:	;psect for function _checkOutA
psect	text14
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	593
	global	__size_of_checkOutA
	__size_of_checkOutA	equ	__end_of_checkOutA-_checkOutA
	
_checkOutA:	
;incstack = 0
	opt	stack 4
; Regs used in _checkOutA: [wreg+status,2+status,0+pclath+cstack]
	line	595
	
l3169:	
;main.c: 595: if(chrgFlag)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u3371
	goto	u3370
u3371:
	goto	l3173
u3370:
	line	597
	
l3171:	
;main.c: 596: {
;main.c: 597: test_adc = ADC_Sample(4, 5);
	movlw	low(05h)
	movwf	(ADC_Sample@adldo)
	movlw	low(04h)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	598
;main.c: 598: }
	goto	l3175
	line	601
	
l3173:	
;main.c: 599: else
;main.c: 600: {
;main.c: 601: test_adc = ADC_Sample(0, 5);
	movlw	low(05h)
	movwf	(ADC_Sample@adldo)
	movlw	low(0)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	603
	
l3175:	
;main.c: 602: }
;main.c: 603: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u3381
	goto	u3380
u3381:
	goto	l3269
u3380:
	line	605
	
l3177:	
;main.c: 604: {
;main.c: 605: if(chrgFlag && adresult > 150)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u3391
	goto	u3390
u3391:
	goto	l3187
u3390:
	
l3179:	
	movlw	0
	subwf	(_adresult+1),w	;volatile
	movlw	097h
	skipnz
	subwf	(_adresult),w	;volatile
	skipc
	goto	u3401
	goto	u3400
u3401:
	goto	l3187
u3400:
	line	607
	
l3181:	
;main.c: 606: {
;main.c: 607: if(++overChrgTime > 10)
	movlw	low(0Bh)
	incf	(_overChrgTime),f
	subwf	((_overChrgTime)),w
	skipc
	goto	u3411
	goto	u3410
u3411:
	goto	l3189
u3410:
	line	609
	
l3183:	
;main.c: 608: {
;main.c: 609: overChrgTime = 0;
	clrf	(_overChrgTime)
	line	610
	
l3185:	
;main.c: 610: protectFlag = 2;
	movlw	low(02h)
	movwf	(_protectFlag)
	goto	l3189
	line	616
	
l3187:	
;main.c: 614: else
;main.c: 615: {
;main.c: 616: overChrgTime = 0;
	clrf	(_overChrgTime)
	line	619
	
l3189:	
;main.c: 617: }
;main.c: 619: outADValue = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_outADValue+1)
	movf	(_adresult),w	;volatile
	movwf	(_outADValue)
	line	621
	
l3191:	
;main.c: 621: if(workStep && (outADValue > 220))
	movf	((_workStep)),w
	btfsc	status,2
	goto	u3421
	goto	u3420
u3421:
	goto	l3199
u3420:
	
l3193:	
	movlw	0
	subwf	(_outADValue+1),w
	movlw	0DDh
	skipnz
	subwf	(_outADValue),w
	skipc
	goto	u3431
	goto	u3430
u3431:
	goto	l3199
u3430:
	line	623
	
l3195:	
;main.c: 622: {
;main.c: 623: if(++workOverOutTime > 50)
	movlw	low(033h)
	incf	(_workOverOutTime),f
	subwf	((_workOverOutTime)),w
	skipc
	goto	u3441
	goto	u3440
u3441:
	goto	l3201
u3440:
	line	625
	
l3197:	
;main.c: 624: {
;main.c: 625: workOverOutTime = 0;
	clrf	(_workOverOutTime)
	line	626
;main.c: 626: workStep = 0;
	clrf	(_workStep)
	goto	l3201
	line	631
	
l3199:	
;main.c: 629: else
;main.c: 630: {
;main.c: 631: workOverOutTime = 0;
	clrf	(_workOverOutTime)
	line	633
	
l3201:	
	line	634
	
l3203:	
;main.c: 634: if(workStep < 6 && outADValue > maxtempV)
	movlw	low(06h)
	subwf	(_workStep),w
	skipnc
	goto	u3451
	goto	u3450
u3451:
	goto	l3211
u3450:
	
l3205:	
	movlw	0
	subwf	(_outADValue+1),w
	movlw	029h
	skipnz
	subwf	(_outADValue),w
	skipc
	goto	u3461
	goto	u3460
u3461:
	goto	l3211
u3460:
	line	636
	
l3207:	
;main.c: 635: {
;main.c: 636: if(++overCount > 5)
	movlw	low(06h)
	incf	(_overCount),f
	subwf	((_overCount)),w
	skipc
	goto	u3471
	goto	u3470
u3471:
	goto	l3265
u3470:
	line	638
	
l3209:	
;main.c: 637: {
;main.c: 638: overCount = 5;
	movlw	low(05h)
	movwf	(_overCount)
	goto	l3265
	line	641
	
l3211:	
;main.c: 641: else if(outADValue > (maxtempV+3))
	movlw	0
	subwf	(_outADValue+1),w
	movlw	02Ch
	skipnz
	subwf	(_outADValue),w
	skipc
	goto	u3481
	goto	u3480
u3481:
	goto	l3217
u3480:
	line	643
	
l3213:	
;main.c: 642: {
;main.c: 643: if(++overCount > 5)
	movlw	low(06h)
	incf	(_overCount),f
	subwf	((_overCount)),w
	skipc
	goto	u3491
	goto	u3490
u3491:
	goto	l3265
u3490:
	goto	l3209
	line	650
	
l3217:	
;main.c: 648: else
;main.c: 649: {
;main.c: 650: unsigned char maxAout = 12;
	movlw	low(0Ch)
	movwf	(checkOutA@maxAout)
	line	651
	
l3219:	
;main.c: 651: if(workStep == 1)
		decf	((_workStep)),w
	btfss	status,2
	goto	u3501
	goto	u3500
u3501:
	goto	l3223
u3500:
	line	653
	
l3221:	
;main.c: 652: {
;main.c: 653: maxAout = maxAout + 6;
	movlw	low(06h)
	addwf	(checkOutA@maxAout),f
	line	654
;main.c: 654: }
	goto	l816
	line	655
	
l3223:	
;main.c: 655: else if(workStep == 2)
		movlw	2
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u3511
	goto	u3510
u3511:
	goto	l3227
u3510:
	goto	l3221
	line	659
	
l3227:	
;main.c: 659: else if(workStep == 3)
		movlw	3
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u3521
	goto	u3520
u3521:
	goto	l3231
u3520:
	line	661
	
l3229:	
;main.c: 660: {
;main.c: 661: maxAout = maxAout + 7;
	movlw	low(07h)
	addwf	(checkOutA@maxAout),f
	line	662
;main.c: 662: }
	goto	l816
	line	663
	
l3231:	
;main.c: 663: else if(workStep == 4)
		movlw	4
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u3531
	goto	u3530
u3531:
	goto	l3235
u3530:
	line	665
	
l3233:	
;main.c: 664: {
;main.c: 665: maxAout = maxAout + 8;
	movlw	low(08h)
	addwf	(checkOutA@maxAout),f
	line	666
;main.c: 666: }
	goto	l816
	line	667
	
l3235:	
;main.c: 667: else if(workStep == 5)
		movlw	5
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u3541
	goto	u3540
u3541:
	goto	l3239
u3540:
	line	669
	
l3237:	
;main.c: 668: {
;main.c: 669: maxAout = maxAout + 9;
	movlw	low(09h)
	addwf	(checkOutA@maxAout),f
	line	670
;main.c: 670: }
	goto	l816
	line	671
	
l3239:	
;main.c: 671: else if(workStep == 6)
		movlw	6
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u3551
	goto	u3550
u3551:
	goto	l820
u3550:
	line	673
	
l3241:	
;main.c: 672: {
;main.c: 673: maxAout = maxAout + 10;
	movlw	low(0Ah)
	addwf	(checkOutA@maxAout),f
	goto	l816
	line	675
	
l820:	
	
l816:	
;main.c: 674: }
;main.c: 675: if(overCount > 0)
	movf	((_overCount)),w
	btfsc	status,2
	goto	u3561
	goto	u3560
u3561:
	goto	l3245
u3560:
	line	677
	
l3243:	
;main.c: 676: {
;main.c: 677: overCount--;
	decf	(_overCount),f
	line	679
	
l3245:	
;main.c: 678: }
;main.c: 679: if(outADValue > maxAout)
	movf	(checkOutA@maxAout),w
	movwf	(??_checkOutA+0)+0
	clrf	(??_checkOutA+0)+0+1
	movf	(_outADValue+1),w
	subwf	1+(??_checkOutA+0)+0,w
	skipz
	goto	u3575
	movf	(_outADValue),w
	subwf	0+(??_checkOutA+0)+0,w
u3575:
	skipnc
	goto	u3571
	goto	u3570
u3571:
	goto	l3257
u3570:
	line	681
	
l3247:	
;main.c: 680: {
;main.c: 681: if(++addPowerCount > 3)
	movlw	low(04h)
	incf	(_addPowerCount),f
	subwf	((_addPowerCount)),w
	skipc
	goto	u3581
	goto	u3580
u3581:
	goto	l3265
u3580:
	line	683
	
l3249:	
;main.c: 682: {
;main.c: 683: addPowerCount = 3;
	movlw	low(03h)
	movwf	(_addPowerCount)
	line	684
	
l3251:	
;main.c: 684: if(startTime == 0)
	movf	((_startTime)),w
	btfss	status,2
	goto	u3591
	goto	u3590
u3591:
	goto	l3255
u3590:
	line	686
	
l3253:	
;main.c: 685: {
;main.c: 686: tempDuty = 87 + (workStep*2);
	clrc
	rlf	(_workStep),w
	addlw	057h
	movwf	(_tempDuty)
	line	688
;main.c: 688: }
	goto	l3265
	line	691
	
l3255:	
;main.c: 689: else
;main.c: 690: {
;main.c: 691: tempDuty = maxDuty;
	movf	(_maxDuty),w
	movwf	(_tempDuty)
	goto	l3265
	line	698
	
l3257:	
;main.c: 696: else
;main.c: 697: {
;main.c: 698: addPowerCount = 0;
	clrf	(_addPowerCount)
	line	699
	
l3259:	
;main.c: 699: if(tempDuty > maxDuty)
	movf	(_tempDuty),w
	subwf	(_maxDuty),w
	skipnc
	goto	u3601
	goto	u3600
u3601:
	goto	l3255
u3600:
	line	701
	
l3261:	
;main.c: 700: {
;main.c: 701: tempDuty--;
	decf	(_tempDuty),f
	line	711
;main.c: 702: }
	
l3265:	
;main.c: 706: }
;main.c: 708: }
;main.c: 710: }
;main.c: 711: PWMD01H = 0X00;
	clrf	(30)	;volatile
	line	712
	
l3267:	
;main.c: 712: PWMD1L = maxDuty;
	movf	(_maxDuty),w
	movwf	(26)	;volatile
	line	713
;main.c: 713: }
	goto	l835
	line	716
	
l3269:	
;main.c: 714: else
;main.c: 715: {
;main.c: 716: ADCON0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(149)^080h	;volatile
	line	717
;main.c: 717: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	718
	
l3271:	
;main.c: 718: _delay((unsigned long)((100)*(16000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	133
movwf	((??_checkOutA+0)+0),f
	u4337:
decfsz	(??_checkOutA+0)+0,f
	goto	u4337
opt asmopt_pop

	line	720
	
l835:	
	return
	opt stack 0
GLOBAL	__end_of_checkOutA
	__end_of_checkOutA:
	signat	_checkOutA,89
	global	_checkBatAD

;; *************** function _checkBatAD *****************
;; Defined at:
;;		line 722 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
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
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          2       0       0
;;      Totals:         2       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		_ADC_Sample
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text15,local,class=CODE,delta=2,merge=1,group=0
	line	722
global __ptext15
__ptext15:	;psect for function _checkBatAD
psect	text15
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	722
	global	__size_of_checkBatAD
	__size_of_checkBatAD	equ	__end_of_checkBatAD-_checkBatAD
	
_checkBatAD:	
;incstack = 0
	opt	stack 4
; Regs used in _checkBatAD: [wreg+status,2+status,0+pclath+cstack]
	line	724
	
l3439:	
;main.c: 724: test_adc = ADC_Sample(2, 5);
	movlw	low(05h)
	movwf	(ADC_Sample@adldo)
	movlw	low(02h)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	725
	
l3441:	
;main.c: 725: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u3931
	goto	u3930
u3931:
	goto	l3481
u3930:
	line	727
	
l3443:	
;main.c: 726: {
;main.c: 727: batADValue = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_batADValue+1)
	movf	(_adresult),w	;volatile
	movwf	(_batADValue)
	line	728
;main.c: 728: if(batADValue < 558)
	movlw	02h
	subwf	(_batADValue+1),w
	movlw	02Eh
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u3941
	goto	u3940
u3941:
	goto	l839
u3940:
	line	730
	
l3445:	
;main.c: 729: {
;main.c: 730: protectFlag = 2;
	movlw	low(02h)
	movwf	(_protectFlag)
	line	731
	
l839:	
	line	733
;main.c: 731: }
;main.c: 733: if(batADValue < 1117)
	movlw	04h
	subwf	(_batADValue+1),w
	movlw	05Dh
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u3951
	goto	u3950
u3951:
	goto	l3463
u3950:
	line	735
	
l3447:	
;main.c: 734: {
;main.c: 735: pwStep = 0;
	clrf	(_pwStep)
	line	736
	
l3449:	
;main.c: 736: if(++count8s > 800)
	incf	(_count8s),f
	skipnz
	incf	(_count8s+1),f
	movlw	03h
	subwf	((_count8s+1)),w
	movlw	021h
	skipnz
	subwf	((_count8s)),w
	skipc
	goto	u3961
	goto	u3960
u3961:
	goto	l3475
u3960:
	line	738
	
l3451:	
;main.c: 737: {
;main.c: 738: count8s = 0;
	clrf	(_count8s)
	clrf	(_count8s+1)
	line	739
	
l3453:	
;main.c: 739: lowBatFlag = 1;
	clrf	(_lowBatFlag)
	incf	(_lowBatFlag),f
	line	740
	
l3455:	
;main.c: 740: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u3971
	goto	u3970
u3971:
	goto	l3459
u3970:
	line	742
	
l3457:	
;main.c: 741: {
;main.c: 742: overWorkTime = 120;
	movlw	078h
	movwf	(_overWorkTime)
	clrf	(_overWorkTime+1)
	line	743
;main.c: 743: preLedStep = workStep;
	movf	(_workStep),w
	movwf	(_preLedStep)
	line	745
	
l3459:	
;main.c: 744: }
;main.c: 745: prePwStep = 0;
	clrf	(_prePwStep)
	line	746
	
l3461:	
;main.c: 746: workStep = 0;
	clrf	(_workStep)
	goto	l3475
	line	751
	
l3463:	
;main.c: 749: else
;main.c: 750: {
;main.c: 751: count8s = 0;
	clrf	(_count8s)
	clrf	(_count8s+1)
	line	752
	
l3465:	
;main.c: 752: if(batADValue >= 1340)
	movlw	05h
	subwf	(_batADValue+1),w
	movlw	03Ch
	skipnz
	subwf	(_batADValue),w
	skipc
	goto	u3981
	goto	u3980
u3981:
	goto	l3469
u3980:
	line	754
	
l3467:	
;main.c: 753: {
;main.c: 754: pwStep = ((batADValue - 1340) /2) + 13;
	movf	(_batADValue),w
	addlw	low(0FAC4h)
	movwf	(??_checkBatAD+0)+0
	movf	(_batADValue+1),w
	skipnc
	addlw	1
	addlw	high(0FAC4h)
	movwf	1+(??_checkBatAD+0)+0
	clrc
	rrf	(??_checkBatAD+0)+1,f
	rrf	(??_checkBatAD+0)+0,f
	movf	0+(??_checkBatAD+0)+0,w
	addlw	0Dh
	movwf	(_pwStep)
	line	755
;main.c: 755: }
	goto	l3471
	line	758
	
l3469:	
;main.c: 756: else
;main.c: 757: {
;main.c: 758: pwStep = (batADValue - 1117) / 16;
	movf	(_batADValue),w
	addlw	low(0FBA3h)
	movwf	(??_checkBatAD+0)+0
	movf	(_batADValue+1),w
	skipnc
	addlw	1
	addlw	high(0FBA3h)
	movwf	1+(??_checkBatAD+0)+0
	movlw	04h
u3995:
	clrc
	rrf	(??_checkBatAD+0)+1,f
	rrf	(??_checkBatAD+0)+0,f
	addlw	-1
	skipz
	goto	u3995
	movf	0+(??_checkBatAD+0)+0,w
	movwf	(_pwStep)
	line	760
	
l3471:	
;main.c: 759: }
;main.c: 760: if(pwStep > 99)
	movlw	low(064h)
	subwf	(_pwStep),w
	skipc
	goto	u4001
	goto	u4000
u4001:
	goto	l3475
u4000:
	line	762
	
l3473:	
;main.c: 761: {
;main.c: 762: pwStep = 99;
	movlw	low(063h)
	movwf	(_pwStep)
	line	765
	
l3475:	
;main.c: 763: }
;main.c: 764: }
;main.c: 765: if(chrgFlag && batADValue > 1861)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u4011
	goto	u4010
u4011:
	goto	l3485
u4010:
	
l3477:	
	movlw	07h
	subwf	(_batADValue+1),w
	movlw	046h
	skipnz
	subwf	(_batADValue),w
	skipc
	goto	u4021
	goto	u4020
u4021:
	goto	l3485
u4020:
	line	767
	
l3479:	
;main.c: 766: {
;main.c: 767: protectFlag = 1;
	clrf	(_protectFlag)
	incf	(_protectFlag),f
	goto	l3485
	line	772
	
l3481:	
;main.c: 770: else
;main.c: 771: {
;main.c: 772: ADCON0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(149)^080h	;volatile
	line	773
;main.c: 773: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	774
	
l3483:	
;main.c: 774: _delay((unsigned long)((100)*(16000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	133
movwf	((??_checkBatAD+0)+0),f
	u4347:
decfsz	(??_checkBatAD+0)+0,f
	goto	u4347
opt asmopt_pop

	line	776
	
l3485:	
;main.c: 775: }
;main.c: 776: test_adc = ADC_Sample(3, 5);
	movlw	low(05h)
	movwf	(ADC_Sample@adldo)
	movlw	low(03h)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	777
	
l3487:	
;main.c: 777: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u4031
	goto	u4030
u4031:
	goto	l3507
u4030:
	line	779
	
l3489:	
;main.c: 778: {
;main.c: 779: if(chrgFlag && adresult > 100)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u4041
	goto	u4040
u4041:
	goto	l858
u4040:
	
l3491:	
	movlw	0
	subwf	(_adresult+1),w	;volatile
	movlw	065h
	skipnz
	subwf	(_adresult),w	;volatile
	skipc
	goto	u4051
	goto	u4050
u4051:
	goto	l858
u4050:
	line	782
	
l3493:	
;main.c: 780: {
;main.c: 782: if(batADValue < 279)
	movlw	01h
	subwf	(_batADValue+1),w
	movlw	017h
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u4061
	goto	u4060
u4061:
	goto	l851
u4060:
	line	784
	
l3495:	
;main.c: 783: {
;main.c: 784: protectFlag = 2;
	movlw	low(02h)
	movwf	(_protectFlag)
	line	785
	
l851:	
	line	787
;main.c: 785: }
;main.c: 787: if(adresult > 800 || (batADValue - adresult) > 800)
	movlw	03h
	subwf	(_adresult+1),w	;volatile
	movlw	021h
	skipnz
	subwf	(_adresult),w	;volatile
	skipnc
	goto	u4071
	goto	u4070
u4071:
	goto	l3499
u4070:
	
l3497:	
	movf	(_adresult),w	;volatile
	subwf	(_batADValue),w
	movwf	(??_checkBatAD+0)+0
	movf	(_adresult+1),w	;volatile
	skipc
	incf	(_adresult+1),w	;volatile
	subwf	(_batADValue+1),w
	movwf	1+(??_checkBatAD+0)+0
	movlw	03h
	subwf	1+(??_checkBatAD+0)+0,w
	movlw	021h
	skipnz
	subwf	0+(??_checkBatAD+0)+0,w
	skipc
	goto	u4081
	goto	u4080
u4081:
	goto	l3505
u4080:
	line	790
	
l3499:	
;main.c: 788: {
;main.c: 790: if(++countHalfFull > 250)
	movlw	low(0FBh)
	incf	(_countHalfFull),f
	subwf	((_countHalfFull)),w
	skipc
	goto	u4091
	goto	u4090
u4091:
	goto	l850
u4090:
	line	792
	
l3501:	
;main.c: 791: {
;main.c: 792: countHalfFull = 0;
	clrf	(_countHalfFull)
	line	793
	
l3503:	
;main.c: 793: protectFlag = 2;
	movlw	low(02h)
	movwf	(_protectFlag)
	goto	l858
	line	798
	
l3505:	
;main.c: 796: else
;main.c: 797: {
;main.c: 798: countHalfFull = 0;
	clrf	(_countHalfFull)
	goto	l858
	line	800
	
l850:	
	line	801
;main.c: 799: }
;main.c: 800: }
;main.c: 801: }
	goto	l858
	line	804
	
l3507:	
;main.c: 802: else
;main.c: 803: {
;main.c: 804: ADCON0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(149)^080h	;volatile
	line	805
;main.c: 805: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	806
	
l3509:	
;main.c: 806: _delay((unsigned long)((100)*(16000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	133
movwf	((??_checkBatAD+0)+0),f
	u4357:
decfsz	(??_checkBatAD+0)+0,f
	goto	u4357
opt asmopt_pop

	line	808
	
l858:	
	return
	opt stack 0
GLOBAL	__end_of_checkBatAD
	__end_of_checkBatAD:
	signat	_checkBatAD,89
	global	_ADC_Sample

;; *************** function _ADC_Sample *****************
;; Defined at:
;;		line 1039 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;  adch            1    wreg     unsigned char 
;;  adldo           1    3[COMMON] unsigned char 
;; Auto vars:     Size  Location     Type
;;  adch            1    5[BANK0 ] unsigned char 
;;  j               1    4[BANK0 ] unsigned char 
;;  adsum           4    7[BANK0 ] volatile unsigned long 
;;  ad_temp         2   15[BANK0 ] volatile unsigned int 
;;  admax           2   13[BANK0 ] volatile unsigned int 
;;  admin           2   11[BANK0 ] volatile unsigned int 
;;  i               1    6[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         1       0       0
;;      Locals:         0      13       0
;;      Temps:          0       4       0
;;      Totals:         1      17       0
;;Total ram usage:       18 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_checkOutA
;;		_checkBatAD
;; This function uses a non-reentrant model
;;
psect	text16,local,class=CODE,delta=2,merge=1,group=0
	line	1039
global __ptext16
__ptext16:	;psect for function _ADC_Sample
psect	text16
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	1039
	global	__size_of_ADC_Sample
	__size_of_ADC_Sample	equ	__end_of_ADC_Sample-_ADC_Sample
	
_ADC_Sample:	
;incstack = 0
	opt	stack 4
; Regs used in _ADC_Sample: [wreg+status,2+status,0]
;ADC_Sample@adch stored from wreg
	bcf	status, 5	;RP0=0, select bank0
	movwf	(ADC_Sample@adch)
	line	1041
	
l3059:	
;main.c: 1041: volatile unsigned long adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	1042
	
l3061:	
;main.c: 1042: volatile unsigned int admin = 0, admax = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	1043
;main.c: 1043: volatile unsigned int ad_temp = 0;
	clrf	(ADC_Sample@ad_temp)	;volatile
	clrf	(ADC_Sample@ad_temp+1)	;volatile
	line	1045
	
l3063:	
;main.c: 1045: if ((!LDO_EN) && (adldo & 0x04) )
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1202/8)^080h,(1202)&7	;volatile
	goto	u3151
	goto	u3150
u3151:
	goto	l3069
u3150:
	
l3065:	
	btfss	(ADC_Sample@adldo),(2)&7
	goto	u3161
	goto	u3160
u3161:
	goto	l3069
u3160:
	line	1048
	
l3067:	
;main.c: 1046: {
;main.c: 1048: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	movwf	(150)^080h	;volatile
	line	1049
;main.c: 1049: _delay((unsigned long)((100)*(16000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	132
	bcf	status, 5	;RP0=0, select bank0
movwf	((??_ADC_Sample+0)+0),f
	u4367:
decfsz	(??_ADC_Sample+0)+0,f
	goto	u4367
	nop2
opt asmopt_pop

	line	1050
;main.c: 1050: }
	goto	l3071
	line	1052
	
l3069:	
;main.c: 1051: else
;main.c: 1052: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	movwf	(150)^080h	;volatile
	line	1054
	
l3071:	
;main.c: 1054: if(adch & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	btfss	(ADC_Sample@adch),(4)&7
	goto	u3171
	goto	u3170
u3171:
	goto	l3077
u3170:
	line	1056
	
l3073:	
;main.c: 1055: {
;main.c: 1056: CHS4 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1206/8)^080h,(1206)&7	;volatile
	line	1057
	
l3075:	
;main.c: 1057: adch &= 0x0f;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(ADC_Sample@adch),f
	line	1059
	
l3077:	
	line	1060
	
l3079:	
;main.c: 1060: for (i = 0; i < 10; i++)
	clrf	(ADC_Sample@i)
	line	1062
	
l3085:	
;main.c: 1061: {
;main.c: 1062: ADCON0 = (unsigned char)(0X41 | (adch << 2));
	movf	(ADC_Sample@adch),w
	movwf	(??_ADC_Sample+0)+0
	movlw	(02h)-1
u3185:
	clrc
	rlf	(??_ADC_Sample+0)+0,f
	addlw	-1
	skipz
	goto	u3185
	clrc
	rlf	(??_ADC_Sample+0)+0,w
	iorlw	041h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	1063
# 1063 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
nop ;# 
	line	1064
# 1064 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
nop ;# 
	line	1065
# 1065 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
nop ;# 
	line	1066
# 1066 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
nop ;# 
psect	text16
	line	1067
	
l3087:	
;main.c: 1067: GODONE = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1193/8)^080h,(1193)&7	;volatile
	line	1069
	
l3089:	
;main.c: 1069: unsigned char j = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(ADC_Sample@j)
	line	1070
;main.c: 1070: while (GODONE)
	goto	l890
	
l891:	
	line	1072
;main.c: 1071: {
;main.c: 1072: _delay((unsigned long)((2)*(16000000/4000000.0)));
		opt asmopt_push
	opt asmopt_off
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	opt asmopt_pop

	line	1074
;main.c: 1074: if (0 == (--j))
	bcf	status, 5	;RP0=0, select bank0
	decfsz	(ADC_Sample@j),f
	goto	u3191
	goto	u3190
u3191:
	goto	l890
u3190:
	line	1075
	
l3091:	
;main.c: 1075: return 0;
	movlw	low(0)
	goto	l893
	line	1076
	
l890:	
	line	1070
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1193/8)^080h,(1193)&7	;volatile
	goto	u3201
	goto	u3200
u3201:
	goto	l891
u3200:
	line	1078
	
l3095:	
;main.c: 1076: }
;main.c: 1078: ad_temp = (unsigned int)((ADRESH << 4) + (ADRESL >> 4));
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
	
l3097:	
	bsf	status, 5	;RP0=1, select bank1
	swapf	(152)^080h,w	;volatile
	andlw	(0ffh shr 4) & 0ffh
	bcf	status, 5	;RP0=0, select bank0
	addwf	(ADC_Sample@ad_temp),f	;volatile
	skipnc
	incf	(ADC_Sample@ad_temp+1),f	;volatile
	line	1080
	
l3099:	
;main.c: 1080: if (0 == admax)
	movf	((ADC_Sample@admax)),w	;volatile
iorwf	((ADC_Sample@admax+1)),w	;volatile
	btfss	status,2
	goto	u3211
	goto	u3210
u3211:
	goto	l3103
u3210:
	line	1082
	
l3101:	
;main.c: 1081: {
;main.c: 1082: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	line	1083
;main.c: 1083: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	1084
;main.c: 1084: }
	goto	l896
	line	1085
	
l3103:	
;main.c: 1085: else if (ad_temp > admax)
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	subwf	(ADC_Sample@admax+1),w	;volatile
	skipz
	goto	u3225
	movf	(ADC_Sample@ad_temp),w	;volatile
	subwf	(ADC_Sample@admax),w	;volatile
u3225:
	skipnc
	goto	u3221
	goto	u3220
u3221:
	goto	l3107
u3220:
	line	1086
	
l3105:	
;main.c: 1086: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	goto	l896
	line	1087
	
l3107:	
;main.c: 1087: else if (ad_temp < admin)
	movf	(ADC_Sample@admin+1),w	;volatile
	subwf	(ADC_Sample@ad_temp+1),w	;volatile
	skipz
	goto	u3235
	movf	(ADC_Sample@admin),w	;volatile
	subwf	(ADC_Sample@ad_temp),w	;volatile
u3235:
	skipnc
	goto	u3231
	goto	u3230
u3231:
	goto	l896
u3230:
	line	1088
	
l3109:	
;main.c: 1088: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	1090
	
l896:	
;main.c: 1090: adsum += ad_temp;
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
	goto	u3241
	addwf	(ADC_Sample@adsum+1),f	;volatile
u3241:
	movf	2+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u3242
	addwf	(ADC_Sample@adsum+2),f	;volatile
u3242:
	movf	3+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u3243
	addwf	(ADC_Sample@adsum+3),f	;volatile
u3243:

	line	1060
	
l3111:	
	incf	(ADC_Sample@i),f
	
l3113:	
	movlw	low(0Ah)
	subwf	(ADC_Sample@i),w
	skipc
	goto	u3251
	goto	u3250
u3251:
	goto	l3085
u3250:
	line	1092
	
l3115:	
;main.c: 1091: }
;main.c: 1092: adsum -= admax;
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
	goto	u3265
	goto	u3266
u3265:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u3266:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u3267
	goto	u3268
u3267:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u3268:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u3269
	goto	u3260
u3269:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u3260:

	line	1093
;main.c: 1093: if (adsum >= admin)
	movf	(ADC_Sample@admin),w	;volatile
	movwf	((??_ADC_Sample+0)+0)
	movf	(ADC_Sample@admin+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	clrf	((??_ADC_Sample+0)+0+2)
	clrf	((??_ADC_Sample+0)+0+3)
	movf	3+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+3),w	;volatile
	skipz
	goto	u3275
	movf	2+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+2),w	;volatile
	skipz
	goto	u3275
	movf	1+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+1),w	;volatile
	skipz
	goto	u3275
	movf	0+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum),w	;volatile
u3275:
	skipc
	goto	u3271
	goto	u3270
u3271:
	goto	l900
u3270:
	line	1094
	
l3117:	
;main.c: 1094: adsum -= admin;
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
	goto	u3285
	goto	u3286
u3285:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u3286:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u3287
	goto	u3288
u3287:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u3288:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u3289
	goto	u3280
u3289:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u3280:

	goto	l3119
	line	1095
	
l900:	
	line	1096
;main.c: 1095: else
;main.c: 1096: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	1098
	
l3119:	
;main.c: 1098: adresult = adsum >> 3;
	movf	(ADC_Sample@adsum),w	;volatile
	movwf	(??_ADC_Sample+0)+0
	movf	(ADC_Sample@adsum+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	movf	(ADC_Sample@adsum+2),w	;volatile
	movwf	((??_ADC_Sample+0)+0+2)
	movf	(ADC_Sample@adsum+3),w	;volatile
	movwf	((??_ADC_Sample+0)+0+3)
	movlw	03h
u3295:
	clrc
	rrf	(??_ADC_Sample+0)+3,f
	rrf	(??_ADC_Sample+0)+2,f
	rrf	(??_ADC_Sample+0)+1,f
	rrf	(??_ADC_Sample+0)+0,f
u3290:
	addlw	-1
	skipz
	goto	u3295
	movf	1+(??_ADC_Sample+0)+0,w
	movwf	(_adresult+1)	;volatile
	movf	0+(??_ADC_Sample+0)+0,w
	movwf	(_adresult)	;volatile
	line	1100
	
l3121:	
;main.c: 1100: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	1101
	
l3123:	
;main.c: 1101: admin = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	line	1102
	
l3125:	
;main.c: 1102: admax = 0;
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	1103
	
l3127:	
;main.c: 1103: return 0xA5;
	movlw	low(0A5h)
	line	1105
	
l893:	
	return
	opt stack 0
GLOBAL	__end_of_ADC_Sample
	__end_of_ADC_Sample:
	signat	_ADC_Sample,8313
	global	_Sleep_Mode

;; *************** function _Sleep_Mode *****************
;; Defined at:
;;		line 963 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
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
;;		On exit  : 100/100
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       0       0
;;      Totals:         0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		_AD_Init
;;		_Init_System
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text17,local,class=CODE,delta=2,merge=1,group=0
	line	963
global __ptext17
__ptext17:	;psect for function _Sleep_Mode
psect	text17
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	963
	global	__size_of_Sleep_Mode
	__size_of_Sleep_Mode	equ	__end_of_Sleep_Mode-_Sleep_Mode
	
_Sleep_Mode:	
;incstack = 0
	opt	stack 4
; Regs used in _Sleep_Mode: [wreg+status,2+status,0+pclath+cstack]
	line	965
	
l2921:	
;main.c: 965: INTCON = 0;
	clrf	(11)	;volatile
	line	967
;main.c: 967: OPTION_REG = 0;
	clrf	(1)	;volatile
	line	969
	
l2923:	
;main.c: 969: TRISA = 0x1F;
	movlw	low(01Fh)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	970
	
l2925:	
;main.c: 970: WPUA = 0B00000000;
	clrf	(136)^080h	;volatile
	line	971
	
l2927:	
;main.c: 971: PORTA = 0x00;
	clrf	(134)^080h	;volatile
	line	972
	
l2929:	
;main.c: 972: TRISB = 0B00000100;
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	973
;main.c: 973: PORTB = 0B00000000;
	clrf	(6)	;volatile
	line	974
	
l2931:	
;main.c: 974: WPUB = 0B00000100;
	movlw	low(04h)
	movwf	(8)	;volatile
	line	976
	
l2933:	
;main.c: 976: ADCON0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(149)^080h	;volatile
	line	977
	
l2935:	
;main.c: 977: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	979
	
l2937:	
;main.c: 979: PWMCON0 = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(21)	;volatile
	line	981
;main.c: 981: OSCCON = 0X70;
	movlw	low(070h)
	movwf	(20)	;volatile
	line	983
;main.c: 983: IOCA = 0B00000010;
	movlw	low(02h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(137)^080h	;volatile
	line	984
;main.c: 984: IOCB = 0B00000100;
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(9)	;volatile
	line	986
	
l2939:	
;main.c: 986: RAIE = 1;
	bsf	(115/8),(115)&7	;volatile
	line	987
	
l2941:	
;main.c: 987: PEIE = 1;
	bsf	(94/8),(94)&7	;volatile
	line	988
	
l2943:	
;main.c: 988: RBIE = 1;
	bsf	(91/8),(91)&7	;volatile
	line	989
	
l2945:	
;main.c: 989: GIE = 0;
	bcf	(95/8),(95)&7	;volatile
	line	991
	
l2947:	
;main.c: 991: PIE1 &= 0X08;
	movlw	low(08h)
	andwf	(14),f	;volatile
	line	992
	
l2949:	
;main.c: 992: PIR1 = 0;
	clrf	(13)	;volatile
	line	993
	
l2951:	
;main.c: 993: INTCON &= 0XC8;
	movlw	low(0C8h)
	andwf	(11),f	;volatile
	line	995
	
l2953:	
;main.c: 995: PORTA;
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w	;volatile
	line	996
	
l2955:	
;main.c: 996: RAIF = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(107/8),(107)&7	;volatile
	line	997
	
l2957:	
;main.c: 997: PORTB;
	movf	(6),w	;volatile
	line	998
	
l2959:	
;main.c: 998: RBIF = 0;
	bcf	(88/8),(88)&7	;volatile
	line	999
# 999 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
clrwdt ;# 
	line	1001
# 1001 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
sleep ;# 
	line	1003
# 1003 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
nop ;# 
	line	1004
# 1004 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
clrwdt ;# 
	line	1005
# 1005 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
nop ;# 
	line	1006
# 1006 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
nop ;# 
	line	1007
# 1007 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
nop ;# 
	line	1008
# 1008 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
nop ;# 
	line	1009
# 1009 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
nop ;# 
psect	text17
	line	1010
	
l2961:	
;main.c: 1010: if(RAIF) RAIF = 0;
	bcf	status, 5	;RP0=0, select bank0
	btfss	(107/8),(107)&7	;volatile
	goto	u2981
	goto	u2980
u2981:
	goto	l879
u2980:
	
l2963:	
	bcf	(107/8),(107)&7	;volatile
	
l879:	
	line	1011
;main.c: 1011: if(RBIF) RBIF = 0;
	btfss	(88/8),(88)&7	;volatile
	goto	u2991
	goto	u2990
u2991:
	goto	l880
u2990:
	
l2965:	
	bcf	(88/8),(88)&7	;volatile
	
l880:	
	line	1012
;main.c: 1012: if(TMR2IF) TMR2IF = 0;
	btfss	(105/8),(105)&7	;volatile
	goto	u3001
	goto	u3000
u3001:
	goto	l2969
u3000:
	
l2967:	
	bcf	(105/8),(105)&7	;volatile
	line	1013
	
l2969:	
;main.c: 1013: IOCA = 0B00000000;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(137)^080h	;volatile
	line	1014
;main.c: 1014: IOCB = 0B00000000;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(9)	;volatile
	line	1015
	
l2971:	
;main.c: 1015: Init_System();
	fcall	_Init_System
	line	1016
	
l2973:	
;main.c: 1016: AD_Init();
	fcall	_AD_Init
	line	1017
	
l882:	
	return
	opt stack 0
GLOBAL	__end_of_Sleep_Mode
	__end_of_Sleep_Mode:
	signat	_Sleep_Mode,89
	global	_Init_System

;; *************** function _Init_System *****************
;; Defined at:
;;		line 819 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       0       0
;;      Totals:         0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;;		_Sleep_Mode
;; This function uses a non-reentrant model
;;
psect	text18,local,class=CODE,delta=2,merge=1,group=0
	line	819
global __ptext18
__ptext18:	;psect for function _Init_System
psect	text18
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	819
	global	__size_of_Init_System
	__size_of_Init_System	equ	__end_of_Init_System-_Init_System
	
_Init_System:	
;incstack = 0
	opt	stack 4
; Regs used in _Init_System: [wreg+status,2]
	line	821
	
l2171:	
# 821 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
nop ;# 
	line	822
# 822 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
clrwdt ;# 
psect	text18
	line	823
	
l2173:	
;main.c: 823: OPTION_REG = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(1)	;volatile
	line	824
# 824 "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
clrwdt ;# 
psect	text18
	line	825
	
l2175:	
;main.c: 825: OSCCON = 0X72;
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(20)	;volatile
	line	827
	
l2177:	
;main.c: 827: WPUA = 0B00000000;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(136)^080h	;volatile
	line	828
;main.c: 828: WPDA = 0x02;
	movlw	low(02h)
	movwf	(135)^080h	;volatile
	line	829
;main.c: 829: WPUB = 0B00000100;
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(8)	;volatile
	line	831
;main.c: 831: TRISA = 0x1F;
	movlw	low(01Fh)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	832
;main.c: 832: TRISB = 0B00000100;
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	834
	
l2179:	
;main.c: 834: PORTA = 0X00;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(134)^080h	;volatile
	line	835
	
l2181:	
;main.c: 835: PORTB = 0X00;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(6)	;volatile
	line	839
;main.c: 839: PR2 = 249;
	movlw	low(0F9h)
	movwf	(17)	;volatile
	line	840
	
l2183:	
;main.c: 840: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	841
	
l2185:	
;main.c: 841: TMR2IE = 1;
	bsf	(113/8),(113)&7	;volatile
	line	843
;main.c: 843: T2CON = 0B00000100;
	movlw	low(04h)
	movwf	(19)	;volatile
	line	844
;main.c: 844: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	845
	
l861:	
	return
	opt stack 0
GLOBAL	__end_of_Init_System
	__end_of_Init_System:
	signat	_Init_System,89
	global	_AD_Init

;; *************** function _AD_Init *****************
;; Defined at:
;;		line 856 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 100/100
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       0       0
;;      Totals:         0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;;		_Sleep_Mode
;; This function uses a non-reentrant model
;;
psect	text19,local,class=CODE,delta=2,merge=1,group=0
	line	856
global __ptext19
__ptext19:	;psect for function _AD_Init
psect	text19
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	856
	global	__size_of_AD_Init
	__size_of_AD_Init	equ	__end_of_AD_Init-_AD_Init
	
_AD_Init:	
;incstack = 0
	opt	stack 4
; Regs used in _AD_Init: [wreg+status,2]
	line	889
	
l2187:	
;main.c: 889: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	906
	
l2189:	
;main.c: 906: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	907
	
l2191:	
;main.c: 907: ANSEL0 = 0X1D;
	movlw	low(01Dh)
	movwf	(147)^080h	;volatile
	line	908
	
l864:	
	return
	opt stack 0
GLOBAL	__end_of_AD_Init
	__end_of_AD_Init:
	signat	_AD_Init,89
	global	_Isr_Timer

;; *************** function _Isr_Timer *****************
;; Defined at:
;;		line 102 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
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
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          3       0       0
;;      Totals:         3       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    1
;; This function calls:
;;		_ledShow
;; This function is called by:
;;		Interrupt level 1
;; This function uses a non-reentrant model
;;
psect	text20,local,class=CODE,delta=2,merge=1,group=0
	line	102
global __ptext20
__ptext20:	;psect for function _Isr_Timer
psect	text20
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	102
	global	__size_of_Isr_Timer
	__size_of_Isr_Timer	equ	__end_of_Isr_Timer-_Isr_Timer
	
_Isr_Timer:	
;incstack = 0
	opt	stack 4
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
psect	text20
	line	104
	
i1l2975:	
;main.c: 104: if(TMR2IF)
	bcf	status, 5	;RP0=0, select bank0
	btfss	(105/8),(105)&7	;volatile
	goto	u301_21
	goto	u301_20
u301_21:
	goto	i1l658
u301_20:
	line	106
	
i1l2977:	
;main.c: 105: {
;main.c: 106: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	107
	
i1l2979:	
;main.c: 107: if(++intCount >= 160)
	movlw	low(0A0h)
	incf	(_intCount),f
	subwf	((_intCount)),w
	skipc
	goto	u302_21
	goto	u302_20
u302_21:
	goto	i1l2989
u302_20:
	line	109
	
i1l2981:	
;main.c: 108: {
;main.c: 109: intCount = 0;
	clrf	(_intCount)
	line	110
	
i1l2983:	
;main.c: 110: IntFlag = 1;
	clrf	(_IntFlag)
	incf	(_IntFlag),f
	line	111
	
i1l2985:	
;main.c: 111: if(++count1s >= 100)
	movlw	low(064h)
	incf	(_count1s),f
	subwf	((_count1s)),w
	skipc
	goto	u303_21
	goto	u303_20
u303_21:
	goto	i1l2989
u303_20:
	line	113
	
i1l2987:	
;main.c: 112: {
;main.c: 113: count1s = 0;
	clrf	(_count1s)
	line	116
	
i1l2989:	
;main.c: 114: }
;main.c: 115: }
;main.c: 116: ledShow();
	fcall	_ledShow
	line	117
	
i1l2991:	
;main.c: 117: intCount10++;
	bcf	status, 5	;RP0=0, select bank0
	incf	(_intCount10),f
	line	120
	
i1l658:	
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
;;		line 165 in file "C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       0       0
;;      Totals:         0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Isr_Timer
;; This function uses a non-reentrant model
;;
psect	text21,local,class=CODE,delta=2,merge=1,group=0
	line	165
global __ptext21
__ptext21:	;psect for function _ledShow
psect	text21
	file	"C:\mcuproject\scm\zdt\C212-bjl75-100_062B_SOP14\main.c"
	line	165
	global	__size_of_ledShow
	__size_of_ledShow	equ	__end_of_ledShow-_ledShow
	
_ledShow:	
;incstack = 0
	opt	stack 4
; Regs used in _ledShow: [wreg-fsr0h+status,2+status,0]
	line	167
	
i1l2405:	
;main.c: 167: if(++ledCntTime > 30)
	movlw	low(01Fh)
	incf	(_ledCntTime),f
	subwf	((_ledCntTime)),w
	skipc
	goto	u191_21
	goto	u191_20
u191_21:
	goto	i1l692
u191_20:
	line	169
	
i1l2407:	
;main.c: 168: {
;main.c: 169: ledCntTime = 0;
	clrf	(_ledCntTime)
	line	170
	
i1l2409:	
;main.c: 170: if(++ledCnt > 5)
	movlw	low(06h)
	incf	(_ledCnt),f
	subwf	((_ledCnt)),w
	skipc
	goto	u192_21
	goto	u192_20
u192_21:
	goto	i1l2413
u192_20:
	line	172
	
i1l2411:	
;main.c: 171: {
;main.c: 172: ledCnt = 0;
	clrf	(_ledCnt)
	line	174
	
i1l2413:	
;main.c: 173: }
;main.c: 174: PORTA &= 0xDF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(134)^080h+(5/8),(5)&7	;volatile
	line	175
	
i1l2415:	
;main.c: 175: PORTB &= 0xC7;
	movlw	low(0C7h)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(6),f	;volatile
	line	176
	
i1l2417:	
;main.c: 176: TRISA |= 0x20;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(133)^080h+(5/8),(5)&7	;volatile
	line	177
	
i1l2419:	
;main.c: 177: TRISB |= 0x38;
	movlw	low(038h)
	bcf	status, 5	;RP0=0, select bank0
	iorwf	(5),f	;volatile
	line	178
;main.c: 178: switch(ledCnt)
	goto	i1l2455
	line	181
	
i1l2421:	
;main.c: 181: if(ledStep > 0)
	movf	((_ledStep)),w
	btfsc	status,2
	goto	u193_21
	goto	u193_20
u193_21:
	goto	i1l692
u193_20:
	line	183
	
i1l2423:	
;main.c: 182: {
;main.c: 183: TRISB &= 0xE7;
	movlw	low(0E7h)
	andwf	(5),f	;volatile
	line	184
	
i1l2425:	
;main.c: 184: PORTB |= 0x10;
	bsf	(6)+(4/8),(4)&7	;volatile
	goto	i1l692
	line	188
	
i1l2427:	
;main.c: 188: if(ledStep > 1)
	movlw	low(02h)
	subwf	(_ledStep),w
	skipc
	goto	u194_21
	goto	u194_20
u194_21:
	goto	i1l692
u194_20:
	line	190
	
i1l2429:	
;main.c: 189: {
;main.c: 190: TRISB &= 0xCF;
	movlw	low(0CFh)
	andwf	(5),f	;volatile
	line	191
	
i1l2431:	
;main.c: 191: PORTB |= 0x20;
	bsf	(6)+(5/8),(5)&7	;volatile
	goto	i1l692
	line	195
	
i1l2433:	
;main.c: 195: if(ledStep > 2)
	movlw	low(03h)
	subwf	(_ledStep),w
	skipc
	goto	u195_21
	goto	u195_20
u195_21:
	goto	i1l692
u195_20:
	line	197
	
i1l2435:	
;main.c: 196: {
;main.c: 197: TRISB &= 0xE7;
	movlw	low(0E7h)
	andwf	(5),f	;volatile
	line	198
	
i1l2437:	
;main.c: 198: PORTB |= 0x08;
	bsf	(6)+(3/8),(3)&7	;volatile
	goto	i1l692
	line	202
	
i1l2439:	
;main.c: 202: if(ledStep > 3)
	movlw	low(04h)
	subwf	(_ledStep),w
	skipc
	goto	u196_21
	goto	u196_20
u196_21:
	goto	i1l692
u196_20:
	line	204
	
i1l2441:	
;main.c: 203: {
;main.c: 204: TRISB &= 0xCF;
	movlw	low(0CFh)
	andwf	(5),f	;volatile
	goto	i1l2425
	line	209
	
i1l2445:	
;main.c: 209: if(ledStep > 4)
	movlw	low(05h)
	subwf	(_ledStep),w
	skipc
	goto	u197_21
	goto	u197_20
u197_21:
	goto	i1l692
u197_20:
	line	211
	
i1l2447:	
;main.c: 210: {
;main.c: 211: TRISA &= 0xDF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(5/8),(5)&7	;volatile
	line	212
;main.c: 212: TRISB &= 0xDF;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(5)+(5/8),(5)&7	;volatile
	line	213
;main.c: 213: PORTB |= 0x20;
	bsf	(6)+(5/8),(5)&7	;volatile
	goto	i1l692
	line	217
	
i1l2449:	
;main.c: 217: if(ledStep > 5)
	movlw	low(06h)
	subwf	(_ledStep),w
	skipc
	goto	u198_21
	goto	u198_20
u198_21:
	goto	i1l692
u198_20:
	line	219
	
i1l2451:	
;main.c: 218: {
;main.c: 219: TRISA &= 0xDF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(5/8),(5)&7	;volatile
	line	220
;main.c: 220: TRISB &= 0xDF;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(5)+(5/8),(5)&7	;volatile
	line	221
;main.c: 221: PORTA |= 0x20;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(134)^080h+(5/8),(5)&7	;volatile
	goto	i1l692
	line	178
	
i1l2455:	
	movf	(_ledCnt),w
	; Switch size 1, requested type "space"
; Number of cases is 6, Range of values is 0 to 5
; switch strategies available:
; Name         Instructions Cycles
; direct_byte           12     6 (fixed)
; simple_byte           19    10 (average)
; jumptable            260     6 (fixed)
;	Chosen strategy is direct_byte

	movwf fsr
	movlw	6
	subwf	fsr,w
skipnc
goto i1l692
movlw high(i1S3629)
movwf pclath
	movlw low(i1S3629)
	addwf fsr,w
	movwf pc
psect	swtext1,local,class=CONST,delta=2
global __pswtext1
__pswtext1:
i1S3629:
	ljmp	i1l2449
	ljmp	i1l2421
	ljmp	i1l2427
	ljmp	i1l2433
	ljmp	i1l2439
	ljmp	i1l2445
psect	text21

	line	230
	
i1l692:	
	return
	opt stack 0
GLOBAL	__end_of_ledShow
	__end_of_ledShow:
	signat	_ledShow,89
global	___latbits
___latbits	equ	0
	global	btemp
	btemp set 07Eh

	DABS	1,126,2	;btemp
	global	wtemp0
	wtemp0 set btemp+0
	end
