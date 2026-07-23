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
	FNCALL	_workCtr,_pwmInit
	FNCALL	_workCtr,_pwmStop
	FNCALL	_ledCtr,___lbdiv
	FNCALL	_ledCtr,___lbmod
	FNCALL	_keyCtr,_keyRead
	FNCALL	_chrgCtr,___lbdiv
	FNCALL	_chrgCtr,_chrgPwmInit
	FNCALL	_chrgCtr,_chrgPwmStop
	FNCALL	_checkOutA,_ADC_Sample
	FNCALL	_checkOutA,___bmul
	FNCALL	_checkBatAD,_ADC_Sample
	FNCALL	_Sleep_Mode,_AD_Init
	FNCALL	_Sleep_Mode,_Init_System
	FNROOT	_main
	FNCALL	_Isr_Timer,_ledShow
	FNCALL	intlevel1,_Isr_Timer
	global	intlevel1
	FNROOT	intlevel1
	global	_prePwStep
	global	_workStep
	global	_chrgFlag
	global	_count1s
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
	global	_intCount10
	global	_chrgFullFlag
	global	_IntFlag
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
	file	"D500_062B_SOP14.as"
	line	#
psect cinit,class=CODE,delta=2
global start_initialization
start_initialization:

global __initialization
__initialization:
psect	bssCOMMON,class=COMMON,space=1,noexec
global __pbssCOMMON
__pbssCOMMON:
_prePwStep:
       ds      1

_workStep:
       ds      1

_chrgFlag:
       ds      1

_count1s:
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

_intCount10:
       ds      1

_chrgFullFlag:
       ds      1

_IntFlag:
       ds      1

_intCount:
       ds      1

_test_adc:
       ds      1

	file	"D500_062B_SOP14.as"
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
??_Isr_Timer:	; 1 bytes @ 0x0
?_main:	; 1 bytes @ 0x0
?_keyRead:	; 1 bytes @ 0x0
	ds	3
??_Init_System:	; 1 bytes @ 0x3
??_AD_Init:	; 1 bytes @ 0x3
??_workCtr:	; 1 bytes @ 0x3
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
	ds	1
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
	ds	1
	global	___lbdiv@quotient
___lbdiv@quotient:	; 1 bytes @ 0x6
	ds	1
??_main:	; 1 bytes @ 0x7
psect	cstackBANK0,class=BANK0,space=1,noexec
global __pcstackBANK0
__pcstackBANK0:
??_chrgCtr:	; 1 bytes @ 0x0
??_ADC_Sample:	; 1 bytes @ 0x0
	global	___lbmod@dividend
___lbmod@dividend:	; 1 bytes @ 0x0
	ds	1
	global	___lbmod@counter
___lbmod@counter:	; 1 bytes @ 0x1
	ds	1
	global	___lbmod@rem
___lbmod@rem:	; 1 bytes @ 0x2
	ds	1
??_ledCtr:	; 1 bytes @ 0x3
	ds	1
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
	ds	2
??_checkOutA:	; 1 bytes @ 0x11
	ds	3
	global	checkOutA@maxAout
checkOutA@maxAout:	; 1 bytes @ 0x14
	ds	1
;!
;!Data Sizes:
;!    Strings     0
;!    Constant    0
;!    Data        0
;!    BSS         57
;!    Persistent  1
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMMON           14      7      11
;!    BANK0            80     21      75
;!    BANK1            80      0       0

;!
;!Pointer List with Targets:
;!
;!    None.


;!
;!Critical Paths under _main in COMMON
;!
;!    _ledCtr->___lbdiv
;!    _keyCtr->_keyRead
;!    _chrgCtr->___lbdiv
;!    _checkOutA->___bmul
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
;! (0) _main                                                 0     0      0    3287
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
;! (1) _workCtr                                              0     0      0       0
;!                            _pwmInit
;!                            _pwmStop
;! ---------------------------------------------------------------------------------
;! (2) _pwmStop                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _pwmInit                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _ledCtr                                               1     1      0     683
;!                                              3 BANK0      1     1      0
;!                            ___lbdiv
;!                            ___lbmod
;! ---------------------------------------------------------------------------------
;! (2) ___lbmod                                              5     4      1     362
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
;! (1) _checkOutA                                            4     4      0    1239
;!                                             17 BANK0      4     4      0
;!                         _ADC_Sample
;!                             ___bmul
;! ---------------------------------------------------------------------------------
;! (2) ___bmul                                               3     2      1     145
;!                                              3 COMMON     3     2      1
;! ---------------------------------------------------------------------------------
;! (1) _checkBatAD                                           2     2      0     977
;!                                              4 COMMON     2     2      0
;!                         _ADC_Sample
;! ---------------------------------------------------------------------------------
;! (2) _ADC_Sample                                          18    17      1     977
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
;!     ___bmul
;!   _chrgCtr
;!     ___lbdiv
;!     _chrgPwmInit
;!     _chrgPwmStop
;!   _keyCtr
;!     _keyRead
;!   _ledCtr
;!     ___lbdiv
;!     ___lbmod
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
;!COMMON               E      7       B       1       78.6%
;!BITSFR0              0      0       0       1        0.0%
;!SFR0                 0      0       0       1        0.0%
;!BITSFR1              0      0       0       2        0.0%
;!SFR1                 0      0       0       2        0.0%
;!STACK                0      0       0       2        0.0%
;!BITBANK0            50      0       0       3        0.0%
;!BANK0               50     15      4B       4       93.8%
;!BITBANK1            50      0       0       5        0.0%
;!BANK1               50      0       0       6        0.0%
;!ABS                  0      0      56       7        0.0%
;!DATA                 0      0      56       8        0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 124 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	124
global __pmaintext
__pmaintext:	;psect for function _main
psect	maintext
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	124
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
;incstack = 0
	opt	stack 4
; Regs used in _main: [wreg+status,2+status,0+pclath+cstack]
	line	126
	
l3327:	
;main.c: 126: Init_System();
	fcall	_Init_System
	line	127
;main.c: 127: AD_Init();
	fcall	_AD_Init
	line	128
	
l3329:	
;main.c: 128: firstTime = 100;
	movlw	low(064h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_firstTime)
	line	129
;main.c: 129: while (1)
	
l661:	
	line	131
# 131 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
clrwdt ;# 
psect	maintext
	line	132
	
l3331:	
;main.c: 132: if(intCount10 > 10)
	movlw	low(0Bh)
	bcf	status, 5	;RP0=0, select bank0
	subwf	(_intCount10),w
	skipc
	goto	u3721
	goto	u3720
u3721:
	goto	l3337
u3720:
	line	134
	
l3333:	
;main.c: 133: {
;main.c: 134: intCount10 = 0;
	clrf	(_intCount10)
	line	135
	
l3335:	
;main.c: 135: checkOutA();
	fcall	_checkOutA
	line	137
	
l3337:	
;main.c: 136: }
;main.c: 137: if(!IntFlag)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_IntFlag)),w
	btfss	status,2
	goto	u3731
	goto	u3730
u3731:
	goto	l3341
u3730:
	goto	l661
	line	139
	
l3341:	
;main.c: 139: IntFlag = 0;
	clrf	(_IntFlag)
	line	140
	
l3343:	
;main.c: 140: chrgCtr();
	fcall	_chrgCtr
	line	141
	
l3345:	
;main.c: 141: checkBatAD();
	fcall	_checkBatAD
	line	142
	
l3347:	
;main.c: 142: if(chrgFlag == 0 && lowBatFlag == 0)
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u3741
	goto	u3740
u3741:
	goto	l665
u3740:
	
l3349:	
	bcf	status, 5	;RP0=0, select bank0
	movf	((_lowBatFlag)),w
	btfss	status,2
	goto	u3751
	goto	u3750
u3751:
	goto	l665
u3750:
	line	144
	
l3351:	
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
;main.c: 147: ledCtr();
	fcall	_ledCtr
	line	148
	
l3353:	
;main.c: 148: if(chrgFlag == 0 && workStep == 0 && keyCount == 0 && firstTime == 0 && showBatTime == 0)
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u3761
	goto	u3760
u3761:
	goto	l3369
u3760:
	
l3355:	
	movf	((_workStep)),w
	btfss	status,2
	goto	u3771
	goto	u3770
u3771:
	goto	l3369
u3770:
	
l3357:	
	movf	((_keyCount)),w
	btfss	status,2
	goto	u3781
	goto	u3780
u3781:
	goto	l3369
u3780:
	
l3359:	
	movf	((_firstTime)),w
	btfss	status,2
	goto	u3791
	goto	u3790
u3791:
	goto	l3369
u3790:
	
l3361:	
	movf	((_showBatTime)),w
	btfss	status,2
	goto	u3801
	goto	u3800
u3801:
	goto	l3369
u3800:
	line	150
	
