opt subtitle "Microchip Technology Omniscient Code Generator v1.45 (Free mode) build 201711160504"

opt pagewidth 120

	opt lm

	processor	SC8P062_C
opt include "C:\mcuproject\scm\SCMCU_IDE_V2.00.18_Beta3(1)\SCMCU_IDE_V2.00.18_Beta3\data\include\sc8p062_c.cgen.inc"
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
	FNCALL	_workCtr,_pwmInit
	FNCALL	_workCtr,_pwmStop
	FNCALL	_ledCtr,___awdiv
	FNCALL	_ledCtr,___awmod
	FNCALL	_keyCtr,_keyRead
	FNCALL	_chrgCtr,___awdiv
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
	global	_ledCntTime
	global	_longPressFlag
	global	_ledCnt
	global	_countHalfFull
	global	_intCount
	global	_count900s
	global	_count8s
	global	_count5s
	global	_fullCount
	global	_count50s
	global	_batADValue
	global	_outADValue
	global	_power_ad
	global	_result
	global	_adresult
	global	_sleepTime
	global	_lowBatFlag
	global	_preLedStep
	global	_overWorkTime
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
	global	_prePwStep
	global	_pwStep
	global	_overChrgTime
	global	_startTime
	global	_tempDuty
	global	_addPowerCount
	global	_overCount
	global	_maxDuty
	global	_keyCount
	global	_ledStep
	global	_workStep
	global	_workOverOutTime
	global	_protectFlag
	global	_intCount10
	global	_chrgFullFlag
	global	_chrgFlag
	global	_IntFlag
	global	_count1s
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
	file	"C212_062C_SOP14.as"
	line	#
psect cinit,class=CODE,delta=2
global start_initialization
start_initialization:

global __initialization
__initialization:
psect	bssCOMMON,class=COMMON,space=1,noexec
global __pbssCOMMON
__pbssCOMMON:
_stopChrgTime:
       ds      1

_ledCntTime:
       ds      1

_longPressFlag:
       ds      1

_ledCnt:
       ds      1

_countHalfFull:
       ds      1

_intCount:
       ds      1

psect	bssBANK0,class=BANK0,space=1,noexec
global __pbssBANK0
__pbssBANK0:
_count900s:
       ds      2

_count8s:
       ds      2

_count5s:
       ds      2

_fullCount:
       ds      2

_count50s:
       ds      2

_batADValue:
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

_overWorkTime:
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

_prePwStep:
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

_keyCount:
       ds      1

_ledStep:
       ds      1

_workStep:
       ds      1

_workOverOutTime:
       ds      1

_protectFlag:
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

_test_adc:
       ds      1

	file	"C212_062C_SOP14.as"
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
	movlw	low((__pbssCOMMON)+06h)
	fcall	clear_ram0
; Clear objects allocated to BANK0
psect cinit,class=CODE,delta=2,merge=1
	bcf	status, 7	;select IRP bank0
	movlw	low(__pbssBANK0)
	movwf	fsr
	movlw	low((__pbssBANK0)+035h)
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
?_main:	; 1 bytes @ 0x0
?_keyRead:	; 1 bytes @ 0x0
	ds	1
??_Isr_Timer:	; 1 bytes @ 0x1
	ds	5
psect	cstackBANK0,class=BANK0,space=1,noexec
global __pcstackBANK0
__pcstackBANK0:
??_Init_System:	; 1 bytes @ 0x0
??_AD_Init:	; 1 bytes @ 0x0
??_Sleep_Mode:	; 1 bytes @ 0x0
??_chrgPwmStop:	; 1 bytes @ 0x0
??_chrgPwmInit:	; 1 bytes @ 0x0
??_pwmInit:	; 1 bytes @ 0x0
??_pwmStop:	; 1 bytes @ 0x0
?_ADC_Sample:	; 1 bytes @ 0x0
??_keyRead:	; 1 bytes @ 0x0
	global	?___awdiv
?___awdiv:	; 2 bytes @ 0x0
	global	?___awmod
?___awmod:	; 2 bytes @ 0x0
	global	ADC_Sample@adldo
ADC_Sample@adldo:	; 1 bytes @ 0x0
	global	___awdiv@divisor
___awdiv@divisor:	; 2 bytes @ 0x0
	global	___awmod@divisor
___awmod@divisor:	; 2 bytes @ 0x0
	ds	1
??_workCtr:	; 1 bytes @ 0x1
??_ADC_Sample:	; 1 bytes @ 0x1
	global	keyRead@keyStatus
keyRead@keyStatus:	; 1 bytes @ 0x1
	ds	1
??_keyCtr:	; 1 bytes @ 0x2
	global	___awdiv@dividend
___awdiv@dividend:	; 2 bytes @ 0x2
	global	___awmod@dividend
___awmod@dividend:	; 2 bytes @ 0x2
	ds	1
	global	keyCtr@kclick
keyCtr@kclick:	; 1 bytes @ 0x3
	ds	1
??___awdiv:	; 1 bytes @ 0x4
??___awmod:	; 1 bytes @ 0x4
	ds	1
	global	___awdiv@counter
___awdiv@counter:	; 1 bytes @ 0x5
	global	___awmod@counter
___awmod@counter:	; 1 bytes @ 0x5
	ds	1
	global	ADC_Sample@j
ADC_Sample@j:	; 1 bytes @ 0x6
	global	___awdiv@sign
___awdiv@sign:	; 1 bytes @ 0x6
	global	___awmod@sign
___awmod@sign:	; 1 bytes @ 0x6
	ds	1
	global	ADC_Sample@adch
ADC_Sample@adch:	; 1 bytes @ 0x7
	global	___awdiv@quotient
___awdiv@quotient:	; 2 bytes @ 0x7
	ds	1
	global	ADC_Sample@i
ADC_Sample@i:	; 1 bytes @ 0x8
	ds	1
??_chrgCtr:	; 1 bytes @ 0x9
??_ledCtr:	; 1 bytes @ 0x9
	global	ADC_Sample@adsum
ADC_Sample@adsum:	; 4 bytes @ 0x9
	ds	4
	global	ADC_Sample@admin
ADC_Sample@admin:	; 2 bytes @ 0xD
	ds	2
	global	ADC_Sample@admax
ADC_Sample@admax:	; 2 bytes @ 0xF
	ds	2
	global	ADC_Sample@ad_temp
ADC_Sample@ad_temp:	; 2 bytes @ 0x11
	ds	2
??_checkOutA:	; 1 bytes @ 0x13
??_checkBatAD:	; 1 bytes @ 0x13
	ds	2
	global	checkOutA@maxtempV
checkOutA@maxtempV:	; 1 bytes @ 0x15
	ds	1
	global	checkOutA@maxAout
checkOutA@maxAout:	; 1 bytes @ 0x16
	ds	1
??_main:	; 1 bytes @ 0x17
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
;!    COMMON           14      6      12
;!    BANK0            80     24      78
;!    BANK1            80      0       0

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
;!    _Isr_Timer->_ledShow
;!
;!Critical Paths under _main in BANK0
;!
;!    _main->_checkBatAD
;!    _main->_checkOutA
;!    _workCtr->_pwmStop
;!    _ledCtr->___awdiv
;!    _keyCtr->_keyRead
;!    _chrgCtr->___awdiv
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
;;Main: autosize = 0, tempsize = 1, incstack = 0, save=0
;;

;!
;!Call Graph Tables:
;!
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (0) _main                                                 1     1      0    4834
;!                                             23 BANK0      1     1      0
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
;! (1) _workCtr                                              2     2      0       0
;!                                              1 BANK0      2     2      0
;!                            _pwmInit
;!                            _pwmStop
;! ---------------------------------------------------------------------------------
;! (2) _pwmStop                                              1     1      0       0
;!                                              0 BANK0      1     1      0
;! ---------------------------------------------------------------------------------
;! (2) _pwmInit                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _ledCtr                                               3     3      0    1528
;!                                              9 BANK0      3     3      0
;!                            ___awdiv
;!                            ___awmod
;! ---------------------------------------------------------------------------------
;! (2) ___awmod                                              7     3      4     693
;!                                              0 BANK0      7     3      4
;! ---------------------------------------------------------------------------------
;! (1) _keyCtr                                               2     2      0      96
;!                                              2 BANK0      2     2      0
;!                            _keyRead
;! ---------------------------------------------------------------------------------
;! (2) _keyRead                                              2     2      0      31
;!                                              0 BANK0      2     2      0
;! ---------------------------------------------------------------------------------
;! (1) _chrgCtr                                              3     3      0     835
;!                                              9 BANK0      3     3      0
;!                            ___awdiv
;!                        _chrgPwmInit
;!                        _chrgPwmStop
;! ---------------------------------------------------------------------------------
;! (2) _chrgPwmStop                                          1     1      0       0
;!                                              0 BANK0      1     1      0
;! ---------------------------------------------------------------------------------
;! (2) _chrgPwmInit                                          0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) ___awdiv                                              9     5      4     835
;!                                              0 BANK0      9     5      4
;! ---------------------------------------------------------------------------------
;! (1) _checkOutA                                            4     4      0    1339
;!                                             19 BANK0      4     4      0
;!                         _ADC_Sample
;! ---------------------------------------------------------------------------------
;! (1) _checkBatAD                                           4     4      0    1036
;!                                             19 BANK0      4     4      0
;!                         _ADC_Sample
;! ---------------------------------------------------------------------------------
;! (2) _ADC_Sample                                          19    18      1    1036
;!                                              0 BANK0     19    18      1
;! ---------------------------------------------------------------------------------
;! (1) _Sleep_Mode                                           1     1      0       0
;!                                              0 BANK0      1     1      0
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
;! (3) _Isr_Timer                                            5     5      0       0
;!                                              1 COMMON     5     5      0
;!                            _ledShow
;! ---------------------------------------------------------------------------------
;! (4) _ledShow                                              1     1      0       0
;!                                              0 COMMON     1     1      0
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
;!     ___awdiv
;!     _chrgPwmInit
;!     _chrgPwmStop
;!   _keyCtr
;!     _keyRead
;!   _ledCtr
;!     ___awdiv
;!     ___awmod
;!   _workCtr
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
;!COMMON               E      6       C       1       85.7%
;!BITSFR0              0      0       0       1        0.0%
;!SFR0                 0      0       0       1        0.0%
;!BITSFR1              0      0       0       2        0.0%
;!SFR1                 0      0       0       2        0.0%
;!STACK                0      0       0       2        0.0%
;!BITBANK0            50      0       0       3        0.0%
;!BANK0               50     18      4E       4       97.5%
;!BITBANK1            50      0       0       5        0.0%
;!BANK1               50      0       0       6        0.0%
;!ABS                  0      0      5A       7        0.0%
;!DATA                 0      0      5A       8        0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 124 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : B00/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       1       0
;;      Totals:         0       1       0
;;Total ram usage:        1 bytes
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
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	124
global __pmaintext
__pmaintext:	;psect for function _main
psect	maintext
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	124
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
;incstack = 0
	opt	stack 4
; Regs used in _main: [wreg+status,2+status,0+btemp+1+pclath+cstack]
	line	126
	
l3773:	
;main.c: 126: Init_System();
	fcall	_Init_System
	line	127
;main.c: 127: AD_Init();
	fcall	_AD_Init
	line	128
	
l3775:	
;main.c: 128: firstTime = 100;
	movlw	low(064h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(??_main+0)+0
	movf	(??_main+0)+0,w
	movwf	(_firstTime)
	line	129
;main.c: 129: while (1)
	
l661:	
	line	131
# 131 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
clrwdt ;# 
psect	maintext
	line	132
	
l3777:	
;main.c: 132: if(intCount10 > 10)
	movlw	low(0Bh)
	bcf	status, 5	;RP0=0, select bank0
	subwf	(_intCount10),w
	skipc
	goto	u4601
	goto	u4600
u4601:
	goto	l3783
u4600:
	line	134
	
l3779:	
;main.c: 133: {
;main.c: 134: intCount10 = 0;
	clrf	(_intCount10)
	line	135
	
l3781:	
;main.c: 135: checkOutA();
	fcall	_checkOutA
	goto	l3783
	line	136
	
l662:	
	line	137
	
l3783:	
;main.c: 136: }
;main.c: 137: if(!IntFlag)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_IntFlag)),w
	btfss	status,2
	goto	u4611
	goto	u4610
u4611:
	goto	l3787
u4610:
	goto	l661
	line	138
	
l3785:	
;main.c: 138: continue;
	goto	l661
	
l663:	
	line	139
	
l3787:	
;main.c: 139: IntFlag = 0;
	clrf	(_IntFlag)
	line	140
	
l3789:	
;main.c: 140: chrgCtr();
	fcall	_chrgCtr
	line	141
	
l3791:	
;main.c: 141: checkBatAD();
	fcall	_checkBatAD
	line	142
	
