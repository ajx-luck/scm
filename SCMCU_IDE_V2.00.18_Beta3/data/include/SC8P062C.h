#ifndef _HTC_H_
#warning Header file SC8P062C.h included directly. Use #include <sc.h> instead.
#endif

#ifndef __SC8P062C_H
#define __SC8P062C_H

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

//Register:CMPCON0
#define CMPCON0 CMPCON0
volatile    unsigned char   CMPCON0         @   0x0F;
#ifndef _LIB_BUILD
asm("CMPCON0 EQU 0FH");
#endif

//Register:CMPCON1
#define CMPCON1 CMPCON1
volatile    unsigned char   CMPCON1         @   0x10;
#ifndef _LIB_BUILD
asm("CMPCON1 EQU 10H");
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

/* Definitions for OPTION_REG  register */
extern volatile    bit       T0LSE_EN        @ ((unsigned)&OPTION_REG*8)+7;
extern volatile    bit       INTEDG          @ ((unsigned)&OPTION_REG*8)+6;
extern volatile    bit       T0CS            @ ((unsigned)&OPTION_REG*8)+5;
extern volatile    bit       T0SE            @ ((unsigned)&OPTION_REG*8)+4;
extern volatile    bit       PSA             @ ((unsigned)&OPTION_REG*8)+3;
extern volatile    bit       PS2             @ ((unsigned)&OPTION_REG*8)+2;
extern volatile    bit       PS1             @ ((unsigned)&OPTION_REG*8)+1;
extern volatile    bit       PS0             @ ((unsigned)&OPTION_REG*8)+0;

/* Definitions for STATUS  register */
extern volatile    bit       IRP             @ ((unsigned)&STATUS*8)+7;
extern volatile    bit       RP1             @ ((unsigned)&STATUS*8)+6;
extern volatile    bit       RP0             @ ((unsigned)&STATUS*8)+5;
extern volatile    bit       TO              @ ((unsigned)&STATUS*8)+4;
extern volatile    bit       PD              @ ((unsigned)&STATUS*8)+3;
extern volatile    bit       Z               @ ((unsigned)&STATUS*8)+2;
extern volatile    bit       DC              @ ((unsigned)&STATUS*8)+1;
extern volatile    bit       C               @ ((unsigned)&STATUS*8)+0;

/* Definitions for TRISB  register */
extern volatile    bit       TRISB7          @ ((unsigned)&TRISB*8)+7;
extern volatile    bit       TRISB6          @ ((unsigned)&TRISB*8)+6;
extern volatile    bit       TRISB5          @ ((unsigned)&TRISB*8)+5;
extern volatile    bit       TRISB4          @ ((unsigned)&TRISB*8)+4;
extern volatile    bit       TRISB3          @ ((unsigned)&TRISB*8)+3;
extern volatile    bit       TRISB2          @ ((unsigned)&TRISB*8)+2;
extern volatile    bit       TRISB1          @ ((unsigned)&TRISB*8)+1;
extern volatile    bit       TRISB0          @ ((unsigned)&TRISB*8)+0;

/* Definitions for PORTB  register */
extern volatile    bit       RB7             @ ((unsigned)&PORTB*8)+7;
extern volatile    bit       RB6             @ ((unsigned)&PORTB*8)+6;
extern volatile    bit       RB5             @ ((unsigned)&PORTB*8)+5;
extern volatile    bit       RB4             @ ((unsigned)&PORTB*8)+4;
extern volatile    bit       RB3             @ ((unsigned)&PORTB*8)+3;
extern volatile    bit       RB2             @ ((unsigned)&PORTB*8)+2;
extern volatile    bit       RB1             @ ((unsigned)&PORTB*8)+1;
extern volatile    bit       RB0             @ ((unsigned)&PORTB*8)+0;

/* Definitions for WPDB  register */
extern volatile    bit       WPDB7           @ ((unsigned)&WPDB*8)+7;
extern volatile    bit       WPDB6           @ ((unsigned)&WPDB*8)+6;
extern volatile    bit       WPDB5           @ ((unsigned)&WPDB*8)+5;
extern volatile    bit       WPDB4           @ ((unsigned)&WPDB*8)+4;
extern volatile    bit       WPDB3           @ ((unsigned)&WPDB*8)+3;
extern volatile    bit       WPDB1           @ ((unsigned)&WPDB*8)+1;
extern volatile    bit       WPDB0           @ ((unsigned)&WPDB*8)+0;

