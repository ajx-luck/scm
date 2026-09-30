#ifndef _HTC_H_
#warning Header file SC8F082.h included directly. Use #include <sc.h> instead.
#endif

#ifndef __SC8F082_H
#define __SC8F082_H


//Register:INDF
#define INDF INDF
volatile    unsigned char   INDF            @   0x00;
#ifndef _LIB_BUILD
asm("INDF EQU 00H");
#endif

//Register:OPTION_REG
#define OPTION_REG OPTION_REG
volatile    unsigned char   OPTION_REG      @   0x01;
#ifndef _LIB_BUILD
asm("OPTION_REG EQU 01H");
#endif

//Register:PCL
#define PCL PCL
volatile    unsigned char   PCL             @   0x02;
#ifndef _LIB_BUILD
asm("PCL EQU 02H");
#endif

//Register:STATUS
#define STATUS STATUS
volatile    unsigned char   STATUS          @   0x03;
#ifndef _LIB_BUILD
asm("STATUS EQU 03H");
#endif

//Register:FSR
#define FSR FSR
volatile    unsigned char   FSR             @   0x04;
#ifndef _LIB_BUILD
asm("FSR EQU 04H");
#endif

//Register:TRISB
#define TRISB TRISB
volatile    unsigned char   TRISB           @   0x05;
#ifndef _LIB_BUILD
asm("TRISB EQU 05H");
#endif

//Register:PORTB
#define PORTB PORTB
volatile    unsigned char   PORTB           @   0x06;
#ifndef _LIB_BUILD
asm("PORTB EQU 06H");
#endif

//Register:WPDB
#define WPDB WPDB
volatile    unsigned char   WPDB            @   0x07;
#ifndef _LIB_BUILD
asm("WPDB EQU 07H");
#endif

//Register:WPUB
#define WPUB WPUB
volatile    unsigned char   WPUB            @   0x08;
#ifndef _LIB_BUILD
asm("WPUB EQU 08H");
#endif

//Register:IOCB
#define IOCB IOCB
volatile    unsigned char   IOCB            @   0x09;
#ifndef _LIB_BUILD
asm("IOCB EQU 09H");
#endif

//Register:PCLATH
#define PCLATH PCLATH
volatile    unsigned char   PCLATH          @   0x0A;
#ifndef _LIB_BUILD
asm("PCLATH EQU 0AH");
#endif

//Register:INTCON
#define INTCON INTCON
volatile    unsigned char   INTCON          @   0x0B;
#ifndef _LIB_BUILD
asm("INTCON EQU 0BH");
#endif

//Register:ODCONB
#define ODCONB ODCONB
volatile    unsigned char   ODCONB          @   0x0C;
#ifndef _LIB_BUILD
asm("ODCONB EQU 0CH");
#endif

//Register:PIR1
#define PIR1 PIR1
volatile    unsigned char   PIR1            @   0x0D;
#ifndef _LIB_BUILD
asm("PIR1 EQU 0DH");
#endif

//Register:PIE1
#define PIE1 PIE1
volatile    unsigned char   PIE1            @   0x0E;
#ifndef _LIB_BUILD
asm("PIE1 EQU 0EH");
#endif

//Register:CMP1CON0
#define CMP1CON0 CMP1CON0
volatile    unsigned char   CMP1CON0        @   0x0F;
#ifndef _LIB_BUILD
asm("CMP1CON0 EQU 0FH");
#endif

//Register:CMP1CON1
#define CMP1CON1 CMP1CON1
volatile    unsigned char   CMP1CON1        @   0x10;
#ifndef _LIB_BUILD
asm("CMP1CON1 EQU 10H");
#endif

//Register:PR2
#define PR2 PR2
volatile    unsigned char   PR2             @   0x11;
#ifndef _LIB_BUILD
asm("PR2 EQU 11H");
#endif

//Register:TMR2
#define TMR2 TMR2
volatile    unsigned char   TMR2            @   0x12;
#ifndef _LIB_BUILD
asm("TMR2 EQU 12H");
#endif

//Register:T2CON
#define T2CON T2CON
volatile    unsigned char   T2CON           @   0x13;
#ifndef _LIB_BUILD
asm("T2CON EQU 13H");
#endif

//Register:OSCCON
#define OSCCON OSCCON
volatile    unsigned char   OSCCON          @   0x14;
#ifndef _LIB_BUILD
asm("OSCCON EQU 14H");
#endif

//Register:PWMCON0
#define PWMCON0 PWMCON0
volatile    unsigned char   PWMCON0         @   0x15;
#ifndef _LIB_BUILD
asm("PWMCON0 EQU 15H");
#endif

//Register:PWMCON1
#define PWMCON1 PWMCON1
volatile    unsigned char   PWMCON1         @   0x16;
#ifndef _LIB_BUILD
asm("PWMCON1 EQU 16H");
#endif

//Register:PWMTL
#define PWMTL PWMTL
volatile    unsigned char   PWMTL           @   0x17;
#ifndef _LIB_BUILD
asm("PWMTL EQU 17H");
#endif

//Register:PWMTH
#define PWMTH PWMTH
volatile    unsigned char   PWMTH           @   0x18;
#ifndef _LIB_BUILD
asm("PWMTH EQU 18H");
#endif

//Register:PWMD0L
#define PWMD0L PWMD0L
volatile    unsigned char   PWMD0L          @   0x19;
#ifndef _LIB_BUILD
asm("PWMD0L EQU 19H");
#endif

//Register:PWMD1L
#define PWMD1L PWMD1L
volatile    unsigned char   PWMD1L          @   0x1A;
#ifndef _LIB_BUILD
asm("PWMD1L EQU 1AH");
#endif