l3793:	
;main.c: 142: if(chrgFlag == 0 && lowBatFlag == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u4621
	goto	u4620
u4621:
	goto	l665
u4620:
	
l3795:	
	movf	((_lowBatFlag)),w
	btfss	status,2
	goto	u4631
	goto	u4630
u4631:
	goto	l665
u4630:
	line	144
	
l3797:	
;main.c: 143: {
;main.c: 144: keyCtr();
	fcall	_keyCtr
	line	145
	
l665:	
	line	146
;main.c: 145: }
;main.c: 146: workCtr();
	fcall	_workCtr
	line	147
	
l3799:	
;main.c: 147: ledCtr();
	fcall	_ledCtr
	line	148
	
l3801:	
;main.c: 148: if(chrgFlag == 0 && workStep == 0 && keyCount == 0 && firstTime == 0 && showBatTime == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u4641
	goto	u4640
u4641:
	goto	l3817
u4640:
	
l3803:	
	movf	((_workStep)),w
	btfss	status,2
	goto	u4651
	goto	u4650
u4651:
	goto	l3817
u4650:
	
l3805:	
	movf	((_keyCount)),w
	btfss	status,2
	goto	u4661
	goto	u4660
u4661:
	goto	l3817
u4660:
	
l3807:	
	movf	((_firstTime)),w
	btfss	status,2
	goto	u4671
	goto	u4670
u4671:
	goto	l3817
u4670:
	
l3809:	
	movf	((_showBatTime)),w
	btfss	status,2
	goto	u4681
	goto	u4680
u4681:
	goto	l3817
u4680:
	line	150
	
l3811:	
;main.c: 149: {
;main.c: 150: if(++sleepTime >= 200)
	movlw	low(01h)
	movwf	(??_main+0)+0
	movf	(??_main+0)+0,w
	addwf	(_sleepTime),f
	movlw	low(0C8h)
	subwf	((_sleepTime)),w
	skipc
	goto	u4691
	goto	u4690
u4691:
	goto	l661
u4690:
	line	152
	
l3813:	
;main.c: 151: {
;main.c: 152: sleepTime = 0;
	clrf	(_sleepTime)
	line	153
	
l3815:	
;main.c: 153: Sleep_Mode();
	fcall	_Sleep_Mode
	goto	l661
	line	154
	
l667:	
	line	155
;main.c: 154: }
;main.c: 155: }
	goto	l661
	line	156
	
l666:	
	line	158
	
l3817:	
;main.c: 156: else
;main.c: 157: {
;main.c: 158: sleepTime = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_sleepTime)
	goto	l661
	line	159
	
l668:	
	goto	l661
	line	160
	
l664:	
	line	129
	goto	l661
	
l669:	
	line	161
	
l670:	
	global	start
	ljmp	start
	opt stack 0
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_workCtr

;; *************** function _workCtr *****************
;; Defined at:
;;		line 534 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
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
;;		_pwmInit
;;		_pwmStop
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1,local,class=CODE,delta=2,merge=1,group=0
	line	534
global __ptext1
__ptext1:	;psect for function _workCtr
psect	text1
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	534
	global	__size_of_workCtr
	__size_of_workCtr	equ	__end_of_workCtr-_workCtr
	
_workCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _workCtr: [wreg+status,2+status,0+pclath+cstack]
	line	537
	
l3635:	
;main.c: 537: if(startTime > 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_startTime)),w
	btfsc	status,2
	goto	u4381
	goto	u4380
u4381:
	goto	l781
u4380:
	line	539
	
l3637:	
;main.c: 538: {
;main.c: 539: startTime--;
	movlw	01h
	subwf	(_startTime),f
	line	540
	
l781:	
	line	541
;main.c: 540: }
;main.c: 541: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u4391
	goto	u4390
u4391:
	goto	l3663
u4390:
	line	543
	
l3639:	
;main.c: 542: {
;main.c: 543: if((PWMCON0 & 0x02) == 0)
	btfsc	(21),(1)&7	;volatile
	goto	u4401
	goto	u4400
u4401:
	goto	l3643
u4400:
	line	545
	
l3641:	
;main.c: 544: {
;main.c: 545: pwmInit();
	fcall	_pwmInit
	goto	l3643
	line	546
	
l783:	
	line	547
	
l3643:	
;main.c: 546: }
;main.c: 547: maxDuty = 43 + (workStep*2);
	bcf	status, 5	;RP0=0, select bank0
	movf	(_workStep),w
	movwf	(??_workCtr+0)+0
	addwf	(??_workCtr+0)+0,w
	addlw	02Bh
	movwf	(??_workCtr+1)+0
	movf	(??_workCtr+1)+0,w
	movwf	(_maxDuty)
	line	548
	
l3645:	
;main.c: 548: if(overCount >= 5)
	movlw	low(05h)
	subwf	(_overCount),w
	skipc
	goto	u4411
	goto	u4410
u4411:
	goto	l3655
u4410:
	line	550
	
l3647:	
;main.c: 549: {
;main.c: 550: if(++count5s > 500)
	movlw	01h
	addwf	(_count5s),f
	skipnc
	incf	(_count5s+1),f
	movlw	0
	addwf	(_count5s+1),f
	movlw	01h
	subwf	((_count5s+1)),w
	movlw	0F5h
	skipnz
	subwf	((_count5s)),w
	skipc
	goto	u4421
	goto	u4420
u4421:
	goto	l3657
u4420:
	line	552
	
l3649:	
;main.c: 551: {
;main.c: 552: count5s = 0;
	clrf	(_count5s)
	clrf	(_count5s+1)
	line	553
	
l3651:	
;main.c: 553: overWorkTime = 180;
	movlw	low(0B4h)
	movwf	(??_workCtr+0)+0
	movf	(??_workCtr+0)+0,w
	movwf	(_overWorkTime)
	line	554
	
l3653:	
;main.c: 554: preLedStep = workStep;
	movf	(_workStep),w
	movwf	(??_workCtr+0)+0
	movf	(??_workCtr+0)+0,w
	movwf	(_preLedStep)
	line	555
;main.c: 555: workStep = 0;
	clrf	(_workStep)
	goto	l3657
	line	557
	
l785:	
	line	558
;main.c: 557: }
;main.c: 558: }
	goto	l3657
	line	559
	
l784:	
	line	561
	
l3655:	
;main.c: 559: else
;main.c: 560: {
;main.c: 561: count5s = 0;
	clrf	(_count5s)
	clrf	(_count5s+1)
	goto	l3657
	line	562
	
l786:	
	line	563
	
l3657:	
;main.c: 562: }
;main.c: 563: if(count1s == 0 && ++count900s >= 900)
	movf	((_count1s)),w
	btfss	status,2
	goto	u4431
	goto	u4430
u4431:
	goto	l789
u4430:
	
l3659:	
	movlw	01h
	addwf	(_count900s),f
	skipnc
	incf	(_count900s+1),f
	movlw	0
	addwf	(_count900s+1),f
	movlw	03h
	subwf	((_count900s+1)),w
	movlw	084h
	skipnz
	subwf	((_count900s)),w
	skipc
	goto	u4441
	goto	u4440
u4441:
	goto	l789
u4440:
	line	565
	
l3661:	
;main.c: 564: {
;main.c: 565: workStep = 0;
	clrf	(_workStep)
	goto	l789
	line	566
	
l787:	
	line	567
;main.c: 566: }
;main.c: 567: }
	goto	l789
	line	568
	
l782:	
	line	570
	
l3663:	
;main.c: 568: else
;main.c: 569: {
;main.c: 570: pwmStop();
	fcall	_pwmStop
	line	571
	
l3665:	
;main.c: 571: count900s = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_count900s)
	clrf	(_count900s+1)
	goto	l789
	line	572
	
l788:	
	line	573
	
l789:	
	return
	opt stack 0
GLOBAL	__end_of_workCtr
	__end_of_workCtr:
	signat	_workCtr,89
	global	_pwmStop

;; *************** function _pwmStop *****************
;; Defined at:
;;		line 920 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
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
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       1       0
;;      Totals:         0       1       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_workCtr
;; This function uses a non-reentrant model
;;
psect	text2,local,class=CODE,delta=2,merge=1,group=0
	line	920
global __ptext2
__ptext2:	;psect for function _pwmStop
psect	text2
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	920
	global	__size_of_pwmStop
	__size_of_pwmStop	equ	__end_of_pwmStop-_pwmStop
	
_pwmStop:	
;incstack = 0
	opt	stack 4
; Regs used in _pwmStop: [wreg+status,2+status,0]
	line	922
	
l3121:	
;main.c: 922: PWMCON0 &= 0XFD;
	movlw	low(0FDh)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(??_pwmStop+0)+0
	movf	(??_pwmStop+0)+0,w
	andwf	(21),f	;volatile
	line	923
	
l3123:	
;main.c: 923: RB1 = 0;
	bcf	(49/8),(49)&7	;volatile
	line	924
	
l866:	
	return
	opt stack 0
GLOBAL	__end_of_pwmStop
	__end_of_pwmStop:
	signat	_pwmStop,89
	global	_pwmInit

;; *************** function _pwmInit *****************
;; Defined at:
;;		line 905 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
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
	line	905
global __ptext3
__ptext3:	;psect for function _pwmInit
psect	text3
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	905
	global	__size_of_pwmInit
	__size_of_pwmInit	equ	__end_of_pwmInit-_pwmInit
	
_pwmInit:	
;incstack = 0
	opt	stack 4
; Regs used in _pwmInit: [wreg+status,2]
	line	907
	
l3111:	
;main.c: 907: PWMCON1 = 0B00000000;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(22)	;volatile
	line	908
;main.c: 908: PWMTH = 0X00;
	clrf	(24)	;volatile
	line	909
	
l3113:	
;main.c: 909: PWMTL = 100;
	movlw	low(064h)
	movwf	(23)	;volatile
	line	912
	
l3115:	
;main.c: 912: PWMD01H = 0;
	clrf	(30)	;volatile
	line	913
;main.c: 913: PWMD1L = 50;
	movlw	low(032h)
	movwf	(26)	;volatile
	line	914
	
l3117:	
;main.c: 914: PWM01DT = 0X00;
	clrf	(31)	;volatile
	line	916
	
l3119:	
;main.c: 916: PWMCON0 = 0X62;
	movlw	low(062h)
	movwf	(21)	;volatile
	line	917
;main.c: 917: PWMCON2 =0X00;
	clrf	(29)	;volatile
	line	918
	
l863:	
	return
	opt stack 0
GLOBAL	__end_of_pwmInit
	__end_of_pwmInit:
	signat	_pwmInit,89
	global	_ledCtr

;; *************** function _ledCtr *****************
;; Defined at:
;;		line 231 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       3       0
;;      Totals:         0       3       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		___awdiv
;;		___awmod
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text4,local,class=CODE,delta=2,merge=1,group=0
	line	231
global __ptext4
__ptext4:	;psect for function _ledCtr
psect	text4
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	231
	global	__size_of_ledCtr
	__size_of_ledCtr	equ	__end_of_ledCtr-_ledCtr
	
_ledCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _ledCtr: [wreg+status,2+status,0+btemp+1+pclath+cstack]
	line	233
	
l3667:	
;main.c: 233: if(firstTime > 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_firstTime)),w
	btfsc	status,2
	goto	u4451
	goto	u4450
u4451:
	goto	l3677
u4450:
	line	235
	
l3669:	
;main.c: 234: {
;main.c: 235: firstTime--;
	movlw	01h
	subwf	(_firstTime),f
	line	236
	
l3671:	
;main.c: 236: ledStep = 6;
	movlw	low(06h)
	movwf	(??_ledCtr+0)+0
	movf	(??_ledCtr+0)+0,w
	movwf	(_ledStep)
	line	237
	
l3673:	
;main.c: 237: if(prePwStep < pwStep)
	movf	(_pwStep),w
	subwf	(_prePwStep),w
	skipnc
	goto	u4461
	goto	u4460
u4461:
	goto	l714
u4460:
	line	239
	
l3675:	
;main.c: 238: {
;main.c: 239: prePwStep = pwStep;
	movf	(_pwStep),w
	movwf	(??_ledCtr+0)+0
	movf	(??_ledCtr+0)+0,w
	movwf	(_prePwStep)
	goto	l714
	line	240
	
l694:	
	line	241
;main.c: 240: }
;main.c: 241: }
	goto	l714
	line	242
	
l693:	
	
l3677:	
;main.c: 242: else if(overWorkTime > 0)
	movf	((_overWorkTime)),w
	btfsc	status,2
	goto	u4471
	goto	u4470
u4471:
	goto	l3687
u4470:
	line	244
	
l3679:	
;main.c: 243: {
;main.c: 244: overWorkTime--;
	movlw	01h
	subwf	(_overWorkTime),f
	line	245
	
l3681:	
;main.c: 245: if(overWorkTime % 60 < 30)
	movlw	03Ch
	movwf	(___awmod@divisor)
	movlw	0
	movwf	((___awmod@divisor))+1
	movf	(_overWorkTime),w
	movwf	(??_ledCtr+0)+0
	clrf	(??_ledCtr+0)+0+1
	movf	0+(??_ledCtr+0)+0,w
	movwf	(___awmod@dividend)
	movf	1+(??_ledCtr+0)+0,w
	movwf	(___awmod@dividend+1)
	fcall	___awmod
	bcf	status, 5	;RP0=0, select bank0
	movf	(1+(?___awmod)),w
	xorlw	80h
	movwf	btemp+1
	movlw	(0)^80h
	subwf	btemp+1,w
	skipz
	goto	u4485
	movlw	01Eh
	subwf	(0+(?___awmod)),w
u4485:

	skipnc
	goto	u4481
	goto	u4480
u4481:
	goto	l3685
u4480:
	line	247
	
l3683:	
;main.c: 246: {
;main.c: 247: ledStep = preLedStep;
	bcf	status, 5	;RP0=0, select bank0
	movf	(_preLedStep),w
	movwf	(??_ledCtr+0)+0
	movf	(??_ledCtr+0)+0,w
	movwf	(_ledStep)
	line	248
;main.c: 248: }
	goto	l714
	line	249
	
l697:	
	line	251
	
l3685:	
;main.c: 249: else
;main.c: 250: {
;main.c: 251: ledStep = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_ledStep)
	goto	l714
	line	252
	
l698:	
	line	253
;main.c: 252: }
;main.c: 253: }
	goto	l714
	line	254
	
l696:	
	
l3687:	
;main.c: 254: else if(showBatTime > 0)
	movf	((_showBatTime)),w
	btfsc	status,2
	goto	u4491
	goto	u4490
u4491:
	goto	l3705
u4490:
	line	256
	
l3689:	
;main.c: 255: {
;main.c: 256: showBatTime--;
	movlw	01h
	subwf	(_showBatTime),f
	line	257
	
l3691:	
;main.c: 257: if(prePwStep >= 14)
	movlw	low(0Eh)
	subwf	(_prePwStep),w
	skipc
	goto	u4501
	goto	u4500
u4501:
	goto	l3695
u4500:
	line	259
	
l3693:	
;main.c: 258: {
;main.c: 259: ledStep = prePwStep/14;
	movlw	0Eh
	movwf	(___awdiv@divisor)
	movlw	0
	movwf	((___awdiv@divisor))+1
	movf	(_prePwStep),w
	movwf	(??_ledCtr+0)+0
	clrf	(??_ledCtr+0)+0+1
	movf	0+(??_ledCtr+0)+0,w
	movwf	(___awdiv@dividend)
	movf	1+(??_ledCtr+0)+0,w
	movwf	(___awdiv@dividend+1)
	fcall	___awdiv
	bcf	status, 5	;RP0=0, select bank0
	movf	(0+(?___awdiv)),w
	movwf	(??_ledCtr+2)+0
	movf	(??_ledCtr+2)+0,w
	movwf	(_ledStep)
	line	260
;main.c: 260: }
	goto	l714
	line	261
	
l701:	
	
l3695:	
;main.c: 261: else if(prePwStep > 5)
	movlw	low(06h)
	subwf	(_prePwStep),w
	skipc
	goto	u4511
	goto	u4510
u4511:
	goto	l3699
u4510:
	line	263
	
l3697:	
;main.c: 262: {
;main.c: 263: ledStep = 1;
	clrf	(_ledStep)
	incf	(_ledStep),f
	line	264
;main.c: 264: }
	goto	l714
	line	265
	
l703:	
	line	267
	
l3699:	
;main.c: 265: else
;main.c: 266: {
;main.c: 267: if(count1s < 50)
	movlw	low(032h)
	subwf	(_count1s),w
	skipnc
	goto	u4521
	goto	u4520
u4521:
	goto	l3703
u4520:
	line	269
	
l3701:	
;main.c: 268: {
;main.c: 269: ledStep = 1;
	clrf	(_ledStep)
	incf	(_ledStep),f
	line	270
;main.c: 270: }
	goto	l714
	line	271
	
l705:	
	line	273
	
l3703:	
;main.c: 271: else
;main.c: 272: {
;main.c: 273: ledStep = 0;
	clrf	(_ledStep)
	goto	l714
	line	274
	
l706:	
	goto	l714
	line	275
	
l704:	
	goto	l714
	
l702:	
	line	276
;main.c: 274: }
;main.c: 275: }
;main.c: 276: }
	goto	l714
	line	277
	
l700:	
	
l3705:	
;main.c: 277: else if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u4531
	goto	u4530
u4531:
	goto	l3709
u4530:
	line	279
	
l3707:	
;main.c: 278: {
;main.c: 279: ledStep = workStep;
	movf	(_workStep),w
	movwf	(??_ledCtr+0)+0
	movf	(??_ledCtr+0)+0,w
	movwf	(_ledStep)
	line	280
;main.c: 280: }
	goto	l714
	line	281
	
l708:	
	
l3709:	
;main.c: 281: else if(chrgFlag)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u4541
	goto	u4540
u4541:
	goto	l3717
u4540:
	line	283
	
l3711:	
;main.c: 282: {
;main.c: 283: if(count1s % 50 == 0)
	movlw	032h
	movwf	(___awmod@divisor)
	movlw	0
	movwf	((___awmod@divisor))+1
	movf	(_count1s),w
	movwf	(??_ledCtr+0)+0
	clrf	(??_ledCtr+0)+0+1
	movf	0+(??_ledCtr+0)+0,w
	movwf	(___awmod@dividend)
	movf	1+(??_ledCtr+0)+0,w
	movwf	(___awmod@dividend+1)
	fcall	___awmod
	bcf	status, 5	;RP0=0, select bank0
	movf	((0+(?___awmod))),w
iorwf	((1+(?___awmod))),w
	btfss	status,2
	goto	u4551
	goto	u4550
u4551:
	goto	l714
u4550:
	line	285
	
l3713:	
;main.c: 284: {
;main.c: 285: if(++ledStep > 6)
	movlw	low(01h)
	movwf	(??_ledCtr+0)+0
	movf	(??_ledCtr+0)+0,w
	addwf	(_ledStep),f
	movlw	low(07h)
	subwf	((_ledStep)),w
	skipc
	goto	u4561
	goto	u4560
u4561:
	goto	l714
u4560:
	line	287
	
l3715:	
;main.c: 286: {
;main.c: 287: ledStep = lockLedStep;
	movf	(_lockLedStep),w
	movwf	(??_ledCtr+0)+0
	movf	(??_ledCtr+0)+0,w
	movwf	(_ledStep)
	goto	l714
	line	288
	
l712:	
	goto	l714
	line	289
	
l711:	
	line	290
;main.c: 288: }
;main.c: 289: }
;main.c: 290: }
	goto	l714
	line	291
	
l710:	
	line	293
	