/* Definitions for WPUB  register */
extern volatile    bit       WPUB7           @ ((unsigned)&WPUB*8)+7;
extern volatile    bit       WPUB6           @ ((unsigned)&WPUB*8)+6;
extern volatile    bit       WPUB5           @ ((unsigned)&WPUB*8)+5;
extern volatile    bit       WPUB4           @ ((unsigned)&WPUB*8)+4;
extern volatile    bit       WPUB3           @ ((unsigned)&WPUB*8)+3;
extern volatile    bit       WPUB2           @ ((unsigned)&WPUB*8)+2;
extern volatile    bit       WPUB1           @ ((unsigned)&WPUB*8)+1;
extern volatile    bit       WPUB0           @ ((unsigned)&WPUB*8)+0;

/* Definitions for IOCB  register */
extern volatile    bit       IOCB7           @ ((unsigned)&IOCB*8)+7;
extern volatile    bit       IOCB6           @ ((unsigned)&IOCB*8)+6;
extern volatile    bit       IOCB5           @ ((unsigned)&IOCB*8)+5;
extern volatile    bit       IOCB4           @ ((unsigned)&IOCB*8)+4;
extern volatile    bit       IOCB3           @ ((unsigned)&IOCB*8)+3;
extern volatile    bit       IOCB2           @ ((unsigned)&IOCB*8)+2;
extern volatile    bit       IOCB1           @ ((unsigned)&IOCB*8)+1;
extern volatile    bit       IOCB0           @ ((unsigned)&IOCB*8)+0;

/* Definitions for INTCON  register */
extern volatile    bit       GIE             @ ((unsigned)&INTCON*8)+7;
extern volatile    bit       PEIE            @ ((unsigned)&INTCON*8)+6;
extern volatile    bit       T0IE            @ ((unsigned)&INTCON*8)+5;
extern volatile    bit       INTE            @ ((unsigned)&INTCON*8)+4;
extern volatile    bit       RBIE            @ ((unsigned)&INTCON*8)+3;
extern volatile    bit       T0IF            @ ((unsigned)&INTCON*8)+2;
extern volatile    bit       INTF            @ ((unsigned)&INTCON*8)+1;
extern volatile    bit       RBIF            @ ((unsigned)&INTCON*8)+0;

/* Definitions for ODCONB  register */
extern volatile    bit       ODCONB7         @ ((unsigned)&ODCONB*8)+7;
extern volatile    bit       ODCONB6         @ ((unsigned)&ODCONB*8)+6;
extern volatile    bit       ODCONB5         @ ((unsigned)&ODCONB*8)+5;
extern volatile    bit       ODCONB4         @ ((unsigned)&ODCONB*8)+4;
extern volatile    bit       ODCONB3         @ ((unsigned)&ODCONB*8)+3;
extern volatile    bit       ODCONB1         @ ((unsigned)&ODCONB*8)+1;
extern volatile    bit       ODCONB0         @ ((unsigned)&ODCONB*8)+0;

/* Definitions for PIR1  register */
extern volatile    bit       CMPIF           @ ((unsigned)&PIR1*8)+5;
extern volatile    bit       PWMIF           @ ((unsigned)&PIR1*8)+4;
extern volatile    bit       RAIF            @ ((unsigned)&PIR1*8)+3;
extern volatile    bit       TMR2IF          @ ((unsigned)&PIR1*8)+1;
extern volatile    bit       ADIF            @ ((unsigned)&PIR1*8)+0;

/* Definitions for PIE1  register */
extern volatile    bit       CMPIE           @ ((unsigned)&PIE1*8)+5;
extern volatile    bit       PWMIE           @ ((unsigned)&PIE1*8)+4;
extern volatile    bit       RAIE            @ ((unsigned)&PIE1*8)+3;
extern volatile    bit       TMR2IE          @ ((unsigned)&PIE1*8)+1;
extern volatile    bit       ADIE            @ ((unsigned)&PIE1*8)+0;