//Register:PWMD4L
#define PWMD4L PWMD4L
volatile    unsigned char   PWMD4L          @   0x1B;
#ifndef _LIB_BUILD
asm("PWMD4L EQU 1BH");
#endif

//Register:PWMT4L
#define PWMT4L PWMT4L
volatile    unsigned char   PWMT4L          @   0x1C;
#ifndef _LIB_BUILD
asm("PWMT4L EQU 1CH");
#endif

//Register:PWMCON2
#define PWMCON2 PWMCON2
volatile    unsigned char   PWMCON2         @   0x1D;
#ifndef _LIB_BUILD
asm("PWMCON2 EQU 1DH");
#endif

//Register:PWMD01H
#define PWMD01H PWMD01H
volatile    unsigned char   PWMD01H         @   0x1E;
#ifndef _LIB_BUILD
asm("PWMD01H EQU 1EH");
#endif

//Register:PWM01DT
#define PWM01DT PWM01DT
volatile    unsigned char   PWM01DT         @   0x1F;
#ifndef _LIB_BUILD
asm("PWM01DT EQU 1FH");
#endif

//Register:TMR0
#define TMR0 TMR0
volatile    unsigned char   TMR0            @   0x81;
#ifndef _LIB_BUILD
asm("TMR0 EQU 81H");
#endif

//Register:TRISA
#define TRISA TRISA
volatile    unsigned char   TRISA           @   0x85;
#ifndef _LIB_BUILD
asm("TRISA EQU 85H");
#endif

//Register:PORTA
#define PORTA PORTA
volatile    unsigned char   PORTA           @   0x86;
#ifndef _LIB_BUILD
asm("PORTA EQU 86H");
#endif

//Register:WPDA
#define WPDA WPDA
volatile    unsigned char   WPDA            @   0x87;
#ifndef _LIB_BUILD
asm("WPDA EQU 87H");
#endif

//Register:WPUA
#define WPUA WPUA
volatile    unsigned char   WPUA            @   0x88;
#ifndef _LIB_BUILD
asm("WPUA EQU 88H");
#endif

//Register:IOCA
#define IOCA IOCA
volatile    unsigned char   IOCA            @   0x89;
#ifndef _LIB_BUILD
asm("IOCA EQU 89H");
#endif

//Register:ODCONA
#define ODCONA ODCONA
volatile    unsigned char   ODCONA          @   0x8C;
#ifndef _LIB_BUILD
asm("ODCONA EQU 8CH");
#endif

//Register:EECON1
#define EECON1 EECON1
volatile    unsigned char   EECON1          @   0x8D;
#ifndef _LIB_BUILD
asm("EECON1 EQU 8DH");
#endif

//Register:EECON2
#define EECON2 EECON2
volatile    unsigned char   EECON2          @   0x8E;
#ifndef _LIB_BUILD
asm("EECON2 EQU 8EH");
#endif

//Register:EEDAT
#define EEDAT EEDAT
volatile    unsigned char   EEDAT           @   0x8F;
#ifndef _LIB_BUILD
asm("EEDAT EQU 8FH");
#endif

//Register:EEDATH
#define EEDATH EEDATH
volatile    unsigned char   EEDATH          @   0x90;
#ifndef _LIB_BUILD
asm("EEDATH EQU 90H");
#endif

//Register:EEADR
#define EEADR EEADR
volatile    unsigned char   EEADR           @   0x91;
#ifndef _LIB_BUILD
asm("EEADR EQU 91H");
#endif

//Register:EEADRH
#define EEADRH EEADRH
volatile    unsigned char   EEADRH          @   0x92;
#ifndef _LIB_BUILD
asm("EEADRH EQU 92H");
#endif

//Register:ANSEL0
#define ANSEL0 ANSEL0
volatile    unsigned char   ANSEL0          @   0x93;
#ifndef _LIB_BUILD
asm("ANSEL0 EQU 93H");
#endif

//Register:ANSEL1
#define ANSEL1 ANSEL1
volatile    unsigned char   ANSEL1          @   0x94;
#ifndef _LIB_BUILD
asm("ANSEL1 EQU 94H");
#endif

//Register:ADCON0
#define ADCON0 ADCON0
volatile    unsigned char   ADCON0          @   0x95;
#ifndef _LIB_BUILD
asm("ADCON0 EQU 95H");
#endif

//Register:ADCON1
#define ADCON1 ADCON1
volatile    unsigned char   ADCON1          @   0x96;
#ifndef _LIB_BUILD
asm("ADCON1 EQU 96H");
#endif

//Register:ADRESL
#define ADRESL ADRESL
volatile    unsigned char   ADRESL          @   0x98;
#ifndef _LIB_BUILD
asm("ADRESL EQU 98H");
#endif

//Register:ADRESH
#define ADRESH ADRESH
volatile    unsigned char   ADRESH          @   0x99;
#ifndef _LIB_BUILD
asm("ADRESH EQU 99H");
#endif

//Register:CMP2CON0
#define CMP2CON0 CMP2CON0
volatile    unsigned char   CMP2CON0        @   0x9A;
#ifndef _LIB_BUILD
asm("CMP2CON0 EQU 9AH");
#endif

//Register:PWMD2L
#define PWMD2L PWMD2L
volatile    unsigned char   PWMD2L          @   0x9B;
#ifndef _LIB_BUILD
asm("PWMD2L EQU 9BH");
#endif

//Register:PWMD3L
#define PWMD3L PWMD3L
volatile    unsigned char   PWMD3L          @   0x9C;
#ifndef _LIB_BUILD
asm("PWMD3L EQU 9CH");
#endif