l3363:	
;main.c: 149: {
;main.c: 150: if(++sleepTime >= 200)
	movlw	low(0C8h)
	incf	(_sleepTime),f
	subwf	((_sleepTime)),w
	skipc
	goto	u3811
	goto	u3810
u3811:
	goto	l661
u3810:
	line	152
	
l3365:	
;main.c: 151: {
;main.c: 152: sleepTime = 0;
	clrf	(_sleepTime)
	line	153
	
l3367:	
;main.c: 153: Sleep_Mode();
	fcall	_Sleep_Mode
	goto	l661
	line	158
	
l3369:	
;main.c: 156: else
;main.c: 157: {
;main.c: 158: sleepTime = 0;
	clrf	(_sleepTime)
	goto	l661
	global	start
	ljmp	start
	opt stack 0
	line	161
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_workCtr

;; *************** function _workCtr *****************
;; Defined at:
;;		line 518 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
;;		_pwmInit
;;		_pwmStop
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1,local,class=CODE,delta=2,merge=1,group=0
	line	518
global __ptext1
__ptext1:	;psect for function _workCtr
psect	text1
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	518
	global	__size_of_workCtr
	__size_of_workCtr	equ	__end_of_workCtr-_workCtr
	
_workCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _workCtr: [wreg+status,2+status,0+pclath+cstack]
	line	521
	
l2663:	
;main.c: 521: if(startTime > 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_startTime)),w
	btfsc	status,2
	goto	u2441
	goto	u2440
u2441:
	goto	l2667
u2440:
	line	523
	
l2665:	
;main.c: 522: {
;main.c: 523: startTime--;
	decf	(_startTime),f
	line	525
	
l2667:	
;main.c: 524: }
;main.c: 525: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u2451
	goto	u2450
u2451:
	goto	l2693
u2450:
	line	527
	
l2669:	
;main.c: 526: {
;main.c: 527: if((PWMCON0 & 0x02) == 0)
	btfsc	(21),(1)&7	;volatile
	goto	u2461
	goto	u2460
u2461:
	goto	l2673
u2460:
	line	529
	
l2671:	
;main.c: 528: {
;main.c: 529: pwmInit();
	fcall	_pwmInit
	line	531
	
l2673:	
;main.c: 530: }
;main.c: 531: maxDuty = 43 + (workStep*3);
	movf	(_workStep),w
	addwf	(_workStep),w
	addwf	(_workStep),w
	addlw	02Bh
	movwf	(_maxDuty)
	line	532
	
l2675:	
;main.c: 532: if(overCount >= 5)
	movlw	low(05h)
	subwf	(_overCount),w
	skipc
	goto	u2471
	goto	u2470
u2471:
	goto	l2685
u2470:
	line	534
	
l2677:	
;main.c: 533: {
;main.c: 534: if(++count5s > 500)
	incf	(_count5s),f
	skipnz
	incf	(_count5s+1),f
	movlw	01h
	subwf	((_count5s+1)),w
	movlw	0F5h
	skipnz
	subwf	((_count5s)),w
	skipc
	goto	u2481
	goto	u2480
u2481:
	goto	l2687
u2480:
	line	536
	
l2679:	
;main.c: 535: {
;main.c: 536: count5s = 0;
	clrf	(_count5s)
	clrf	(_count5s+1)
	line	537
	
l2681:	
;main.c: 537: overWorkTime = 180;
	movlw	low(0B4h)
	movwf	(_overWorkTime)
	line	538
	
l2683:	
;main.c: 538: preLedStep = workStep;
	movf	(_workStep),w
	movwf	(_preLedStep)
	line	539
;main.c: 539: workStep = 0;
	clrf	(_workStep)
	goto	l2687
	line	545
	
l2685:	
;main.c: 543: else
;main.c: 544: {
;main.c: 545: count5s = 0;
	clrf	(_count5s)
	clrf	(_count5s+1)
	line	547
	
l2687:	
;main.c: 546: }
;main.c: 547: if(count1s == 0 && ++count900s >= 900)
	movf	((_count1s)),w
	btfss	status,2
	goto	u2491
	goto	u2490
u2491:
	goto	l785
u2490:
	
l2689:	
	incf	(_count900s),f
	skipnz
	incf	(_count900s+1),f
	movlw	03h
	subwf	((_count900s+1)),w
	movlw	084h
	skipnz
	subwf	((_count900s)),w
	skipc
	goto	u2501
	goto	u2500
u2501:
	goto	l785
u2500:
	line	549
	
l2691:	
;main.c: 548: {
;main.c: 549: workStep = 0;
	clrf	(_workStep)
	goto	l785
	line	554
	
l2693:	
;main.c: 552: else
;main.c: 553: {
;main.c: 554: pwmStop();
	fcall	_pwmStop
	line	555
	
l2695:	
;main.c: 555: count900s = 0;
	clrf	(_count900s)
	clrf	(_count900s+1)
	line	557
	
l785:	
	return
	opt stack 0
GLOBAL	__end_of_workCtr
	__end_of_workCtr:
	signat	_workCtr,89
	global	_pwmStop

;; *************** function _pwmStop *****************
;; Defined at:
;;		line 906 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
	line	906
global __ptext2
__ptext2:	;psect for function _pwmStop
psect	text2
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	906
	global	__size_of_pwmStop
	__size_of_pwmStop	equ	__end_of_pwmStop-_pwmStop
	
_pwmStop:	
;incstack = 0
	opt	stack 4
; Regs used in _pwmStop: []
	line	908
	
l2157:	
;main.c: 908: PWMCON0 &= 0XFD;
	bcf	(21)+(1/8),(1)&7	;volatile
	line	909
;main.c: 909: RB1 = 0;
	bcf	(49/8),(49)&7	;volatile
	line	910
	
l854:	
	return
	opt stack 0
GLOBAL	__end_of_pwmStop
	__end_of_pwmStop:
	signat	_pwmStop,89
	global	_pwmInit

;; *************** function _pwmInit *****************
;; Defined at:
;;		line 891 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
	line	891
global __ptext3
__ptext3:	;psect for function _pwmInit
psect	text3
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	891
	global	__size_of_pwmInit
	__size_of_pwmInit	equ	__end_of_pwmInit-_pwmInit
	
_pwmInit:	
;incstack = 0
	opt	stack 4
; Regs used in _pwmInit: [wreg+status,2]
	line	893
	
l2147:	
;main.c: 893: PWMCON1 = 0B00000000;
	clrf	(22)	;volatile
	line	894
;main.c: 894: PWMTH = 0X00;
	clrf	(24)	;volatile
	line	895
	
l2149:	
;main.c: 895: PWMTL = 100;
	movlw	low(064h)
	movwf	(23)	;volatile
	line	898
	
l2151:	
;main.c: 898: PWMD01H = 0;
	clrf	(30)	;volatile
	line	899
;main.c: 899: PWMD1L = 50;
	movlw	low(032h)
	movwf	(26)	;volatile
	line	900
	
l2153:	
;main.c: 900: PWM01DT = 0X00;
	clrf	(31)	;volatile
	line	902
	
l2155:	
;main.c: 902: PWMCON0 = 0X62;
	movlw	low(062h)
	movwf	(21)	;volatile
	line	903
;main.c: 903: PWMCON2 =0X00;
	clrf	(29)	;volatile
	line	904
	
l851:	
	return
	opt stack 0
GLOBAL	__end_of_pwmInit
	__end_of_pwmInit:
	signat	_pwmInit,89
	global	_ledCtr

;; *************** function _ledCtr *****************
;; Defined at:
;;		line 215 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
;;      Temps:          0       1       0
;;      Totals:         0       1       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		___lbdiv
;;		___lbmod
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text4,local,class=CODE,delta=2,merge=1,group=0
	line	215
global __ptext4
__ptext4:	;psect for function _ledCtr
psect	text4
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	215
	global	__size_of_ledCtr
	__size_of_ledCtr	equ	__end_of_ledCtr-_ledCtr
	
_ledCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _ledCtr: [wreg+status,2+status,0+pclath+cstack]
	line	217
	
l3275:	
;main.c: 217: if(firstTime > 0)
	movf	((_firstTime)),w
	btfsc	status,2
	goto	u3601
	goto	u3600
u3601:
	goto	l3285
u3600:
	line	219
	
l3277:	
;main.c: 218: {
;main.c: 219: firstTime--;
	decf	(_firstTime),f
	line	220
	
l3279:	
;main.c: 220: ledStep = 6;
	movlw	low(06h)
	movwf	(_ledStep)
	line	221
	
l3281:	
;main.c: 221: if(prePwStep < pwStep)
	movf	(_pwStep),w
	subwf	(_prePwStep),w
	skipnc
	goto	u3611
	goto	u3610
u3611:
	goto	l710
u3610:
	line	223
	
l3283:	
;main.c: 222: {
;main.c: 223: prePwStep = pwStep;
	movf	(_pwStep),w
	movwf	(_prePwStep)
	goto	l710
	line	226
	
l3285:	
;main.c: 226: else if(overWorkTime > 0)
	movf	((_overWorkTime)),w
	btfsc	status,2
	goto	u3621
	goto	u3620
u3621:
	goto	l3295
u3620:
	line	228
	
l3287:	
;main.c: 227: {
;main.c: 228: overWorkTime--;
	decf	(_overWorkTime),f
	line	229
	
l3289:	
;main.c: 229: if(overWorkTime % 60 < 30)
	movlw	low(03Ch)
	movwf	(___lbmod@divisor)
	movf	(_overWorkTime),w
	fcall	___lbmod
	movwf	(??_ledCtr+0)+0
	movlw	01Eh
	subwf	(??_ledCtr+0)+0,w
	skipnc
	goto	u3631
	goto	u3630
u3631:
	goto	l3293
u3630:
	line	231
	
l3291:	
;main.c: 230: {
;main.c: 231: ledStep = preLedStep;
	movf	(_preLedStep),w
	movwf	(_ledStep)
	line	232
;main.c: 232: }
	goto	l710
	line	235
	
l3293:	
;main.c: 233: else
;main.c: 234: {
;main.c: 235: ledStep = 0;
	clrf	(_ledStep)
	goto	l710
	line	238
	
l3295:	
;main.c: 238: else if(showBatTime > 0)
	movf	((_showBatTime)),w
	btfsc	status,2
	goto	u3641
	goto	u3640
u3641:
	goto	l3313
u3640:
	line	240
	
l3297:	
;main.c: 239: {
;main.c: 240: showBatTime--;
	decf	(_showBatTime),f
	line	241
	
l3299:	
;main.c: 241: if(prePwStep >= 20)
	movlw	low(014h)
	subwf	(_prePwStep),w
	skipc
	goto	u3651
	goto	u3650
u3651:
	goto	l3303
u3650:
	line	243
	
l3301:	
;main.c: 242: {
;main.c: 243: ledStep = prePwStep/20;
	movlw	low(014h)
	movwf	(___lbdiv@divisor)
	movf	(_prePwStep),w
	fcall	___lbdiv
	movwf	(_ledStep)
	line	244
;main.c: 244: }
	goto	l710
	line	245
	
l3303:	
;main.c: 245: else if(prePwStep > 5)
	movlw	low(06h)
	subwf	(_prePwStep),w
	skipc
	goto	u3661
	goto	u3660
u3661:
	goto	l3307
u3660:
	line	247
	
l3305:	
;main.c: 246: {
;main.c: 247: ledStep = 1;
	clrf	(_ledStep)
	incf	(_ledStep),f
	line	248
;main.c: 248: }
	goto	l710
	line	251
	
l3307:	
;main.c: 249: else
;main.c: 250: {
;main.c: 251: if(count1s < 50)
	movlw	low(032h)
	subwf	(_count1s),w
	skipnc
	goto	u3671
	goto	u3670
u3671:
	goto	l3293
u3670:
	goto	l3305
	line	259
	
l698:	
	line	260
;main.c: 258: }
;main.c: 259: }
;main.c: 260: }
	goto	l710
	line	261
	
l3313:	
;main.c: 261: else if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u3681
	goto	u3680
u3681:
	goto	l3317
u3680:
	line	263
	
l3315:	
;main.c: 262: {
;main.c: 263: ledStep = workStep;
	movf	(_workStep),w
	movwf	(_ledStep)
	line	264
;main.c: 264: }
	goto	l710
	line	265
	
l3317:	
;main.c: 265: else if(chrgFlag)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u3691
	goto	u3690
u3691:
	goto	l3293
u3690:
	line	267
	
l3319:	
;main.c: 266: {
;main.c: 267: if(count1s % 50 == 0)
	movlw	low(032h)
	movwf	(___lbmod@divisor)
	movf	(_count1s),w
	fcall	___lbmod
	xorlw	0
	skipz
	goto	u3701
	goto	u3700
u3701:
	goto	l710
u3700:
	line	269
	
l3321:	
;main.c: 268: {
;main.c: 269: if(++ledStep > 4)
	movlw	low(05h)
	incf	(_ledStep),f
	subwf	((_ledStep)),w
	skipc
	goto	u3711
	goto	u3710
u3711:
	goto	l698
u3710:
	line	271
	
l3323:	
;main.c: 270: {
;main.c: 271: ledStep = lockLedStep;
	movf	(_lockLedStep),w
	movwf	(_ledStep)
	line	279
	
l710:	
	return
	opt stack 0
GLOBAL	__end_of_ledCtr
	__end_of_ledCtr:
	signat	_ledCtr,89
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
psect	text5,local,class=CODE,delta=2,merge=1,group=1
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
	opt	stack 4
; Regs used in ___lbmod: [wreg+status,2+status,0]
;___lbmod@dividend stored from wreg
	movwf	(___lbmod@dividend)
	line	9
	
l2957:	
	movlw	low(08h)
	movwf	(___lbmod@counter)
	line	10
	
l2959:	
	clrf	(___lbmod@rem)
	line	12
	
l2961:	
	movf	(___lbmod@dividend),w
	movwf	(??___lbmod+0)+0
	movlw	07h
u2945:
	clrc
	rrf	(??___lbmod+0)+0,f
	addlw	-1
	skipz
	goto	u2945
	clrc
	rlf	(___lbmod@rem),w
	iorwf	0+(??___lbmod+0)+0,w
	movwf	(___lbmod@rem)
	line	13
	
l2963:	
	clrc
	rlf	(___lbmod@dividend),f
	line	14
	
l2965:	
	movf	(___lbmod@divisor),w
	subwf	(___lbmod@rem),w
	skipc
	goto	u2951
	goto	u2950
u2951:
	goto	l2969
u2950:
	line	15
	
l2967:	
	movf	(___lbmod@divisor),w
	subwf	(___lbmod@rem),f
	line	16
	
l2969:	
	decfsz	(___lbmod@counter),f
	goto	u2961
	goto	u2960
u2961:
	goto	l2961
u2960:
	line	17
	
l2971:	
	movf	(___lbmod@rem),w
	line	18
	
l1154:	
	return
	opt stack 0
GLOBAL	__end_of___lbmod
	__end_of___lbmod:
	signat	___lbmod,8313
	global	_keyCtr

;; *************** function _keyCtr *****************
;; Defined at:
;;		line 481 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
psect	text6,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	481
global __ptext6
__ptext6:	;psect for function _keyCtr
psect	text6
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	481
	global	__size_of_keyCtr
	__size_of_keyCtr	equ	__end_of_keyCtr-_keyCtr
	
_keyCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _keyCtr: [wreg+status,2+status,0+pclath+cstack]
	line	483
	
l2635:	
;main.c: 483: char kclick = keyRead(0x04 & (~PORTB));
	comf	(6),w	;volatile
	andlw	04h
	fcall	_keyRead
	movwf	(keyCtr@kclick)
	line	484
	
l2637:	
;main.c: 484: if(kclick == 1)
		decf	((keyCtr@kclick)),w
	btfss	status,2
	goto	u2381
	goto	u2380
u2381:
	goto	l2653
u2380:
	line	486
	
l2639:	
;main.c: 485: {
;main.c: 486: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u2391
	goto	u2390
u2391:
	goto	l2645
u2390:
	line	488
	
l2641:	
;main.c: 487: {
;main.c: 488: if(++workStep > 4)
	movlw	low(05h)
	incf	(_workStep),f
	subwf	((_workStep)),w
	skipc
	goto	u2401
	goto	u2400
u2401:
	goto	l774
u2400:
	line	490
	
l2643:	
;main.c: 489: {
;main.c: 490: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	goto	l774
	line	493
	
l2645:	
;main.c: 493: else if(showBatTime > 0)
	movf	((_showBatTime)),w
	btfsc	status,2
	goto	u2411
	goto	u2410
u2411:
	goto	l2649
u2410:
	line	495
	
l2647:	
;main.c: 494: {
;main.c: 495: showBatTime = 0;
	clrf	(_showBatTime)
	line	496
;main.c: 496: }
	goto	l774
	line	499
	
l2649:	
;main.c: 497: else
;main.c: 498: {
;main.c: 499: showBatTime = 200;
	movlw	low(0C8h)
	movwf	(_showBatTime)
	line	500
	
l2651:	
;main.c: 500: count1s = 0;
	clrf	(_count1s)
	goto	l774
	line	503
	
l2653:	
;main.c: 503: else if(kclick == 2)
		movlw	2
	xorwf	((keyCtr@kclick)),w
	btfss	status,2
	goto	u2421
	goto	u2420
u2421:
	goto	l774
u2420:
	line	505
	
l2655:	
;main.c: 504: {
;main.c: 505: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u2431
	goto	u2430
u2431:
	goto	l772
u2430:
	line	507
	
l2657:	
;main.c: 506: {
;main.c: 507: workStep = 0;
	clrf	(_workStep)
	line	508
;main.c: 508: }
	goto	l774
	line	509
	
l772:	
	line	511
;main.c: 509: else
;main.c: 510: {
;main.c: 511: workStep = 1;
	clrf	(_workStep)
	incf	(_workStep),f
	line	512
	
l2659:	
;main.c: 512: startTime = 30;
	movlw	low(01Eh)
	movwf	(_startTime)
	goto	l2647
	line	516
	
l774:	
	return
	opt stack 0
GLOBAL	__end_of_keyCtr
	__end_of_keyCtr:
	signat	_keyCtr,89
	global	_keyRead

;; *************** function _keyRead *****************
;; Defined at:
;;		line 448 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
psect	text7,local,class=CODE,delta=2,merge=1,group=0
	line	448
global __ptext7
__ptext7:	;psect for function _keyRead
psect	text7
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	448
	global	__size_of_keyRead
	__size_of_keyRead	equ	__end_of_keyRead-_keyRead
	
_keyRead:	
;incstack = 0
	opt	stack 4
; Regs used in _keyRead: [wreg+status,2+status,0]
;keyRead@keyStatus stored from wreg
	movwf	(keyRead@keyStatus)
	line	450
	
l2107:	
;main.c: 450: if(keyStatus)
	movf	((keyRead@keyStatus)),w
	btfsc	status,2
	goto	u1401
	goto	u1400
u1401:
	goto	l2123
u1400:
	line	452
	
l2109:	
;main.c: 451: {
;main.c: 452: keyCount++;
	incf	(_keyCount),f
	line	453
	
l2111:	
;main.c: 453: if(keyCount >= 100)
	movlw	low(064h)
	subwf	(_keyCount),w
	skipc
	goto	u1411
	goto	u1410
u1411:
	goto	l2127
u1410:
	line	455
	
l2113:	
;main.c: 454: {
;main.c: 455: keyCount = 100;
	movlw	low(064h)
	movwf	(_keyCount)
	line	456
	
l2115:	
;main.c: 456: if(!longPressFlag)
	movf	((_longPressFlag)),w
	btfss	status,2
	goto	u1421
	goto	u1420
u1421:
	goto	l2127
u1420:
	line	458
	
l2117:	
;main.c: 457: {
;main.c: 458: longPressFlag = 1;
	clrf	(_longPressFlag)
	incf	(_longPressFlag),f
	line	459
	
l2119:	
;main.c: 459: return 2;
	movlw	low(02h)
	goto	l757
	line	465
	
l2123:	
;main.c: 463: else
;main.c: 464: {
;main.c: 465: if(keyCount >= 100)
	movlw	low(064h)
	subwf	(_keyCount),w
	skipc
	goto	u1431
	goto	u1430
u1431:
	goto	l2133
u1430:
	line	467
	
l2125:	
;main.c: 466: {
;main.c: 467: keyCount = 0;
	clrf	(_keyCount)
	line	468
;main.c: 468: longPressFlag = 0;
	clrf	(_longPressFlag)
	line	469
	
l2127:	
;main.c: 469: return 0;
	movlw	low(0)
	goto	l757
	line	471
	
l2133:	
;main.c: 471: else if(keyCount >= 6)
	movlw	low(06h)
	subwf	(_keyCount),w
	skipc
	goto	u1441
	goto	u1440
u1441:
	goto	l2141
u1440:
	line	473
	
l2135:	
;main.c: 472: {
;main.c: 473: keyCount = 0;
	clrf	(_keyCount)
	line	474
	
l2137:	
;main.c: 474: return 1;
	movlw	low(01h)
	goto	l757
	line	476
	
l2141:	
;main.c: 475: }
;main.c: 476: keyCount = 0;
	clrf	(_keyCount)
	goto	l2127
	line	479
	
l757:	
	return
	opt stack 0
GLOBAL	__end_of_keyRead
	__end_of_keyRead:
	signat	_keyRead,4217
	global	_chrgCtr

;; *************** function _chrgCtr *****************
;; Defined at:
;;		line 283 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
psect	text8,local,class=CODE,delta=2,merge=1,group=0
	line	283
global __ptext8
__ptext8:	;psect for function _chrgCtr
psect	text8
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	283
	global	__size_of_chrgCtr
	__size_of_chrgCtr	equ	__end_of_chrgCtr-_chrgCtr
	
_chrgCtr:	
;incstack = 0
	opt	stack 4
; Regs used in _chrgCtr: [wreg+status,2+status,0+pclath+cstack]
	line	285
	
l3079:	
;main.c: 285: if(PORTA & 0x02)
	bsf	status, 5	;RP0=1, select bank1
	btfss	(134)^080h,(1)&7	;volatile
	goto	u3211
	goto	u3210
u3211:
	goto	l3213
u3210:
	line	287
	
l3081:	
;main.c: 286: {
;main.c: 287: if(chrgFlag == 0)
	movf	((_chrgFlag)),w
	btfss	status,2
	goto	u3221
	goto	u3220
u3221:
	goto	l3089
u3220:
	line	289
	
l3083:	
;main.c: 288: {
;main.c: 289: chrgFlag = 1;
	clrf	(_chrgFlag)
	incf	(_chrgFlag),f
	line	290
	
l3085:	
;main.c: 290: ledStep = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_ledStep)
	line	291
;main.c: 291: chrgMaxDuty = 0;
	clrf	(_chrgMaxDuty)
	line	292
	
l3087:	
;main.c: 292: chrgPwmStop();
	fcall	_chrgPwmStop
	line	294
	
l3089:	
;main.c: 293: }
;main.c: 294: workStep = 0;
	clrf	(_workStep)
	line	295
	
l3091:	
;main.c: 295: lowBatFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_lowBatFlag)
	line	296
	
l3093:	
;main.c: 296: if(prePwStep < pwStep)
	movf	(_pwStep),w
	subwf	(_prePwStep),w
	skipnc
	goto	u3231
	goto	u3230
u3231:
	goto	l3101
u3230:
	line	298
	
l3095:	
;main.c: 297: {
;main.c: 298: if(++count50s > 2000)
	incf	(_count50s),f
	skipnz
	incf	(_count50s+1),f
	movlw	07h
	subwf	((_count50s+1)),w
	movlw	0D1h
	skipnz
	subwf	((_count50s)),w
	skipc
	goto	u3241
	goto	u3240
u3241:
	goto	l3103
u3240:
	line	300
	
l3097:	
;main.c: 299: {
;main.c: 300: count50s = 0;
	clrf	(_count50s)
	clrf	(_count50s+1)
	line	301
	
l3099:	
;main.c: 301: prePwStep++;
	incf	(_prePwStep),f
	goto	l3103
	line	306
	
l3101:	
;main.c: 304: else
;main.c: 305: {
;main.c: 306: count50s = 0;
	clrf	(_count50s)
	clrf	(_count50s+1)
	line	308
	
l3103:	
;main.c: 307: }
;main.c: 308: if(protectFlag)
	movf	((_protectFlag)),w
	btfsc	status,2
	goto	u3251
	goto	u3250
u3251:
	goto	l3127
u3250:
	line	310
	
l3105:	
;main.c: 309: {
;main.c: 310: chrgPwmStop();
	fcall	_chrgPwmStop
	line	311
	
l3107:	
;main.c: 311: ledStep = 4;
	movlw	low(04h)
	movwf	(_ledStep)
	line	312
	
l3109:	
;main.c: 312: if(prePwStep < 99 && protectFlag == 1)
	movlw	low(063h)
	subwf	(_prePwStep),w
	skipnc
	goto	u3261
	goto	u3260
u3261:
	goto	l3123
u3260:
	
l3111:	
		decf	((_protectFlag)),w
	btfss	status,2
	goto	u3271
	goto	u3270
u3271:
	goto	l3123
u3270:
	line	314
	
l3113:	
;main.c: 313: {
;main.c: 314: if(++reChrgCount > 250)
	movlw	low(0FBh)
	incf	(_reChrgCount),f
	subwf	((_reChrgCount)),w
	skipc
	goto	u3281
	goto	u3280
u3281:
	goto	l724
u3280:
	line	316
	
l3115:	
;main.c: 315: {
;main.c: 316: reChrgCount = 0;
	clrf	(_reChrgCount)
	line	317
;main.c: 317: chrgFullFlag = 0;
	clrf	(_chrgFullFlag)
	line	318
;main.c: 318: protectFlag = 0;
	clrf	(_protectFlag)
	line	319
	
l3117:	
;main.c: 319: if(prePwStep > 20)
	movlw	low(015h)
	subwf	(_prePwStep),w
	skipc
	goto	u3291
	goto	u3290
u3291:
	goto	l3121
u3290:
	line	321
	
l3119:	
;main.c: 320: {
;main.c: 321: lockLedStep = (prePwStep/20) - 1;
	movlw	low(014h)
	movwf	(___lbdiv@divisor)
	movf	(_prePwStep),w
	fcall	___lbdiv
	addlw	0FFh
	movwf	(_lockLedStep)
	line	322
;main.c: 322: }
	goto	l724
	line	325
	
l3121:	
;main.c: 323: else
;main.c: 324: {
;main.c: 325: lockLedStep = 0;
	clrf	(_lockLedStep)
	goto	l724
	line	331
	
l3123:	
;main.c: 329: else
;main.c: 330: {
;main.c: 331: reChrgCount = 0;
	clrf	(_reChrgCount)
	goto	l724
	line	335
	
l3127:	
;main.c: 334: }
;main.c: 335: if(batADValue < 1118)
	movlw	04h
	subwf	(_batADValue+1),w
	movlw	05Eh
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u3301
	goto	u3300
u3301:
	goto	l3133
u3300:
	line	337
	
l3129:	
;main.c: 336: {
;main.c: 337: chrgMode = 0;
	clrf	(_chrgMode)
	line	338
	
l3131:	
;main.c: 338: chrgMaxAD = 15;
	movlw	low(0Fh)
	movwf	(_chrgMaxAD)
	line	339
;main.c: 339: }
	goto	l3151
	line	340
	
l3133:	
;main.c: 340: else if(batADValue < 1530)
	movlw	05h
	subwf	(_batADValue+1),w
	movlw	0FAh
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u3311
	goto	u3310
u3311:
	goto	l3141
u3310:
	line	342
	
l3135:	
;main.c: 341: {
;main.c: 342: chrgMode = 1;
	clrf	(_chrgMode)
	incf	(_chrgMode),f
	line	343
	
l3137:	
;main.c: 343: chrgMaxAD = 36;
	movlw	low(024h)
	movwf	(_chrgMaxAD)
	line	344
	
l3139:	
;main.c: 344: lockCount = 0;
	clrf	(_lockCount)
	line	345
;main.c: 345: }
	goto	l3151
	line	346
	
l3141:	
;main.c: 346: else if(count1s == 0)
	movf	((_count1s)),w
	btfss	status,2
	goto	u3321
	goto	u3320
u3321:
	goto	l3151
u3320:
	line	348
	
l3143:	
;main.c: 347: {
;main.c: 348: if(++lockCount > 200)
	movlw	low(0C9h)
	incf	(_lockCount),f
	subwf	((_lockCount)),w
	skipc
	goto	u3331
	goto	u3330
u3331:
	goto	l3149
u3330:
	line	350
	
l3145:	
;main.c: 349: {
;main.c: 350: lockCount = 0;
	clrf	(_lockCount)
	line	351
	
l3147:	
;main.c: 351: chrgMode = 2;
	movlw	low(02h)
	movwf	(_chrgMode)
	line	354
	
l3149:	
;main.c: 352: }
;main.c: 354: chrgMaxAD = 36;
	movlw	low(024h)
	movwf	(_chrgMaxAD)
	line	356
	
l3151:	
;main.c: 355: }
;main.c: 356: if(chrgMode == 2 && outADValue < 5)
		movlw	2
	xorwf	((_chrgMode)),w
	btfss	status,2
	goto	u3341
	goto	u3340
u3341:
	goto	l3161
u3340:
	
l3153:	
	movlw	0
	subwf	(_outADValue+1),w
	movlw	05h
	skipnz
	subwf	(_outADValue),w
	skipnc
	goto	u3351
	goto	u3350
u3351:
	goto	l3161
u3350:
	line	358
	
l3155:	
;main.c: 357: {
;main.c: 358: if(++fullCount >= 200)
	incf	(_fullCount),f
	skipnz
	incf	(_fullCount+1),f
	movlw	0
	subwf	((_fullCount+1)),w
	movlw	0C8h
	skipnz
	subwf	((_fullCount)),w
	skipc
	goto	u3361
	goto	u3360
u3361:
	goto	l3163
u3360:
	line	360
	
l3157:	
;main.c: 359: {
;main.c: 360: fullCount = 0;
	clrf	(_fullCount)
	clrf	(_fullCount+1)
	line	361
	
l3159:	
;main.c: 361: chrgFullFlag = 1;
	clrf	(_chrgFullFlag)
	incf	(_chrgFullFlag),f
	goto	l3163
	line	366
	
l3161:	
;main.c: 364: else
;main.c: 365: {
;main.c: 366: fullCount = 0;
	clrf	(_fullCount)
	clrf	(_fullCount+1)
	line	368
	
l3163:	
;main.c: 367: }
;main.c: 368: if(chrgFullFlag)
	movf	((_chrgFullFlag)),w
	btfsc	status,2
	goto	u3371
	goto	u3370
u3371:
	goto	l3169
u3370:
	line	370
	
l3165:	
;main.c: 369: {
;main.c: 370: lockLedStep = 6;
	movlw	low(06h)
	movwf	(_lockLedStep)
	line	371
	
l3167:	
;main.c: 371: chrgPwmStop();
	fcall	_chrgPwmStop
	line	372
;main.c: 372: }
	goto	l724
	line	375
	
l3169:	
;main.c: 373: else
;main.c: 374: {
;main.c: 375: if(prePwStep < 20)
	movlw	low(014h)
	subwf	(_prePwStep),w
	skipnc
	goto	u3381
	goto	u3380
u3381:
	goto	l3173
u3380:
	line	377
	
l3171:	
;main.c: 376: {
;main.c: 377: lockLedStep = 0;
	clrf	(_lockLedStep)
	line	378
;main.c: 378: }
	goto	l3175
	line	381
	
l3173:	
;main.c: 379: else
;main.c: 380: {
;main.c: 381: lockLedStep = (prePwStep/20) - 1;
	movlw	low(014h)
	movwf	(___lbdiv@divisor)
	movf	(_prePwStep),w
	fcall	___lbdiv
	addlw	0FFh
	movwf	(_lockLedStep)
	line	383
	
l3175:	
;main.c: 382: }
;main.c: 383: if(batADValue > 1545 || outADValue > (chrgMaxAD + 2))
	movlw	06h
	subwf	(_batADValue+1),w
	movlw	0Ah
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u3391
	goto	u3390
u3391:
	goto	l3179
u3390:
	
l3177:	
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
	goto	u3405
	movf	(_outADValue),w
	subwf	0+(??_chrgCtr+0)+0,w
u3405:
	skipnc
	goto	u3401
	goto	u3400
u3401:
	goto	l3191
u3400:
	line	385
	
l3179:	
;main.c: 384: {
;main.c: 385: if(++subTime > chrgWaitTime)
	incf	(_subTime),f
	movf	((_subTime)),w
	subwf	(_chrgWaitTime),w
	skipnc
	goto	u3411
	goto	u3410
u3411:
	goto	l3189
u3410:
	line	387
	
l3181:	
;main.c: 386: {
;main.c: 387: if(chrgMaxDuty > 1)
	movlw	low(02h)
	subwf	(_chrgMaxDuty),w
	skipc
	goto	u3421
	goto	u3420
u3421:
	goto	l3185
u3420:
	line	389
	
l3183:	
;main.c: 388: {
;main.c: 389: chrgMaxDuty--;
	decf	(_chrgMaxDuty),f
	line	391
	
l3185:	
;main.c: 390: }
;main.c: 391: subTime = 0;
	clrf	(_subTime)
	line	392
	
l3187:	
;main.c: 392: chrgWaitTime = 50;
	movlw	low(032h)
	movwf	(_chrgWaitTime)
	line	394
	
l3189:	
;main.c: 393: }
;main.c: 394: addTime = 0;
	clrf	(_addTime)
	line	395
;main.c: 395: }
	goto	l3205
	line	396
	
l3191:	
;main.c: 396: else if(batADValue < 1545 && outADValue < (chrgMaxAD - 4))
	movlw	06h
	subwf	(_batADValue+1),w
	movlw	09h
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u3431
	goto	u3430
u3431:
	goto	l3205
u3430:
	
l3193:	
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
	goto	u3445
	movf	0+(??_chrgCtr+0)+0,w
	subwf	(_outADValue),w
u3445:
	skipnc
	goto	u3441
	goto	u3440
u3441:
	goto	l3205
u3440:
	line	398
	
l3195:	
;main.c: 397: {
;main.c: 398: if(++addTime > chrgWaitTime)
	incf	(_addTime),f
	movf	((_addTime)),w
	subwf	(_chrgWaitTime),w
	skipnc
	goto	u3451
	goto	u3450
u3451:
	goto	l3203
u3450:
	line	400
	
l3197:	
;main.c: 399: {
;main.c: 400: addTime = 0;
	clrf	(_addTime)
	line	401
	
l3199:	
;main.c: 401: if(chrgMaxDuty < 75)
	movlw	low(04Bh)
	subwf	(_chrgMaxDuty),w
	skipnc
	goto	u3461
	goto	u3460
u3461:
	goto	l3203
u3460:
	line	403
	
l3201:	
;main.c: 402: {
;main.c: 403: chrgMaxDuty++;
	incf	(_chrgMaxDuty),f
	line	406
	
l3203:	
;main.c: 404: }
;main.c: 405: }
;main.c: 406: subTime = 0;
	clrf	(_subTime)
	line	410
	
l3205:	
;main.c: 407: }
;main.c: 410: if((PWMCON0 & 0x01) == 0)
	btfsc	(21),(0)&7	;volatile
	goto	u3471
	goto	u3470
u3471:
	goto	l3209
u3470:
	line	412
	
l3207:	
;main.c: 411: {
;main.c: 412: chrgPwmInit();
	fcall	_chrgPwmInit
	line	414
	
l3209:	
;main.c: 413: }
;main.c: 414: PWMD01H = 0X00;
	clrf	(30)	;volatile
	line	415
	
l3211:	
;main.c: 415: PWMD0L = chrgMaxDuty;
	movf	(_chrgMaxDuty),w
	movwf	(25)	;volatile
	goto	l724
	line	421
	
l3213:	
;main.c: 419: else
;main.c: 420: {
;main.c: 421: chrgFlag = 0;
	clrf	(_chrgFlag)
	line	422
;main.c: 422: chrgFullFlag = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_chrgFullFlag)
	line	423
;main.c: 423: protectFlag = 0;
	clrf	(_protectFlag)
	line	424
;main.c: 424: chrgMode = 0;
	clrf	(_chrgMode)
	line	425
;main.c: 425: chrgMaxAD = 0;
	clrf	(_chrgMaxAD)
	line	426
;main.c: 426: chrgMaxDuty = 0;
	clrf	(_chrgMaxDuty)
	line	427
;main.c: 427: lockCount = 0;
	clrf	(_lockCount)
	line	428
;main.c: 428: lockLedStep = 0;
	clrf	(_lockLedStep)
	line	429
	
l3215:	
;main.c: 429: chrgWaitTime = 20;
	movlw	low(014h)
	movwf	(_chrgWaitTime)
	line	430
	
l3217:	
;main.c: 430: chrgPwmStop();
	fcall	_chrgPwmStop
	line	431
	
l3219:	
;main.c: 431: if(prePwStep > 0 && prePwStep > pwStep)
	movf	((_prePwStep)),w
	btfsc	status,2
	goto	u3481
	goto	u3480
u3481:
	goto	l3229
u3480:
	
l3221:	
	movf	(_prePwStep),w
	subwf	(_pwStep),w
	skipnc
	goto	u3491
	goto	u3490
u3491:
	goto	l3229
u3490:
	line	433
	
l3223:	
;main.c: 432: {
;main.c: 433: if(++count50s > 2000)
	incf	(_count50s),f
	skipnz
	incf	(_count50s+1),f
	movlw	07h
	subwf	((_count50s+1)),w
	movlw	0D1h
	skipnz
	subwf	((_count50s)),w
	skipc
	goto	u3501
	goto	u3500
u3501:
	goto	l724
u3500:
	line	435
	
l3225:	
;main.c: 434: {
;main.c: 435: count50s = 0;
	clrf	(_count50s)
	clrf	(_count50s+1)
	line	436
	
l3227:	
;main.c: 436: prePwStep--;
	decf	(_prePwStep),f
	goto	l724
	line	441
	
l3229:	
;main.c: 439: else
;main.c: 440: {
;main.c: 441: count50s = 0;
	clrf	(_count50s)
	clrf	(_count50s+1)
	line	444
	
l724:	
	return
	opt stack 0
GLOBAL	__end_of_chrgCtr
	__end_of_chrgCtr:
	signat	_chrgCtr,89
	global	_chrgPwmStop

;; *************** function _chrgPwmStop *****************
;; Defined at:
;;		line 885 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
psect	text9,local,class=CODE,delta=2,merge=1,group=0
	line	885
global __ptext9
__ptext9:	;psect for function _chrgPwmStop
psect	text9
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	885
	global	__size_of_chrgPwmStop
	__size_of_chrgPwmStop	equ	__end_of_chrgPwmStop-_chrgPwmStop
	
_chrgPwmStop:	
;incstack = 0
	opt	stack 4
; Regs used in _chrgPwmStop: []
	line	887
	
l2095:	
;main.c: 887: PWMCON0 &= 0xFE;
	bcf	(21)+(0/8),(0)&7	;volatile
	line	888
;main.c: 888: RB0 = 0;
	bcf	(48/8),(48)&7	;volatile
	line	889
	
l848:	
	return
	opt stack 0
GLOBAL	__end_of_chrgPwmStop
	__end_of_chrgPwmStop:
	signat	_chrgPwmStop,89
	global	_chrgPwmInit

;; *************** function _chrgPwmInit *****************
;; Defined at:
;;		line 868 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
psect	text10,local,class=CODE,delta=2,merge=1,group=0
	line	868
global __ptext10
__ptext10:	;psect for function _chrgPwmInit
psect	text10
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	868
	global	__size_of_chrgPwmInit
	__size_of_chrgPwmInit	equ	__end_of_chrgPwmInit-_chrgPwmInit
	
_chrgPwmInit:	
;incstack = 0
	opt	stack 4
; Regs used in _chrgPwmInit: [wreg+status,2]
	line	870
	
l2097:	
;main.c: 870: PWMCON1 = 0B00000000;
	clrf	(22)	;volatile
	line	872
;main.c: 872: PWMTH = 0X00;
	clrf	(24)	;volatile
	line	873
	
l2099:	
;main.c: 873: PWMTL = 100;
	movlw	low(064h)
	movwf	(23)	;volatile
	line	877
	
l2101:	
;main.c: 877: PWMD01H = 0;
	clrf	(30)	;volatile
	line	878
;main.c: 878: PWMD0L = 1;
	movlw	low(01h)
	movwf	(25)	;volatile
	line	879
	
l2103:	
;main.c: 879: PWM01DT = 0X00;
	clrf	(31)	;volatile
	line	881
	
l2105:	
;main.c: 881: PWMCON0 = 0X01;
	movlw	low(01h)
	movwf	(21)	;volatile
	line	882
;main.c: 882: PWMCON2 =0X00;
	clrf	(29)	;volatile
	line	883
	
l845:	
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
psect	text11,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\lbdiv.c"
	line	4
global __ptext11
__ptext11:	;psect for function ___lbdiv
psect	text11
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
	
l2245:	
	clrf	(___lbdiv@quotient)
	line	10
	
l2247:	
	movf	((___lbdiv@divisor)),w
	btfsc	status,2
	goto	u1621
	goto	u1620
u1621:
	goto	l2265
u1620:
	line	11
	
l2249:	
	clrf	(___lbdiv@counter)
	incf	(___lbdiv@counter),f
	line	12
	goto	l2253
	
l1143:	
	line	13
	clrc
	rlf	(___lbdiv@divisor),f
	line	14
	
l2251:	
	incf	(___lbdiv@counter),f
	line	12
	
l2253:	
	btfss	(___lbdiv@divisor),(7)&7
	goto	u1631
	goto	u1630
u1631:
	goto	l1143
u1630:
	line	16
	
l1145:	
	line	17
	clrc
	rlf	(___lbdiv@quotient),f
	line	18
	
l2255:	
	movf	(___lbdiv@divisor),w
	subwf	(___lbdiv@dividend),w
	skipc
	goto	u1641
	goto	u1640
u1641:
	goto	l2261
u1640:
	line	19
	
l2257:	
	movf	(___lbdiv@divisor),w
	subwf	(___lbdiv@dividend),f
	line	20
	
l2259:	
	bsf	(___lbdiv@quotient)+(0/8),(0)&7
	line	22
	
l2261:	
	clrc
	rrf	(___lbdiv@divisor),f
	line	23
	
l2263:	
	decfsz	(___lbdiv@counter),f
	goto	u1651
	goto	u1650
u1651:
	goto	l1145
u1650:
	line	25
	
l2265:	
	movf	(___lbdiv@quotient),w
	line	26
	
l1148:	
	return
	opt stack 0
GLOBAL	__end_of___lbdiv
	__end_of___lbdiv:
	signat	___lbdiv,8313
	global	_checkOutA

;; *************** function _checkOutA *****************
;; Defined at:
;;		line 559 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  maxAout         1   20[BANK0 ] unsigned char 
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
;;      Temps:          0       2       0
;;      Totals:         0       4       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		_ADC_Sample
;;		___bmul
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text12,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	559
global __ptext12
__ptext12:	;psect for function _checkOutA
psect	text12
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	559
	global	__size_of_checkOutA
	__size_of_checkOutA	equ	__end_of_checkOutA-_checkOutA
	
_checkOutA:	
;incstack = 0
	opt	stack 4
; Regs used in _checkOutA: [wreg+status,2+status,0+pclath+cstack]
	line	561
	
l2975:	
;main.c: 561: if(chrgFlag)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u2971
	goto	u2970
u2971:
	goto	l2979
u2970:
	line	563
	
l2977:	
;main.c: 562: {
;main.c: 563: test_adc = ADC_Sample(4, 5);
	movlw	low(05h)
	movwf	(ADC_Sample@adldo)
	movlw	low(04h)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	564
;main.c: 564: }
	goto	l2981
	line	567
	
l2979:	
;main.c: 565: else
;main.c: 566: {
;main.c: 567: test_adc = ADC_Sample(0, 5);
	movlw	low(05h)
	movwf	(ADC_Sample@adldo)
	movlw	low(0)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	569
	
l2981:	
;main.c: 568: }
;main.c: 569: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u2981
	goto	u2980
u2981:
	goto	l3075
u2980:
	line	571
	
l2983:	
;main.c: 570: {
;main.c: 571: if(chrgFlag && adresult > 210)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u2991
	goto	u2990
u2991:
	goto	l2993
u2990:
	
l2985:	
	movlw	0
	subwf	(_adresult+1),w	;volatile
	movlw	0D3h
	skipnz
	subwf	(_adresult),w	;volatile
	skipc
	goto	u3001
	goto	u3000
u3001:
	goto	l2993
u3000:
	line	573
	
l2987:	
;main.c: 572: {
;main.c: 573: if(++overChrgTime > 10)
	movlw	low(0Bh)
	incf	(_overChrgTime),f
	subwf	((_overChrgTime)),w
	skipc
	goto	u3011
	goto	u3010
u3011:
	goto	l2995
u3010:
	line	575
	
l2989:	
;main.c: 574: {
;main.c: 575: overChrgTime = 0;
	clrf	(_overChrgTime)
	line	576
	
l2991:	
;main.c: 576: protectFlag = 2;
	movlw	low(02h)
	movwf	(_protectFlag)
	goto	l2995
	line	582
	
l2993:	
;main.c: 580: else
;main.c: 581: {
;main.c: 582: overChrgTime = 0;
	clrf	(_overChrgTime)
	line	584
	
l2995:	
;main.c: 583: }
;main.c: 584: outADValue = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_outADValue+1)
	movf	(_adresult),w	;volatile
	movwf	(_outADValue)
	line	586
	
l2997:	
;main.c: 586: if(workStep && (outADValue > 220))
	movf	((_workStep)),w
	btfsc	status,2
	goto	u3021
	goto	u3020
u3021:
	goto	l3005
u3020:
	
l2999:	
	movlw	0
	subwf	(_outADValue+1),w
	movlw	0DDh
	skipnz
	subwf	(_outADValue),w
	skipc
	goto	u3031
	goto	u3030
u3031:
	goto	l3005
u3030:
	line	588
	
l3001:	
;main.c: 587: {
;main.c: 588: if(++workOverOutTime > 50)
	movlw	low(033h)
	incf	(_workOverOutTime),f
	subwf	((_workOverOutTime)),w
	skipc
	goto	u3041
	goto	u3040
u3041:
	goto	l3007
u3040:
	line	590
	
l3003:	
;main.c: 589: {
;main.c: 590: workOverOutTime = 0;
	clrf	(_workOverOutTime)
	line	591
;main.c: 591: workStep = 0;
	clrf	(_workStep)
	goto	l3007
	line	596
	
l3005:	
;main.c: 594: else
;main.c: 595: {
;main.c: 596: workOverOutTime = 0;
	clrf	(_workOverOutTime)
	line	598
	
l3007:	
	line	599
	
l3009:	
;main.c: 599: if(workStep < 4 && outADValue > maxtempV)
	movlw	low(04h)
	subwf	(_workStep),w
	skipnc
	goto	u3051
	goto	u3050
u3051:
	goto	l3017
u3050:
	
l3011:	
	movlw	0
	subwf	(_outADValue+1),w
	movlw	029h
	skipnz
	subwf	(_outADValue),w
	skipc
	goto	u3061
	goto	u3060
u3061:
	goto	l3017
u3060:
	line	601
	
l3013:	
;main.c: 600: {
;main.c: 601: if(++overCount > 5)
	movlw	low(06h)
	incf	(_overCount),f
	subwf	((_overCount)),w
	skipc
	goto	u3071
	goto	u3070
u3071:
	goto	l3071
u3070:
	line	603
	
l3015:	
;main.c: 602: {
;main.c: 603: overCount = 5;
	movlw	low(05h)
	movwf	(_overCount)
	goto	l3071
	line	606
	
l3017:	
;main.c: 606: else if(outADValue > (maxtempV+3))
	movlw	0
	subwf	(_outADValue+1),w
	movlw	02Ch
	skipnz
	subwf	(_outADValue),w
	skipc
	goto	u3081
	goto	u3080
u3081:
	goto	l3023
u3080:
	line	608
	
l3019:	
;main.c: 607: {
;main.c: 608: if(++overCount > 5)
	movlw	low(06h)
	incf	(_overCount),f
	subwf	((_overCount)),w
	skipc
	goto	u3091
	goto	u3090
u3091:
	goto	l3071
u3090:
	goto	l3015
	line	615
	
l3023:	
;main.c: 613: else
;main.c: 614: {
;main.c: 615: unsigned char maxAout = 11;
	movlw	low(0Bh)
	movwf	(checkOutA@maxAout)
	line	616
	
l3025:	
;main.c: 616: if(workStep == 1)
		decf	((_workStep)),w
	btfss	status,2
	goto	u3101
	goto	u3100
u3101:
	goto	l3029
u3100:
	line	618
	
l3027:	
;main.c: 617: {
;main.c: 618: maxAout = maxAout + 5;
	movlw	low(05h)
	addwf	(checkOutA@maxAout),f
	line	619
;main.c: 619: }
	goto	l804
	line	620
	
l3029:	
;main.c: 620: else if(workStep == 2)
		movlw	2
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u3111
	goto	u3110
u3111:
	goto	l3033
u3110:
	line	622
	
l3031:	
;main.c: 621: {
;main.c: 622: maxAout = maxAout + 6;
	movlw	low(06h)
	addwf	(checkOutA@maxAout),f
	line	623
;main.c: 623: }
	goto	l804
	line	624
	
l3033:	
;main.c: 624: else if(workStep == 3)
		movlw	3
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u3121
	goto	u3120
u3121:
	goto	l3037
u3120:
	line	626
	
l3035:	
;main.c: 625: {
;main.c: 626: maxAout = maxAout + 7;
	movlw	low(07h)
	addwf	(checkOutA@maxAout),f
	line	627
;main.c: 627: }
	goto	l804
	line	628
	
l3037:	
;main.c: 628: else if(workStep == 4)
		movlw	4
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u3131
	goto	u3130
u3131:
	goto	l3041
u3130:
	line	630
	
l3039:	
;main.c: 629: {
;main.c: 630: maxAout = maxAout + 8;
	movlw	low(08h)
	addwf	(checkOutA@maxAout),f
	line	631
;main.c: 631: }
	goto	l804
	line	632
	
l3041:	
;main.c: 632: else if(workStep == 5)
		movlw	5
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u3141
	goto	u3140
u3141:
	goto	l3045
u3140:
	line	634
	
l3043:	
;main.c: 633: {
;main.c: 634: maxAout = maxAout + 9;
	movlw	low(09h)
	addwf	(checkOutA@maxAout),f
	line	635
;main.c: 635: }
	goto	l804
	line	636
	
l3045:	
;main.c: 636: else if(workStep == 6)
		movlw	6
	xorwf	((_workStep)),w
	btfss	status,2
	goto	u3151
	goto	u3150
u3151:
	goto	l808
u3150:
	line	638
	
l3047:	
;main.c: 637: {
;main.c: 638: maxAout = maxAout + 10;
	movlw	low(0Ah)
	addwf	(checkOutA@maxAout),f
	goto	l804
	line	640
	
l808:	
	
l804:	
;main.c: 639: }
;main.c: 640: if(overCount > 0)
	movf	((_overCount)),w
	btfsc	status,2
	goto	u3161
	goto	u3160
u3161:
	goto	l3051
u3160:
	line	642
	
l3049:	
;main.c: 641: {
;main.c: 642: overCount--;
	decf	(_overCount),f
	line	644
	
l3051:	
;main.c: 643: }
;main.c: 644: if(outADValue > maxAout)
	movf	(checkOutA@maxAout),w
	movwf	(??_checkOutA+0)+0
	clrf	(??_checkOutA+0)+0+1
	movf	(_outADValue+1),w
	subwf	1+(??_checkOutA+0)+0,w
	skipz
	goto	u3175
	movf	(_outADValue),w
	subwf	0+(??_checkOutA+0)+0,w
u3175:
	skipnc
	goto	u3171
	goto	u3170
u3171:
	goto	l3063
u3170:
	line	646
	
l3053:	
;main.c: 645: {
;main.c: 646: if(++addPowerCount > 3)
	movlw	low(04h)
	incf	(_addPowerCount),f
	subwf	((_addPowerCount)),w
	skipc
	goto	u3181
	goto	u3180
u3181:
	goto	l3071
u3180:
	line	648
	
l3055:	
;main.c: 647: {
;main.c: 648: addPowerCount = 3;
	movlw	low(03h)
	movwf	(_addPowerCount)
	line	649
	
l3057:	
;main.c: 649: if(startTime == 0)
	movf	((_startTime)),w
	btfss	status,2
	goto	u3191
	goto	u3190
u3191:
	goto	l3061
u3190:
	line	651
	
l3059:	
;main.c: 650: {
;main.c: 651: tempDuty = 80 + (workStep*5);
	movlw	low(05h)
	movwf	(___bmul@multiplicand)
	movf	(_workStep),w
	fcall	___bmul
	addlw	050h
	movwf	(_tempDuty)
	line	653
;main.c: 653: }
	goto	l3071
	line	656
	
l3061:	
;main.c: 654: else
;main.c: 655: {
;main.c: 656: tempDuty = maxDuty;
	movf	(_maxDuty),w
	movwf	(_tempDuty)
	goto	l3071
	line	663
	
l3063:	
;main.c: 661: else
;main.c: 662: {
;main.c: 663: addPowerCount = 0;
	clrf	(_addPowerCount)
	line	664
	
l3065:	
;main.c: 664: if(tempDuty > maxDuty)
	movf	(_tempDuty),w
	subwf	(_maxDuty),w
	skipnc
	goto	u3201
	goto	u3200
u3201:
	goto	l3061
u3200:
	line	666
	
l3067:	
;main.c: 665: {
;main.c: 666: tempDuty--;
	decf	(_tempDuty),f
	line	676
;main.c: 667: }
	
l3071:	
;main.c: 671: }
;main.c: 673: }
;main.c: 675: }
;main.c: 676: PWMD01H = 0X00;
	clrf	(30)	;volatile
	line	677
	
l3073:	
;main.c: 677: PWMD1L = tempDuty;
	movf	(_tempDuty),w
	movwf	(26)	;volatile
	line	678
;main.c: 678: }
	goto	l823
	line	681
	
l3075:	
;main.c: 679: else
;main.c: 680: {
;main.c: 681: ADCON0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(149)^080h	;volatile
	line	682
;main.c: 682: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	683
	
l3077:	
;main.c: 683: _delay((unsigned long)((100)*(16000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	132
	bcf	status, 5	;RP0=0, select bank0
movwf	((??_checkOutA+0)+0),f
	u3827:
decfsz	(??_checkOutA+0)+0,f
	goto	u3827
	nop2
opt asmopt_pop

	line	685
	
l823:	
	return
	opt stack 0
GLOBAL	__end_of_checkOutA
	__end_of_checkOutA:
	signat	_checkOutA,89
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
;;		_checkOutA
;; This function uses a non-reentrant model
;;
psect	text13,local,class=CODE,delta=2,merge=1,group=1
	file	"C:\mcuproject\scm\SCMCU_IDE_V2.00.16_Beta5\SCMCU_IDE_V2.00.16_Beta5\data\sources\common\Umul8.c"
	line	4
global __ptext13
__ptext13:	;psect for function ___bmul
psect	text13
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
	
l2231:	
	clrf	(___bmul@product)
	line	43
	
l2233:	
	btfss	(___bmul@multiplier),(0)&7
	goto	u1601
	goto	u1600
u1601:
	goto	l2237
u1600:
	line	44
	
l2235:	
	movf	(___bmul@multiplicand),w
	addwf	(___bmul@product),f
	line	45
	
l2237:	
	clrc
	rlf	(___bmul@multiplicand),f
	line	46
	
l2239:	
	clrc
	rrf	(___bmul@multiplier),f
	line	47
	movf	((___bmul@multiplier)),w
	btfss	status,2
	goto	u1611
	goto	u1610
u1611:
	goto	l2233
u1610:
	line	50
	
l2241:	
	movf	(___bmul@product),w
	line	51
	
l903:	
	return
	opt stack 0
GLOBAL	__end_of___bmul
	__end_of___bmul:
	signat	___bmul,8313
	global	_checkBatAD

;; *************** function _checkBatAD *****************
;; Defined at:
;;		line 687 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
psect	text14,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	687
global __ptext14
__ptext14:	;psect for function _checkBatAD
psect	text14
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	687
	global	__size_of_checkBatAD
	__size_of_checkBatAD	equ	__end_of_checkBatAD-_checkBatAD
	
_checkBatAD:	
;incstack = 0
	opt	stack 4
; Regs used in _checkBatAD: [wreg+status,2+status,0+pclath+cstack]
	line	689
	
l3231:	
;main.c: 689: test_adc = ADC_Sample(2, 5);
	movlw	low(05h)
	movwf	(ADC_Sample@adldo)
	movlw	low(02h)
	fcall	_ADC_Sample
	movwf	(_test_adc)	;volatile
	line	690
	
l3233:	
;main.c: 690: if (0xA5 == test_adc)
		movlw	165
	xorwf	((_test_adc)),w	;volatile
	btfss	status,2
	goto	u3511
	goto	u3510
u3511:
	goto	l3271
u3510:
	line	692
	
l3235:	
;main.c: 691: {
;main.c: 692: batADValue = adresult;
	movf	(_adresult+1),w	;volatile
	movwf	(_batADValue+1)
	movf	(_adresult),w	;volatile
	movwf	(_batADValue)
	line	693
;main.c: 693: if(batADValue < 1117)
	movlw	04h
	subwf	(_batADValue+1),w
	movlw	05Dh
	skipnz
	subwf	(_batADValue),w
	skipnc
	goto	u3521
	goto	u3520
u3521:
	goto	l3253
u3520:
	line	695
	
l3237:	
;main.c: 694: {
;main.c: 695: pwStep = 0;
	clrf	(_pwStep)
	line	696
	
l3239:	
;main.c: 696: if(++count8s > 800)
	incf	(_count8s),f
	skipnz
	incf	(_count8s+1),f
	movlw	03h
	subwf	((_count8s+1)),w
	movlw	021h
	skipnz
	subwf	((_count8s)),w
	skipc
	goto	u3531
	goto	u3530
u3531:
	goto	l3265
u3530:
	line	698
	
l3241:	
;main.c: 697: {
;main.c: 698: count8s = 0;
	clrf	(_count8s)
	clrf	(_count8s+1)
	line	699
	
l3243:	
;main.c: 699: lowBatFlag = 1;
	clrf	(_lowBatFlag)
	incf	(_lowBatFlag),f
	line	700
	
l3245:	
;main.c: 700: if(workStep > 0)
	movf	((_workStep)),w
	btfsc	status,2
	goto	u3541
	goto	u3540
u3541:
	goto	l3249
u3540:
	line	702
	
l3247:	
;main.c: 701: {
;main.c: 702: overWorkTime = 180;
	movlw	low(0B4h)
	movwf	(_overWorkTime)
	line	703
;main.c: 703: preLedStep = workStep;
	movf	(_workStep),w
	movwf	(_preLedStep)
	line	705
	
l3249:	
;main.c: 704: }
;main.c: 705: prePwStep = 0;
	clrf	(_prePwStep)
	line	706
	
l3251:	
;main.c: 706: workStep = 0;
	clrf	(_workStep)
	goto	l3265
	line	711
	
l3253:	
;main.c: 709: else
;main.c: 710: {
;main.c: 711: count8s = 0;
	clrf	(_count8s)
	clrf	(_count8s+1)
	line	712
	
l3255:	
;main.c: 712: if(batADValue >= 1340)
	movlw	05h
	subwf	(_batADValue+1),w
	movlw	03Ch
	skipnz
	subwf	(_batADValue),w
	skipc
	goto	u3551
	goto	u3550
u3551:
	goto	l3259
u3550:
	line	714
	
l3257:	
;main.c: 713: {
;main.c: 714: pwStep = ((batADValue - 1340) /2) + 13;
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
	line	715
;main.c: 715: }
	goto	l3261
	line	718
	
l3259:	
;main.c: 716: else
;main.c: 717: {
;main.c: 718: pwStep = (batADValue - 1117) / 16;
	movf	(_batADValue),w
	addlw	low(0FBA3h)
	movwf	(??_checkBatAD+0)+0
	movf	(_batADValue+1),w
	skipnc
	addlw	1
	addlw	high(0FBA3h)
	movwf	1+(??_checkBatAD+0)+0
	movlw	04h
u3565:
	clrc
	rrf	(??_checkBatAD+0)+1,f
	rrf	(??_checkBatAD+0)+0,f
	addlw	-1
	skipz
	goto	u3565
	movf	0+(??_checkBatAD+0)+0,w
	movwf	(_pwStep)
	line	720
	
l3261:	
;main.c: 719: }
;main.c: 720: if(pwStep > 99)
	movlw	low(064h)
	subwf	(_pwStep),w
	skipc
	goto	u3571
	goto	u3570
u3571:
	goto	l3265
u3570:
	line	722
	
l3263:	
;main.c: 721: {
;main.c: 722: pwStep = 99;
	movlw	low(063h)
	movwf	(_pwStep)
	line	725
	
l3265:	
;main.c: 723: }
;main.c: 724: }
;main.c: 725: if(chrgFlag && batADValue > 1861)
	movf	((_chrgFlag)),w
	btfsc	status,2
	goto	u3581
	goto	u3580
u3581:
	goto	l836
u3580:
	
l3267:	
	movlw	07h
	subwf	(_batADValue+1),w
	movlw	046h
	skipnz
	subwf	(_batADValue),w
	skipc
	goto	u3591
	goto	u3590
u3591:
	goto	l836
u3590:
	line	727
	
l3269:	
;main.c: 726: {
;main.c: 727: protectFlag = 1;
	clrf	(_protectFlag)
	incf	(_protectFlag),f
	goto	l836
	line	732
	
l3271:	
;main.c: 730: else
;main.c: 731: {
;main.c: 732: ADCON0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(149)^080h	;volatile
	line	733
;main.c: 733: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	734
	
l3273:	
;main.c: 734: _delay((unsigned long)((100)*(16000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	133
movwf	((??_checkBatAD+0)+0),f
	u3837:
decfsz	(??_checkBatAD+0)+0,f
	goto	u3837
opt asmopt_pop

	line	765
	
l836:	
	return
	opt stack 0
GLOBAL	__end_of_checkBatAD
	__end_of_checkBatAD:
	signat	_checkBatAD,89
	global	_ADC_Sample

;; *************** function _ADC_Sample *****************
;; Defined at:
;;		line 996 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
;;		On entry : 100/0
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
psect	text15,local,class=CODE,delta=2,merge=1,group=0
	line	996
global __ptext15
__ptext15:	;psect for function _ADC_Sample
psect	text15
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	996
	global	__size_of_ADC_Sample
	__size_of_ADC_Sample	equ	__end_of_ADC_Sample-_ADC_Sample
	
_ADC_Sample:	
;incstack = 0
	opt	stack 4
; Regs used in _ADC_Sample: [wreg+status,2+status,0]
;ADC_Sample@adch stored from wreg
	movwf	(ADC_Sample@adch)
	line	998
	
l2885:	
;main.c: 998: volatile unsigned long adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	999
	
l2887:	
;main.c: 999: volatile unsigned int admin = 0, admax = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	1000
;main.c: 1000: volatile unsigned int ad_temp = 0;
	clrf	(ADC_Sample@ad_temp)	;volatile
	clrf	(ADC_Sample@ad_temp+1)	;volatile
	line	1002
	
l2889:	
;main.c: 1002: if ((!LDO_EN) && (adldo & 0x04) )
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1202/8)^080h,(1202)&7	;volatile
	goto	u2791
	goto	u2790
u2791:
	goto	l2895
u2790:
	
l2891:	
	btfss	(ADC_Sample@adldo),(2)&7
	goto	u2801
	goto	u2800
u2801:
	goto	l2895
u2800:
	line	1005
	
l2893:	
;main.c: 1003: {
;main.c: 1005: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	movwf	(150)^080h	;volatile
	line	1006
;main.c: 1006: _delay((unsigned long)((100)*(16000000/4000000.0)));
	opt asmopt_push
opt asmopt_off
	movlw	132
	bcf	status, 5	;RP0=0, select bank0
movwf	((??_ADC_Sample+0)+0),f
	u3847:
decfsz	(??_ADC_Sample+0)+0,f
	goto	u3847
	nop2
opt asmopt_pop

	line	1007
;main.c: 1007: }
	goto	l2897
	line	1009
	
l2895:	
;main.c: 1008: else
;main.c: 1009: ADCON1 = adldo;
	movf	(ADC_Sample@adldo),w
	movwf	(150)^080h	;volatile
	line	1011
	
l2897:	
;main.c: 1011: if(adch & 0x10)
	bcf	status, 5	;RP0=0, select bank0
	btfss	(ADC_Sample@adch),(4)&7
	goto	u2811
	goto	u2810
u2811:
	goto	l2903
u2810:
	line	1013
	
l2899:	
;main.c: 1012: {
;main.c: 1013: CHS4 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1206/8)^080h,(1206)&7	;volatile
	line	1014
	
l2901:	
;main.c: 1014: adch &= 0x0f;
	movlw	low(0Fh)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(ADC_Sample@adch),f
	line	1016
	
l2903:	
	line	1017
	
l2905:	
;main.c: 1017: for (i = 0; i < 10; i++)
	clrf	(ADC_Sample@i)
	line	1019
	
l2911:	
;main.c: 1018: {
;main.c: 1019: ADCON0 = (unsigned char)(0X41 | (adch << 2));
	movf	(ADC_Sample@adch),w
	movwf	(??_ADC_Sample+0)+0
	movlw	(02h)-1
u2825:
	clrc
	rlf	(??_ADC_Sample+0)+0,f
	addlw	-1
	skipz
	goto	u2825
	clrc
	rlf	(??_ADC_Sample+0)+0,w
	iorlw	041h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	1020
# 1020 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
nop ;# 
	line	1021
# 1021 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
nop ;# 
	line	1022
# 1022 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
nop ;# 
	line	1023
# 1023 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
nop ;# 
psect	text15
	line	1024
	
l2913:	
;main.c: 1024: GODONE = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1193/8)^080h,(1193)&7	;volatile
	line	1026
	
l2915:	
;main.c: 1026: unsigned char j = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(ADC_Sample@j)
	line	1027
;main.c: 1027: while (GODONE)
	goto	l868
	
l869:	
	line	1029
;main.c: 1028: {
;main.c: 1029: _delay((unsigned long)((2)*(16000000/4000000.0)));
		opt asmopt_push
	opt asmopt_off
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	opt asmopt_pop

	line	1031
;main.c: 1031: if (0 == (--j))
	bcf	status, 5	;RP0=0, select bank0
	decfsz	(ADC_Sample@j),f
	goto	u2831
	goto	u2830
u2831:
	goto	l868
u2830:
	line	1032
	
l2917:	
;main.c: 1032: return 0;
	movlw	low(0)
	goto	l871
	line	1033
	
l868:	
	line	1027
	bsf	status, 5	;RP0=1, select bank1
	btfsc	(1193/8)^080h,(1193)&7	;volatile
	goto	u2841
	goto	u2840
u2841:
	goto	l869
u2840:
	line	1035
	
l2921:	
;main.c: 1033: }
;main.c: 1035: ad_temp = (unsigned int)((ADRESH << 4) + (ADRESL >> 4));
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
	
l2923:	
	bsf	status, 5	;RP0=1, select bank1
	swapf	(152)^080h,w	;volatile
	andlw	(0ffh shr 4) & 0ffh
	bcf	status, 5	;RP0=0, select bank0
	addwf	(ADC_Sample@ad_temp),f	;volatile
	skipnc
	incf	(ADC_Sample@ad_temp+1),f	;volatile
	line	1037
	
l2925:	
;main.c: 1037: if (0 == admax)
	movf	((ADC_Sample@admax)),w	;volatile
iorwf	((ADC_Sample@admax+1)),w	;volatile
	btfss	status,2
	goto	u2851
	goto	u2850
u2851:
	goto	l2929
u2850:
	line	1039
	
l2927:	
;main.c: 1038: {
;main.c: 1039: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	line	1040
;main.c: 1040: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	1041
;main.c: 1041: }
	goto	l874
	line	1042
	
l2929:	
;main.c: 1042: else if (ad_temp > admax)
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	subwf	(ADC_Sample@admax+1),w	;volatile
	skipz
	goto	u2865
	movf	(ADC_Sample@ad_temp),w	;volatile
	subwf	(ADC_Sample@admax),w	;volatile
u2865:
	skipnc
	goto	u2861
	goto	u2860
u2861:
	goto	l2933
u2860:
	line	1043
	
l2931:	
;main.c: 1043: admax = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admax+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admax)	;volatile
	goto	l874
	line	1044
	
l2933:	
;main.c: 1044: else if (ad_temp < admin)
	movf	(ADC_Sample@admin+1),w	;volatile
	subwf	(ADC_Sample@ad_temp+1),w	;volatile
	skipz
	goto	u2875
	movf	(ADC_Sample@admin),w	;volatile
	subwf	(ADC_Sample@ad_temp),w	;volatile
u2875:
	skipnc
	goto	u2871
	goto	u2870
u2871:
	goto	l874
u2870:
	line	1045
	
l2935:	
;main.c: 1045: admin = ad_temp;
	movf	(ADC_Sample@ad_temp+1),w	;volatile
	movwf	(ADC_Sample@admin+1)	;volatile
	movf	(ADC_Sample@ad_temp),w	;volatile
	movwf	(ADC_Sample@admin)	;volatile
	line	1047
	
l874:	
;main.c: 1047: adsum += ad_temp;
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
	goto	u2881
	addwf	(ADC_Sample@adsum+1),f	;volatile
u2881:
	movf	2+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u2882
	addwf	(ADC_Sample@adsum+2),f	;volatile
u2882:
	movf	3+(??_ADC_Sample+0)+0,w
	clrz
	skipnc
	addlw	1
	skipnz
	goto	u2883
	addwf	(ADC_Sample@adsum+3),f	;volatile
u2883:

	line	1017
	
l2937:	
	incf	(ADC_Sample@i),f
	
l2939:	
	movlw	low(0Ah)
	subwf	(ADC_Sample@i),w
	skipc
	goto	u2891
	goto	u2890
u2891:
	goto	l2911
u2890:
	line	1049
	
l2941:	
;main.c: 1048: }
;main.c: 1049: adsum -= admax;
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
	goto	u2905
	goto	u2906
u2905:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u2906:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u2907
	goto	u2908
u2907:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u2908:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u2909
	goto	u2900
u2909:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u2900:

	line	1050
;main.c: 1050: if (adsum >= admin)
	movf	(ADC_Sample@admin),w	;volatile
	movwf	((??_ADC_Sample+0)+0)
	movf	(ADC_Sample@admin+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	clrf	((??_ADC_Sample+0)+0+2)
	clrf	((??_ADC_Sample+0)+0+3)
	movf	3+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+3),w	;volatile
	skipz
	goto	u2915
	movf	2+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+2),w	;volatile
	skipz
	goto	u2915
	movf	1+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum+1),w	;volatile
	skipz
	goto	u2915
	movf	0+(??_ADC_Sample+0)+0,w
	subwf	(ADC_Sample@adsum),w	;volatile
u2915:
	skipc
	goto	u2911
	goto	u2910
u2911:
	goto	l878
u2910:
	line	1051
	
l2943:	
;main.c: 1051: adsum -= admin;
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
	goto	u2925
	goto	u2926
u2925:
	subwf	(ADC_Sample@adsum+1),f	;volatile
u2926:
	movf	2+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	2+(??_ADC_Sample+0)+0,w
	goto	u2927
	goto	u2928
u2927:
	subwf	(ADC_Sample@adsum+2),f	;volatile
u2928:
	movf	3+(??_ADC_Sample+0)+0,w
	skipc
	incfsz	3+(??_ADC_Sample+0)+0,w
	goto	u2929
	goto	u2920
u2929:
	subwf	(ADC_Sample@adsum+3),f	;volatile
u2920:

	goto	l2945
	line	1052
	
l878:	
	line	1053
;main.c: 1052: else
;main.c: 1053: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	1055
	
l2945:	
;main.c: 1055: adresult = adsum >> 3;
	movf	(ADC_Sample@adsum),w	;volatile
	movwf	(??_ADC_Sample+0)+0
	movf	(ADC_Sample@adsum+1),w	;volatile
	movwf	((??_ADC_Sample+0)+0+1)
	movf	(ADC_Sample@adsum+2),w	;volatile
	movwf	((??_ADC_Sample+0)+0+2)
	movf	(ADC_Sample@adsum+3),w	;volatile
	movwf	((??_ADC_Sample+0)+0+3)
	movlw	03h
u2935:
	clrc
	rrf	(??_ADC_Sample+0)+3,f
	rrf	(??_ADC_Sample+0)+2,f
	rrf	(??_ADC_Sample+0)+1,f
	rrf	(??_ADC_Sample+0)+0,f
u2930:
	addlw	-1
	skipz
	goto	u2935
	movf	1+(??_ADC_Sample+0)+0,w
	movwf	(_adresult+1)	;volatile
	movf	0+(??_ADC_Sample+0)+0,w
	movwf	(_adresult)	;volatile
	line	1057
	
l2947:	
;main.c: 1057: adsum = 0;
	clrf	(ADC_Sample@adsum)	;volatile
	clrf	(ADC_Sample@adsum+1)	;volatile
	clrf	(ADC_Sample@adsum+2)	;volatile
	clrf	(ADC_Sample@adsum+3)	;volatile
	line	1058
	
l2949:	
;main.c: 1058: admin = 0;
	clrf	(ADC_Sample@admin)	;volatile
	clrf	(ADC_Sample@admin+1)	;volatile
	line	1059
	
l2951:	
;main.c: 1059: admax = 0;
	clrf	(ADC_Sample@admax)	;volatile
	clrf	(ADC_Sample@admax+1)	;volatile
	line	1060
	
l2953:	
;main.c: 1060: return 0xA5;
	movlw	low(0A5h)
	line	1062
	
l871:	
	return
	opt stack 0
GLOBAL	__end_of_ADC_Sample
	__end_of_ADC_Sample:
	signat	_ADC_Sample,8313
	global	_Sleep_Mode

;; *************** function _Sleep_Mode *****************
;; Defined at:
;;		line 920 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
psect	text16,local,class=CODE,delta=2,merge=1,group=0
	line	920
global __ptext16
__ptext16:	;psect for function _Sleep_Mode
psect	text16
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	920
	global	__size_of_Sleep_Mode
	__size_of_Sleep_Mode	equ	__end_of_Sleep_Mode-_Sleep_Mode
	
_Sleep_Mode:	
;incstack = 0
	opt	stack 4
; Regs used in _Sleep_Mode: [wreg+status,2+status,0+pclath+cstack]
	line	922
	
l2749:	
;main.c: 922: INTCON = 0;
	clrf	(11)	;volatile
	line	924
;main.c: 924: OPTION_REG = 0;
	clrf	(1)	;volatile
	line	926
	
l2751:	
;main.c: 926: TRISA = 0x17;
	movlw	low(017h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	927
	
l2753:	
;main.c: 927: WPUA = 0B00000000;
	clrf	(136)^080h	;volatile
	line	928
	
l2755:	
;main.c: 928: PORTA = 0x00;
	clrf	(134)^080h	;volatile
	line	929
	
l2757:	
;main.c: 929: TRISB = 0B00000100;
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	930
;main.c: 930: PORTB = 0B00000000;
	clrf	(6)	;volatile
	line	931
	
l2759:	
;main.c: 931: WPUB = 0B00000100;
	movlw	low(04h)
	movwf	(8)	;volatile
	line	933
	
l2761:	
;main.c: 933: ADCON0 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(149)^080h	;volatile
	line	934
	
l2763:	
;main.c: 934: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	936
	
l2765:	
;main.c: 936: PWMCON0 = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(21)	;volatile
	line	938
;main.c: 938: OSCCON = 0X70;
	movlw	low(070h)
	movwf	(20)	;volatile
	line	940
;main.c: 940: IOCA = 0B00000010;
	movlw	low(02h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(137)^080h	;volatile
	line	941
;main.c: 941: IOCB = 0B00000100;
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(9)	;volatile
	line	943
	
l2767:	
;main.c: 943: RAIE = 1;
	bsf	(115/8),(115)&7	;volatile
	line	944
	
l2769:	
;main.c: 944: PEIE = 1;
	bsf	(94/8),(94)&7	;volatile
	line	945
	
l2771:	
;main.c: 945: RBIE = 1;
	bsf	(91/8),(91)&7	;volatile
	line	946
	
l2773:	
;main.c: 946: GIE = 0;
	bcf	(95/8),(95)&7	;volatile
	line	948
	
l2775:	
;main.c: 948: PIE1 &= 0X08;
	movlw	low(08h)
	andwf	(14),f	;volatile
	line	949
	
l2777:	
;main.c: 949: PIR1 = 0;
	clrf	(13)	;volatile
	line	950
	
l2779:	
;main.c: 950: INTCON &= 0XC8;
	movlw	low(0C8h)
	andwf	(11),f	;volatile
	line	952
	
l2781:	
;main.c: 952: PORTA;
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w	;volatile
	line	953
	
l2783:	
;main.c: 953: RAIF = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(107/8),(107)&7	;volatile
	line	954
	
l2785:	
;main.c: 954: PORTB;
	movf	(6),w	;volatile
	line	955
	
l2787:	
;main.c: 955: RBIF = 0;
	bcf	(88/8),(88)&7	;volatile
	line	956
# 956 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
clrwdt ;# 
	line	958
# 958 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
sleep ;# 
	line	960
# 960 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
nop ;# 
	line	961
# 961 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
clrwdt ;# 
	line	962
# 962 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
nop ;# 
	line	963
# 963 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
nop ;# 
	line	964
# 964 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
nop ;# 
	line	965
# 965 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
nop ;# 
	line	966
# 966 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
nop ;# 
psect	text16
	line	967
	
l2789:	
;main.c: 967: if(RAIF) RAIF = 0;
	bcf	status, 5	;RP0=0, select bank0
	btfss	(107/8),(107)&7	;volatile
	goto	u2631
	goto	u2630
u2631:
	goto	l857
u2630:
	
l2791:	
	bcf	(107/8),(107)&7	;volatile
	
l857:	
	line	968
;main.c: 968: if(RBIF) RBIF = 0;
	btfss	(88/8),(88)&7	;volatile
	goto	u2641
	goto	u2640
u2641:
	goto	l858
u2640:
	
l2793:	
	bcf	(88/8),(88)&7	;volatile
	
l858:	
	line	969
;main.c: 969: if(TMR2IF) TMR2IF = 0;
	btfss	(105/8),(105)&7	;volatile
	goto	u2651
	goto	u2650
u2651:
	goto	l2797
u2650:
	
l2795:	
	bcf	(105/8),(105)&7	;volatile
	line	970
	
l2797:	
;main.c: 970: IOCA = 0B00000000;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(137)^080h	;volatile
	line	971
;main.c: 971: IOCB = 0B00000000;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(9)	;volatile
	line	972
	
l2799:	
;main.c: 972: Init_System();
	fcall	_Init_System
	line	973
	
l2801:	
;main.c: 973: AD_Init();
	fcall	_AD_Init
	line	974
	
l860:	
	return
	opt stack 0
GLOBAL	__end_of_Sleep_Mode
	__end_of_Sleep_Mode:
	signat	_Sleep_Mode,89
	global	_Init_System

;; *************** function _Init_System *****************
;; Defined at:
;;		line 776 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
psect	text17,local,class=CODE,delta=2,merge=1,group=0
	line	776
global __ptext17
__ptext17:	;psect for function _Init_System
psect	text17
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	776
	global	__size_of_Init_System
	__size_of_Init_System	equ	__end_of_Init_System-_Init_System
	
_Init_System:	
;incstack = 0
	opt	stack 4
; Regs used in _Init_System: [wreg+status,2]
	line	778
	
l2073:	
# 778 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
nop ;# 
	line	779
# 779 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
clrwdt ;# 
psect	text17
	line	780
	
l2075:	
;main.c: 780: OPTION_REG = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(1)	;volatile
	line	781
# 781 "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
clrwdt ;# 
psect	text17
	line	782
	
l2077:	
;main.c: 782: OSCCON = 0X72;
	movlw	low(072h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(20)	;volatile
	line	784
	
l2079:	
;main.c: 784: WPUA = 0B00000000;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(136)^080h	;volatile
	line	785
;main.c: 785: WPDA = 0x02;
	movlw	low(02h)
	movwf	(135)^080h	;volatile
	line	786
;main.c: 786: WPUB = 0B00000100;
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(8)	;volatile
	line	788
;main.c: 788: TRISA = 0x17;
	movlw	low(017h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	789
;main.c: 789: TRISB = 0B00000100;
	movlw	low(04h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	791
	
l2081:	
;main.c: 791: PORTA = 0X00;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(134)^080h	;volatile
	line	792
	
l2083:	
;main.c: 792: PORTB = 0X00;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(6)	;volatile
	line	796
;main.c: 796: PR2 = 249;
	movlw	low(0F9h)
	movwf	(17)	;volatile
	line	797
	
l2085:	
;main.c: 797: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	798
	
l2087:	
;main.c: 798: TMR2IE = 1;
	bsf	(113/8),(113)&7	;volatile
	line	800
;main.c: 800: T2CON = 0B00000100;
	movlw	low(04h)
	movwf	(19)	;volatile
	line	801
;main.c: 801: INTCON = 0XC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	802
	
l839:	
	return
	opt stack 0
GLOBAL	__end_of_Init_System
	__end_of_Init_System:
	signat	_Init_System,89
	global	_AD_Init

;; *************** function _AD_Init *****************
;; Defined at:
;;		line 813 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
psect	text18,local,class=CODE,delta=2,merge=1,group=0
	line	813
global __ptext18
__ptext18:	;psect for function _AD_Init
psect	text18
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	813
	global	__size_of_AD_Init
	__size_of_AD_Init	equ	__end_of_AD_Init-_AD_Init
	
_AD_Init:	
;incstack = 0
	opt	stack 4
; Regs used in _AD_Init: [wreg+status,2]
	line	846
	
l2089:	
;main.c: 846: ADCON0 = 0X41;
	movlw	low(041h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(149)^080h	;volatile
	line	863
	
l2091:	
;main.c: 863: ADCON1 = 0;
	clrf	(150)^080h	;volatile
	line	864
	
l2093:	
;main.c: 864: ANSEL0 = 0X1D;
	movlw	low(01Dh)
	movwf	(147)^080h	;volatile
	line	865
	
l842:	
	return
	opt stack 0
GLOBAL	__end_of_AD_Init
	__end_of_AD_Init:
	signat	_AD_Init,89
	global	_Isr_Timer

;; *************** function _Isr_Timer *****************
;; Defined at:
;;		line 100 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
psect	text19,local,class=CODE,delta=2,merge=1,group=0
	line	100
global __ptext19
__ptext19:	;psect for function _Isr_Timer
psect	text19
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
	movwf	(??_Isr_Timer+0)
	movf	fsr0,w
	movwf	(??_Isr_Timer+1)
	movf	pclath,w
	movwf	(??_Isr_Timer+2)
	ljmp	_Isr_Timer
psect	text19
	line	102
	
i1l2803:	
;main.c: 102: if(TMR2IF)
	bcf	status, 5	;RP0=0, select bank0
	btfss	(105/8),(105)&7	;volatile
	goto	u266_21
	goto	u266_20
u266_21:
	goto	i1l656
u266_20:
	line	104
	
i1l2805:	
;main.c: 103: {
;main.c: 104: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	105
	
i1l2807:	
;main.c: 105: if(++intCount >= 160)
	movlw	low(0A0h)
	incf	(_intCount),f
	subwf	((_intCount)),w
	skipc
	goto	u267_21
	goto	u267_20
u267_21:
	goto	i1l2817
u267_20:
	line	107
	
i1l2809:	
;main.c: 106: {
;main.c: 107: intCount = 0;
	clrf	(_intCount)
	line	108
	
i1l2811:	
;main.c: 108: IntFlag = 1;
	clrf	(_IntFlag)
	incf	(_IntFlag),f
	line	109
	
i1l2813:	
;main.c: 109: if(++count1s >= 100)
	movlw	low(064h)
	incf	(_count1s),f
	subwf	((_count1s)),w
	skipc
	goto	u268_21
	goto	u268_20
u268_21:
	goto	i1l2817
u268_20:
	line	111
	
i1l2815:	
;main.c: 110: {
;main.c: 111: count1s = 0;
	clrf	(_count1s)
	line	114
	
i1l2817:	
;main.c: 112: }
;main.c: 113: }
;main.c: 114: ledShow();
	fcall	_ledShow
	line	115
	
i1l2819:	
;main.c: 115: intCount10++;
	incf	(_intCount10),f
	line	118
	
i1l656:	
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
;;		line 163 in file "C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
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
;;		On exit  : 100/0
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
psect	text20,local,class=CODE,delta=2,merge=1,group=0
	line	163
global __ptext20
__ptext20:	;psect for function _ledShow
psect	text20
	file	"C:\mcuproject\scm\zdt\D500_062B_SOP14\main.c"
	line	163
	global	__size_of_ledShow
	__size_of_ledShow	equ	__end_of_ledShow-_ledShow
	
_ledShow:	
;incstack = 0
	opt	stack 4
; Regs used in _ledShow: [wreg-fsr0h+status,2+status,0]
	line	165
	
i1l2287:	
;main.c: 165: if(++ledCntTime > 30)
	movlw	low(01Fh)
	incf	(_ledCntTime),f
	subwf	((_ledCntTime)),w
	skipc
	goto	u169_21
	goto	u169_20
u169_21:
	goto	i1l686
u169_20:
	line	167
	
i1l2289:	
;main.c: 166: {
;main.c: 167: ledCntTime = 0;
	clrf	(_ledCntTime)
	line	168
	
i1l2291:	
;main.c: 168: if(++ledCnt > 3)
	movlw	low(04h)
	incf	(_ledCnt),f
	subwf	((_ledCnt)),w
	skipc
	goto	u170_21
	goto	u170_20
u170_21:
	goto	i1l2295
u170_20:
	line	170
	
i1l2293:	
;main.c: 169: {
;main.c: 170: ledCnt = 0;
	clrf	(_ledCnt)
	line	172
	
i1l2295:	
;main.c: 171: }
;main.c: 172: PORTA &= 0xDF;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(134)^080h+(5/8),(5)&7	;volatile
	line	173
	
i1l2297:	
;main.c: 173: PORTB &= 0xC7;
	movlw	low(0C7h)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(6),f	;volatile
	line	174
	
i1l2299:	
;main.c: 174: TRISA |= 0x20;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(133)^080h+(5/8),(5)&7	;volatile
	line	175
	
i1l2301:	
;main.c: 175: TRISB |= 0x38;
	movlw	low(038h)
	bcf	status, 5	;RP0=0, select bank0
	iorwf	(5),f	;volatile
	line	176
;main.c: 176: switch(ledCnt)
	goto	i1l2329
	line	179
	
i1l2303:	
;main.c: 179: if(ledStep > 0)
	movf	((_ledStep)),w
	btfsc	status,2
	goto	u171_21
	goto	u171_20
u171_21:
	goto	i1l686
u171_20:
	line	181
	
i1l2305:	
;main.c: 180: {
;main.c: 181: TRISB &= 0xE7;
	movlw	low(0E7h)
	andwf	(5),f	;volatile
	line	182
	
i1l2307:	
;main.c: 182: PORTB |= 0x10;
	bsf	(6)+(4/8),(4)&7	;volatile
	goto	i1l686
	line	186
	
i1l2309:	
;main.c: 186: if(ledStep > 1)
	movlw	low(02h)
	subwf	(_ledStep),w
	skipc
	goto	u172_21
	goto	u172_20
u172_21:
	goto	i1l686
u172_20:
	line	188
	
i1l2311:	
;main.c: 187: {
;main.c: 188: TRISB &= 0xCF;
	movlw	low(0CFh)
	andwf	(5),f	;volatile
	line	189
	
i1l2313:	
;main.c: 189: PORTB |= 0x20;
	bsf	(6)+(5/8),(5)&7	;volatile
	goto	i1l686
	line	193
	
i1l2315:	
;main.c: 193: if(ledStep > 2)
	movlw	low(03h)
	subwf	(_ledStep),w
	skipc
	goto	u173_21
	goto	u173_20
u173_21:
	goto	i1l686
u173_20:
	line	195
	
i1l2317:	
;main.c: 194: {
;main.c: 195: TRISB &= 0xE7;
	movlw	low(0E7h)
	andwf	(5),f	;volatile
	line	196
	
i1l2319:	
;main.c: 196: PORTB |= 0x08;
	bsf	(6)+(3/8),(3)&7	;volatile
	goto	i1l686
	line	200
	
i1l2321:	
;main.c: 200: if(ledStep > 3)
	movlw	low(04h)
	subwf	(_ledStep),w
	skipc
	goto	u174_21
	goto	u174_20
u174_21:
	goto	i1l686
u174_20:
	line	202
	
i1l2323:	
;main.c: 201: {
;main.c: 202: TRISB &= 0xCF;
	movlw	low(0CFh)
	andwf	(5),f	;volatile
	goto	i1l2307
	line	176
	
i1l2329:	
	movf	(_ledCnt),w
	; Switch size 1, requested type "space"
; Number of cases is 4, Range of values is 0 to 3
; switch strategies available:
; Name         Instructions Cycles
; direct_byte           10     6 (fixed)
; simple_byte           13     7 (average)
; jumptable            260     6 (fixed)
;	Chosen strategy is direct_byte

	movwf fsr
	movlw	4
	subwf	fsr,w
skipnc
goto i1l686
movlw high(i1S3391)
movwf pclath
	movlw low(i1S3391)
	addwf fsr,w
	movwf pc
psect	swtext1,local,class=CONST,delta=2
global __pswtext1
__pswtext1:
i1S3391:
	ljmp	i1l2303
	ljmp	i1l2309
	ljmp	i1l2315
	ljmp	i1l2321
psect	text20

	line	212
	
i1l686:	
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