/* Definitions for CMPCON0  register */
extern volatile    bit       CMPEN           @ ((unsigned)&CMPCON0*8)+7;
extern volatile    bit       CMPPS           @ ((unsigned)&CMPCON0*8)+6;
extern volatile    bit       CMPNS2          @ ((unsigned)&CMPCON0*8)+5;
extern volatile    bit       CMPNS1          @ ((unsigned)&CMPCON0*8)+4;
extern volatile    bit       CMPNS0          @ ((unsigned)&CMPCON0*8)+3;
extern volatile    bit       CMPNV           @ ((unsigned)&CMPCON0*8)+2;
extern volatile    bit       CMPOUT          @ ((unsigned)&CMPCON0*8)+1;
extern volatile    bit       CMPOEN          @ ((unsigned)&CMPCON0*8)+0;

/* Definitions for CMPCON1  register */
extern volatile    bit       CMPIM           @ ((unsigned)&CMPCON1*8)+7;
extern volatile    bit       AN_EN           @ ((unsigned)&CMPCON1*8)+6;
extern volatile    bit       RBIAS_H         @ ((unsigned)&CMPCON1*8)+5;
extern volatile    bit       RBIAS_L         @ ((unsigned)&CMPCON1*8)+4;
extern volatile    bit       LVDS3           @ ((unsigned)&CMPCON1*8)+3;
extern volatile    bit       LVDS2           @ ((unsigned)&CMPCON1*8)+2;
extern volatile    bit       LVDS1           @ ((unsigned)&CMPCON1*8)+1;
extern volatile    bit       LVDS0           @ ((unsigned)&CMPCON1*8)+0;

/* Definitions for T2CON  register */
extern volatile    bit       CLK_SEL         @ ((unsigned)&T2CON*8)+7;
extern volatile    bit       TOUTPS3         @ ((unsigned)&T2CON*8)+6;
extern volatile    bit       TOUTPS2         @ ((unsigned)&T2CON*8)+5;
extern volatile    bit       TOUTPS1         @ ((unsigned)&T2CON*8)+4;
extern volatile    bit       TOUTPS0         @ ((unsigned)&T2CON*8)+3;
extern volatile    bit       TMR2ON          @ ((unsigned)&T2CON*8)+2;
extern volatile    bit       T2CKPS1         @ ((unsigned)&T2CON*8)+1;
extern volatile    bit       T2CKPS0         @ ((unsigned)&T2CON*8)+0;

/* Definitions for OSCCON  register */
extern volatile    bit       IRCF2           @ ((unsigned)&OSCCON*8)+6;
extern volatile    bit       IRCF1           @ ((unsigned)&OSCCON*8)+5;
extern volatile    bit       IRCF0           @ ((unsigned)&OSCCON*8)+4;
extern volatile    bit       SWDTEN          @ ((unsigned)&OSCCON*8)+1;

/* Definitions for PWMCON0  register */
extern volatile    bit       CLKDIV2         @ ((unsigned)&PWMCON0*8)+7;
extern volatile    bit       CLKDIV1         @ ((unsigned)&PWMCON0*8)+6;
extern volatile    bit       CLKDIV0         @ ((unsigned)&PWMCON0*8)+5;
extern volatile    bit       PWM4EN          @ ((unsigned)&PWMCON0*8)+4;
extern volatile    bit       PWM3EN          @ ((unsigned)&PWMCON0*8)+3;
extern volatile    bit       PWM2EN          @ ((unsigned)&PWMCON0*8)+2;
extern volatile    bit       PWM1EN          @ ((unsigned)&PWMCON0*8)+1;
extern volatile    bit       PWM0EN          @ ((unsigned)&PWMCON0*8)+0;

/* Definitions for PWMCON1  register */
extern volatile    bit       PWMIO_SEL1      @ ((unsigned)&PWMCON1*8)+7;
extern volatile    bit       PWMIO_SEL0      @ ((unsigned)&PWMCON1*8)+6;
extern volatile    bit       PWM2DTEN        @ ((unsigned)&PWMCON1*8)+5;
extern volatile    bit       PWM0DTEN        @ ((unsigned)&PWMCON1*8)+4;
extern volatile    bit       DT_DIV1         @ ((unsigned)&PWMCON1*8)+1;
extern volatile    bit       DT_DIV0         @ ((unsigned)&PWMCON1*8)+0;