//Register:PWM23DT
#define PWM23DT PWM23DT
volatile    unsigned char   PWM23DT         @   0x9D;
#ifndef _LIB_BUILD
asm("PWM23DT EQU 9DH");
#endif

//Register:PWMD23H
#define PWMD23H PWMD23H
volatile    unsigned char   PWMD23H         @   0x9E;
#ifndef _LIB_BUILD
asm("PWMD23H EQU 9EH");
#endif

//Register:CMP2CON1
#define CMP2CON1 CMP2CON1
volatile    unsigned char   CMP2CON1        @   0x9F;
#ifndef _LIB_BUILD
asm("CMP2CON1 EQU 9FH");
#endif

//Register:TESTC
#define TESTC TESTC
volatile    unsigned char   TESTC        @   0x105;
#ifndef _LIB_BUILD
asm("TESTC EQU 105H");
#endif

//Register:TMR1L
#define TMR1L TMR1L
volatile    unsigned char   TMR1L           @   0x10C;
#ifndef _LIB_BUILD
asm("TMR1L EQU 10CH");
#endif

//Register:TMR1H
#define TMR1H TMR1H
volatile    unsigned char   TMR1H           @   0x10D;
#ifndef _LIB_BUILD
asm("TMR1H EQU 10DH");
#endif

//Register:T1CON
#define T1CON T1CON
volatile    unsigned char   T1CON           @   0x10E;
#ifndef _LIB_BUILD
asm("T1CON EQU 10EH");
#endif

//Register:PIR2
#define PIR2 PIR2
volatile    unsigned char   PIR2            @   0x10F;
#ifndef _LIB_BUILD
asm("PIR2 EQU 10FH");
#endif

//Register:PIE2
#define PIE2 PIE2
volatile    unsigned char   PIE2            @   0x110;
#ifndef _LIB_BUILD
asm("PIE2 EQU 110H");
#endif

//Register:KEYCON0
#define KEYCON0 KEYCON0
volatile    unsigned char   KEYCON0         @   0x111;
#ifndef _LIB_BUILD
asm("KEYCON0 EQU 111H");
#endif

//Register:KEYCON1
#define KEYCON1 KEYCON1
volatile    unsigned char   KEYCON1         @   0x112;
#ifndef _LIB_BUILD
asm("KEYCON1 EQU 112H");
#endif

//Register:KEYCON2
#define KEYCON2 KEYCON2
volatile    unsigned char   KEYCON2         @   0x113;
#ifndef _LIB_BUILD
asm("KEYCON2 EQU 113H");
#endif

//Register:KEYDATAL
#define KEYDATAL KEYDATAL
volatile    unsigned char   KEYDATAL        @   0x116;
#ifndef _LIB_BUILD
asm("KEYDATAL EQU 116H");
#endif

//Register:KEYDATAH
#define KEYDATAH KEYDATAH
volatile    unsigned char   KEYDATAH        @   0x117;
#ifndef _LIB_BUILD
asm("KEYDATAH EQU 117H");
#endif

//Register:TXSTA
#define TXSTA TXSTA
volatile    unsigned char   TXSTA           @   0x118;
#ifndef _LIB_BUILD
asm("TXSTA EQU 118H");
#endif

//Register:RCSTA
#define RCSTA RCSTA
volatile    unsigned char   RCSTA           @   0x119;
#ifndef _LIB_BUILD
asm("RCSTA EQU 119H");
#endif

//Register:SPBRG
#define SPBRG SPBRG
volatile    unsigned char   SPBRG           @   0x11A;
#ifndef _LIB_BUILD
asm("SPBRG EQU 11AH");
#endif

//Register:TXREG
#define TXREG TXREG
volatile    unsigned char   TXREG           @   0x11B;
#ifndef _LIB_BUILD
asm("TXREG EQU 11BH");
#endif

//Register:RCREG
#define RCREG RCREG
volatile    unsigned char   RCREG           @   0x11C;
#ifndef _LIB_BUILD
asm("RCREG EQU 11CH");
#endif

/* Definitions for OPTION_REG  register */
volatile           bit       T0LSE_EN        @ ((unsigned)&OPTION_REG*8)+7;
volatile           bit       INTEDG          @ ((unsigned)&OPTION_REG*8)+6;
volatile           bit       T0CS            @ ((unsigned)&OPTION_REG*8)+5;
volatile           bit       T0SE            @ ((unsigned)&OPTION_REG*8)+4;
volatile           bit       PSA             @ ((unsigned)&OPTION_REG*8)+3;
volatile           bit       PS2             @ ((unsigned)&OPTION_REG*8)+2;
volatile           bit       PS1             @ ((unsigned)&OPTION_REG*8)+1;
volatile           bit       PS0             @ ((unsigned)&OPTION_REG*8)+0;

/* Definitions for STATUS  register */
volatile           bit       IRP             @ ((unsigned)&STATUS*8)+7;
volatile           bit       RP1             @ ((unsigned)&STATUS*8)+6;
volatile           bit       RP0             @ ((unsigned)&STATUS*8)+5;
volatile           bit       TO              @ ((unsigned)&STATUS*8)+4;
volatile           bit       PD              @ ((unsigned)&STATUS*8)+3;
volatile           bit       Z               @ ((unsigned)&STATUS*8)+2;
volatile           bit       DC              @ ((unsigned)&STATUS*8)+1;
volatile           bit       C               @ ((unsigned)&STATUS*8)+0;