l3717:	
;main.c: 291: else
;main.c: 292: {
;main.c: 293: ledStep = 0;
	clrf	(_ledStep)
	goto	l714
	line	294
	
l713:	
	goto	l714
	
l709:	
	goto	l714
	
l707:	
	goto	l714
	
l699:	
	goto	l714
	
l695:	
	line	295
	
l714:	
	return
	opt stack 0
GLOBAL	__end_of_ledCtr
	__end_of_ledCtr:
	signat	_ledCtr,89
	global	___awmod

;; *************** function ___awmod *****************
;; Defined at:
;;		line 6 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.18_Beta3(1)\SCMCU_IDE_V2.00.18_Beta3\data\sources\common\awmod.c"
;; Parameters:    Size  Location     Type
;;  divisor         2    0[BANK0 ] int 
;;  dividend        2    2[BANK0 ] int 
;; Auto vars:     Size  Location     Type
;;  sign            1    6[BANK0 ] unsigned char 
;;  counter         1    5[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    0[BANK0 ] int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       4       0
;;      Locals:         0       2       0
;;      Temps:          0       1       0
;;      Totals:         0       7       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_ledCtr
;; This function uses a non-reentrant model
;;
psect	text5,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.18_Beta3(1)\SCMCU_IDE_V2.00.18_Beta3\data\sources\common\awmod.c"
	line	6
global __ptext5
__ptext5:	;psect for function ___awmod
psect	text5
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.18_Beta3(1)\SCMCU_IDE_V2.00.18_Beta3\data\sources\common\awmod.c"
	line	6
	global	__size_of___awmod
	__size_of___awmod	equ	__end_of___awmod-___awmod
	
___awmod:	
;incstack = 0
	opt	stack 4
; Regs used in ___awmod: [wreg+status,2+status,0]
	line	13
	
l3245:	
	bcf	status, 5	;RP0=0, select bank0
	clrf	(___awmod@sign)
	line	14
	
l3247:	
	btfss	(___awmod@dividend+1),7
	goto	u3531
	goto	u3530
u3531:
	goto	l3253
u3530:
	line	15
	
l3249:	
	comf	(___awmod@dividend),f
	comf	(___awmod@dividend+1),f
	incf	(___awmod@dividend),f
	skipnz
	incf	(___awmod@dividend+1),f
	line	16
	
l3251:	
	clrf	(___awmod@sign)
	incf	(___awmod@sign),f
	goto	l3253
	line	17
	
l1030:	
	line	18
	
l3253:	
	btfss	(___awmod@divisor+1),7
	goto	u3541
	goto	u3540
u3541:
	goto	l3257
u3540:
	line	19
	
l3255:	
	comf	(___awmod@divisor),f
	comf	(___awmod@divisor+1),f
	incf	(___awmod@divisor),f
	skipnz
	incf	(___awmod@divisor+1),f
	goto	l3257
	
l1031:	
	line	20
	
l3257:	
	movf	((___awmod@divisor)),w
iorwf	((___awmod@divisor+1)),w
	btfsc	status,2
	goto	u3551
	goto	u3550
u3551:
	goto	l3275
u3550:
	line	21
	
l3259:	
	clrf	(___awmod@counter)
	incf	(___awmod@counter),f
	line	22
	goto	l3265
	
l1034:	
	line	23
	
l3261:	
	movlw	01h
	
u3565:
	clrc
	rlf	(___awmod@divisor),f
	rlf	(___awmod@divisor+1),f
	addlw	-1
	skipz
	goto	u3565
	line	24
	
l3263:	
	movlw	low(01h)
	movwf	(??___awmod+0)+0
	movf	(??___awmod+0)+0,w
	addwf	(___awmod@counter),f
	goto	l3265
	line	25
	
l1033:	
	line	22
	
l3265:	
	btfss	(___awmod@divisor+1),(15)&7
	goto	u3571
	goto	u3570
u3571:
	goto	l3261
u3570:
	goto	l3267
	
l1035:	
	goto	l3267
	line	26
	
l1036:	
	line	27
	
l3267:	
	movf	(___awmod@divisor+1),w
	subwf	(___awmod@dividend+1),w
	skipz
	goto	u3585
	movf	(___awmod@divisor),w
	subwf	(___awmod@dividend),w
u3585:
	skipc
	goto	u3581
	goto	u3580
u3581:
	goto	l3271
u3580:
	line	28
	
l3269:	
	movf	(___awmod@divisor),w
	subwf	(___awmod@dividend),f
	movf	(___awmod@divisor+1),w
	skipc
	decf	(___awmod@dividend+1),f
	subwf	(___awmod@dividend+1),f
	goto	l3271
	
l1037:	
	line	29
	
l3271:	
	movlw	01h
	
u3595:
	clrc
	rrf	(___awmod@divisor+1),f
	rrf	(___awmod@divisor),f
	addlw	-1
	skipz
	goto	u3595
	line	30
	
l3273:	
	movlw	01h
	subwf	(___awmod@counter),f
	btfss	status,2
	goto	u3601
	goto	u3600
u3601:
	goto	l3267
u3600:
	goto	l3275
	
l1038:	
	goto	l3275
	line	31
	
l1032:	
	line	32
	
l3275:	
	movf	((___awmod@sign)),w
	btfsc	status,2
	goto	u3611
	goto	u3610
u3611:
	goto	l3279
u3610:
	line	33
	
l3277:	
	comf	(___awmod@dividend),f
	comf	(___awmod@dividend+1),f
	incf	(___awmod@dividend),f
	skipnz
	incf	(___awmod@dividend+1),f
	goto	l3279
	
l1039:	
	line	34
	
l3279:	
	movf	(___awmod@dividend+1),w
	movwf	(?___awmod+1)
	movf	(___awmod@dividend),w
	movwf	(?___awmod)
	goto	l1040
	
l3281:	
	line	35
	
l1040:	
	return
	opt stack 0
GLOBAL	__end_of___awmod
	__end_of___awmod:
	signat	___awmod,8314
	global	_keyCtr

;; *************** function _keyCtr *****************
;; Defined at:
;;		line 497 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  kclick          1    3[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       1       0
;;      Temps:          0       1       0
;;      Totals:         0       2       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		_keyRead
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text6,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	497
global __ptext6
__ptext6:	;psect for function _keyCtr
psect	text6
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	497
	global	__size_of_keyCtr
	__size_of_keyCtr	equ	__end_of_keyCtr-_keyCtr
	
_keyCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _keyCtr: [wreg+status,2+status,0+pclath+cstack]
	line	499
	
l3607:	
;main.c: 499: char kclick = keyRead(0x04 & (~PORTB));
	bcf	status, 5	;RP0=0, select bank0
	comf	(6),w	;volatile
	andlw	04h
	fcall	_keyRead
	bcf	status, 5	;RP0=0, select bank0
	movwf	(??_keyCtr+0)+0
	movf	(??_keyCtr+0)+0,w
	movwf	(keyCtr@kclick)
	line	500
	
l3609:	
;main.c: 500: if(kclick == 1)
		decf	((keyCtr@kclick)),w
	btfss	status,2
	goto	u4321
	goto	u4320
u4321:
	goto	l3625
u4320:
	line	502
	
l3611:	
;main.c: 501: {
;main.c: 502: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u4331
	goto	u4330
u4331:
	goto	l3617
u4330:
	line	504
	
l3613:	
;main.c: 503: {
;main.c: 504: if(++workStep > 6)
	movlw	low(01h)
	movwf	(??_keyCtr+0)+0
	movf	(??_keyCtr+0)+0,w
	addwf	(_workStep),f
	movlw	low(07h)
	subwf	((_workStep)),w
	skipc
	goto	u4341
	goto	u4340
u4341:
	goto	l778
u4340:
	line	506
	
l3615:	
;main.c: 505: {
;main.c: 506: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	goto	l778
	line	507
	
l770:	
	line	508
;main.c: 507: }
;main.c: 508: }
	goto	l778
	line	509
	
l769:	
	
l3617:	
;main.c: 509: else if(showBatTime > 0)
	movf	((_showBatTime)),w
	btfsc	status,2
	goto	u4351
	goto	u4350
u4351:
	goto	l3621
u4350:
	line	511
	
l3619:	
;main.c: 510: {
;main.c: 511: showBatTime = 0;
	clrf	(_showBatTime)
	line	512
;main.c: 512: }
	goto	l778
	line	513
	
l772:	
	line	515
	
l3621:	
;main.c: 513: else
;main.c: 514: {
;main.c: 515: showBatTime = 200;
	movlw	low(0C8h)
	movwf	(??_keyCtr+0)+0
	movf	(??_keyCtr+0)+0,w
	movwf	(_showBatTime)
	line	516
	
l3623:	
;main.c: 516: count1s = 0;
	clrf	(_count1s)
	goto	l778
	line	517
	
l773:	
	goto	l778
	
l771:	
	line	518
;main.c: 517: }
;main.c: 518: }
	goto	l778
	line	519
	
l768:	
	
l3625:	
;main.c: 519: else if(kclick == 2)
		movlw	2
	xorwf	((keyCtr@kclick)),w
	btfss	status,2
	goto	u4361
	goto	u4360
u4361:
	goto	l778
u4360:
	line	521
	
l3627:	
;main.c: 520: {
;main.c: 521: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u4371
	goto	u4370
u4371:
	goto	l776
u4370:
	line	523
	
l3629:	
;main.c: 522: {
;main.c: 523: workStep = 0;
	clrf	(_workStep)
	line	524
;main.c: 524: }
	goto	l778
	line	525
	
l776:	
	line	527
;main.c: 525: else
;main.c: 526: {
;main.c: 527: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	line	528
	
l3631:	
;main.c: 528: startTime = 30;
	movlw	low(01Eh)
	movwf	(??_keyCtr+0)+0
	movf	(??_keyCtr+0)+0,w
	movwf	(_startTime)
	line	529
	
l3633:	
;main.c: 529: showBatTime = 0;
	clrf	(_showBatTime)
	goto	l778
	line	530
	
l777:	
	goto	l778
	line	531
	
l775:	
	goto	l778
	line	532
	
l774:	
	
l778:	
	return
	opt stack 0
GLOBAL	__end_of_keyCtr
	__end_of_keyCtr:
	signat	_keyCtr,89
	global	_keyRead

;; *************** function _keyRead *****************
;; Defined at:
;;		line 464 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;  keyStatus       1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  keyStatus       1    1[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       1       0
;;      Temps:          0       1       0
;;      Totals:         0       2       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_keyCtr
;; This function uses a non-reentrant model
;;
psect	text7,local,class=CODE,delta=2,merge=1,group=0
	line	464
global __ptext7
__ptext7:	;psect for function _keyRead
psect	text7
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	464
	global	__size_of_keyRead
	__size_of_keyRead	equ	__end_of_keyRead-_keyRead
	
_keyRead:	
;incstack = 0
	opt	stack 4
; Regs used in _keyRead: [wreg+status,2+status,0]
;keyRead@keyStatus stored from wreg
	bcf	status, 5	;RP0=0, select bank0
	movwf	(keyRead@keyStatus)
	line	466
	
l3071:	
;main.c: 466: if(keyStatus)
	movf	((keyRead@keyStatus)),w
	btfsc	status,2
	goto	u3211
	goto	u3210
u3211:
	goto	l3087
u3210:
	line	468
	
l3073:	
;main.c: 467: {
;main.c: 468: keyCount++;
	movlw	low(01h)
	movwf	(??_keyRead+0)+0
	movf	(??_keyRead+0)+0,w
	addwf	(_keyCount),f
	line	469
	
l3075:	
;main.c: 469: if(keyCount >= 100)
	movlw	low(064h)
	subwf	(_keyCount),w
	skipc
	goto	u3221
	goto	u3220
u3221:
	goto	l3107
u3220:
	line	471
	
l3077:	
;main.c: 470: {
;main.c: 471: keyCount = 100;
	movlw	low(064h)
	movwf	(??_keyRead+0)+0
	movf	(??_keyRead+0)+0,w
	movwf	(_keyCount)
	line	472
	
l3079:	
;main.c: 472: if(!longPressFlag)
	movf	((_longPressFlag)),w
	btfss	status,2
	goto	u3231
	goto	u3230
u3231:
	goto	l3107
u3230:
	line	474
	
l3081:	
;main.c: 473: {
;main.c: 474: longPressFlag = 1;
	clrf	(_longPressFlag)
	incf	(_longPressFlag),f
	line	475
	
l3083:	
;main.c: 475: return 2;
	movlw	low(02h)
	goto	l761
	
l3085:	
	goto	l761
	line	476
	
l760:	
	goto	l3107
	line	477
	
l759:	
	line	478
;main.c: 476: }
;main.c: 477: }
;main.c: 478: }
	goto	l3107
	line	479
	
l758:	
	line	481
	
l3087:	
;main.c: 479: else
;main.c: 480: {
;main.c: 481: if(keyCount >= 100)
	movlw	low(064h)
	subwf	(_keyCount),w
	skipc
	goto	u3241
	goto	u3240
u3241:
	goto	l3097
u3240:
	line	483
	
l3089:	
;main.c: 482: {
;main.c: 483: keyCount = 0;
	clrf	(_keyCount)
	line	484
;main.c: 484: longPressFlag = 0;
	clrf	(_longPressFlag)
	line	485
	
l3091:	
;main.c: 485: return 0;
	movlw	low(0)
	goto	l761
	
l3093:	
	goto	l761
	line	486
	
l3095:	
;main.c: 486: }
	goto	l3105
	line	487
	
l763:	
	
l3097:	
;main.c: 487: else if(keyCount >= 6)
	movlw	low(06h)
	subwf	(_keyCount),w
	skipc
	goto	u3251
	goto	u3250
u3251:
	goto	l3105
u3250:
	line	489
	
l3099:	
;main.c: 488: {
;main.c: 489: keyCount = 0;
	clrf	(_keyCount)
	line	490
	
l3101:	
;main.c: 490: return 1;
	movlw	low(01h)
	goto	l761
	
l3103:	
	goto	l761
	line	491
	
l765:	
	goto	l3105
	line	492
	
l764:	
	
l3105:	
;main.c: 491: }
;main.c: 492: keyCount = 0;
	clrf	(_keyCount)
	goto	l3107
	line	493
	
l762:	
	line	494
	
l3107:	
;main.c: 493: }
;main.c: 494: return 0;
	movlw	low(0)
	goto	l761
	
l3109:	
	line	495
	
l761:	
	return
	opt stack 0
GLOBAL	__end_of_keyRead
	__end_of_keyRead:
	signat	_keyRead,4217
	global	_chrgCtr

;; *************** function _chrgCtr *****************
;; Defined at:
;;		line 299 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       3       0
;;      Totals:         0       3       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		___awdiv
;;		_chrgPwmInit
;;		_chrgPwmStop
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text8,local,class=CODE,delta=2,merge=1,group=0
	line	299
global __ptext8
__ptext8:	;psect for function _chrgCtr
psect	text8
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	299
	global	__size_of_chrgCtr
	__size_of_chrgCtr	equ	__end_of_chrgCtr-_chrgCtr
	
_chrgCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _chrgCtr: [wreg+status,2+status,0+pclath+cstack]
	line	301
	
l3387:	
;main.c: 301: if(PORTA & 0x02)
	bsf	status, 5	;RP0=1, select bank1
	btfss	(134)^080h,(1)&7	;volatile
	goto	u3871
	goto	u3870
u3871:
	goto	l3521
u3870:
	line	303
	
l3389:	
;main.c: 302: {
;main.c: 303: if(chrgFlag == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u3881
	goto	u3880
u3881:
	goto	l3397
u3880:
	line	305
	
l3391:	
;main.c: 304: {
;main.c: 305: chrgFlag = 1;
	clrf	(_chrgFlag)
	incf	(_chrgFlag),f
	line	306
	
l3393:	
;main.c: 306: ledStep = 0;
	clrf	(_ledStep)
	line	307
;main.c: 307: chrgMaxDuty = 0;
	clrf	(_chrgMaxDuty)
	line	308
	
l3395:	
;main.c: 308: chrgPwmStop();
	fcall	_chrgPwmStop
	goto	l3397
	line	309
	
l718:	
	line	310
	
l3397:	
;main.c: 309: }
;main.c: 310: workStep = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_workStep)
	line	311
	
l3399:	
;main.c: 311: lowBatFlag = 0;
	clrf	(_lowBatFlag)
	line	312
	
l3401:	
;main.c: 312: if(prePwStep < pwStep)
	movf	(_pwStep),w
	subwf	(_prePwStep),w
	skipnc
	goto	u3891
	goto	u3890
u3891:
	goto	l3409
u3890:
	line	314
	
l3403:	
;main.c: 313: {
;main.c: 314: if(++count50s > 2000)
	movlw	01h
	addwf	(_count50s),f
	skipnc
	incf	(_count50s+1),f
	movlw	0
	addwf	(_count50s+1),f
	movlw	07h
	subwf	((_count50s+1)),w
	movlw	0D1h
	skipnz
	subwf	((_count50s)),w
	skipc
	goto	u3901
	goto	u3900
u3901:
	goto	l3411
u3900:
	line	316
	
l3405:	
;main.c: 315: {
;main.c: 316: count50s = 0;
	clrf	(_count50s)
	clrf	(_count50s+1)
	line	317
	
l3407:	
;main.c: 317: prePwStep++;
	movlw	low(01h)
	movwf	(??_chrgCtr+0)+0
	movf	(??_chrgCtr+0)+0,w
	addwf	(_prePwStep),f
	goto	l3411
	line	318
	
l720:	
	line	319
;main.c: 318: }
;main.c: 319: }
	goto	l3411
	line	320
	
l719:	
	line	322
	
l3409:	
;main.c: 320: else
;main.c: 321: {
;main.c: 322: count50s = 0;
	clrf	(_count50s)
	clrf	(_count50s+1)
	goto	l3411
	line	323
	
l721:	
	line	324
	
l3411:	
;main.c: 323: }
;main.c: 324: if(protectFlag)
	movf	((_protectFlag)),w
	btfsc	status,2
	goto	u3911
	goto	u3910
u3911:
	goto	l3435
u3910:
	line	326
	
l3413:	
;main.c: 325: {
;main.c: 326: chrgPwmStop();
	fcall	_chrgPwmStop
	line	327
	
l3415:	
;main.c: 327: ledStep = 6;
	movlw	low(06h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(??_chrgCtr+0)+0
	movf	(??_chrgCtr+0)+0,w
	movwf	(_ledStep)
	line	328
	
l3417:	
;main.c: 328: if(prePwStep < 99 && protectFlag == 1)
	movlw	low(063h)
	subwf	(_prePwStep),w
	skipnc
	goto	u3921
	goto	u3920
u3921:
	goto	l3431
u3920:
	
l3419:	
		decf	((_protectFlag)),w
	btfss	status,2
	goto	u3931
	goto	u3930
u3931:
	goto	l3431
u3930:
	line	330
	
l3421:	
;main.c: 329: {
;main.c: 330: if(++reChrgCount > 250)
	movlw	low(01h)
	movwf	(??_chrgCtr+0)+0
	movf	(??_chrgCtr+0)+0,w
	addwf	(_reChrgCount),f
	movlw	low(0FBh)
	subwf	((_reChrgCount)),w
	skipc
	goto	u3941
	goto	u3940
u3941:
	goto	l728
u3940:
	line	332
	
l3423:	
;main.c: 331: {
;main.c: 332: reChrgCount = 0;
	clrf	(_reChrgCount)
	line	333
;main.c: 333: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	line	334
;main.c: 334: protectFlag = 0;
	clrf	(_protectFlag)
	line	335
	
l3425:	
;main.c: 335: if(prePwStep > 14)
	movlw	low(0Fh)
	subwf	(_prePwStep),w
	skipc
	goto	u3951
	goto	u3950
u3951:
	goto	l3429
u3950:
	line	337
	
l3427:	
;main.c: 336: {
;main.c: 337: lockLedStep = (prePwStep/14) - 1;
	movlw	0Eh
	movwf	(___awdiv@divisor)
	movlw	0
	movwf	((___awdiv@divisor))+1
	movf	(_prePwStep),w
	movwf	(??_chrgCtr+0)+0
	clrf	(??_chrgCtr+0)+0+1
	movf	0+(??_chrgCtr+0)+0,w
	movwf	(___awdiv@dividend)
	movf	1+(??_chrgCtr+0)+0,w
	movwf	(___awdiv@dividend+1)
	fcall	___awdiv
	bcf	status, 5	;RP0=0, select bank0
	movf	(0+(?___awdiv)),w
	addlw	0FFh
	movwf	(??_chrgCtr+2)+0
	movf	(??_chrgCtr+2)+0,w
	movwf	(_lockLedStep)
	line	338
;main.c: 338: }
	goto	l728
	line	339
	
l725:	
	line	341
	
l3429:	
;main.c: 339: else
;main.c: 340: {
;main.c: 341: lockLedStep = 0;
	clrf	(_lockLedStep)
	goto	l728
	line	342
	
l726:	
	goto	l728
	line	343
	
l724:	
	line	344
;main.c: 342: }
;main.c: 343: }
;main.c: 344: }
	goto	l728
	line	345
	
l723:	
	line	347
	
l3431:	
;main.c: 345: else
;main.c: 346: {
;main.c: 347: reChrgCount = 0;
	clrf	(_reChrgCount)
	goto	l728
	line	348
	
l727:	
	goto	l728
	line	349
	
l3433:	
;main.c: 348: }
;main.c: 349: return;
	goto	l728
	line	350
	
l722:	
	line	351
	
l3435:	
;main.c: 350: }
;main.c: 351: if(batADValue < 1118)
	movlw	04h
	subwf	(_batADValue+1),w
	movlw	05Eh
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u3961
	goto	u3960
u3961:
	goto	l3441
u3960:
	line	353
	
l3437:	
;main.c: 352: {
;main.c: 353: chrgMode = 0;
	clrf	(_chrgMode)
	line	354
	
l3439:	
;main.c: 354: chrgMaxAD = 15;
	movlw	low(0Fh)
	movwf	(??_chrgCtr+0)+0
	movf	(??_chrgCtr+0)+0,w
	movwf	(_chrgMaxAD)
	line	355
;main.c: 355: }
	goto	l3459
	line	356
	
l729:	
	
l3441:	
;main.c: 356: else if(batADValue < 1530)
	movlw	05h
	subwf	(_batADValue+1),w
	movlw	0FAh
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u3971
	goto	u3970
u3971:
	goto	l3449
u3970:
	line	358
	
l3443:	
;main.c: 357: {
;main.c: 358: chrgMode = 1;
	clrf	(_chrgMode)
	incf	(_chrgMode),f
	line	359
	
l3445:	
;main.c: 359: chrgMaxAD = 40;
	movlw	low(028h)
	movwf	(??_chrgCtr+0)+0
	movf	(??_chrgCtr+0)+0,w
	movwf	(_chrgMaxAD)
	line	360
	
l3447:	
;main.c: 360: lockCount = 0;
	clrf	(_lockCount)
	line	361
;main.c: 361: }
	goto	l3459
	line	362
	
l731:	
	
l3449:	
;main.c: 362: else if(count1s == 0)
	movf	((_count1s)),w
	btfss	status,2
	goto	u3981
	goto	u3980
u3981:
	goto	l3459
u3980:
	line	364
	
l3451:	
;main.c: 363: {
;main.c: 364: if(++lockCount > 200)
	movlw	low(01h)
	movwf	(??_chrgCtr+0)+0
	movf	(??_chrgCtr+0)+0,w
	addwf	(_lockCount),f
	movlw	low(0C9h)
	subwf	((_lockCount)),w
	skipc
	goto	u3991
	goto	u3990
u3991:
	goto	l3457
u3990:
	line	366
	
l3453:	
;main.c: 365: {
;main.c: 366: lockCount = 0;
	clrf	(_lockCount)
	line	367
	
l3455:	
;main.c: 367: chrgMode = 2;
	movlw	low(02h)
	movwf	(??_chrgCtr+0)+0
	movf	(??_chrgCtr+0)+0,w
	movwf	(_chrgMode)
	goto	l3457
	line	368
	
l734:	
	line	370
	
l3457:	
;main.c: 368: }
;main.c: 370: chrgMaxAD = 40;
	movlw	low(028h)
	movwf	(??_chrgCtr+0)+0
	movf	(??_chrgCtr+0)+0,w
	movwf	(_chrgMaxAD)
	goto	l3459
	line	371
	
l733:	
	goto	l3459
	line	372
	
l732:	
	goto	l3459
	
l730:	
	
l3459:	
;main.c: 371: }
;main.c: 372: if(chrgMode == 2 && outADValue < 5)
		movlw	2
	xorwf	((_chrgMode)),w
	btfss	status,2
	goto	u4001
	goto	u4000
u4001:
	goto	l3469
u4000:
	
l3461:	
	movlw	0
	subwf	(_outADValue+1),w
	movlw	05h
	skipnz
	subwf	(_outADValue),w
	skipnc
	goto	u4011
	goto	u4010
u4011:
	goto	l3469
u4010:
	line	374
	
l3463:	
;main.c: 373: {
;main.c: 374: if(++fullCount >= 200)
	movlw	01h
	addwf	(_fullCount),f
	skipnc
	incf	(_fullCount+1),f
	movlw	0
	addwf	(_fullCount+1),f
	movlw	0
	subwf	((_fullCount+1)),w
	movlw	0C8h
	skipnz
	subwf	((_fullCount)),w
	skipc
	goto	u4021
	goto	u4020
u4021:
	goto	l3471
u4020:
	line	376
	
l3465:	
;main.c: 375: {
;main.c: 376: fullCount = 0;
	clrf	(_fullCount)
	clrf	(_fullCount+1)
	line	377
	
l3467:	
;main.c: 377: chrgFullFlag = 1;
	clrf	(_chrgFullFlag)
	incf	(_chrgFullFlag),f
	goto	l3471
	line	378
	
l736:	
	line	379
;main.c: 378: }
;main.c: 379: }
	goto	l3471
	line	380
	
l735:	
	line	382
	
l3469:	
;main.c: 380: else
;main.c: 381: {
;main.c: 382: fullCount = 0;
	clrf	(_fullCount)
	clrf	(_fullCount+1)
	goto	l3471
	line	383
	
l737:	
	line	384
	
l3471:	
;main.c: 383: }
;main.c: 384: if(chrgFullFlag)
	movf	((_chrgFullFlag)),w
	btfsc	status,2
	goto	u4031
	goto	u4030
u4031:
	goto	l3477
u4030:
	line	386
	
l3473:	
;main.c: 385: {
;main.c: 386: lockLedStep = 6;
	movlw	low(06h)
	movwf	(??_chrgCtr+0)+0
	movf	(??_chrgCtr+0)+0,w
	movwf	(_lockLedStep)
	line	387
	
l3475:	
;main.c: 387: chrgPwmStop();
	fcall	_chrgPwmStop
	line	388
;main.c: 388: }
	goto	l728
	line	389
	
l738:	
	line	391
	
l3477:	
;main.c: 389: else
;main.c: 390: {
;main.c: 391: if(prePwStep < 15)
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	subwf	(_prePwStep),w
	skipnc
	goto	u4041
	goto	u4040
u4041:
	goto	l3481
u4040:
	line	393
	
l3479:	
;main.c: 392: {
;main.c: 393: lockLedStep = 0;
	clrf	(_lockLedStep)
	line	394
;main.c: 394: }
	goto	l3483
	line	395
	
l740:	
	line	397
	
l3481:	
;main.c: 395: else
;main.c: 396: {
;main.c: 397: lockLedStep = (prePwStep/14) - 1;
	movlw	0Eh
	movwf	(___awdiv@divisor)
	movlw	0
	movwf	((___awdiv@divisor))+1
	movf	(_prePwStep),w
	movwf	(??_chrgCtr+0)+0
	clrf	(??_chrgCtr+0)+0+1
	movf	0+(??_chrgCtr+0)+0,w
	movwf	(___awdiv@dividend)
	movf	1+(??_chrgCtr+0)+0,w
	movwf	(___awdiv@dividend+1)
	fcall	___awdiv
	bcf	status, 5	;RP0=0, select bank0
	movf	(0+(?___awdiv)),w
	addlw	0FFh
	movwf	(??_chrgCtr+2)+0
	movf	(??_chrgCtr+2)+0,w
	movwf	(_lockLedStep)
	goto	l3483
	line	398
	
l741:	
	line	399
	
l3483:	
;main.c: 398: }
;main.c: 399: if(batADValue > 1545 || outADValue > (chrgMaxAD + 2))
	movlw	06h
	subwf	(_batADValue+1),w
	movlw	0Ah
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u4051
	goto	u4050
u4051:
	goto	l3487
u4050:
	
l3485:	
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
	goto	u4065
	movf	(_outADValue),w
	subwf	0+(??_chrgCtr+0)+0,w
u4065:
	skipnc
	goto	u4061
	goto	u4060
u4061:
	goto	l3499
u4060:
	goto	l3487
	
l744:	
	line	401
	
l3487:	
;main.c: 400: {
;main.c: 401: if(++subTime > chrgWaitTime)
	movlw	low(01h)
	movwf	(??_chrgCtr+0)+0
	movf	(??_chrgCtr+0)+0,w
	addwf	(_subTime),f
	movf	((_subTime)),w
	subwf	(_chrgWaitTime),w
	skipnc
	goto	u4071
	goto	u4070
u4071:
	goto	l3497
u4070:
	line	403
	
l3489:	
;main.c: 402: {
;main.c: 403: if(chrgMaxDuty > 1)
	movlw	low(02h)
	subwf	(_chrgMaxDuty),w
	skipc
	goto	u4081
	goto	u4080
u4081:
	goto	l3493
u4080:
	line	405
	
l3491:	
;main.c: 404: {
;main.c: 405: chrgMaxDuty--;
	movlw	01h
	subwf	(_chrgMaxDuty),f
	goto	l3493
	line	406
	
l746:	
	line	407
	
l3493:	
;main.c: 406: }
;main.c: 407: subTime = 0;
	clrf	(_subTime)
	line	408
	
l3495:	
;main.c: 408: chrgWaitTime = 50;
	movlw	low(032h)
	movwf	(??_chrgCtr+0)+0
	movf	(??_chrgCtr+0)+0,w
	movwf	(_chrgWaitTime)
	goto	l3497
	line	409
	
l745:	
	line	410
	
l3497:	
;main.c: 409: }
;main.c: 410: addTime = 0;
	clrf	(_addTime)
	line	411
;main.c: 411: }
	goto	l3513
	line	412
	
l742:	
	
l3499:	
;main.c: 412: else if(batADValue < 1545 && outADValue < (chrgMaxAD - 4))
	movlw	06h
	subwf	(_batADValue+1),w
	movlw	09h
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u4091
	goto	u4090
u4091:
	goto	l3513
u4090:
	
l3501:	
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
	goto	u4105
	movf	0+(??_chrgCtr+0)+0,w
	subwf	(_outADValue),w
u4105:
	skipnc
	goto	u4101
	goto	u4100
u4101:
	goto	l3513
u4100:
	line	414
	
l3503:	
;main.c: 413: {
;main.c: 414: if(++addTime > chrgWaitTime)
	movlw	low(01h)
	movwf	(??_chrgCtr+0)+0
	movf	(??_chrgCtr+0)+0,w
	addwf	(_addTime),f
	movf	((_addTime)),w
	subwf	(_chrgWaitTime),w
	skipnc
	goto	u4111
	goto	u4110
u4111:
	goto	l3511
u4110:
	line	416
	
l3505:	
;main.c: 415: {
;main.c: 416: addTime = 0;
	clrf	(_addTime)
	line	417
	
l3507:	
;main.c: 417: if(chrgMaxDuty < 75)
	movlw	low(04Bh)
	subwf	(_chrgMaxDuty),w
	skipnc
	goto	u4121
	goto	u4120
u4121:
	goto	l3511
u4120:
	line	419
	
l3509:	
;main.c: 418: {
;main.c: 419: chrgMaxDuty++;
	movlw	low(01h)
	movwf	(??_chrgCtr+0)+0
	movf	(??_chrgCtr+0)+0,w
	addwf	(_chrgMaxDuty),f
	goto	l3511
	line	420
	
l750:	
	goto	l3511
	line	421
	
l749:	
	line	422
	
l3511:	
;main.c: 420: }
;main.c: 421: }
;main.c: 422: subTime = 0;
	clrf	(_subTime)
	goto	l3513
	line	423
	
l748:	
	goto	l3513
	line	426
	
l747:	
	
l3513:	
;main.c: 423: }
;main.c: 426: if((PWMCON0 & 0x01) == 0)
	btfsc	(21),(0)&7	;volatile
	goto	u4131
	goto	u4130
u4131:
	goto	l3517
u4130:
	line	428
	
l3515:	
;main.c: 427: {
;main.c: 428: chrgPwmInit();
	fcall	_chrgPwmInit
	goto	l3517
	line	429
	
l751:	
	line	430
	
l3517:	
;main.c: 429: }
;main.c: 430: PWMD01H = 0X00;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(30)	;volatile
	line	431
	
l3519:	
;main.c: 431: PWMD0L = chrgMaxDuty;
	movf	(_chrgMaxDuty),w
	movwf	(25)	;volatile
	goto	l728
	line	432
	
l739:	
	line	434
;main.c: 432: }
;main.c: 434: }
	goto	l728
	line	435
	
l717:	
	line	437
	
l3521:	
;main.c: 435: else
;main.c: 436: {
;main.c: 437: chrgFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgFlag)
	line	438
;main.c: 438: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	line	439
;main.c: 439: protectFlag = 0;
	clrf	(_protectFlag)
	line	440
;main.c: 440: chrgMode = 0;
	clrf	(_chrgMode)
	line	441
;main.c: 441: chrgMaxAD = 0;
	clrf	(_chrgMaxAD)
	line	442
;main.c: 442: chrgMaxDuty = 0;
	clrf	(_chrgMaxDuty)
	line	443
;main.c: 443: lockCount = 0;
	clrf	(_lockCount)
	line	444
;main.c: 444: lockLedStep = 0;
	clrf	(_lockLedStep)
	line	445
	
l3523:	
;main.c: 445: chrgWaitTime = 20;
	movlw	low(014h)
	movwf	(??_chrgCtr+0)+0
	movf	(??_chrgCtr+0)+0,w
	movwf	(_chrgWaitTime)
	line	446
	
l3525:	
;main.c: 446: chrgPwmStop();
	fcall	_chrgPwmStop
	line	447
	
l3527:	
;main.c: 447: if(prePwStep > 0 && prePwStep > pwStep)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_prePwStep)),w
	btfsc	status,2
	goto	u4141
	goto	u4140
u4141:
	goto	l3537
u4140:
	
l3529:	
	movf	(_prePwStep),w
	subwf	(_pwStep),w
	skipnc
	goto	u4151
	goto	u4150
u4151:
	goto	l3537
u4150:
	line	449
	
l3531:	
;main.c: 448: {
;main.c: 449: if(++count50s > 2000)
	movlw	01h
	addwf	(_count50s),f
	skipnc
	incf	(_count50s+1),f
	movlw	0
	addwf	(_count50s+1),f
	movlw	07h
	subwf	((_count50s+1)),w
	movlw	0D1h
	skipnz
	subwf	((_count50s)),w
	skipc
	goto	u4161
	goto	u4160
u4161:
	goto	l728
u4160:
	line	451
	
l3533:	
;main.c: 450: {
;main.c: 451: count50s = 0;
	clrf	(_count50s)
	clrf	(_count50s+1)
	line	452
	
l3535:	
;main.c: 452: prePwStep--;
	movlw	01h
	subwf	(_prePwStep),f
	goto	l728
	line	453
	
l754:	
	line	454
;main.c: 453: }
;main.c: 454: }
	goto	l728
	line	455
	
l753:	
	line	457
	
l3537:	
;main.c: 455: else
;main.c: 456: {
;main.c: 457: count50s = 0;
	clrf	(_count50s)
	clrf	(_count50s+1)
	goto	l728
	line	458
	
l755:	
	goto	l728
	line	459
	
l752:	
	line	460
	
l728:	
	return
	opt stack 0
GLOBAL	__end_of_chrgCtr
	__end_of_chrgCtr:
	signat	_chrgCtr,89
	global	_chrgPwmStop

;; *************** function _chrgPwmStop *****************
;; Defined at:
;;		line 899 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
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
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       1       0
;;      Totals:         0       1       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_chrgCtr
;; This function uses a non-reentrant model
;;
psect	text9,local,class=CODE,delta=2,merge=1,group=0
	line	899
global __ptext9
__ptext9:	;psect for function _chrgPwmStop
psect	text9
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	899
	global	__size_of_chrgPwmStop
	__size_of_chrgPwmStop	equ	__end_of_chrgPwmStop-_chrgPwmStop
	
_chrgPwmStop:	
;incstack = 0
	opt	stack 4
; Regs used in _chrgPwmStop: [wreg+status,2+status,0]
	line	901
	
l3057:	
;main.c: 901: PWMCON0 &= 0xFE;
	movlw	low(0FEh)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(??_chrgPwmStop+0)+0
	movf	(??_chrgPwmStop+0)+0,w
	andwf	(21),f	;volatile
	line	902
	
l3059:	
;main.c: 902: RB0 = 0;
	bcf	(48/8),(48)&7	;volatile
	line	903
	
l860:	
	return
	opt stack 0
GLOBAL	__end_of_chrgPwmStop
	__end_of_chrgPwmStop:
	signat	_chrgPwmStop,89
	global	_chrgPwmInit

;; *************** function _chrgPwmInit *****************
;; Defined at:
;;		line 882 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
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
psect	text10,local,class=CODE,delta=2,merge=1,group=0
	line	882
global __ptext10
__ptext10:	;psect for function _chrgPwmInit
psect	text10
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	882
	global	__size_of_chrgPwmInit
	__size_of_chrgPwmInit	equ	__end_of_chrgPwmInit-_chrgPwmInit
	
_chrgPwmInit:	
;incstack = 0
	opt	stack 4
; Regs used in _chrgPwmInit: [wreg+status,2]
	line	884
	
l3061:	
;main.c: 884: PWMCON1 = 0B00000000;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(22)	;volatile
	line	886
;main.c: 886: PWMTH = 0X00;
	clrf	(24)	;volatile
	line	887
	
l3063:	
;main.c: 887: PWMTL = 100;
	movlw	low(064h)
	movwf	(23)	;volatile
	line	891
	
l3065:	
;main.c: 891: PWMD01H = 0;
	clrf	(30)	;volatile
	line	892
;main.c: 892: PWMD0L = 1;
	movlw	low(01h)
	movwf	(25)	;volatile
	line	893
	
l3067:	
;main.c: 893: PWM01DT = 0X00;
	clrf	(31)	;volatile
	line	895
	
l3069:	
;main.c: 895: PWMCON0 = 0X01;
	movlw	low(01h)
	movwf	(21)	;volatile
	line	896
;main.c: 896: PWMCON2 =0X00;
	clrf	(29)	;volatile
	line	897
	
l857:	
	return
	opt stack 0
GLOBAL	__end_of_chrgPwmInit
	__end_of_chrgPwmInit:
	signat	_chrgPwmInit,89
	global	___awdiv

;; *************** function ___awdiv *****************
;; Defined at:
;;		line 6 in file "C:\mcuproject\scm\SCMCU_IDE_V2.00.18_Beta3(1)\SCMCU_IDE_V2.00.18_Beta3\data\sources\common\awdiv.c"
;; Parameters:    Size  Location     Type
;;  divisor         2    0[BANK0 ] int 
;;  dividend        2    2[BANK0 ] int 
;; Auto vars:     Size  Location     Type
;;  quotient        2    7[BANK0 ] int 
;;  sign            1    6[BANK0 ] unsigned char 
;;  counter         1    5[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    0[BANK0 ] int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       4       0
;;      Locals:         0       4       0
;;      Temps:          0       1       0
;;      Totals:         0       9       0
;;Total ram usage:        9 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_ledCtr
;;		_chrgCtr
;; This function uses a non-reentrant model
;;
psect	text11,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.18_Beta3(1)\SCMCU_IDE_V2.00.18_Beta3\data\sources\common\awdiv.c"
	line	6
global __ptext11
__ptext11:	;psect for function ___awdiv
psect	text11
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.18_Beta3(1)\SCMCU_IDE_V2.00.18_Beta3\data\sources\common\awdiv.c"
	line	6
	global	__size_of___awdiv
	__size_of___awdiv	equ	__end_of___awdiv-___awdiv
	
___awdiv:	
;incstack = 0
	opt	stack 4
; Regs used in ___awdiv: [wreg+status,2+status,0]
	line	14
	
l3201:	
	bcf	status, 5	;RP0=0, select bank0
	clrf	(___awdiv@sign)
	line	15
	
l3203:	
	btfss	(___awdiv@divisor+1),7
	goto	u3431
	goto	u3430
u3431:
	goto	l3209
u3430:
	line	16
	
l3205:	
	comf	(___awdiv@divisor),f
	comf	(___awdiv@divisor+1),f
	incf	(___awdiv@divisor),f
	skipnz
	incf	(___awdiv@divisor+1),f
	line	17
	
l3207:	
	clrf	(___awdiv@sign)
	incf	(___awdiv@sign),f
	goto	l3209
	line	18
	
l1017:	
	line	19
	
l3209:	
	btfss	(___awdiv@dividend+1),7
	goto	u3441
	goto	u3440
u3441:
	goto	l3215
u3440:
	line	20
	
l3211:	
	comf	(___awdiv@dividend),f
	comf	(___awdiv@dividend+1),f
	incf	(___awdiv@dividend),f
	skipnz
	incf	(___awdiv@dividend+1),f
	line	21
	
l3213:	
	movlw	low(01h)
	movwf	(??___awdiv+0)+0
	movf	(??___awdiv+0)+0,w
	xorwf	(___awdiv@sign),f
	goto	l3215
	line	22
	
l1018:	
	line	23
	
l3215:	
	clrf	(___awdiv@quotient)
	clrf	(___awdiv@quotient+1)
	line	24
	
l3217:	
	movf	((___awdiv@divisor)),w
iorwf	((___awdiv@divisor+1)),w
	btfsc	status,2
	goto	u3451
	goto	u3450
u3451:
	goto	l3237
u3450:
	line	25
	
l3219:	
	clrf	(___awdiv@counter)
	incf	(___awdiv@counter),f
	line	26
	goto	l3225
	
l1021:	
	line	27
	
l3221:	
	movlw	01h
	
u3465:
	clrc
	rlf	(___awdiv@divisor),f
	rlf	(___awdiv@divisor+1),f
	addlw	-1
	skipz
	goto	u3465
	line	28
	
l3223:	
	movlw	low(01h)
	movwf	(??___awdiv+0)+0
	movf	(??___awdiv+0)+0,w
	addwf	(___awdiv@counter),f
	goto	l3225
	line	29
	
l1020:	
	line	26
	
l3225:	
	btfss	(___awdiv@divisor+1),(15)&7
	goto	u3471
	goto	u3470
u3471:
	goto	l3221
u3470:
	goto	l3227
	
l1022:	
	goto	l3227
	line	30
	
l1023:	
	line	31
	
l3227:	
	movlw	01h
	
u3485:
	clrc
	rlf	(___awdiv@quotient),f
	rlf	(___awdiv@quotient+1),f
	addlw	-1
	skipz
	goto	u3485
	line	32
	movf	(___awdiv@divisor+1),w
	subwf	(___awdiv@dividend+1),w
	skipz
	goto	u3495
	movf	(___awdiv@divisor),w
	subwf	(___awdiv@dividend),w
u3495:
	skipc
	goto	u3491
	goto	u3490
u3491:
	goto	l3233
u3490:
	line	33
	
l3229:	
	movf	(___awdiv@divisor),w
	subwf	(___awdiv@dividend),f
	movf	(___awdiv@divisor+1),w
	skipc
	decf	(___awdiv@dividend+1),f
	subwf	(___awdiv@dividend+1),f
	line	34
	
l3231:	
	bsf	(___awdiv@quotient)+(0/8),(0)&7
	goto	l3233
	line	35
	
l1024:	
	line	36
	
l3233:	
	movlw	01h
	
u3505:
	clrc
	rrf	(___awdiv@divisor+1),f
	rrf	(___awdiv@divisor),f
	addlw	-1
	skipz
	goto	u3505
	line	37
	
l3235:	
	movlw	01h
	subwf	(___awdiv@counter),f
	btfss	status,2
	goto	u3511
	goto	u3510
u3511:
	goto	l3227
u3510:
	goto	l3237
	
l1025:	
	goto	l3237
	line	38
	
l1019:	
	line	39
	
l3237:	
	movf	((___awdiv@sign)),w
	btfsc	status,2
	goto	u3521
	goto	u3520
u3521:
	goto	l3241
u3520:
	line	40
	
l3239:	
	comf	(___awdiv@quotient),f
	comf	(___awdiv@quotient+1),f
	incf	(___awdiv@quotient),f
	skipnz
	incf	(___awdiv@quotient+1),f
	goto	l3241
	
l1026:	
	line	41
	
l3241:	
	movf	(___awdiv@quotient+1),w
	movwf	(?___awdiv+1)
	movf	(___awdiv@quotient),w
	movwf	(?___awdiv)
	goto	l1027
	
l3243:	
	line	42
	
l1027:	
	return
	opt stack 0
GLOBAL	__end_of___awdiv
	__end_of___awdiv:
	signat	___awdiv,8314
	global	_checkOutA

;; *************** function _checkOutA *****************
;; Defined at:
;;		line 575 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  maxAout         1   22[BANK0 ] unsigned char 
;;  maxtempV        1   21[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       2       0
;;      Temps:          0       2       0
;;      Totals:         0       4       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		_ADC_Sample
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text12,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	575
global __ptext12
__ptext12:	;psect for function _checkOutA
psect	text12
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	575
	global	__size_of_checkOutA
	__size_of_checkOutA	equ	__end_of_checkOutA-_checkOutA
	
_checkOutA:	
;incstack = 0
	opt	stack 4
; Regs used in _checkOutA: [wreg+status,2+status,0+pclath+cstack]
	line	577
	
l3283:	
;main.c: 577: if(chrgFlag)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u3621
	goto	u3620
u3621:
	goto	l3287
u3620:
	line	579
	
l3285:	
;main.c: 578: {
;main.c: 579: test_adc = ADC_Sample(4, 5);
	movlw	low(05h)
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(ADC_Sample@adldo)
	movlw	low(04h)
	fcall	_ADC_Sample
	bcf	status, 5	;RP0=0, select bank0
	movwf	(??_checkOutA+1)+0
	movf	(??_checkOutA+1)+0,w
	movwf	(_test_adc)	;volatile
	line	580
;main.c: 580: }
	goto	l3289
	line	581
	
l792:	
	line	583
	
l3287:	
;main.c: 581: else
;main.c: 582: {
;main.c: 583: test_adc = ADC_Sample(0, 5);
	movlw	low(05h)
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(ADC_Sample@adldo)
	movlw	low(0)
	fcall	_ADC_Sample
	bcf	status, 5	;RP0=0, select bank0
	movwf	(??_checkOutA+1)+0
	movf	(??_checkOutA+1)+0,w
	movwf	(_test_adc)	;volatile
	goto	l3289
	line	584
	
l793:	
	line	585
	
l3289:	
;main.c: 584: }
;main.c: 585: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u3631
	goto	u3630
u3631:
	goto	l3383
u3630:
	line	587
	
l3291:	
;main.c: 586: {
;main.c: 587: if(chrgFlag && adresult > 210)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u3641
	goto	u3640
u3641:
	goto	l3301
u3640:
	
l3293:	
	movlw	0
	subwf	(_adresult+1),w	;volatile
	movlw	0D3h
	skipnz
	subwf	(_adresult),w	;volatile
	skipc
	goto	u3651
	goto	u3650
u3651:
	goto	l3301
u3650:
	line	589
	
l3295:	
;main.c: 588: {
;main.c: 589: if(++overChrgTime > 10)
	movlw	low(01h)
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	addwf	(_overChrgTime),f
	movlw	low(0Bh)
	subwf	((_overChrgTime)),w
	skipc
	goto	u3661
	goto	u3660
u3661:
	goto	l3303
u3660:
	line	591
	
l3297:	
;main.c: 590: {
;main.c: 591: overChrgTime = 0;
	clrf	(_overChrgTime)
	line	592
	
l3299:	
;main.c: 592: protectFlag = 2;
	movlw	low(02h)
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(_protectFlag)
	goto	l3303
	line	593
	
l796:	
	line	595
;main.c: 593: }
;main.c: 595: }
	goto	l3303
	line	596
	
l795:	
	line	598
	
l3301:	
;main.c: 596: else
;main.c: 597: {
;main.c: 598: overChrgTime = 0;
	clrf	(_overChrgTime)
	goto	l3303
	line	599
	
l797:	
	line	600
	
l3303:	
;main.c: 599: }
;main.c: 600: outADValue = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_outADValue+1)
	movf	(_adresult),w	;volatile
	movwf	(_outADValue)
	line	602
	
l3305:	
;main.c: 602: if(workStep && (outADValue > 220))
	movf	((_workStep)),w
	btfsc	status,2
	goto	u3671
	goto	u3670
u3671:
	goto	l3313
u3670:
	
l3307:	
	movlw	0
	subwf	(_outADValue+1),w
	movlw	0DDh
	skipnz
	subwf	(_outADValue),w
	skipc
	goto	u3681
	goto	u3680
u3681:
	goto	l3313
u3680:
	line	604
	
l3309:	
;main.c: 603: {
;main.c: 604: if(++workOverOutTime > 50)
	movlw	low(01h)
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	addwf	(_workOverOutTime),f
	movlw	low(033h)
	subwf	((_workOverOutTime)),w
	skipc
	goto	u3691
	goto	u3690
u3691:
	goto	l3315
u3690:
	line	606
	
l3311:	
;main.c: 605: {
;main.c: 606: workOverOutTime = 0;
	clrf	(_workOverOutTime)
	line	607
;main.c: 607: workStep = 0;
	clrf	(_workStep)
	goto	l3315
	line	608
	
l799:	
	line	609
;main.c: 608: }
;main.c: 609: }
	goto	l3315
	line	610
	
l798:	
	line	612
	
l3313:	
;main.c: 610: else
;main.c: 611: {
;main.c: 612: workOverOutTime = 0;
	clrf	(_workOverOutTime)
	goto	l3315
	line	613
	
l800:	
	line	614
	
l3315:	
;main.c: 613: }
;main.c: 614: unsigned char maxtempV = 40;
	movlw	low(028h)
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(checkOutA@maxtempV)
	line	615
	
l3317:	
;main.c: 615: if(workStep < 6 && outADValue > maxtempV)
	movlw	low(06h)
	subwf	(_workStep),w
	skipnc
	goto	u3701
	goto	u3700
u3701:
	goto	l3325
u3700:
	
l3319:	
	movf	(checkOutA@maxtempV),w
	movwf	(??_checkOutA+0)+0
	clrf	(??_checkOutA+0)+0+1
	movf	(_outADValue+1),w
	subwf	1+(??_checkOutA+0)+0,w
	skipz
	goto	u3715
	movf	(_outADValue),w
	subwf	0+(??_checkOutA+0)+0,w
u3715:
	skipnc
	goto	u3711
	goto	u3710
u3711:
	goto	l3325
u3710:
	line	617
	
l3321:	
;main.c: 616: {
;main.c: 617: if(++overCount > 5)
	movlw	low(01h)
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	addwf	(_overCount),f
	movlw	low(06h)
	subwf	((_overCount)),w
	skipc
	goto	u3721
	goto	u3720
u3721:
	goto	l3379
u3720:
	line	619
	
l3323:	
;main.c: 618: {
;main.c: 619: overCount = 5;
	movlw	low(05h)
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(_overCount)
	goto	l3379
	line	620
	
l802:	
	line	621
;main.c: 620: }
;main.c: 621: }
	goto	l3379
	line	622
	
l801:	
	
l3325:	
;main.c: 622: else if(outADValue > (maxtempV+3))
	movf	(checkOutA@maxtempV),w
	addlw	low(03h)
	movwf	(??_checkOutA+0)+0
	movlw	high(03h)
	skipnc
	movlw	(high(03h)+1)&0ffh
	movwf	((??_checkOutA+0)+0)+1
	movf	(_outADValue+1),w
	subwf	1+(??_checkOutA+0)+0,w
	skipz
	goto	u3735
	movf	(_outADValue),w
	subwf	0+(??_checkOutA+0)+0,w
u3735:
	skipnc
	goto	u3731
	goto	u3730
u3731:
	goto	l3331
u3730:
	line	624
	
l3327:	
;main.c: 623: {
;main.c: 624: if(++overCount > 5)
	movlw	low(01h)
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	addwf	(_overCount),f
	movlw	low(06h)
	subwf	((_overCount)),w
	skipc
	goto	u3741
	goto	u3740
u3741:
	goto	l3379
u3740:
	line	626
	
l3329:	
;main.c: 625: {
;main.c: 626: overCount = 5;
	movlw	low(05h)
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(_overCount)
	goto	l3379
	line	627
	
l805:	
	line	628
;main.c: 627: }
;main.c: 628: }
	goto	l3379
	line	629
	
l804:	
	line	631
	
l3331:	
;main.c: 629: else
;main.c: 630: {
;main.c: 631: unsigned char maxAout = 11;
	movlw	low(0Bh)
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(checkOutA@maxAout)
	line	632
	
l3333:	
;main.c: 632: if(workStep == 1)
		decf	((_workStep)),w
	btfss	status,2
	goto	u3751
	goto	u3750
u3751:
	goto	l3337
u3750:
	line	634
	
l3335:	
;main.c: 633: {
;main.c: 634: maxAout = maxAout + 5;
	movf	(checkOutA@maxAout),w
	addlw	05h
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(checkOutA@maxAout)
	line	635
;main.c: 635: }
	goto	l808
	line	636
	
l807:	
	
l3337:	
;main.c: 636: else if(workStep == 2)
		movlw	2
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u3761
	goto	u3760
u3761:
	goto	l3341
u3760:
	line	638
	
l3339:	
;main.c: 637: {
;main.c: 638: maxAout = maxAout + 6;
	movf	(checkOutA@maxAout),w
	addlw	06h
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(checkOutA@maxAout)
	line	639
;main.c: 639: }
	goto	l808
	line	640
	
l809:	
	
l3341:	
;main.c: 640: else if(workStep == 3)
		movlw	3
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u3771
	goto	u3770
u3771:
	goto	l3345
u3770:
	line	642
	
l3343:	
;main.c: 641: {
;main.c: 642: maxAout = maxAout + 7;
	movf	(checkOutA@maxAout),w
	addlw	07h
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(checkOutA@maxAout)
	line	643
;main.c: 643: }
	goto	l808
	line	644
	
l811:	
	
l3345:	
;main.c: 644: else if(workStep == 4)
		movlw	4
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u3781
	goto	u3780
u3781:
	goto	l3349
u3780:
	line	646
	
l3347:	
;main.c: 645: {
;main.c: 646: maxAout = maxAout + 8;
	movf	(checkOutA@maxAout),w
	addlw	08h
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(checkOutA@maxAout)
	line	647
;main.c: 647: }
	goto	l808
	line	648
	
l813:	
	
l3349:	
;main.c: 648: else if(workStep == 5)
		movlw	5
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u3791
	goto	u3790
u3791:
	goto	l3353
u3790:
	line	650
	
l3351:	
;main.c: 649: {
;main.c: 650: maxAout = maxAout + 9;
	movf	(checkOutA@maxAout),w
	addlw	09h
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(checkOutA@maxAout)
	line	651
;main.c: 651: }
	goto	l808
	line	652
	
l815:	
	
l3353:	
;main.c: 652: else if(workStep == 6)
		movlw	6
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u3801
	goto	u3800
u3801:
	goto	l808
u3800:
	line	654
	
l3355:	
;main.c: 653: {
;main.c: 654: maxAout = maxAout + 10;
	movf	(checkOutA@maxAout),w
	addlw	0Ah
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(checkOutA@maxAout)
	goto	l808
	line	655
	
l817:	
	goto	l808
	line	656
	
l816:	
	goto	l808
	
l814:	
	goto	l808
	
l812:	
	goto	l808
	
l810:	
	
l808:	
;main.c: 655: }
;main.c: 656: if(overCount > 0)
	movf	((_overCount)),w
	btfsc	status,2
	goto	u3811
	goto	u3810
u3811:
	goto	l3359
u3810:
	line	658
	
l3357:	
;main.c: 657: {
;main.c: 658: overCount--;
	movlw	01h
	subwf	(_overCount),f
	goto	l3359
	line	659
	
l818:	
	line	660
	
l3359:	
;main.c: 659: }
;main.c: 660: if(outADValue > maxAout)
	movf	(checkOutA@maxAout),w
	movwf	(??_checkOutA+0)+0
	clrf	(??_checkOutA+0)+0+1
	movf	(_outADValue+1),w
	subwf	1+(??_checkOutA+0)+0,w
	skipz
	goto	u3825
	movf	(_outADValue),w
	subwf	0+(??_checkOutA+0)+0,w
u3825:
	skipnc
	goto	u3821
	goto	u3820
u3821:
	goto	l3371
u3820:
	line	662
	
l3361:	
;main.c: 661: {
;main.c: 662: if(++addPowerCount > 3)
	movlw	low(01h)
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	addwf	(_addPowerCount),f
	movlw	low(04h)
	subwf	((_addPowerCount)),w
	skipc
	goto	u3831
	goto	u3830
u3831:
	goto	l3379
u3830:
	line	664
	
l3363:	
;main.c: 663: {
;main.c: 664: addPowerCount = 3;
	movlw	low(03h)
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(_addPowerCount)
	line	665
	
l3365:	
;main.c: 665: if(startTime == 0)
	movf	((_startTime)),w
	btfss	status,2
	goto	u3841
	goto	u3840
u3841:
	goto	l3369
u3840:
	line	667
	
l3367:	
;main.c: 666: {
;main.c: 667: tempDuty = 72 + (workStep*4);
	movf	(_workStep),w
	movwf	(??_checkOutA+0)+0
	movlw	(02h)-1
u3855:
	clrc
	rlf	(??_checkOutA+0)+0,f
	addlw	-1
	skipz
	goto	u3855
	clrc
	rlf	(??_checkOutA+0)+0,w
	addlw	048h
	movwf	(??_checkOutA+1)+0
	movf	(??_checkOutA+1)+0,w
	movwf	(_tempDuty)
	line	669
;main.c: 669: }
	goto	l3379
	line	670
	
l821:	
	line	672
	
l3369:	
;main.c: 670: else
;main.c: 671: {
;main.c: 672: tempDuty = maxDuty;
	movf	(_maxDuty),w
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(_tempDuty)
	goto	l3379
	line	673
	
l822:	
	goto	l3379
	line	674
	
l820:	
	line	676
;main.c: 673: }
;main.c: 674: }
;main.c: 676: }
	goto	l3379
	line	677
	
l819:	
	line	679
	
l3371:	
;main.c: 677: else
;main.c: 678: {
;main.c: 679: addPowerCount = 0;
	clrf	(_addPowerCount)
	line	680
	
l3373:	
;main.c: 680: if(tempDuty > maxDuty)
	movf	(_tempDuty),w
	subwf	(_maxDuty),w
	skipnc
	goto	u3861
	goto	u3860
u3861:
	goto	l3377
u3860:
	line	682
	
l3375:	
;main.c: 681: {
;main.c: 682: tempDuty--;
	movlw	01h
	subwf	(_tempDuty),f
	line	683
;main.c: 683: }
	goto	l3379
	line	684
	
l824:	
	line	686
	
l3377:	
;main.c: 684: else
;main.c: 685: {
;main.c: 686: tempDuty = maxDuty;
	movf	(_maxDuty),w
	movwf	(??_checkOutA+0)+0
	movf	(??_checkOutA+0)+0,w
	movwf	(_tempDuty)
	goto	l3379
	line	687
	
l825:	
	goto	l3379
	line	689
	
l823:	
	goto	l3379
	line	691
	
l806:	
	goto	l3379
	
l803:	
	line	692
	
l3379:	
;main.c: 687: }
;main.c: 689: }
;main.c: 691: }
;main.c: 692: PWMD01H = 0X00;
	clrf	(30)	;volatile
	line	693
	
l3381:	
;main.c: 693: PWMD1L = tempDuty;
	movf	(_tempDuty),w
	movwf	(26)	;volatile
	line	694
;main.c: 694: }
	goto	l827
	line	695
	
l794:	
	line	697
	
l3383:	
;main.c: 695: else
;main.c: 696: {
;main.c: 697: ADCON0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(149)^080h	;volatile
	line	698
;main.c: 698: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	699
	
l3385:	
;main.c: 699: _delay((unsigned long)((100)*(16000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	132
	bcf	status, 5	;RP0=0, select bank0
movwf	((??_checkOutA+0)+0),f
	u4707:
decfsz	(??_checkOutA+0)+0,f
	goto	u4707
	nop2
opt asmopt_pop

	goto	l827
	line	700
	
l826:	
	line	701
	
l827:	
	return
	opt stack 0
GLOBAL	__end_of_checkOutA
	__end_of_checkOutA:
	signat	_checkOutA,89
	global	_checkBatAD

;; *************** function _checkBatAD *****************
;; Defined at:
;;		line 703 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       4       0
;;      Totals:         0       4       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		_ADC_Sample
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text13,local,class=CODE,delta=2,merge=1,group=0
	line	703
global __ptext13
__ptext13:	;psect for function _checkBatAD
psect	text13
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	703
	global	__size_of_checkBatAD
	__size_of_checkBatAD	equ	__end_of_checkBatAD-_checkBatAD
	
_checkBatAD:	
;incstack = 0
	opt	stack 4
; Regs used in _checkBatAD: [wreg+status,2+status,0+pclath+cstack]
	line	705
	
l3539:	
;main.c: 705: test_adc = ADC_Sample(2, 5);
	movlw	low(05h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(??_checkBatAD+0)+0
	movf	(??_checkBatAD+0)+0,w
	movwf	(ADC_Sample@adldo)
	movlw	low(02h)
	fcall	_ADC_Sample
	bcf	status, 5	;RP0=0, select bank0
	movwf	(??_checkBatAD+1)+0
	movf	(??_checkBatAD+1)+0,w
	movwf	(_test_adc)	;volatile
	line	706
	
l3541:	
;main.c: 706: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u4171
	goto	u4170
u4171:
	goto	l3579
u4170:
	line	708
	
l3543:	
;main.c: 707: {
;main.c: 708: batADValue = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_batADValue+1)
	movf	(_adresult),w	;volatile
	movwf	(_batADValue)
	line	709
;main.c: 709: if(batADValue < 1117)
	movlw	04h
	subwf	(_batADValue+1),w
	movlw	05Dh
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u4181
	goto	u4180
u4181:
	goto	l3561
u4180:
	line	711
	
l3545:	
;main.c: 710: {
;main.c: 711: pwStep = 0;
	clrf	(_pwStep)
	line	712
	
l3547:	
;main.c: 712: if(++count8s > 800)
	movlw	01h
	addwf	(_count8s),f
	skipnc
	incf	(_count8s+1),f
	movlw	0
	addwf	(_count8s+1),f
	movlw	03h
	subwf	((_count8s+1)),w
	movlw	021h
	skipnz
	subwf	((_count8s)),w
	skipc
	goto	u4191
	goto	u4190
u4191:
	goto	l3573
u4190:
	line	714
	
l3549:	
;main.c: 713: {
;main.c: 714: count8s = 0;
	clrf	(_count8s)
	clrf	(_count8s+1)
	line	715
	
l3551:	
;main.c: 715: lowBatFlag = 1;
	clrf	(_lowBatFlag)
	incf	(_lowBatFlag),f
	line	716
	
l3553:	
;main.c: 716: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u4201
	goto	u4200
u4201:
	goto	l3557
u4200:
	line	718
	
l3555:	
;main.c: 717: {
;main.c: 718: overWorkTime = 180;
	movlw	low(0B4h)
	movwf	(??_checkBatAD+0)+0
	movf	(??_checkBatAD+0)+0,w
	movwf	(_overWorkTime)
	line	719
;main.c: 719: preLedStep = workStep;
	movf	(_workStep),w
	movwf	(??_checkBatAD+0)+0
	movf	(??_checkBatAD+0)+0,w
	movwf	(_preLedStep)
	goto	l3557
	line	720
	
l833:	
	line	721
	
l3557:	
;main.c: 720: }
;main.c: 721: prePwStep = 0;
	clrf	(_prePwStep)
	line	722
	
l3559:	
;main.c: 722: workStep = 0;
	clrf	(_workStep)
	goto	l3573
	line	723
	
l832:	
	line	724
;main.c: 723: }
;main.c: 724: }
	goto	l3573
	line	725
	
l831:	
	line	727
	
l3561:	
;main.c: 725: else
;main.c: 726: {
;main.c: 727: count8s = 0;
	clrf	(_count8s)
	clrf	(_count8s+1)
	line	728
	
l3563:	
;main.c: 728: if(batADValue >= 1340)
	movlw	05h
	subwf	(_batADValue+1),w
	movlw	03Ch
	skipnz
	subwf	(_batADValue),w
	skipc
	goto	u4211
	goto	u4210
u4211:
	goto	l3567
u4210:
	line	730
	
l3565:	
;main.c: 729: {
;main.c: 730: pwStep = ((batADValue - 1340) /2) + 13;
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
	movwf	(??_checkBatAD+2)+0
	movf	(??_checkBatAD+2)+0,w
	movwf	(_pwStep)
	line	731
;main.c: 731: }
	goto	l3569
	line	732
	
l835:	
	line	734
	
l3567:	
;main.c: 732: else
;main.c: 733: {
;main.c: 734: pwStep = (batADValue - 1117) / 16;
	movf	(_batADValue),w
	addlw	low(0FBA3h)
	movwf	(??_checkBatAD+0)+0
	movf	(_batADValue+1),w
	skipnc
	addlw	1
	addlw	high(0FBA3h)
	movwf	1+(??_checkBatAD+0)+0
	movlw	04h
u4225:
	clrc
	rrf	(??_checkBatAD+0)+1,f
	rrf	(??_checkBatAD+0)+0,f
	addlw	-1
	skipz
	goto	u4225
	movf	0+(??_checkBatAD+0)+0,w
	movwf	(??_checkBatAD+2)+0
	movf	(??_checkBatAD+2)+0,w
	movwf	(_pwStep)
	goto	l3569
	line	735
	
l836:	
	line	736
	
l3569:	
;main.c: 735: }
;main.c: 736: if(pwStep > 99)
	movlw	low(064h)
	subwf	(_pwStep),w
	skipc
	goto	u4231
	goto	u4230
u4231:
	goto	l3573
u4230:
	line	738
	
l3571:	
;main.c: 737: {
;main.c: 738: pwStep = 99;
	movlw	low(063h)
	movwf	(??_checkBatAD+0)+0
	movf	(??_checkBatAD+0)+0,w
	movwf	(_pwStep)
	goto	l3573
	line	739
	
l837:	
	goto	l3573
	line	740
	
l834:	
	line	741
	
l3573:	
;main.c: 739: }
;main.c: 740: }
;main.c: 741: if(chrgFlag && batADValue > 1861)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u4241
	goto	u4240
u4241:
	goto	l3583
u4240:
	
l3575:	
	movlw	07h
	subwf	(_batADValue+1),w
	movlw	046h
	skipnz
	subwf	(_batADValue),w
	skipc
	goto	u4251
	goto	u4250
u4251:
	goto	l3583
u4250:
	line	743
	
l3577:	
;main.c: 742: {
;main.c: 743: protectFlag = 1;
	clrf	(_protectFlag)
	incf	(_protectFlag),f
	goto	l3583
	line	744
	
l838:	
	line	745
;main.c: 744: }
;main.c: 745: }
	goto	l3583
	line	746
	
l830:	
	line	748
	
l3579:	
;main.c: 746: else
;main.c: 747: {
;main.c: 748: ADCON0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(149)^080h	;volatile
	line	749
;main.c: 749: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	750
	
l3581:	
;main.c: 750: _delay((unsigned long)((100)*(16000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	132
	bcf	status, 5	;RP0=0, select bank0
movwf	((??_checkBatAD+0)+0),f
	u4717:
decfsz	(??_checkBatAD+0)+0,f
	goto	u4717
	nop2
opt asmopt_pop

	goto	l3583
	line	751
	
l839:	
	line	752
	
l3583:	
;main.c: 751: }
;main.c: 752: test_adc = ADC_Sample(3, 5);
	movlw	low(05h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(??_checkBatAD+0)+0
	movf	(??_checkBatAD+0)+0,w
	movwf	(ADC_Sample@adldo)
	movlw	low(03h)
	fcall	_ADC_Sample
	bcf	status, 5	;RP0=0, select bank0
	movwf	(??_checkBatAD+1)+0
	movf	(??_checkBatAD+1)+0,w
	movwf	(_test_adc)	;volatile
	line	753
	
l3585:	
;main.c: 753: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u4261
	goto	u4260
u4261:
	goto	l3603
u4260:
	line	755
	
l3587:	
;main.c: 754: {
;main.c: 755: if(chrgFlag && adresult > 100)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u4271
	goto	u4270
u4271:
	goto	l848
u4270:
	
l3589:	
	movlw	0
	subwf	(_adresult+1),w	;volatile
	movlw	065h
	skipnz
	subwf	(_adresult),w	;volatile
	skipc
	goto	u4281
	goto	u4280
u4281:
	goto	l848
u4280:
	line	758
	
l3591:	
;main.c: 756: {
;main.c: 758: if(adresult > 810 || (batADValue - adresult) > 810)
	movlw	03h
	subwf	(_adresult+1),w	;volatile
	movlw	02Bh
	skipnz
	subwf	(_adresult),w	;volatile
	skipnc
	goto	u4291
	goto	u4290
u4291:
	goto	l3595
u4290:
	
l3593:	
	comf	(_adresult),w	;volatile
	movwf	(??_checkBatAD+0)+0
	comf	(_adresult+1),w	;volatile
	movwf	((??_checkBatAD+0)+0+1)
	incf	(??_checkBatAD+0)+0,f
	skipnz
	incf	((??_checkBatAD+0)+0+1),f
	movf	(_batADValue),w
	addwf	0+(??_checkBatAD+0)+0,w
	movwf	(??_checkBatAD+2)+0
	movf	(_batADValue+1),w
	skipnc
	incf	(_batADValue+1),w
	addwf	1+(??_checkBatAD+0)+0,w
	movwf	1+(??_checkBatAD+2)+0
	movlw	03h
	subwf	1+(??_checkBatAD+2)+0,w
	movlw	02Bh
	skipnz
	subwf	0+(??_checkBatAD+2)+0,w
	skipc
	goto	u4301
	goto	u4300
u4301:
	goto	l3601
u4300:
	goto	l3595
	
l844:	
	line	761
	
l3595:	
;main.c: 759: {
;main.c: 761: if(++countHalfFull > 250)
	movlw	low(01h)
	movwf	(??_checkBatAD+0)+0
	movf	(??_checkBatAD+0)+0,w
	addwf	(_countHalfFull),f
	movlw	low(0FBh)
	subwf	((_countHalfFull)),w
	skipc
	goto	u4311
	goto	u4310
u4311:
	goto	l848
u4310:
	line	763
	
l3597:	
;main.c: 762: {
;main.c: 763: countHalfFull = 0;
	clrf	(_countHalfFull)
	line	764
	
l3599:	
;main.c: 764: protectFlag = 2;
	movlw	low(02h)
	movwf	(??_checkBatAD+0)+0
	movf	(??_checkBatAD+0)+0,w
	movwf	(_protectFlag)
	goto	l848
	line	765
	
l845:	
	line	766
;main.c: 765: }
;main.c: 766: }
	goto	l848
	line	767
	
l842:	
	line	769
	
l3601:	
;main.c: 767: else
;main.c: 768: {
;main.c: 769: countHalfFull = 0;
	clrf	(_countHalfFull)
	goto	l848
	line	770
	
l846:	
	goto	l848
	line	771
	
l841:	
	line	772
;main.c: 770: }
;main.c: 771: }
;main.c: 772: }
	goto	l848
	line	773
	
l840:	
	line	775
	
l3603:	
;main.c: 773: else
;main.c: 774: {
;main.c: 775: ADCON0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(149)^080h	;volatile
	line	776
;main.c: 776: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	777
	
l3605:	
;main.c: 777: _delay((unsigned long)((100)*(16000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	132
	bcf	status, 5	;RP0=0, select bank0
movwf	((??_checkBatAD+0)+0),f
	u4727:
decfsz	(??_checkBatAD+0)+0,f
	goto	u4727
	nop2
opt asmopt_pop

	goto	l848
	line	778
	
l847:	
	line	779
	
l848:	
	return
	opt stack 0
GLOBAL	__end_of_checkBatAD
	__end_of_checkBatAD:
	signat	_checkBatAD,89
	global	_ADC_Sample

;; *************** function _ADC_Sample *****************
;; Defined at:
;;		line 1010 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;  adch            1    wreg     unsigned char 
;;  adldo           1    0[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;  adch            1    7[BANK0 ] unsigned char 
;;  j               1    6[BANK0 ] unsigned char 
;;  adsum           4    9[BANK0 ] volatile unsigned long 
;;  ad_temp         2   17[BANK0 ] volatile unsigned int 
;;  admax           2   15[BANK0 ] volatile unsigned int 
;;  admin           2   13[BANK0 ] volatile unsigned int 
;;  i               1    8[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       1       0
;;      Locals:         0      13       0
;;      Temps:          0       5       0
;;      Totals:         0      19       0
;;Total ram usage:       19 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_checkOutA
;;		_checkBatAD
;; This function uses a non-reentrant model
;;
psect	text14,local,class=CODE,delta=2,merge=1,group=0
	line	1010
global __ptext14
__ptext14:	;psect for function _ADC_Sample
psect	text14
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	1010
	global	__size_of_ADC_Sample
	__size_of_ADC_Sample	equ	__end_of_ADC_Sample-_ADC_Sample
	
_ADC_Sample:	
;incstack = 0
	opt	stack 4
; Regs used in _ADC_Sample: [wreg+status,2+status,0]
;ADC_Sample@adch stored from wreg
	bcf	status, 5	;RP0=0, select bank0
	movwf	(ADC_Sample@adch)
	line	1012
	
l3125:	
;main.c: 1012: volatile unsigned long adsum = 0;
	movlw	high highword(0)
	movwf	(ADC_Sample@adsum+3)	;volatile
	movlw	low highword(0)
	movwf	(ADC_Sample@adsum+2)	;volatile
	movlw	high(0)
	movwf	(ADC_Sample@adsum+1)	;volatile
	movlw	low(0)
	movwf	(ADC_Sample@adsum)	;volatile

	line	1013
	
l3127:	
;main.c: 1013: volatile unsigned int admin = 0, admax = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	
l3129:	
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	1014
	
l3131:	
;main.c: 1014: volatile unsigned int ad_temp = 0;
	clrf	(ADC_Sample@ad_temp)	;volatile
	clrf	(ADC_Sample@ad_temp+1)	;volatile
	line	1016
	
l3133:	
;main.c: 1016: if ((!LDO_EN) && (adldo & 0x04) )
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1202/8)^080h,(1202)&7	;volatile
	goto	u3261
	goto	u3260
u3261:
	goto	l3139
u3260:
	
l3135:	
	bcf	status, 5	;RP0=0, select bank0
	btfss	(ADC_Sample@adldo),(2)&7
	goto	u3271
	goto	u3270
u3271:
	goto	l3139
u3270:
	line	1019
	
l3137:	
;main.c: 1017: {
;main.c: 1019: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	line	1020
;main.c: 1020: _delay((unsigned long)((100)*(16000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	132
	bcf	status, 5	;RP0=0, select bank0
movwf	((??_ADC_Sample+0)+0),f
	u4737:
decfsz	(??_ADC_Sample+0)+0,f
	goto	u4737
	nop2
opt asmopt_pop

	line	1021
;main.c: 1021: }
	goto	l3141
	line	1022
	
l875:	
	line	1023
	
l3139:	
;main.c: 1022: else
;main.c: 1023: ADCON1 = adldo;
	bcf	status, 5	;RP0=0, select bank0
	movf	(ADC_Sample@adldo),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(150)^080h	;volatile
	goto	l3141
	
l876:	
	line	1025
	
l3141:	
;main.c: 1025: if(adch & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	btfss	(ADC_Sample@adch),(4)&7
	goto	u3281
	goto	u3280
u3281:
	goto	l3147
u3280:
	line	1027
	
l3143:	
;main.c: 1026: {
;main.c: 1027: CHS4 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1206/8)^080h,(1206)&7	;volatile
	line	1028
	
l3145:	
;main.c: 1028: adch &= 0x0f;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(??_ADC_Sample+0)+0
	movf	(??_ADC_Sample+0)+0,w
	andwf	(ADC_Sample@adch),f
	goto	l3147
	line	1029
	
l877:	
	line	1030
	
l3147:	
;main.c: 1029: }
;main.c: 1030: unsigned char i = 0;
	clrf	(ADC_Sample@i)
	line	1031
	
l3149:	
;main.c: 1031: for (i = 0; i < 10; i++)
	clrf	(ADC_Sample@i)
	
l3151:	
	movlw	low(0Ah)
	subwf	(ADC_Sample@i),w
	skipc
	goto	u3291
	goto	u3290
u3291:
	goto	l3155
u3290:
	goto	l3183
	
l3153:	
	goto	l3183
	line	1032
	
l878:	
	line	1033
	
l3155:	
;main.c: 1032: {
;main.c: 1033: ADCON0 = (unsigned char)(0X41 | (adch << 2));
	movf	(ADC_Sample@adch),w
	movwf	(??_ADC_Sample+0)+0
	movlw	(02h)-1
u3305:
	clrc
	rlf	(??_ADC_Sample+0)+0,f
	addlw	-1
	skipz
	goto	u3305
	clrc
	rlf	(??_ADC_Sample+0)+0,w
	iorlw	041h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	1034
# 1034 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
nop ;# 
	line	1035
# 1035 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
nop ;# 
	line	1036
# 1036 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
nop ;# 
	line	1037
# 1037 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
nop ;# 
psect	text14
	line	1038
	
l3157:	
;main.c: 1038: GODONE = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1193/8)^080h,(1193)&7	;volatile
	line	1040
	
l3159:	
;main.c: 1040: unsigned char j = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(ADC_Sample@j)
	line	1041
;main.c: 1041: while (GODONE)
	goto	l880
	
l881:	
	line	1043
;main.c: 1042: {
;main.c: 1043: _delay((unsigned long)((2)*(16000000/4000000.0)));
		opt asmopt_push
	opt asmopt_off
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	opt asmopt_pop

	line	1045
	
l3161:	
;main.c: 1045: if (0 == (--j))
	movlw	01h
	bcf	status, 5	;RP0=0, select bank0
	subwf	(ADC_Sample@j),f
	btfss	status,2
	goto	u3311
	goto	u3310
u3311:
	goto	l880
u3310:
	line	1046
	
l3163:	
;main.c: 1046: return 0;
	movlw	low(0)
	goto	l883
	
l3165:	
	goto	l883
	
l882:	
	line	1047
	
l880:	
	line	1041
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1193/8)^080h,(1193)&7	;volatile
	goto	u3321
	goto	u3320
u3321:
	goto	l881
u3320:
	goto	l3167
	
l884:	
	line	1049
	
l3167:	
;main.c: 1047: }
;main.c: 1049: ad_temp = (unsigned int)((ADRESH << 4) + (ADRESL >> 4));
	movf	(152)^080h,w	;volatile
	bcf	status, 5	;RP0=0, select bank0
	movwf	(??_ADC_Sample+0)+0
	movlw	04h
u3335:
	clrc
	rrf	(??_ADC_Sample+0)+0,f
	addlw	-1
	skipz
	goto	u3335
	bsf	status, 5	;RP0=1, select bank1
	movf	(153)^080h,w	;volatile
	bcf	status, 5	;RP0=0, select bank0
	movwf	(??_ADC_Sample+1)+0
	clrf	(??_ADC_Sample+1)+0+1
	swapf	(??_ADC_Sample+1)+0,f
	swapf	(??_ADC_Sample+1)+1,f
	movlw	0f0h
	andwf	(??_ADC_Sample+1)+1,f
	movf	(??_ADC_Sample+1)+0,w
	andlw	0fh
	iorwf	(??_ADC_Sample+1)+1,f
	movlw	0f0h
	andwf	(??_ADC_Sample+1)+0,f
	movf	0+(??_ADC_Sample+0)+0,w
	addwf	0+(??_ADC_Sample+1)+0,w
	movwf	(??_ADC_Sample+3)+0
	movlw	0
	skipnc
	movlw	1
	addwf	1+(??_ADC_Sample+1)+0,w
	movwf	1+(??_ADC_Sample+3)+0
	movf	0+(??_ADC_Sample+3)+0,w
	movwf	(ADC_Sample@ad_temp)	;volatile
	movf	1+(??_ADC_Sample+3)+0,w
	movwf	(ADC_Sample@ad_temp+1)	;volatile
	line	1051
;main.c: 1051: if (0 == admax)
	movf	((ADC_Sample@admax)),w	;volatile
iorwf	((ADC_Sample@admax+1)),w	;volatile
	btfss	status,2
	goto	u3341
	goto	u3340
u3341:
	goto	l3171
u3340:
	line	1053
	
l3169:	
;main.c: 1052: {
;main.c: 1053: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	line	1054
;main.c: 1054: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	1055
;main.c: 1055: }
	goto	l886
	line	1056
	
l885:	
	
l3171:	
;main.c: 1056: else if (ad_temp > admax)
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	subwf	(ADC_Sample@admax+1),w	;volatile
	skipz
	goto	u3355
	movf	(ADC_Sample@ad_temp),w	;volatile
	subwf	(ADC_Sample@admax),w	;volatile
u3355:
	skipnc
	goto	u3351
	goto	u3350
u3351:
	goto	l3175
u3350:
	line	1057
	
l3173:	
;main.c: 1057: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	goto	l886
	line	1058
	
l887:	
	
l3175:	
;main.c: 1058: else if (ad_temp < admin)
	movf	(ADC_Sample@admin+1),w	;volatile
	subwf	(ADC_Sample@ad_temp+1),w	;volatile
	skipz
	goto	u3365
	movf	(ADC_Sample@admin),w	;volatile
	subwf	(ADC_Sample@ad_temp),w	;volatile
u3365:
	skipnc
	goto	u3361
	goto	u3360
u3361:
	goto	l886
u3360:
	line	1059
	
l3177:	
;main.c: 1059: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	goto	l886
	
l889:	
	goto	l886
	line	1061
	
l888:	
	
l886:	
;main.c: 1061: adsum += ad_temp;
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
	goto	u3371
	addwf	(ADC_Sample@adsum+1),f	;volatile
u3371:
	movf	2+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u3372
	addwf	(ADC_Sample@adsum+2),f	;volatile
u3372:
	movf	3+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u3373
	addwf	(ADC_Sample@adsum+3),f	;volatile
u3373:

	line	1031
	
l3179:	
	movlw	low(01h)
	movwf	(??_ADC_Sample+0)+0
	movf	(??_ADC_Sample+0)+0,w
	addwf	(ADC_Sample@i),f
	
l3181:	
	movlw	low(0Ah)
	subwf	(ADC_Sample@i),w
	skipc
	goto	u3381
	goto	u3380
u3381:
	goto	l3155
u3380:
	goto	l3183
	
l879:	
	line	1063
	
l3183:	
;main.c: 1062: }
;main.c: 1063: adsum -= admax;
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
	goto	u3395
	goto	u3396
u3395:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u3396:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u3397
	goto	u3398
u3397:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u3398:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u3399
	goto	u3390
u3399:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u3390:

	line	1064
;main.c: 1064: if (adsum >= admin)
	movf	(ADC_Sample@admin),w	;volatile
	movwf	((??_ADC_Sample+0)+0)
	movf	(ADC_Sample@admin+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	clrf	((??_ADC_Sample+0)+0+2)
	clrf	((??_ADC_Sample+0)+0+3)
	movf	3+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+3),w	;volatile
	skipz
	goto	u3405
	movf	2+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+2),w	;volatile
	skipz
	goto	u3405
	movf	1+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+1),w	;volatile
	skipz
	goto	u3405
	movf	0+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum),w	;volatile
u3405:
	skipc
	goto	u3401
	goto	u3400
u3401:
	goto	l3187
u3400:
	line	1065
	
l3185:	
;main.c: 1065: adsum -= admin;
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
	goto	u3415
	goto	u3416
u3415:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u3416:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u3417
	goto	u3418
u3417:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u3418:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u3419
	goto	u3410
u3419:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u3410:

	goto	l3189
	line	1066
	
l890:	
	line	1067
	
l3187:	
;main.c: 1066: else
;main.c: 1067: adsum = 0;
	movlw	high highword(0)
	movwf	(ADC_Sample@adsum+3)	;volatile
	movlw	low highword(0)
	movwf	(ADC_Sample@adsum+2)	;volatile
	movlw	high(0)
	movwf	(ADC_Sample@adsum+1)	;volatile
	movlw	low(0)
	movwf	(ADC_Sample@adsum)	;volatile

	goto	l3189
	
l891:	
	line	1069
	
l3189:	
;main.c: 1069: adresult = adsum >> 3;
	movf	(ADC_Sample@adsum),w	;volatile
	movwf	(??_ADC_Sample+0)+0
	movf	(ADC_Sample@adsum+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	movf	(ADC_Sample@adsum+2),w	;volatile
	movwf	((??_ADC_Sample+0)+0+2)
	movf	(ADC_Sample@adsum+3),w	;volatile
	movwf	((??_ADC_Sample+0)+0+3)
	movlw	03h
u3425:
	clrc
	rrf	(??_ADC_Sample+0)+3,f
	rrf	(??_ADC_Sample+0)+2,f
	rrf	(??_ADC_Sample+0)+1,f
	rrf	(??_ADC_Sample+0)+0,f
u3420:
	addlw	-1
	skipz
	goto	u3425
	movf	1+(??_ADC_Sample+0)+0,w
	movwf	(_adresult+1)	;volatile
	movf	0+(??_ADC_Sample+0)+0,w
	movwf	(_adresult)	;volatile
	line	1071
	
l3191:	
;main.c: 1071: adsum = 0;
	movlw	high highword(0)
	movwf	(ADC_Sample@adsum+3)	;volatile
	movlw	low highword(0)
	movwf	(ADC_Sample@adsum+2)	;volatile
	movlw	high(0)
	movwf	(ADC_Sample@adsum+1)	;volatile
	movlw	low(0)
	movwf	(ADC_Sample@adsum)	;volatile

	line	1072
	
l3193:	
;main.c: 1072: admin = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	line	1073
	
l3195:	
;main.c: 1073: admax = 0;
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	1074
	
l3197:	
;main.c: 1074: return 0xA5;
	movlw	low(0A5h)
	goto	l883
	
l3199:	
	line	1076
	
l883:	
	return
	opt stack 0
GLOBAL	__end_of_ADC_Sample
	__end_of_ADC_Sample:
	signat	_ADC_Sample,8313
	global	_Sleep_Mode

;; *************** function _Sleep_Mode *****************
;; Defined at:
;;		line 934 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       1       0
;;      Totals:         0       1       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		_AD_Init
;;		_Init_System
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text15,local,class=CODE,delta=2,merge=1,group=0
	line	934
global __ptext15
__ptext15:	;psect for function _Sleep_Mode
psect	text15
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	934
	global	__size_of_Sleep_Mode
	__size_of_Sleep_Mode	equ	__end_of_Sleep_Mode-_Sleep_Mode
	
_Sleep_Mode:	
;incstack = 0
	opt	stack 4
; Regs used in _Sleep_Mode: [wreg+status,2+status,0+pclath+cstack]
	line	936
	
l3719:	
;main.c: 936: INTCON = 0;
	clrf	(11)	;volatile
	line	938
;main.c: 938: OPTION_REG = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(1)	;volatile
	line	940
	
l3721:	
;main.c: 940: TRISA = 0x1F;
	movlw	low(01Fh)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	941
	
l3723:	
;main.c: 941: WPUA = 0B00000000;
	clrf	(136)^080h	;volatile
	line	942
	
l3725:	
;main.c: 942: PORTA = 0x00;
	clrf	(134)^080h	;volatile
	line	943
	
l3727:	
;main.c: 943: TRISB = 0B00000100;
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	944
;main.c: 944: PORTB = 0B00000000;
	clrf	(6)	;volatile
	line	945
	
l3729:	
;main.c: 945: WPUB = 0B00000100;
	movlw	low(04h)
	movwf	(8)	;volatile
	line	947
	
l3731:	
;main.c: 947: ADCON0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(149)^080h	;volatile
	line	948
	
l3733:	
;main.c: 948: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	950
	
l3735:	
;main.c: 950: PWMCON0 = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(21)	;volatile
	line	952
;main.c: 952: OSCCON = 0X70;
	movlw	low(070h)
	movwf	(20)	;volatile
	line	954
;main.c: 954: IOCA = 0B00000010;
	movlw	low(02h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(137)^080h	;volatile
	line	955
;main.c: 955: IOCB = 0B00000100;
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(9)	;volatile
	line	957
	
l3737:	
;main.c: 957: RAIE = 1;
	bsf	(115/8),(115)&7	;volatile
	line	958
	
l3739:	
;main.c: 958: PEIE = 1;
	bsf	(94/8),(94)&7	;volatile
	line	959
	
l3741:	
;main.c: 959: RBIE = 1;
	bsf	(91/8),(91)&7	;volatile
	line	960
	
l3743:	
;main.c: 960: GIE = 0;
	bcf	(95/8),(95)&7	;volatile
	line	962
	
l3745:	
;main.c: 962: PIE1 &= 0X08;
	movlw	low(08h)
	movwf	(??_Sleep_Mode+0)+0
	movf	(??_Sleep_Mode+0)+0,w
	andwf	(14),f	;volatile
	line	963
	
l3747:	
;main.c: 963: PIR1 = 0;
	clrf	(13)	;volatile
	line	964
	
l3749:	
;main.c: 964: INTCON &= 0XC8;
	movlw	low(0C8h)
	movwf	(??_Sleep_Mode+0)+0
	movf	(??_Sleep_Mode+0)+0,w
	andwf	(11),f	;volatile
	line	966
	
l3751:	
;main.c: 966: PORTA;
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w	;volatile
	line	967
	
l3753:	
;main.c: 967: RAIF = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(107/8),(107)&7	;volatile
	line	968
	
l3755:	
;main.c: 968: PORTB;
	movf	(6),w	;volatile
	line	969
	
l3757:	
;main.c: 969: RBIF = 0;
	bcf	(88/8),(88)&7	;volatile
	line	970
# 970 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
clrwdt ;# 
	line	972
# 972 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
sleep ;# 
	line	974
# 974 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
nop ;# 
	line	975
# 975 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
clrwdt ;# 
	line	976
# 976 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
nop ;# 
	line	977
# 977 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
nop ;# 
	line	978
# 978 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
nop ;# 
	line	979
# 979 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
nop ;# 
	line	980
# 980 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
nop ;# 
psect	text15
	line	981
	
l3759:	
;main.c: 981: if(RAIF) RAIF = 0;
	bcf	status, 5	;RP0=0, select bank0
	btfss	(107/8),(107)&7	;volatile
	goto	u4571
	goto	u4570
u4571:
	goto	l869
u4570:
	
l3761:	
	bcf	(107/8),(107)&7	;volatile
	
l869:	
	line	982
;main.c: 982: if(RBIF) RBIF = 0;
	btfss	(88/8),(88)&7	;volatile
	goto	u4581
	goto	u4580
u4581:
	goto	l870
u4580:
	
l3763:	
	bcf	(88/8),(88)&7	;volatile
	
l870:	
	line	983
;main.c: 983: if(TMR2IF) TMR2IF = 0;
	btfss	(105/8),(105)&7	;volatile
	goto	u4591
	goto	u4590
u4591:
	goto	l3767
u4590:
	
l3765:	
	bcf	(105/8),(105)&7	;volatile
	goto	l3767
	
l871:	
	line	984
	
l3767:	
;main.c: 984: IOCA = 0B00000000;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(137)^080h	;volatile
	line	985
;main.c: 985: IOCB = 0B00000000;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(9)	;volatile
	line	986
	
l3769:	
;main.c: 986: Init_System();
	fcall	_Init_System
	line	987
	
l3771:	
;main.c: 987: AD_Init();
	fcall	_AD_Init
	line	988
	
l872:	
	return
	opt stack 0
GLOBAL	__end_of_Sleep_Mode
	__end_of_Sleep_Mode:
	signat	_Sleep_Mode,89
	global	_Init_System

;; *************** function _Init_System *****************
;; Defined at:
;;		line 790 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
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
psect	text16,local,class=CODE,delta=2,merge=1,group=0
	line	790
global __ptext16
__ptext16:	;psect for function _Init_System
psect	text16
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	790
	global	__size_of_Init_System
	__size_of_Init_System	equ	__end_of_Init_System-_Init_System
	
_Init_System:	
;incstack = 0
	opt	stack 4
; Regs used in _Init_System: [wreg+status,2]
	line	792
	
l3035:	
# 792 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
nop ;# 
	line	793
# 793 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
clrwdt ;# 
psect	text16
	line	794
	
l3037:	
;main.c: 794: OPTION_REG = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(1)	;volatile
	line	795
# 795 "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
clrwdt ;# 
psect	text16
	line	796
	
l3039:	
;main.c: 796: OSCCON = 0X72;
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(20)	;volatile
	line	798
	
l3041:	
;main.c: 798: WPUA = 0B00000000;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(136)^080h	;volatile
	line	799
;main.c: 799: WPDA = 0x02;
	movlw	low(02h)
	movwf	(135)^080h	;volatile
	line	800
;main.c: 800: WPUB = 0B00000100;
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(8)	;volatile
	line	802
;main.c: 802: TRISA = 0x1F;
	movlw	low(01Fh)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	803
;main.c: 803: TRISB = 0B00000100;
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	805
	
l3043:	
;main.c: 805: PORTA = 0X00;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(134)^080h	;volatile
	line	806
	
l3045:	
;main.c: 806: PORTB = 0X00;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(6)	;volatile
	line	810
;main.c: 810: PR2 = 249;
	movlw	low(0F9h)
	movwf	(17)	;volatile
	line	811
	
l3047:	
;main.c: 811: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	812
	
l3049:	
;main.c: 812: TMR2IE = 1;
	bsf	(113/8),(113)&7	;volatile
	line	814
;main.c: 814: T2CON = 0B00000100;
	movlw	low(04h)
	movwf	(19)	;volatile
	line	815
;main.c: 815: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	816
	
l851:	
	return
	opt stack 0
GLOBAL	__end_of_Init_System
	__end_of_Init_System:
	signat	_Init_System,89
	global	_AD_Init

;; *************** function _AD_Init *****************
;; Defined at:
;;		line 827 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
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
psect	text17,local,class=CODE,delta=2,merge=1,group=0
	line	827
global __ptext17
__ptext17:	;psect for function _AD_Init
psect	text17
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	827
	global	__size_of_AD_Init
	__size_of_AD_Init	equ	__end_of_AD_Init-_AD_Init
	
_AD_Init:	
;incstack = 0
	opt	stack 4
; Regs used in _AD_Init: [wreg+status,2]
	line	860
	
l3051:	
;main.c: 860: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	877
	
l3053:	
;main.c: 877: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	878
	
l3055:	
;main.c: 878: ANSEL0 = 0X1D;
	movlw	low(01Dh)
	movwf	(147)^080h	;volatile
	line	879
	
l854:	
	return
	opt stack 0
GLOBAL	__end_of_AD_Init
	__end_of_AD_Init:
	signat	_AD_Init,89
	global	_Isr_Timer

;; *************** function _Isr_Timer *****************
;; Defined at:
;;		line 100 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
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
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          5       0       0
;;      Totals:         5       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    1
;; This function calls:
;;		_ledShow
;; This function is called by:
;;		Interrupt level 1
;; This function uses a non-reentrant model
;;
psect	text18,local,class=CODE,delta=2,merge=1,group=0
	line	100
global __ptext18
__ptext18:	;psect for function _Isr_Timer
psect	text18
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	100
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
	movwf	(??_Isr_Timer+1)
	movf	fsr0,w
	movwf	(??_Isr_Timer+2)
	movf	pclath,w
	movwf	(??_Isr_Timer+3)
	bcf	status, 5	;RP0=0, select bank0
	movf	btemp+1,w
	movwf	(??_Isr_Timer+4)
	ljmp	_Isr_Timer
psect	text18
	line	102
	
i1l2951:	
;main.c: 102: if(TMR2IF)
	btfss	(105/8),(105)&7	;volatile
	goto	u308_21
	goto	u308_20
u308_21:
	goto	i1l656
u308_20:
	line	104
	
i1l2953:	
;main.c: 103: {
;main.c: 104: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	105
	
i1l2955:	
;main.c: 105: if(++intCount >= 160)
	movlw	low(01h)
	movwf	(??_Isr_Timer+0)+0
	movf	(??_Isr_Timer+0)+0,w
	addwf	(_intCount),f
	movlw	low(0A0h)
	subwf	((_intCount)),w
	skipc
	goto	u309_21
	goto	u309_20
u309_21:
	goto	i1l2965
u309_20:
	line	107
	
i1l2957:	
;main.c: 106: {
;main.c: 107: intCount = 0;
	clrf	(_intCount)
	line	108
	
i1l2959:	
;main.c: 108: IntFlag = 1;
	clrf	(_IntFlag)
	incf	(_IntFlag),f
	line	109
	
i1l2961:	
;main.c: 109: if(++count1s >= 100)
	movlw	low(01h)
	movwf	(??_Isr_Timer+0)+0
	movf	(??_Isr_Timer+0)+0,w
	addwf	(_count1s),f
	movlw	low(064h)
	subwf	((_count1s)),w
	skipc
	goto	u310_21
	goto	u310_20
u310_21:
	goto	i1l2965
u310_20:
	line	111
	
i1l2963:	
;main.c: 110: {
;main.c: 111: count1s = 0;
	clrf	(_count1s)
	goto	i1l2965
	line	112
	
i1l655:	
	goto	i1l2965
	line	113
	
i1l654:	
	line	114
	
i1l2965:	
;main.c: 112: }
;main.c: 113: }
;main.c: 114: ledShow();
	fcall	_ledShow
	line	115
	
i1l2967:	
;main.c: 115: intCount10++;
	movlw	low(01h)
	movwf	(??_Isr_Timer+0)+0
	movf	(??_Isr_Timer+0)+0,w
	bcf	status, 5	;RP0=0, select bank0
	addwf	(_intCount10),f
	goto	i1l656
	line	116
	
i1l653:	
	line	118
	
i1l656:	
	movf	(??_Isr_Timer+4),w
	movwf	btemp+1
	movf	(??_Isr_Timer+3),w
	movwf	pclath
	movf	(??_Isr_Timer+2),w
	movwf	fsr0
	swapf	(??_Isr_Timer+1)^0FFFFFF80h,w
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
;;		line 163 in file "C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          1       0       0
;;      Totals:         1       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Isr_Timer
;; This function uses a non-reentrant model
;;
psect	text19,local,class=CODE,delta=2,merge=1,group=0
	line	163
global __ptext19
__ptext19:	;psect for function _ledShow
psect	text19
	file	"C:\mcuproject\scm\zdt\C212_062C_SOP14\main.c"
	line	163
	global	__size_of_ledShow
	__size_of_ledShow	equ	__end_of_ledShow-_ledShow
	
_ledShow:	
;incstack = 0
	opt	stack 4
; Regs used in _ledShow: [wreg-fsr0h+status,2+status,0]
	line	165
	
i1l2401:	
;main.c: 165: if(++ledCntTime > 30)
	movlw	low(01h)
	movwf	(??_ledShow+0)+0
	movf	(??_ledShow+0)+0,w
	addwf	(_ledCntTime),f
	movlw	low(01Fh)
	subwf	((_ledCntTime)),w
	skipc
	goto	u202_21
	goto	u202_20
u202_21:
	goto	i1l690
u202_20:
	line	167
	
i1l2403:	
;main.c: 166: {
;main.c: 167: ledCntTime = 0;
	clrf	(_ledCntTime)
	line	168
	
i1l2405:	
;main.c: 168: if(++ledCnt > 5)
	movlw	low(01h)
	movwf	(??_ledShow+0)+0
	movf	(??_ledShow+0)+0,w
	addwf	(_ledCnt),f
	movlw	low(06h)
	subwf	((_ledCnt)),w
	skipc
	goto	u203_21
	goto	u203_20
u203_21:
	goto	i1l2409
u203_20:
	line	170
	
i1l2407:	
;main.c: 169: {
;main.c: 170: ledCnt = 0;
	clrf	(_ledCnt)
	goto	i1l2409
	line	171
	
i1l674:	
	line	172
	
i1l2409:	
;main.c: 171: }
;main.c: 172: PORTA &= 0xDF;
	movlw	low(0DFh)
	movwf	(??_ledShow+0)+0
	movf	(??_ledShow+0)+0,w
	bsf	status, 5	;RP0=1, select bank1
	andwf	(134)^080h,f	;volatile
	line	173
	
i1l2411:	
;main.c: 173: PORTB &= 0xC7;
	movlw	low(0C7h)
	movwf	(??_ledShow+0)+0
	movf	(??_ledShow+0)+0,w
	bcf	status, 5	;RP0=0, select bank0
	andwf	(6),f	;volatile
	line	174
	
i1l2413:	
;main.c: 174: TRISA |= 0x20;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(133)^080h+(5/8),(5)&7	;volatile
	line	175
	
i1l2415:	
;main.c: 175: TRISB |= 0x38;
	movlw	low(038h)
	movwf	(??_ledShow+0)+0
	movf	(??_ledShow+0)+0,w
	bcf	status, 5	;RP0=0, select bank0
	iorwf	(5),f	;volatile
	line	176
;main.c: 176: switch(ledCnt)
	goto	i1l2455
	line	178
;main.c: 177: {
;main.c: 178: case 1:
	
i1l676:	
	line	179
	
i1l2417:	
;main.c: 179: if(ledStep > 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_ledStep)),w
	btfsc	status,2
	goto	u204_21
	goto	u204_20
u204_21:
	goto	i1l690
u204_20:
	line	181
	
i1l2419:	
;main.c: 180: {
;main.c: 181: TRISB &= 0xE7;
	movlw	low(0E7h)
	movwf	(??_ledShow+0)+0
	movf	(??_ledShow+0)+0,w
	andwf	(5),f	;volatile
	line	182
	
i1l2421:	
;main.c: 182: PORTB |= 0x10;
	bsf	(6)+(4/8),(4)&7	;volatile
	goto	i1l690
	line	183
	
i1l677:	
	line	184
;main.c: 183: }
;main.c: 184: break;
	goto	i1l690
	line	185
;main.c: 185: case 2:
	
i1l679:	
	line	186
	
i1l2423:	
;main.c: 186: if(ledStep > 1)
	movlw	low(02h)
	bcf	status, 5	;RP0=0, select bank0
	subwf	(_ledStep),w
	skipc
	goto	u205_21
	goto	u205_20
u205_21:
	goto	i1l690
u205_20:
	line	188
	
i1l2425:	
;main.c: 187: {
;main.c: 188: TRISB &= 0xCF;
	movlw	low(0CFh)
	movwf	(??_ledShow+0)+0
	movf	(??_ledShow+0)+0,w
	andwf	(5),f	;volatile
	line	189
	
i1l2427:	
;main.c: 189: PORTB |= 0x20;
	bsf	(6)+(5/8),(5)&7	;volatile
	goto	i1l690
	line	190
	
i1l680:	
	line	191
;main.c: 190: }
;main.c: 191: break;
	goto	i1l690
	line	192
;main.c: 192: case 3:
	
i1l681:	
	line	193
	
i1l2429:	
;main.c: 193: if(ledStep > 2)
	movlw	low(03h)
	bcf	status, 5	;RP0=0, select bank0
	subwf	(_ledStep),w
	skipc
	goto	u206_21
	goto	u206_20
u206_21:
	goto	i1l690
u206_20:
	line	195
	
i1l2431:	
;main.c: 194: {
;main.c: 195: TRISB &= 0xE7;
	movlw	low(0E7h)
	movwf	(??_ledShow+0)+0
	movf	(??_ledShow+0)+0,w
	andwf	(5),f	;volatile
	line	196
	
i1l2433:	
;main.c: 196: PORTB |= 0x08;
	bsf	(6)+(3/8),(3)&7	;volatile
	goto	i1l690
	line	197
	
i1l682:	
	line	198
;main.c: 197: }
;main.c: 198: break;
	goto	i1l690
	line	199
;main.c: 199: case 4:
	
i1l683:	
	line	200
	
i1l2435:	
;main.c: 200: if(ledStep > 3)
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	subwf	(_ledStep),w
	skipc
	goto	u207_21
	goto	u207_20
u207_21:
	goto	i1l690
u207_20:
	line	202
	
i1l2437:	
;main.c: 201: {
;main.c: 202: TRISB &= 0xCF;
	movlw	low(0CFh)
	movwf	(??_ledShow+0)+0
	movf	(??_ledShow+0)+0,w
	andwf	(5),f	;volatile
	line	203
	
i1l2439:	
;main.c: 203: PORTB |= 0x10;
	bsf	(6)+(4/8),(4)&7	;volatile
	goto	i1l690
	line	204
	
i1l684:	
	line	205
;main.c: 204: }
;main.c: 205: break;
	goto	i1l690
	line	206
;main.c: 206: case 5:
	
i1l685:	
	line	207
	
i1l2441:	
;main.c: 207: if(ledStep > 4)
	movlw	low(05h)
	bcf	status, 5	;RP0=0, select bank0
	subwf	(_ledStep),w
	skipc
	goto	u208_21
	goto	u208_20
u208_21:
	goto	i1l690
u208_20:
	line	209
	
i1l2443:	
;main.c: 208: {
;main.c: 209: TRISA &= 0xDF;
	movlw	low(0DFh)
	movwf	(??_ledShow+0)+0
	movf	(??_ledShow+0)+0,w
	bsf	status, 5	;RP0=1, select bank1
	andwf	(133)^080h,f	;volatile
	line	210
;main.c: 210: TRISB &= 0xDF;
	movlw	low(0DFh)
	movwf	(??_ledShow+0)+0
	movf	(??_ledShow+0)+0,w
	bcf	status, 5	;RP0=0, select bank0
	andwf	(5),f	;volatile
	line	211
	
i1l2445:	
;main.c: 211: PORTB |= 0x20;
	bsf	(6)+(5/8),(5)&7	;volatile
	goto	i1l690
	line	212
	
i1l686:	
	line	213
;main.c: 212: }
;main.c: 213: break;
	goto	i1l690
	line	214
;main.c: 214: case 0:
	
i1l687:	
	line	215
	
i1l2447:	
;main.c: 215: if(ledStep > 5)
	movlw	low(06h)
	bcf	status, 5	;RP0=0, select bank0
	subwf	(_ledStep),w
	skipc
	goto	u209_21
	goto	u209_20
u209_21:
	goto	i1l690
u209_20:
	line	217
	
i1l2449:	
;main.c: 216: {
;main.c: 217: TRISA &= 0xDF;
	movlw	low(0DFh)
	movwf	(??_ledShow+0)+0
	movf	(??_ledShow+0)+0,w
	bsf	status, 5	;RP0=1, select bank1
	andwf	(133)^080h,f	;volatile
	line	218
;main.c: 218: TRISB &= 0xDF;
	movlw	low(0DFh)
	movwf	(??_ledShow+0)+0
	movf	(??_ledShow+0)+0,w
	bcf	status, 5	;RP0=0, select bank0
	andwf	(5),f	;volatile
	line	219
	
i1l2451:	
;main.c: 219: PORTA |= 0x20;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(134)^080h+(5/8),(5)&7	;volatile
	goto	i1l690
	line	220
	
i1l688:	
	line	221
;main.c: 220: }
;main.c: 221: break;
	goto	i1l690
	line	222
;main.c: 222: default:
	
i1l689:	
	line	223
;main.c: 223: break;
	goto	i1l690
	line	224
	
i1l2453:	
;main.c: 224: }
	goto	i1l690
	line	176
	
i1l675:	
	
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
goto i1l690
movlw high(i1S3839)
movwf pclath
	movlw low(i1S3839)
	addwf fsr,w
	movwf pc
psect	swtext1,local,class=CONST,delta=2
global __pswtext1
__pswtext1:
i1S3839:
	ljmp	i1l2447
	ljmp	i1l2417
	ljmp	i1l2423
	ljmp	i1l2429
	ljmp	i1l2435
	ljmp	i1l2441
psect	text19

	line	224
	
i1l678:	
	goto	i1l690
	line	225
	
i1l673:	
	line	228
	
i1l690:	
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