/* Definitions for PWMTH  register */
extern volatile    bit       PWM4D9          @ ((unsigned)&PWMTH*8)+5;
extern volatile    bit       PWM4D8          @ ((unsigned)&PWMTH*8)+4;
extern volatile    bit       PWM4T9          @ ((unsigned)&PWMTH*8)+3;
extern volatile    bit       PWM4T8          @ ((unsigned)&PWMTH*8)+2;
extern volatile    bit       PWMT9           @ ((unsigned)&PWMTH*8)+1;
extern volatile    bit       PWMT8           @ ((unsigned)&PWMTH*8)+0;

/* Definitions for PWMCON2  register */
extern volatile    bit       PWM4DIR         @ ((unsigned)&PWMCON2*8)+4;
extern volatile    bit       PWM3DIR         @ ((unsigned)&PWMCON2*8)+3;
extern volatile    bit       PWM2DIR         @ ((unsigned)&PWMCON2*8)+2;
extern volatile    bit       PWM1DIR         @ ((unsigned)&PWMCON2*8)+1;
extern volatile    bit       PWM0DIR         @ ((unsigned)&PWMCON2*8)+0;

/* Definitions for PWMD01H  register */
extern volatile    bit       PWMD19          @ ((unsigned)&PWMD01H*8)+5;
extern volatile    bit       PWMD18          @ ((unsigned)&PWMD01H*8)+4;
extern volatile    bit       PWMD09          @ ((unsigned)&PWMD01H*8)+1;
extern volatile    bit       PWMD08          @ ((unsigned)&PWMD01H*8)+0;

/* Definitions for PWM01DT  register */
extern volatile    bit       PWM01DT5        @ ((unsigned)&PWM01DT*8)+5;
extern volatile    bit       PWM01DT4        @ ((unsigned)&PWM01DT*8)+4;
extern volatile    bit       PWM01DT3        @ ((unsigned)&PWM01DT*8)+3;
extern volatile    bit       PWM01DT2        @ ((unsigned)&PWM01DT*8)+2;
extern volatile    bit       PWM01DT1        @ ((unsigned)&PWM01DT*8)+1;
extern volatile    bit       PWM01DT0        @ ((unsigned)&PWM01DT*8)+0;

/* Definitions for TRISA  register */
extern volatile    bit       TRISA5          @ ((unsigned)&TRISA*8)+5;
extern volatile    bit       TRISA4          @ ((unsigned)&TRISA*8)+4;
extern volatile    bit       TRISA3          @ ((unsigned)&TRISA*8)+3;
extern volatile    bit       TRISA2          @ ((unsigned)&TRISA*8)+2;
extern volatile    bit       TRISA1          @ ((unsigned)&TRISA*8)+1;
extern volatile    bit       TRISA0          @ ((unsigned)&TRISA*8)+0;

/* Definitions for PORTA  register */
extern volatile    bit       RA5             @ ((unsigned)&PORTA*8)+5;
extern volatile    bit       RA4             @ ((unsigned)&PORTA*8)+4;
extern volatile    bit       RA3             @ ((unsigned)&PORTA*8)+3;
extern volatile    bit       RA2             @ ((unsigned)&PORTA*8)+2;
extern volatile    bit       RA1             @ ((unsigned)&PORTA*8)+1;
extern volatile    bit       RA0             @ ((unsigned)&PORTA*8)+0;

/* Definitions for WPDA  register */
extern volatile    bit       WPDA5           @ ((unsigned)&WPDA*8)+5;
extern volatile    bit       WPDA4           @ ((unsigned)&WPDA*8)+4;
extern volatile    bit       WPDA3           @ ((unsigned)&WPDA*8)+3;
extern volatile    bit       WPDA2           @ ((unsigned)&WPDA*8)+2;
extern volatile    bit       WPDA1           @ ((unsigned)&WPDA*8)+1;
extern volatile    bit       WPDA0           @ ((unsigned)&WPDA*8)+0;

/* Definitions for WPUA  register */
extern volatile    bit       WPUA5           @ ((unsigned)&WPUA*8)+5;
extern volatile    bit       WPUA4           @ ((unsigned)&WPUA*8)+4;
extern volatile    bit       WPUA3           @ ((unsigned)&WPUA*8)+3;
extern volatile    bit       WPUA2           @ ((unsigned)&WPUA*8)+2;
extern volatile    bit       WPUA1           @ ((unsigned)&WPUA*8)+1;
extern volatile    bit       WPUA0           @ ((unsigned)&WPUA*8)+0;