/* Definitions for TRISB  register */
volatile           bit       TRISB7          @ ((unsigned)&TRISB*8)+7;
volatile           bit       TRISB6          @ ((unsigned)&TRISB*8)+6;
volatile           bit       TRISB5          @ ((unsigned)&TRISB*8)+5;
volatile           bit       TRISB4          @ ((unsigned)&TRISB*8)+4;
volatile           bit       TRISB3          @ ((unsigned)&TRISB*8)+3;
volatile           bit       TRISB2          @ ((unsigned)&TRISB*8)+2;
volatile           bit       TRISB1          @ ((unsigned)&TRISB*8)+1;
volatile           bit       TRISB0          @ ((unsigned)&TRISB*8)+0;

/* Definitions for PORTB  register */
volatile           bit       RB7             @ ((unsigned)&PORTB*8)+7;
volatile           bit       RB6             @ ((unsigned)&PORTB*8)+6;
volatile           bit       RB5             @ ((unsigned)&PORTB*8)+5;
volatile           bit       RB4             @ ((unsigned)&PORTB*8)+4;
volatile           bit       RB3             @ ((unsigned)&PORTB*8)+3;
volatile           bit       RB2             @ ((unsigned)&PORTB*8)+2;
volatile           bit       RB1             @ ((unsigned)&PORTB*8)+1;
volatile           bit       RB0             @ ((unsigned)&PORTB*8)+0;

/* Definitions for WPDB  register */
volatile           bit       WPDB7           @ ((unsigned)&WPDB*8)+7;
volatile           bit       WPDB6           @ ((unsigned)&WPDB*8)+6;
volatile           bit       WPDB5           @ ((unsigned)&WPDB*8)+5;
volatile           bit       WPDB4           @ ((unsigned)&WPDB*8)+4;
volatile           bit       WPDB3           @ ((unsigned)&WPDB*8)+3;
volatile           bit       WPDB2           @ ((unsigned)&WPDB*8)+2;
volatile           bit       WPDB1           @ ((unsigned)&WPDB*8)+1;
volatile           bit       WPDB0           @ ((unsigned)&WPDB*8)+0;

/* Definitions for WPUB  register */
volatile           bit       WPUB7           @ ((unsigned)&WPUB*8)+7;
volatile           bit       WPUB6           @ ((unsigned)&WPUB*8)+6;
volatile           bit       WPUB5           @ ((unsigned)&WPUB*8)+5;
volatile           bit       WPUB4           @ ((unsigned)&WPUB*8)+4;
volatile           bit       WPUB3           @ ((unsigned)&WPUB*8)+3;
volatile           bit       WPUB2           @ ((unsigned)&WPUB*8)+2;
volatile           bit       WPUB1           @ ((unsigned)&WPUB*8)+1;
volatile           bit       WPUB0           @ ((unsigned)&WPUB*8)+0;

/* Definitions for IOCB  register */
volatile           bit       IOCB7           @ ((unsigned)&IOCB*8)+7;
volatile           bit       IOCB6           @ ((unsigned)&IOCB*8)+6;
volatile           bit       IOCB5           @ ((unsigned)&IOCB*8)+5;
volatile           bit       IOCB4           @ ((unsigned)&IOCB*8)+4;
volatile           bit       IOCB3           @ ((unsigned)&IOCB*8)+3;
volatile           bit       IOCB2           @ ((unsigned)&IOCB*8)+2;
volatile           bit       IOCB1           @ ((unsigned)&IOCB*8)+1;
volatile           bit       IOCB0           @ ((unsigned)&IOCB*8)+0;

/* Definitions for INTCON  register */
volatile           bit       GIE             @ ((unsigned)&INTCON*8)+7;
volatile           bit       PEIE            @ ((unsigned)&INTCON*8)+6;
volatile           bit       T0IE            @ ((unsigned)&INTCON*8)+5;
volatile           bit       INTE            @ ((unsigned)&INTCON*8)+4;
volatile           bit       RBIE            @ ((unsigned)&INTCON*8)+3;
volatile           bit       T0IF            @ ((unsigned)&INTCON*8)+2;
volatile           bit       INTF            @ ((unsigned)&INTCON*8)+1;
volatile           bit       RBIF            @ ((unsigned)&INTCON*8)+0;

/* Definitions for ODCONB  register */
volatile           bit       ODCONB7         @ ((unsigned)&ODCONB*8)+7;
volatile           bit       ODCONB6         @ ((unsigned)&ODCONB*8)+6;
volatile           bit       ODCONB5         @ ((unsigned)&ODCONB*8)+5;
volatile           bit       ODCONB4         @ ((unsigned)&ODCONB*8)+4;
volatile           bit       ODCONB3         @ ((unsigned)&ODCONB*8)+3;
volatile           bit       ODCONB2         @ ((unsigned)&ODCONB*8)+2;
volatile           bit       ODCONB1         @ ((unsigned)&ODCONB*8)+1;
volatile           bit       ODCONB0         @ ((unsigned)&ODCONB*8)+0;

/* Definitions for PIR1  register */
volatile           bit       RCIF            @ ((unsigned)&PIR1*8)+7;
volatile           bit       TXIF            @ ((unsigned)&PIR1*8)+6;
volatile           bit       CMP1IF          @ ((unsigned)&PIR1*8)+5;
volatile           bit       PWMIF           @ ((unsigned)&PIR1*8)+4;
volatile           bit       RAIF            @ ((unsigned)&PIR1*8)+3;
volatile           bit       TMR1IF          @ ((unsigned)&PIR1*8)+2;
volatile           bit       TMR2IF          @ ((unsigned)&PIR1*8)+1;
volatile           bit       ADIF            @ ((unsigned)&PIR1*8)+0;

/* Definitions for PIE1  register */
volatile           bit       RCIE            @ ((unsigned)&PIE1*8)+7;
volatile           bit       TXIE            @ ((unsigned)&PIE1*8)+6;
volatile           bit       CMP1IE          @ ((unsigned)&PIE1*8)+5;
volatile           bit       PWMIE           @ ((unsigned)&PIE1*8)+4;
volatile           bit       RAIE            @ ((unsigned)&PIE1*8)+3;
volatile           bit       TMR1IE          @ ((unsigned)&PIE1*8)+2;
volatile           bit       TMR2IE          @ ((unsigned)&PIE1*8)+1;
volatile           bit       ADIE            @ ((unsigned)&PIE1*8)+0;

/* Definitions for CMP1CON0  register */
volatile           bit       CMP1EN          @ ((unsigned)&CMP1CON0*8)+7;
volatile           bit       CMP1PS          @ ((unsigned)&CMP1CON0*8)+6;
volatile           bit       CMP1NS2         @ ((unsigned)&CMP1CON0*8)+5;
volatile           bit       CMP1NS1         @ ((unsigned)&CMP1CON0*8)+4;
volatile           bit       CMP1NS0         @ ((unsigned)&CMP1CON0*8)+3;
volatile           bit       CMP1NV          @ ((unsigned)&CMP1CON0*8)+2;
volatile           bit       CMP1OUT         @ ((unsigned)&CMP1CON0*8)+1;
volatile           bit       CMP1OEN         @ ((unsigned)&CMP1CON0*8)+0;

/* Definitions for CMP1CON1  register */
volatile           bit       CMP1IM          @ ((unsigned)&CMP1CON1*8)+7;
volatile           bit       AN1_EN          @ ((unsigned)&CMP1CON1*8)+6;
volatile           bit       RBIAS1_H        @ ((unsigned)&CMP1CON1*8)+5;
volatile           bit       RBIAS1_L        @ ((unsigned)&CMP1CON1*8)+4;
volatile           bit       LVDS13          @ ((unsigned)&CMP1CON1*8)+3;
volatile           bit       LVDS12          @ ((unsigned)&CMP1CON1*8)+2;
volatile           bit       LVDS11          @ ((unsigned)&CMP1CON1*8)+1;
volatile           bit       LVDS10          @ ((unsigned)&CMP1CON1*8)+0;

/* Definitions for T2CON  register */
volatile           bit       CLK_SEL         @ ((unsigned)&T2CON*8)+7;
volatile           bit       TOUTPS3         @ ((unsigned)&T2CON*8)+6;
volatile           bit       TOUTPS2         @ ((unsigned)&T2CON*8)+5;
volatile           bit       TOUTPS1         @ ((unsigned)&T2CON*8)+4;
volatile           bit       TOUTPS0         @ ((unsigned)&T2CON*8)+3;
volatile           bit       TMR2ON          @ ((unsigned)&T2CON*8)+2;
volatile           bit       T2CKPS1         @ ((unsigned)&T2CON*8)+1;
volatile           bit       T2CKPS0         @ ((unsigned)&T2CON*8)+0;

/* Definitions for OSCCON  register */
volatile           bit       IRCF2           @ ((unsigned)&OSCCON*8)+6;
volatile           bit       IRCF1           @ ((unsigned)&OSCCON*8)+5;
volatile           bit       IRCF0           @ ((unsigned)&OSCCON*8)+4;
volatile           bit       SWDTEN          @ ((unsigned)&OSCCON*8)+1;

/* Definitions for PWMCON0  register */
volatile           bit       CLKDIV2         @ ((unsigned)&PWMCON0*8)+7;
volatile           bit       CLKDIV1         @ ((unsigned)&PWMCON0*8)+6;
volatile           bit       CLKDIV0         @ ((unsigned)&PWMCON0*8)+5;
volatile           bit       PWM4EN          @ ((unsigned)&PWMCON0*8)+4;
volatile           bit       PWM3EN          @ ((unsigned)&PWMCON0*8)+3;
volatile           bit       PWM2EN          @ ((unsigned)&PWMCON0*8)+2;
volatile           bit       PWM1EN          @ ((unsigned)&PWMCON0*8)+1;
volatile           bit       PWM0EN          @ ((unsigned)&PWMCON0*8)+0;

/* Definitions for PWMCON1  register */
volatile           bit       PWMIO_SEL1      @ ((unsigned)&PWMCON1*8)+7;
volatile           bit       PWMIO_SEL0      @ ((unsigned)&PWMCON1*8)+6;
volatile           bit       PWM2DTEN        @ ((unsigned)&PWMCON1*8)+5;
volatile           bit       PWM0DTEN        @ ((unsigned)&PWMCON1*8)+4;
volatile           bit       DT_DIV1         @ ((unsigned)&PWMCON1*8)+1;
volatile           bit       DT_DIV0         @ ((unsigned)&PWMCON1*8)+0;

/* Definitions for PWMTH  register */
volatile           bit       PWM4D9          @ ((unsigned)&PWMTH*8)+5;
volatile           bit       PWM4D8          @ ((unsigned)&PWMTH*8)+4;
volatile           bit       PWM4T9          @ ((unsigned)&PWMTH*8)+3;
volatile           bit       PWM4T8          @ ((unsigned)&PWMTH*8)+2;
volatile           bit       PWMT9           @ ((unsigned)&PWMTH*8)+1;
volatile           bit       PWMT8           @ ((unsigned)&PWMTH*8)+0;