/* Definitions for IOCA  register */
extern volatile    bit       IOCA5           @ ((unsigned)&IOCA*8)+5;
extern volatile    bit       IOCA4           @ ((unsigned)&IOCA*8)+4;
extern volatile    bit       IOCA3           @ ((unsigned)&IOCA*8)+3;
extern volatile    bit       IOCA2           @ ((unsigned)&IOCA*8)+2;
extern volatile    bit       IOCA1           @ ((unsigned)&IOCA*8)+1;
extern volatile    bit       IOCA0           @ ((unsigned)&IOCA*8)+0;

/* Definitions for ODCONA  register */
extern volatile    bit       ODCONA5         @ ((unsigned)&ODCONA*8)+5;
extern volatile    bit       ODCONA4         @ ((unsigned)&ODCONA*8)+4;
extern volatile    bit       ODCONA3         @ ((unsigned)&ODCONA*8)+3;
extern volatile    bit       ODCONA2         @ ((unsigned)&ODCONA*8)+2;
extern volatile    bit       ODCONA1         @ ((unsigned)&ODCONA*8)+1;
extern volatile    bit       ODCONA0         @ ((unsigned)&ODCONA*8)+0;

/* Definitions for ANSEL0  register */
extern volatile    bit       ANS5            @ ((unsigned)&ANSEL0*8)+5;
extern volatile    bit       ANS4            @ ((unsigned)&ANSEL0*8)+4;
extern volatile    bit       ANS3            @ ((unsigned)&ANSEL0*8)+3;
extern volatile    bit       ANS2            @ ((unsigned)&ANSEL0*8)+2;
extern volatile    bit       ANS1            @ ((unsigned)&ANSEL0*8)+1;
extern volatile    bit       ANS0            @ ((unsigned)&ANSEL0*8)+0;

/* Definitions for ANSEL1  register */
extern volatile    bit       ANS15           @ ((unsigned)&ANSEL1*8)+7;
extern volatile    bit       ANS14           @ ((unsigned)&ANSEL1*8)+6;
extern volatile    bit       ANS13           @ ((unsigned)&ANSEL1*8)+5;
extern volatile    bit       ANS12           @ ((unsigned)&ANSEL1*8)+4;
extern volatile    bit       ANS11           @ ((unsigned)&ANSEL1*8)+3;
extern volatile    bit       ANS9            @ ((unsigned)&ANSEL1*8)+1;
extern volatile    bit       ANS8            @ ((unsigned)&ANSEL1*8)+0;

/* Definitions for ADCON0  register */
extern volatile    bit       ADCS1           @ ((unsigned)&ADCON0*8)+7;
extern volatile    bit       ADCS0           @ ((unsigned)&ADCON0*8)+6;
extern volatile    bit       CHS3            @ ((unsigned)&ADCON0*8)+5;
extern volatile    bit       CHS2            @ ((unsigned)&ADCON0*8)+4;
extern volatile    bit       CHS1            @ ((unsigned)&ADCON0*8)+3;
extern volatile    bit       CHS0            @ ((unsigned)&ADCON0*8)+2;
extern volatile    bit       GODONE          @ ((unsigned)&ADCON0*8)+1;
extern volatile    bit       ADON            @ ((unsigned)&ADCON0*8)+0;

/* Definitions for ADCON1  register */
extern volatile    bit       ADFM            @ ((unsigned)&ADCON1*8)+7;
extern volatile    bit       CHS4            @ ((unsigned)&ADCON1*8)+6;
extern volatile    bit       LDO_EN          @ ((unsigned)&ADCON1*8)+2;
extern volatile    bit       LDO_SEL1        @ ((unsigned)&ADCON1*8)+1;
extern volatile    bit       LDO_SEL0        @ ((unsigned)&ADCON1*8)+0;

/* Definitions for PWMD23H  register */
extern volatile    bit       PWMD39          @ ((unsigned)&PWMD23H*8)+5;
extern volatile    bit       PWMD38          @ ((unsigned)&PWMD23H*8)+4;
extern volatile    bit       PWMD29          @ ((unsigned)&PWMD23H*8)+1;
extern volatile    bit       PWMD28          @ ((unsigned)&PWMD23H*8)+0;

#endif