/* Definitions for PWMCON2  register */
volatile           bit       PWM4DIR         @ ((unsigned)&PWMCON2*8)+4;
volatile           bit       PWM3DIR         @ ((unsigned)&PWMCON2*8)+3;
volatile           bit       PWM2DIR         @ ((unsigned)&PWMCON2*8)+2;
volatile           bit       PWM1DIR         @ ((unsigned)&PWMCON2*8)+1;
volatile           bit       PWM0DIR         @ ((unsigned)&PWMCON2*8)+0;

/* Definitions for PWMD01H  register */
volatile           bit       PWMD19          @ ((unsigned)&PWMD01H*8)+5;
volatile           bit       PWMD18          @ ((unsigned)&PWMD01H*8)+4;
volatile           bit       PWMD09          @ ((unsigned)&PWMD01H*8)+1;
volatile           bit       PWMD08          @ ((unsigned)&PWMD01H*8)+0;

/* Definitions for PWM01DT  register */
volatile           bit       PWM01DT5        @ ((unsigned)&PWM01DT*8)+5;
volatile           bit       PWM01DT4        @ ((unsigned)&PWM01DT*8)+4;
volatile           bit       PWM01DT3        @ ((unsigned)&PWM01DT*8)+3;
volatile           bit       PWM01DT2        @ ((unsigned)&PWM01DT*8)+2;
volatile           bit       PWM01DT1        @ ((unsigned)&PWM01DT*8)+1;
volatile           bit       PWM01DT0        @ ((unsigned)&PWM01DT*8)+0;

/* Definitions for TRISA  register */
volatile           bit       TRISA5          @ ((unsigned)&TRISA*8)+5;
volatile           bit       TRISA4          @ ((unsigned)&TRISA*8)+4;
volatile           bit       TRISA3          @ ((unsigned)&TRISA*8)+3;
volatile           bit       TRISA2          @ ((unsigned)&TRISA*8)+2;
volatile           bit       TRISA1          @ ((unsigned)&TRISA*8)+1;
volatile           bit       TRISA0          @ ((unsigned)&TRISA*8)+0;

/* Definitions for PORTA  register */
volatile           bit       RA5             @ ((unsigned)&PORTA*8)+5;
volatile           bit       RA4             @ ((unsigned)&PORTA*8)+4;
volatile           bit       RA3             @ ((unsigned)&PORTA*8)+3;
volatile           bit       RA2             @ ((unsigned)&PORTA*8)+2;
volatile           bit       RA1             @ ((unsigned)&PORTA*8)+1;
volatile           bit       RA0             @ ((unsigned)&PORTA*8)+0;

/* Definitions for WPDA  register */
volatile           bit       WPDA5           @ ((unsigned)&WPDA*8)+5;
volatile           bit       WPDA4           @ ((unsigned)&WPDA*8)+4;
volatile           bit       WPDA3           @ ((unsigned)&WPDA*8)+3;
volatile           bit       WPDA2           @ ((unsigned)&WPDA*8)+2;
volatile           bit       WPDA1           @ ((unsigned)&WPDA*8)+1;
volatile           bit       WPDA0           @ ((unsigned)&WPDA*8)+0;

/* Definitions for WPUA  register */
volatile           bit       WPUA5           @ ((unsigned)&WPUA*8)+5;
volatile           bit       WPUA4           @ ((unsigned)&WPUA*8)+4;
volatile           bit       WPUA3           @ ((unsigned)&WPUA*8)+3;
volatile           bit       WPUA2           @ ((unsigned)&WPUA*8)+2;
volatile           bit       WPUA1           @ ((unsigned)&WPUA*8)+1;
volatile           bit       WPUA0           @ ((unsigned)&WPUA*8)+0;

/* Definitions for IOCA  register */
volatile           bit       IOCA5           @ ((unsigned)&IOCA*8)+5;
volatile           bit       IOCA4           @ ((unsigned)&IOCA*8)+4;
volatile           bit       IOCA3           @ ((unsigned)&IOCA*8)+3;
volatile           bit       IOCA2           @ ((unsigned)&IOCA*8)+2;
volatile           bit       IOCA1           @ ((unsigned)&IOCA*8)+1;
volatile           bit       IOCA0           @ ((unsigned)&IOCA*8)+0;

/* Definitions for ODCONA  register */
volatile           bit       ODCONA5         @ ((unsigned)&ODCONA*8)+5;
volatile           bit       ODCONA4         @ ((unsigned)&ODCONA*8)+4;
volatile           bit       ODCONA3         @ ((unsigned)&ODCONA*8)+3;
volatile           bit       ODCONA2         @ ((unsigned)&ODCONA*8)+2;
volatile           bit       ODCONA1         @ ((unsigned)&ODCONA*8)+1;
volatile           bit       ODCONA0         @ ((unsigned)&ODCONA*8)+0;

/* Definitions for EECON1  register */
volatile           bit       EEPGD           @ ((unsigned)&EECON1*8)+7;
volatile           bit       WRERR           @ ((unsigned)&EECON1*8)+3;
volatile           bit       WREN            @ ((unsigned)&EECON1*8)+2;
volatile           bit       WR              @ ((unsigned)&EECON1*8)+1;
volatile           bit       RD              @ ((unsigned)&EECON1*8)+0;

/* Definitions for EEDAT  register */
volatile           bit       EEDAT7          @ ((unsigned)&EEDAT*8)+7;
volatile           bit       EEDAT6          @ ((unsigned)&EEDAT*8)+6;
volatile           bit       EEDAT5          @ ((unsigned)&EEDAT*8)+5;
volatile           bit       EEDAT4          @ ((unsigned)&EEDAT*8)+4;
volatile           bit       EEDAT3          @ ((unsigned)&EEDAT*8)+3;
volatile           bit       EEDAT2          @ ((unsigned)&EEDAT*8)+2;
volatile           bit       EEDAT1          @ ((unsigned)&EEDAT*8)+1;
volatile           bit       EEDAT0          @ ((unsigned)&EEDAT*8)+0;

/* Definitions for EEDATH  register */
volatile           bit       EEDATH7         @ ((unsigned)&EEDATH*8)+7;
volatile           bit       EEDATH6         @ ((unsigned)&EEDATH*8)+6;
volatile           bit       EEDATH5         @ ((unsigned)&EEDATH*8)+5;
volatile           bit       EEDATH4         @ ((unsigned)&EEDATH*8)+4;
volatile           bit       EEDATH3         @ ((unsigned)&EEDATH*8)+3;
volatile           bit       EEDATH2         @ ((unsigned)&EEDATH*8)+2;
volatile           bit       EEDATH1         @ ((unsigned)&EEDATH*8)+1;
volatile           bit       EEDATH0         @ ((unsigned)&EEDATH*8)+0;

/* Definitions for EEADR  register */
volatile           bit       EEADR7          @ ((unsigned)&EEADR*8)+7;
volatile           bit       EEADR6          @ ((unsigned)&EEADR*8)+6;
volatile           bit       EEADR5          @ ((unsigned)&EEADR*8)+5;
volatile           bit       EEADR4          @ ((unsigned)&EEADR*8)+4;
volatile           bit       EEADR3          @ ((unsigned)&EEADR*8)+3;
volatile           bit       EEADR2          @ ((unsigned)&EEADR*8)+2;
volatile           bit       EEADR1          @ ((unsigned)&EEADR*8)+1;
volatile           bit       EEADR0          @ ((unsigned)&EEADR*8)+0;

/* Definitions for EEADRH  register */
volatile           bit       EEADRH2         @ ((unsigned)&EEADRH*8)+2;
volatile           bit       EEADRH1         @ ((unsigned)&EEADRH*8)+1;
volatile           bit       EEADRH0         @ ((unsigned)&EEADRH*8)+0;

/* Definitions for ANSEL0  register */
volatile           bit       ANS5            @ ((unsigned)&ANSEL0*8)+5;
volatile           bit       ANS4            @ ((unsigned)&ANSEL0*8)+4;
volatile           bit       ANS3            @ ((unsigned)&ANSEL0*8)+3;
volatile           bit       ANS2            @ ((unsigned)&ANSEL0*8)+2;
volatile           bit       ANS1            @ ((unsigned)&ANSEL0*8)+1;
volatile           bit       ANS0            @ ((unsigned)&ANSEL0*8)+0;

/* Definitions for ANSEL1  register */
volatile           bit       ANS15           @ ((unsigned)&ANSEL1*8)+7;
volatile           bit       ANS14           @ ((unsigned)&ANSEL1*8)+6;
volatile           bit       ANS13           @ ((unsigned)&ANSEL1*8)+5;
volatile           bit       ANS12           @ ((unsigned)&ANSEL1*8)+4;
volatile           bit       ANS11           @ ((unsigned)&ANSEL1*8)+3;
volatile           bit       ANS10           @ ((unsigned)&ANSEL1*8)+2;
volatile           bit       ANS9            @ ((unsigned)&ANSEL1*8)+1;
volatile           bit       ANS8            @ ((unsigned)&ANSEL1*8)+0;

/* Definitions for ADCON0  register */
volatile           bit       ADCS1           @ ((unsigned)&ADCON0*8)+7;
volatile           bit       ADCS0           @ ((unsigned)&ADCON0*8)+6;
volatile           bit       CHS3            @ ((unsigned)&ADCON0*8)+5;
volatile           bit       CHS2            @ ((unsigned)&ADCON0*8)+4;
volatile           bit       CHS1            @ ((unsigned)&ADCON0*8)+3;
volatile           bit       CHS0            @ ((unsigned)&ADCON0*8)+2;
volatile           bit       GODONE          @ ((unsigned)&ADCON0*8)+1;
volatile           bit       ADON            @ ((unsigned)&ADCON0*8)+0;

/* Definitions for ADCON1  register */
volatile           bit       ADFM            @ ((unsigned)&ADCON1*8)+7;
volatile           bit       CHS4            @ ((unsigned)&ADCON1*8)+6;
volatile           bit       LDO_EN          @ ((unsigned)&ADCON1*8)+2;
volatile           bit       LDO_SEL1        @ ((unsigned)&ADCON1*8)+1;
volatile           bit       LDO_SEL0        @ ((unsigned)&ADCON1*8)+0;

/* Definitions for CMP2CON0  register */
volatile           bit       CMP2EN          @ ((unsigned)&CMP2CON0*8)+7;
volatile           bit       CMP2PS          @ ((unsigned)&CMP2CON0*8)+6;
volatile           bit       CMP2NS2         @ ((unsigned)&CMP2CON0*8)+5;
volatile           bit       CMP2NS1         @ ((unsigned)&CMP2CON0*8)+4;
volatile           bit       CMP2NS0         @ ((unsigned)&CMP2CON0*8)+3;
volatile           bit       CMP2NV          @ ((unsigned)&CMP2CON0*8)+2;
volatile           bit       CMP2OUT         @ ((unsigned)&CMP2CON0*8)+1;
volatile           bit       CMP2OEN         @ ((unsigned)&CMP2CON0*8)+0;

/* Definitions for PWMD23H  register */
volatile           bit       PWMD39          @ ((unsigned)&PWMD23H*8)+5;
volatile           bit       PWMD38          @ ((unsigned)&PWMD23H*8)+4;
volatile           bit       PWMD29          @ ((unsigned)&PWMD23H*8)+1;
volatile           bit       PWMD28          @ ((unsigned)&PWMD23H*8)+0;

/* Definitions for CMP2CON1  register */
volatile           bit       CMP2IM          @ ((unsigned)&CMP2CON1*8)+7;
volatile           bit       AN2_EN          @ ((unsigned)&CMP2CON1*8)+6;
volatile           bit       RBIAS2_H        @ ((unsigned)&CMP2CON1*8)+5;
volatile           bit       RBIAS2_L        @ ((unsigned)&CMP2CON1*8)+4;
volatile           bit       LVDS23          @ ((unsigned)&CMP2CON1*8)+3;
volatile           bit       LVDS22          @ ((unsigned)&CMP2CON1*8)+2;
volatile           bit       LVDS21          @ ((unsigned)&CMP2CON1*8)+1;
volatile           bit       LVDS20          @ ((unsigned)&CMP2CON1*8)+0;

/* Definitions for T1CON  register */
volatile           bit       T1GINV          @ ((unsigned)&T1CON*8)+7;
volatile           bit       TMR1GE          @ ((unsigned)&T1CON*8)+6;
volatile           bit       T1CKPS1         @ ((unsigned)&T1CON*8)+5;
volatile           bit       T1CKPS0         @ ((unsigned)&T1CON*8)+4;
volatile           bit       T1OSCEN         @ ((unsigned)&T1CON*8)+3;
volatile           bit       T1SYNC          @ ((unsigned)&T1CON*8)+2;
volatile           bit       TMR1CS          @ ((unsigned)&T1CON*8)+1;
volatile           bit       TMR1ON          @ ((unsigned)&T1CON*8)+0;

/* Definitions for PIR2  register */
volatile           bit       TKIF            @ ((unsigned)&PIR2*8)+6;
volatile           bit       CMP2IF          @ ((unsigned)&PIR2*8)+5;

/* Definitions for PIE2  register */
volatile           bit       TKIE            @ ((unsigned)&PIE2*8)+6;
volatile           bit       CMP2IE          @ ((unsigned)&PIE2*8)+5;

/* Definitions for KEYCON0  register */
volatile           bit       KDONE           @ ((unsigned)&KEYCON0*8)+7;
volatile           bit       KTOUT           @ ((unsigned)&KEYCON0*8)+2;
volatile           bit       KCAP            @ ((unsigned)&KEYCON0*8)+1;
volatile           bit       KEN             @ ((unsigned)&KEYCON0*8)+0;

/* Definitions for KEYCON1  register */
volatile           bit       KVREF1          @ ((unsigned)&KEYCON1*8)+7;
volatile           bit       KVREF0          @ ((unsigned)&KEYCON1*8)+6;
volatile           bit       KCLK1           @ ((unsigned)&KEYCON1*8)+5;
volatile           bit       KCLK0           @ ((unsigned)&KEYCON1*8)+4;
volatile           bit       KCHS3           @ ((unsigned)&KEYCON1*8)+3;
volatile           bit       KCHS2           @ ((unsigned)&KEYCON1*8)+2;
volatile           bit       KCHS1           @ ((unsigned)&KEYCON1*8)+1;
volatile           bit       KCHS0           @ ((unsigned)&KEYCON1*8)+0;

/* Definitions for KEYCON2  register */
volatile           bit       CAP_LVBO2       @ ((unsigned)&KEYCON2*8)+7;
volatile           bit       CAP_LVBO1       @ ((unsigned)&KEYCON2*8)+6;
volatile           bit       CAP_LVBO0       @ ((unsigned)&KEYCON2*8)+5;
volatile           bit       TP_EN           @ ((unsigned)&KEYCON2*8)+4;
volatile           bit       TKLDOEN         @ ((unsigned)&KEYCON2*8)+3;
volatile           bit       TKLDO_SEL       @ ((unsigned)&KEYCON2*8)+1;
volatile           bit       TKEN            @ ((unsigned)&KEYCON2*8)+0;

/* Definitions for TXSTA  register */
volatile           bit       CSRC            @ ((unsigned)&TXSTA*8)+7;
volatile           bit       TX9EN           @ ((unsigned)&TXSTA*8)+6;
volatile           bit       TXEN            @ ((unsigned)&TXSTA*8)+5;
volatile           bit       SYNC            @ ((unsigned)&TXSTA*8)+4;
volatile           bit       SCKP            @ ((unsigned)&TXSTA*8)+3;
volatile           bit       TRMT            @ ((unsigned)&TXSTA*8)+1;
volatile           bit       TX9D            @ ((unsigned)&TXSTA*8)+0;

/* Definitions for RCSTA  register */
volatile           bit       SPEN            @ ((unsigned)&RCSTA*8)+7;
volatile           bit       RX9EN           @ ((unsigned)&RCSTA*8)+6;
volatile           bit       SREN            @ ((unsigned)&RCSTA*8)+5;
volatile           bit       CREN            @ ((unsigned)&RCSTA*8)+4;
volatile           bit       RCIDL           @ ((unsigned)&RCSTA*8)+3;
volatile           bit       FERR            @ ((unsigned)&RCSTA*8)+2;
volatile           bit       OERR            @ ((unsigned)&RCSTA*8)+1;
volatile           bit       RX9D            @ ((unsigned)&RCSTA*8)+0;

#endif
