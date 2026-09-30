#ifndef _HTC_H_
#warning Header file SC8F074.h included directly. Use #include <sc.h> instead.
#endif

#ifndef __SC8F074_H
#define __SC8F074_H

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

//Register:IOCC
#define IOCC IOCC
volatile    unsigned char   IOCC            @   0x0C;
#ifndef _LIB_BUILD
asm("IOCC EQU 0CH");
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

//Register:PWMDH
#define PWMDH PWMDH
volatile    unsigned char   PWMDH           @   0x1E;
#ifndef _LIB_BUILD
asm("PWMDH EQU 1EH");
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

//Register:SEGEN0
#define SEGEN0 SEGEN0
volatile    unsigned char   SEGEN0          @   0x9E;
#ifndef _LIB_BUILD
asm("SEGEN0 EQU 9EH");
#endif

//Register:CMP2CON1
#define CMP2CON1 CMP2CON1
volatile    unsigned char   CMP2CON1        @   0x9F;
#ifndef _LIB_BUILD
asm("CMP2CON1 EQU 9FH");
#endif

//Register:TRISC
#define TRISC TRISC
volatile    unsigned char   TRISC           @   0x105;
#ifndef _LIB_BUILD
asm("TRISC EQU 105H");
#endif

//Register:PORTC
#define PORTC PORTC
volatile    unsigned char   PORTC           @   0x106;
#ifndef _LIB_BUILD
asm("PORTC EQU 106H");
#endif

//Register:WPUC
#define WPUC WPUC
volatile    unsigned char   WPUC            @   0x108;
#ifndef _LIB_BUILD
asm("WPUC EQU 108H");
#endif

//Register:ANSEL2
#define ANSEL2 ANSEL2
volatile    unsigned char   ANSEL2          @   0x109;
#ifndef _LIB_BUILD
asm("ANSEL2 EQU 109H");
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

//Register:LEDDATAM
#define LEDDATAM LEDDATAM
volatile    unsigned char   LEDDATAM        @   0x111;
#ifndef _LIB_BUILD
asm("LEDDATAM EQU 111H");
#endif

//Register:CMPDIVS
#define CMPDIVS CMPDIVS
volatile    unsigned char   CMPDIVS         @   0x113;
#ifndef _LIB_BUILD
asm("CMPDIVS EQU 113H");
#endif

//Register:LEDADD
#define LEDADD LEDADD
volatile    unsigned char   LEDADD          @   0x116;
#ifndef _LIB_BUILD
asm("LEDADD EQU 116H");
#endif

//Register:LEDDATAL
#define LEDDATAL LEDDATAL
volatile    unsigned char   LEDDATAL        @   0x117;
#ifndef _LIB_BUILD
asm("LEDDATAL EQU 117H");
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

//Register:LEDCON0
#define LEDCON0 LEDCON0
volatile    unsigned char   LEDCON0         @   0x11D;
#ifndef _LIB_BUILD
asm("LEDCON0 EQU 11DH");
#endif

//Register:SEGEN1
#define SEGEN1 SEGEN1
volatile    unsigned char   SEGEN1          @   0x11F;
#ifndef _LIB_BUILD
asm("SEGEN1 EQU 11FH");
#endif

//Register:WPDC
#define WPDC WPDC
volatile    unsigned char   WPDC            @   0x185;
#ifndef _LIB_BUILD
asm("WPDC EQU 185H");
#endif

//Register:ODCONC
#define ODCONC ODCONC
volatile    unsigned char   ODCONC          @   0x187;
#ifndef _LIB_BUILD
asm("ODCONC EQU 187H");
#endif

//Register:CMPCON2
#define CMPCON2 CMPCON2
volatile    unsigned char   CMPCON2         @   0x188;
#ifndef _LIB_BUILD
asm("CMPCON2 EQU 188H");
#endif

//Register:SEGEN3
#define SEGEN3 SEGEN3
volatile    unsigned char   SEGEN3          @   0x189;
#ifndef _LIB_BUILD
asm("SEGEN3 EQU 189H");
#endif

//Register:BRG_ADJ
#define BRG_ADJ BRG_ADJ
volatile    unsigned char   BRG_ADJ         @   0x18C;
#ifndef _LIB_BUILD
asm("BRG_ADJ EQU 18CH");
#endif

//Register:LEDDUTY8
#define LEDDUTY8 LEDDUTY8
volatile    unsigned char   LEDDUTY8        @   0x18D;
#ifndef _LIB_BUILD
asm("LEDDUTY8 EQU 18DH");
#endif

//Register:LEDDUTY9
#define LEDDUTY9 LEDDUTY9
volatile    unsigned char   LEDDUTY9        @   0x18E;
#ifndef _LIB_BUILD
asm("LEDDUTY9 EQU 18EH");
#endif

//Register:LEDDUTY10
#define LEDDUTY10 LEDDUTY10
volatile    unsigned char   LEDDUTY10       @   0x18F;
#ifndef _LIB_BUILD
asm("LEDDUTY10 EQU 18FH");
#endif

//Register:LEDDUTY11
#define LEDDUTY11 LEDDUTY11
volatile    unsigned char   LEDDUTY11       @   0x190;
#ifndef _LIB_BUILD
asm("LEDDUTY11 EQU 190H");
#endif

//Register:LEDDUTY12
#define LEDDUTY12 LEDDUTY12
volatile    unsigned char   LEDDUTY12       @   0x191;
#ifndef _LIB_BUILD
asm("LEDDUTY12 EQU 191H");
#endif

//Register:LEDDUTY13
#define LEDDUTY13 LEDDUTY13
volatile    unsigned char   LEDDUTY13       @   0x192;
#ifndef _LIB_BUILD
asm("LEDDUTY13 EQU 192H");
#endif

//Register:LEDDUTY14
#define LEDDUTY14 LEDDUTY14
volatile    unsigned char   LEDDUTY14       @   0x193;
#ifndef _LIB_BUILD
asm("LEDDUTY14 EQU 193H");
#endif

//Register:LEDDUTY15
#define LEDDUTY15 LEDDUTY15
volatile    unsigned char   LEDDUTY15       @   0x194;
#ifndef _LIB_BUILD
asm("LEDDUTY15 EQU 194H");
#endif

/* Definitions for OPTION_REG  register */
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
extern volatile    bit       WPDB2           @ ((unsigned)&WPDB*8)+2;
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

/* Definitions for IOCC  register */
extern volatile    bit       IOCC5           @ ((unsigned)&IOCC*8)+5;
extern volatile    bit       IOCC4           @ ((unsigned)&IOCC*8)+4;
extern volatile    bit       IOCC3           @ ((unsigned)&IOCC*8)+3;
extern volatile    bit       IOCC2           @ ((unsigned)&IOCC*8)+2;
extern volatile    bit       IOCC1           @ ((unsigned)&IOCC*8)+1;
extern volatile    bit       IOCC0           @ ((unsigned)&IOCC*8)+0;

/* Definitions for PIR1  register */
extern volatile    bit       RC0IF           @ ((unsigned)&PIR1*8)+7;
extern volatile    bit       TX0IF           @ ((unsigned)&PIR1*8)+6;
extern volatile    bit       CMP1IF          @ ((unsigned)&PIR1*8)+5;
extern volatile    bit       PWMIF           @ ((unsigned)&PIR1*8)+4;
extern volatile    bit       RAIF            @ ((unsigned)&PIR1*8)+3;
extern volatile    bit       TMR1IF          @ ((unsigned)&PIR1*8)+2;
extern volatile    bit       TMR2IF          @ ((unsigned)&PIR1*8)+1;
extern volatile    bit       ADIF            @ ((unsigned)&PIR1*8)+0;

/* Definitions for PIE1  register */
extern volatile    bit       RC0IE           @ ((unsigned)&PIE1*8)+7;
extern volatile    bit       TX0IE           @ ((unsigned)&PIE1*8)+6;
extern volatile    bit       CMP1IE          @ ((unsigned)&PIE1*8)+5;
extern volatile    bit       PWMIE           @ ((unsigned)&PIE1*8)+4;
extern volatile    bit       RAIE            @ ((unsigned)&PIE1*8)+3;
extern volatile    bit       TMR1IE          @ ((unsigned)&PIE1*8)+2;
extern volatile    bit       TMR2IE          @ ((unsigned)&PIE1*8)+1;
extern volatile    bit       ADIE            @ ((unsigned)&PIE1*8)+0;

/* Definitions for CMP1CON0  register */
extern volatile    bit       CMP1EN          @ ((unsigned)&CMP1CON0*8)+7;
extern volatile    bit       CMP1PS          @ ((unsigned)&CMP1CON0*8)+6;
extern volatile    bit       CMP1NS2         @ ((unsigned)&CMP1CON0*8)+5;
extern volatile    bit       CMP1NS1         @ ((unsigned)&CMP1CON0*8)+4;
extern volatile    bit       CMP1NS0         @ ((unsigned)&CMP1CON0*8)+3;
extern volatile    bit       CMP1NV          @ ((unsigned)&CMP1CON0*8)+2;
extern volatile    bit       CMP1OUT         @ ((unsigned)&CMP1CON0*8)+1;
extern volatile    bit       CMP1OEN         @ ((unsigned)&CMP1CON0*8)+0;

/* Definitions for CMP1CON1  register */
extern volatile    bit       CMP1IM          @ ((unsigned)&CMP1CON1*8)+7;
extern volatile    bit       AN1_EN          @ ((unsigned)&CMP1CON1*8)+6;
extern volatile    bit       RBIAS1_H        @ ((unsigned)&CMP1CON1*8)+5;
extern volatile    bit       RBIAS1_L        @ ((unsigned)&CMP1CON1*8)+4;
extern volatile    bit       LVDS13          @ ((unsigned)&CMP1CON1*8)+3;
extern volatile    bit       LVDS12          @ ((unsigned)&CMP1CON1*8)+2;
extern volatile    bit       LVDS11          @ ((unsigned)&CMP1CON1*8)+1;
extern volatile    bit       LVDS10          @ ((unsigned)&CMP1CON1*8)+0;

/* Definitions for T2CON  register */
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

/* Definitions for PWMDH  register */
extern volatile    bit       PWMD39          @ ((unsigned)&PWMDH*8)+7;
extern volatile    bit       PWMD38          @ ((unsigned)&PWMDH*8)+6;
extern volatile    bit       PWMD29          @ ((unsigned)&PWMDH*8)+5;
extern volatile    bit       PWMD28          @ ((unsigned)&PWMDH*8)+4;
extern volatile    bit       PWMD19          @ ((unsigned)&PWMDH*8)+3;
extern volatile    bit       PWMD18          @ ((unsigned)&PWMDH*8)+2;
extern volatile    bit       PWMD09          @ ((unsigned)&PWMDH*8)+1;
extern volatile    bit       PWMD08          @ ((unsigned)&PWMDH*8)+0;

/* Definitions for PWM01DT  register */
extern volatile    bit       PWM01DT5        @ ((unsigned)&PWM01DT*8)+5;
extern volatile    bit       PWM01DT4        @ ((unsigned)&PWM01DT*8)+4;
extern volatile    bit       PWM01DT3        @ ((unsigned)&PWM01DT*8)+3;
extern volatile    bit       PWM01DT2        @ ((unsigned)&PWM01DT*8)+2;
extern volatile    bit       PWM01DT1        @ ((unsigned)&PWM01DT*8)+1;
extern volatile    bit       PWM01DT0        @ ((unsigned)&PWM01DT*8)+0;

/* Definitions for TRISA  register */
extern volatile    bit       TRISA7          @ ((unsigned)&TRISA*8)+7;
extern volatile    bit       TRISA6          @ ((unsigned)&TRISA*8)+6;
extern volatile    bit       TRISA5          @ ((unsigned)&TRISA*8)+5;
extern volatile    bit       TRISA4          @ ((unsigned)&TRISA*8)+4;
extern volatile    bit       TRISA3          @ ((unsigned)&TRISA*8)+3;
extern volatile    bit       TRISA2          @ ((unsigned)&TRISA*8)+2;
extern volatile    bit       TRISA1          @ ((unsigned)&TRISA*8)+1;
extern volatile    bit       TRISA0          @ ((unsigned)&TRISA*8)+0;

/* Definitions for PORTA  register */
extern volatile    bit       RA7             @ ((unsigned)&PORTA*8)+7;
extern volatile    bit       RA6             @ ((unsigned)&PORTA*8)+6;
extern volatile    bit       RA5             @ ((unsigned)&PORTA*8)+5;
extern volatile    bit       RA4             @ ((unsigned)&PORTA*8)+4;
extern volatile    bit       RA3             @ ((unsigned)&PORTA*8)+3;
extern volatile    bit       RA2             @ ((unsigned)&PORTA*8)+2;
extern volatile    bit       RA1             @ ((unsigned)&PORTA*8)+1;
extern volatile    bit       RA0             @ ((unsigned)&PORTA*8)+0;

/* Definitions for WPDA  register */
extern volatile    bit       WPDA7           @ ((unsigned)&WPDA*8)+7;
extern volatile    bit       WPDA6           @ ((unsigned)&WPDA*8)+6;
extern volatile    bit       WPDA5           @ ((unsigned)&WPDA*8)+5;
extern volatile    bit       WPDA4           @ ((unsigned)&WPDA*8)+4;
extern volatile    bit       WPDA3           @ ((unsigned)&WPDA*8)+3;
extern volatile    bit       WPDA2           @ ((unsigned)&WPDA*8)+2;
extern volatile    bit       WPDA1           @ ((unsigned)&WPDA*8)+1;
extern volatile    bit       WPDA0           @ ((unsigned)&WPDA*8)+0;

/* Definitions for WPUA  register */
extern volatile    bit       WPUA7           @ ((unsigned)&WPUA*8)+7;
extern volatile    bit       WPUA6           @ ((unsigned)&WPUA*8)+6;
extern volatile    bit       WPUA5           @ ((unsigned)&WPUA*8)+5;
extern volatile    bit       WPUA4           @ ((unsigned)&WPUA*8)+4;
extern volatile    bit       WPUA3           @ ((unsigned)&WPUA*8)+3;
extern volatile    bit       WPUA2           @ ((unsigned)&WPUA*8)+2;
extern volatile    bit       WPUA1           @ ((unsigned)&WPUA*8)+1;
extern volatile    bit       WPUA0           @ ((unsigned)&WPUA*8)+0;

/* Definitions for IOCA  register */
extern volatile    bit       IOCA7           @ ((unsigned)&IOCA*8)+7;
extern volatile    bit       IOCA6           @ ((unsigned)&IOCA*8)+6;
extern volatile    bit       IOCA5           @ ((unsigned)&IOCA*8)+5;
extern volatile    bit       IOCA4           @ ((unsigned)&IOCA*8)+4;
extern volatile    bit       IOCA3           @ ((unsigned)&IOCA*8)+3;
extern volatile    bit       IOCA2           @ ((unsigned)&IOCA*8)+2;
extern volatile    bit       IOCA1           @ ((unsigned)&IOCA*8)+1;
extern volatile    bit       IOCA0           @ ((unsigned)&IOCA*8)+0;

/* Definitions for EECON1  register */
extern volatile    bit       EEPGD           @ ((unsigned)&EECON1*8)+7;
extern volatile    bit       WRERR           @ ((unsigned)&EECON1*8)+3;
extern volatile    bit       WREN            @ ((unsigned)&EECON1*8)+2;
extern volatile    bit       WR              @ ((unsigned)&EECON1*8)+1;
extern volatile    bit       RD              @ ((unsigned)&EECON1*8)+0;

/* Definitions for EEDAT  register */
extern volatile    bit       EEDAT7          @ ((unsigned)&EEDAT*8)+7;
extern volatile    bit       EEDAT6          @ ((unsigned)&EEDAT*8)+6;
extern volatile    bit       EEDAT5          @ ((unsigned)&EEDAT*8)+5;
extern volatile    bit       EEDAT4          @ ((unsigned)&EEDAT*8)+4;
extern volatile    bit       EEDAT3          @ ((unsigned)&EEDAT*8)+3;
extern volatile    bit       EEDAT2          @ ((unsigned)&EEDAT*8)+2;
extern volatile    bit       EEDAT1          @ ((unsigned)&EEDAT*8)+1;
extern volatile    bit       EEDAT0          @ ((unsigned)&EEDAT*8)+0;

/* Definitions for EEDATH  register */
extern volatile    bit       EEDATH7         @ ((unsigned)&EEDATH*8)+7;
extern volatile    bit       EEDATH6         @ ((unsigned)&EEDATH*8)+6;
extern volatile    bit       EEDATH5         @ ((unsigned)&EEDATH*8)+5;
extern volatile    bit       EEDATH4         @ ((unsigned)&EEDATH*8)+4;
extern volatile    bit       EEDATH3         @ ((unsigned)&EEDATH*8)+3;
extern volatile    bit       EEDATH2         @ ((unsigned)&EEDATH*8)+2;
extern volatile    bit       EEDATH1         @ ((unsigned)&EEDATH*8)+1;
extern volatile    bit       EEDATH0         @ ((unsigned)&EEDATH*8)+0;

/* Definitions for EEADR  register */
extern volatile    bit       EEADR7          @ ((unsigned)&EEADR*8)+7;
extern volatile    bit       EEADR6          @ ((unsigned)&EEADR*8)+6;
extern volatile    bit       EEADR5          @ ((unsigned)&EEADR*8)+5;
extern volatile    bit       EEADR4          @ ((unsigned)&EEADR*8)+4;
extern volatile    bit       EEADR3          @ ((unsigned)&EEADR*8)+3;
extern volatile    bit       EEADR2          @ ((unsigned)&EEADR*8)+2;
extern volatile    bit       EEADR1          @ ((unsigned)&EEADR*8)+1;
extern volatile    bit       EEADR0          @ ((unsigned)&EEADR*8)+0;

/* Definitions for EEADRH  register */
extern volatile    bit       EEADRH3         @ ((unsigned)&EEADRH*8)+3;
extern volatile    bit       EEADRH2         @ ((unsigned)&EEADRH*8)+2;
extern volatile    bit       EEADRH1         @ ((unsigned)&EEADRH*8)+1;
extern volatile    bit       EEADRH0         @ ((unsigned)&EEADRH*8)+0;

/* Definitions for ANSEL0  register */
extern volatile    bit       ANS7            @ ((unsigned)&ANSEL0*8)+7;
extern volatile    bit       ANS6            @ ((unsigned)&ANSEL0*8)+6;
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
extern volatile    bit       ANS10           @ ((unsigned)&ANSEL1*8)+2;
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

/* Definitions for CMP2CON0  register */
extern volatile    bit       CMP2EN          @ ((unsigned)&CMP2CON0*8)+7;
extern volatile    bit       CMP2PS          @ ((unsigned)&CMP2CON0*8)+6;
extern volatile    bit       CMP2NS2         @ ((unsigned)&CMP2CON0*8)+5;
extern volatile    bit       CMP2NS1         @ ((unsigned)&CMP2CON0*8)+4;
extern volatile    bit       CMP2NS0         @ ((unsigned)&CMP2CON0*8)+3;
extern volatile    bit       CMP2NV          @ ((unsigned)&CMP2CON0*8)+2;
extern volatile    bit       CMP2OUT         @ ((unsigned)&CMP2CON0*8)+1;
extern volatile    bit       CMP2OEN         @ ((unsigned)&CMP2CON0*8)+0;

/* Definitions for SEGEN0  register */
extern volatile    bit       SEG7EN          @ ((unsigned)&SEGEN0*8)+7;
extern volatile    bit       SEG6EN          @ ((unsigned)&SEGEN0*8)+6;
extern volatile    bit       SEG5EN          @ ((unsigned)&SEGEN0*8)+5;
extern volatile    bit       SEG4EN          @ ((unsigned)&SEGEN0*8)+4;
extern volatile    bit       SEG3EN          @ ((unsigned)&SEGEN0*8)+3;
extern volatile    bit       SEG2EN          @ ((unsigned)&SEGEN0*8)+2;
extern volatile    bit       SEG1EN          @ ((unsigned)&SEGEN0*8)+1;
extern volatile    bit       SEG0EN          @ ((unsigned)&SEGEN0*8)+0;

/* Definitions for CMP2CON1  register */
extern volatile    bit       CMP2IM          @ ((unsigned)&CMP2CON1*8)+7;
extern volatile    bit       AN2_EN          @ ((unsigned)&CMP2CON1*8)+6;
extern volatile    bit       RBIAS2_H        @ ((unsigned)&CMP2CON1*8)+5;
extern volatile    bit       RBIAS2_L        @ ((unsigned)&CMP2CON1*8)+4;
extern volatile    bit       LVDS23          @ ((unsigned)&CMP2CON1*8)+3;
extern volatile    bit       LVDS22          @ ((unsigned)&CMP2CON1*8)+2;
extern volatile    bit       LVDS21          @ ((unsigned)&CMP2CON1*8)+1;
extern volatile    bit       LVDS20          @ ((unsigned)&CMP2CON1*8)+0;

/* Definitions for TRISC  register */
extern volatile    bit       TRISC5          @ ((unsigned)&TRISC*8)+5;
extern volatile    bit       TRISC4          @ ((unsigned)&TRISC*8)+4;
extern volatile    bit       TRISC3          @ ((unsigned)&TRISC*8)+3;
extern volatile    bit       TRISC2          @ ((unsigned)&TRISC*8)+2;
extern volatile    bit       TRISC1          @ ((unsigned)&TRISC*8)+1;
extern volatile    bit       TRISC0          @ ((unsigned)&TRISC*8)+0;

/* Definitions for PORTC  register */
extern volatile    bit       RC5             @ ((unsigned)&PORTC*8)+5;
extern volatile    bit       RC4             @ ((unsigned)&PORTC*8)+4;
extern volatile    bit       RC3             @ ((unsigned)&PORTC*8)+3;
extern volatile    bit       RC2             @ ((unsigned)&PORTC*8)+2;
extern volatile    bit       RC1             @ ((unsigned)&PORTC*8)+1;
extern volatile    bit       RC0             @ ((unsigned)&PORTC*8)+0;

/* Definitions for WPUC  register */
extern volatile    bit       WPUC5           @ ((unsigned)&WPUC*8)+5;
extern volatile    bit       WPUC4           @ ((unsigned)&WPUC*8)+4;
extern volatile    bit       WPUC3           @ ((unsigned)&WPUC*8)+3;
extern volatile    bit       WPUC2           @ ((unsigned)&WPUC*8)+2;
extern volatile    bit       WPUC1           @ ((unsigned)&WPUC*8)+1;
extern volatile    bit       WPUC0           @ ((unsigned)&WPUC*8)+0;

/* Definitions for ANSEL2  register */
extern volatile    bit       ANS21           @ ((unsigned)&ANSEL2*8)+5;
extern volatile    bit       ANS20           @ ((unsigned)&ANSEL2*8)+4;
extern volatile    bit       ANS19           @ ((unsigned)&ANSEL2*8)+3;
extern volatile    bit       ANS18           @ ((unsigned)&ANSEL2*8)+2;
extern volatile    bit       ANS17           @ ((unsigned)&ANSEL2*8)+1;
extern volatile    bit       ANS16           @ ((unsigned)&ANSEL2*8)+0;

/* Definitions for T1CON  register */
extern volatile    bit       T1GINV          @ ((unsigned)&T1CON*8)+7;
extern volatile    bit       TMR1GE          @ ((unsigned)&T1CON*8)+6;
extern volatile    bit       T1CKPS1         @ ((unsigned)&T1CON*8)+5;
extern volatile    bit       T1CKPS0         @ ((unsigned)&T1CON*8)+4;
extern volatile    bit       T1OSCEN         @ ((unsigned)&T1CON*8)+3;
extern volatile    bit       T1SYNC          @ ((unsigned)&T1CON*8)+2;
extern volatile    bit       TMR1CS          @ ((unsigned)&T1CON*8)+1;
extern volatile    bit       TMR1ON          @ ((unsigned)&T1CON*8)+0;

/* Definitions for PIR2  register */
extern volatile    bit       CMP2IF          @ ((unsigned)&PIR2*8)+5;
extern volatile    bit       RCIF            @ ((unsigned)&PIR2*8)+0;

/* Definitions for PIE2  register */
extern volatile    bit       CMP2IE          @ ((unsigned)&PIE2*8)+5;
extern volatile    bit       RCIE            @ ((unsigned)&PIE2*8)+0;

/* Definitions for LEDDATAM  register */
extern volatile    bit       LEDDATA14       @ ((unsigned)&LEDDATAM*8)+6;
extern volatile    bit       LEDDATA13       @ ((unsigned)&LEDDATAM*8)+5;
extern volatile    bit       LEDDATA12       @ ((unsigned)&LEDDATAM*8)+4;
extern volatile    bit       LEDDATA11       @ ((unsigned)&LEDDATAM*8)+3;
extern volatile    bit       LEDDATA10       @ ((unsigned)&LEDDATAM*8)+2;
extern volatile    bit       LEDDATA9        @ ((unsigned)&LEDDATAM*8)+1;
extern volatile    bit       LEDDATA8        @ ((unsigned)&LEDDATAM*8)+0;

/* Definitions for CMPDIVS  register */
extern volatile    bit       CMP2DIVS        @ ((unsigned)&CMPDIVS*8)+1;
extern volatile    bit       CMP1DIVS        @ ((unsigned)&CMPDIVS*8)+0;

/* Definitions for LEDADD  register */
extern volatile    bit       LEDCS           @ ((unsigned)&LEDADD*8)+7;
extern volatile    bit       LEDADD4         @ ((unsigned)&LEDADD*8)+4;
extern volatile    bit       LEDADD3         @ ((unsigned)&LEDADD*8)+3;
extern volatile    bit       LEDADD2         @ ((unsigned)&LEDADD*8)+2;
extern volatile    bit       LEDADD1         @ ((unsigned)&LEDADD*8)+1;
extern volatile    bit       LEDADD0         @ ((unsigned)&LEDADD*8)+0;

/* Definitions for LEDDATAL  register */
extern volatile    bit       LEDDATA7        @ ((unsigned)&LEDDATAL*8)+7;
extern volatile    bit       LEDDATA6        @ ((unsigned)&LEDDATAL*8)+6;
extern volatile    bit       LEDDATA5        @ ((unsigned)&LEDDATAL*8)+5;
extern volatile    bit       LEDDATA4        @ ((unsigned)&LEDDATAL*8)+4;
extern volatile    bit       LEDDATA3        @ ((unsigned)&LEDDATAL*8)+3;
extern volatile    bit       LEDDATA2        @ ((unsigned)&LEDDATAL*8)+2;
extern volatile    bit       LEDDATA1        @ ((unsigned)&LEDDATAL*8)+1;
extern volatile    bit       LEDDATA0        @ ((unsigned)&LEDDATAL*8)+0;

/* Definitions for TXSTA  register */
extern volatile    bit       CSRC0           @ ((unsigned)&TXSTA*8)+7;
extern volatile    bit       TX9EN0          @ ((unsigned)&TXSTA*8)+6;
extern volatile    bit       TXEN0           @ ((unsigned)&TXSTA*8)+5;
extern volatile    bit       SYNC0           @ ((unsigned)&TXSTA*8)+4;
extern volatile    bit       SCKP0           @ ((unsigned)&TXSTA*8)+3;
extern volatile    bit       TRMT0           @ ((unsigned)&TXSTA*8)+1;
extern volatile    bit       TX9D0           @ ((unsigned)&TXSTA*8)+0;

/* Definitions for RCSTA  register */
extern volatile    bit       SPEN0           @ ((unsigned)&RCSTA*8)+7;
extern volatile    bit       RX9EN0          @ ((unsigned)&RCSTA*8)+6;
extern volatile    bit       SREN0           @ ((unsigned)&RCSTA*8)+5;
extern volatile    bit       CREN0           @ ((unsigned)&RCSTA*8)+4;
extern volatile    bit       RCIDL0          @ ((unsigned)&RCSTA*8)+3;
extern volatile    bit       FERR0           @ ((unsigned)&RCSTA*8)+2;
extern volatile    bit       OERR0           @ ((unsigned)&RCSTA*8)+1;
extern volatile    bit       RX9D0           @ ((unsigned)&RCSTA*8)+0;

/* Definitions for LEDCON0  register */
extern volatile    bit       LEDEN           @ ((unsigned)&LEDCON0*8)+6;
extern volatile    bit       COMSEL2         @ ((unsigned)&LEDCON0*8)+5;
extern volatile    bit       COMSEL1         @ ((unsigned)&LEDCON0*8)+4;
extern volatile    bit       COMSEL0         @ ((unsigned)&LEDCON0*8)+3;
extern volatile    bit       LEDCLK2         @ ((unsigned)&LEDCON0*8)+2;
extern volatile    bit       LEDCLK1         @ ((unsigned)&LEDCON0*8)+1;
extern volatile    bit       LEDCLK0         @ ((unsigned)&LEDCON0*8)+0;

/* Definitions for SEGEN1  register */
extern volatile    bit       SEG15EN         @ ((unsigned)&SEGEN1*8)+7;
extern volatile    bit       SEG14EN         @ ((unsigned)&SEGEN1*8)+6;
extern volatile    bit       SEG13EN         @ ((unsigned)&SEGEN1*8)+5;
extern volatile    bit       SEG12EN         @ ((unsigned)&SEGEN1*8)+4;
extern volatile    bit       SEG11EN         @ ((unsigned)&SEGEN1*8)+3;
extern volatile    bit       SEG10EN         @ ((unsigned)&SEGEN1*8)+2;
extern volatile    bit       SEG9EN          @ ((unsigned)&SEGEN1*8)+1;
extern volatile    bit       SEG8EN          @ ((unsigned)&SEGEN1*8)+0;

/* Definitions for WPDC  register */
extern volatile    bit       WPDC5           @ ((unsigned)&WPDC*8)+5;
extern volatile    bit       WPDC4           @ ((unsigned)&WPDC*8)+4;
extern volatile    bit       WPDC3           @ ((unsigned)&WPDC*8)+3;
extern volatile    bit       WPDC2           @ ((unsigned)&WPDC*8)+2;
extern volatile    bit       WPDC1           @ ((unsigned)&WPDC*8)+1;
extern volatile    bit       WPDC0           @ ((unsigned)&WPDC*8)+0;

/* Definitions for ODCONC  register */
extern volatile    bit       ODC5            @ ((unsigned)&ODCONC*8)+5;
extern volatile    bit       ODC4            @ ((unsigned)&ODCONC*8)+4;
extern volatile    bit       ODC3            @ ((unsigned)&ODCONC*8)+3;
extern volatile    bit       ODC2            @ ((unsigned)&ODCONC*8)+2;
extern volatile    bit       ODC1            @ ((unsigned)&ODCONC*8)+1;
extern volatile    bit       ODC0            @ ((unsigned)&ODCONC*8)+0;

/* Definitions for CMPCON2  register */
extern volatile    bit       CONTROL_OUT1    @ ((unsigned)&CMPCON2*8)+7;
extern volatile    bit       CONTROL_SEL11   @ ((unsigned)&CMPCON2*8)+6;
extern volatile    bit       CONTROL_SEL10   @ ((unsigned)&CMPCON2*8)+5;
extern volatile    bit       CONTROL_EN1     @ ((unsigned)&CMPCON2*8)+4;
extern volatile    bit       CONTROL_OUT0    @ ((unsigned)&CMPCON2*8)+3;
extern volatile    bit       CONTROL_SEL01   @ ((unsigned)&CMPCON2*8)+2;
extern volatile    bit       CONTROL_SEL00   @ ((unsigned)&CMPCON2*8)+1;
extern volatile    bit       CONTROL_EN0     @ ((unsigned)&CMPCON2*8)+0;

/* Definitions for SEGEN3  register */
extern volatile    bit       SEGDRI3         @ ((unsigned)&SEGEN3*8)+7;
extern volatile    bit       SEGDRI2         @ ((unsigned)&SEGEN3*8)+6;
extern volatile    bit       SEGDRI1         @ ((unsigned)&SEGEN3*8)+5;
extern volatile    bit       SEGDRI0         @ ((unsigned)&SEGEN3*8)+4;
extern volatile    bit       LED_DUTY1       @ ((unsigned)&SEGEN3*8)+3;
extern volatile    bit       LED_DUTY0       @ ((unsigned)&SEGEN3*8)+2;
extern volatile    bit       LEDDT1          @ ((unsigned)&SEGEN3*8)+1;
extern volatile    bit       LEDDT0          @ ((unsigned)&SEGEN3*8)+0;

/* Definitions for BRG_ADJ  register */
extern volatile    bit       ADJ_EN          @ ((unsigned)&BRG_ADJ*8)+7;
extern volatile    bit       DT_TIME4        @ ((unsigned)&BRG_ADJ*8)+4;
extern volatile    bit       DT_TIME3        @ ((unsigned)&BRG_ADJ*8)+3;
extern volatile    bit       DT_TIME2        @ ((unsigned)&BRG_ADJ*8)+2;
extern volatile    bit       DT_TIME1        @ ((unsigned)&BRG_ADJ*8)+1;
extern volatile    bit       DT_TIME0        @ ((unsigned)&BRG_ADJ*8)+0;

/* Definitions for LEDDUTY8  register */
extern volatile    bit       LEDDUTY87       @ ((unsigned)&LEDDUTY8*8)+7;
extern volatile    bit       LEDDUTY86       @ ((unsigned)&LEDDUTY8*8)+6;
extern volatile    bit       LEDDUTY85       @ ((unsigned)&LEDDUTY8*8)+5;
extern volatile    bit       LEDDUTY84       @ ((unsigned)&LEDDUTY8*8)+4;
extern volatile    bit       LEDDUTY83       @ ((unsigned)&LEDDUTY8*8)+3;
extern volatile    bit       LEDDUTY82       @ ((unsigned)&LEDDUTY8*8)+2;
extern volatile    bit       LEDDUTY81       @ ((unsigned)&LEDDUTY8*8)+1;
extern volatile    bit       LEDDUTY80       @ ((unsigned)&LEDDUTY8*8)+0;

/* Definitions for LEDDUTY9  register */
extern volatile    bit       LEDDUTY97       @ ((unsigned)&LEDDUTY9*8)+7;
extern volatile    bit       LEDDUTY96       @ ((unsigned)&LEDDUTY9*8)+6;
extern volatile    bit       LEDDUTY95       @ ((unsigned)&LEDDUTY9*8)+5;
extern volatile    bit       LEDDUTY94       @ ((unsigned)&LEDDUTY9*8)+4;
extern volatile    bit       LEDDUTY93       @ ((unsigned)&LEDDUTY9*8)+3;
extern volatile    bit       LEDDUTY92       @ ((unsigned)&LEDDUTY9*8)+2;
extern volatile    bit       LEDDUTY91       @ ((unsigned)&LEDDUTY9*8)+1;
extern volatile    bit       LEDDUTY90       @ ((unsigned)&LEDDUTY9*8)+0;

/* Definitions for LEDDUTY10  register */
extern volatile    bit       LEDDUTY107      @ ((unsigned)&LEDDUTY10*8)+7;
extern volatile    bit       LEDDUTY106      @ ((unsigned)&LEDDUTY10*8)+6;
extern volatile    bit       LEDDUTY105      @ ((unsigned)&LEDDUTY10*8)+5;
extern volatile    bit       LEDDUTY104      @ ((unsigned)&LEDDUTY10*8)+4;
extern volatile    bit       LEDDUTY103      @ ((unsigned)&LEDDUTY10*8)+3;
extern volatile    bit       LEDDUTY102      @ ((unsigned)&LEDDUTY10*8)+2;
extern volatile    bit       LEDDUTY101      @ ((unsigned)&LEDDUTY10*8)+1;
extern volatile    bit       LEDDUTY100      @ ((unsigned)&LEDDUTY10*8)+0;

/* Definitions for LEDDUTY11  register */
extern volatile    bit       LEDDUTY117      @ ((unsigned)&LEDDUTY11*8)+7;
extern volatile    bit       LEDDUTY116      @ ((unsigned)&LEDDUTY11*8)+6;
extern volatile    bit       LEDDUTY115      @ ((unsigned)&LEDDUTY11*8)+5;
extern volatile    bit       LEDDUTY114      @ ((unsigned)&LEDDUTY11*8)+4;
extern volatile    bit       LEDDUTY113      @ ((unsigned)&LEDDUTY11*8)+3;
extern volatile    bit       LEDDUTY112      @ ((unsigned)&LEDDUTY11*8)+2;
extern volatile    bit       LEDDUTY111      @ ((unsigned)&LEDDUTY11*8)+1;
extern volatile    bit       LEDDUTY110      @ ((unsigned)&LEDDUTY11*8)+0;

/* Definitions for LEDDUTY12  register */
extern volatile    bit       LEDDUTY127      @ ((unsigned)&LEDDUTY12*8)+7;
extern volatile    bit       LEDDUTY126      @ ((unsigned)&LEDDUTY12*8)+6;
extern volatile    bit       LEDDUTY125      @ ((unsigned)&LEDDUTY12*8)+5;
extern volatile    bit       LEDDUTY124      @ ((unsigned)&LEDDUTY12*8)+4;
extern volatile    bit       LEDDUTY123      @ ((unsigned)&LEDDUTY12*8)+3;
extern volatile    bit       LEDDUTY122      @ ((unsigned)&LEDDUTY12*8)+2;
extern volatile    bit       LEDDUTY121      @ ((unsigned)&LEDDUTY12*8)+1;
extern volatile    bit       LEDDUTY120      @ ((unsigned)&LEDDUTY12*8)+0;

/* Definitions for LEDDUTY13  register */
extern volatile    bit       LEDDUTY137      @ ((unsigned)&LEDDUTY13*8)+7;
extern volatile    bit       LEDDUTY136      @ ((unsigned)&LEDDUTY13*8)+6;
extern volatile    bit       LEDDUTY135      @ ((unsigned)&LEDDUTY13*8)+5;
extern volatile    bit       LEDDUTY134      @ ((unsigned)&LEDDUTY13*8)+4;
extern volatile    bit       LEDDUTY133      @ ((unsigned)&LEDDUTY13*8)+3;
extern volatile    bit       LEDDUTY132      @ ((unsigned)&LEDDUTY13*8)+2;
extern volatile    bit       LEDDUTY131      @ ((unsigned)&LEDDUTY13*8)+1;
extern volatile    bit       LEDDUTY130      @ ((unsigned)&LEDDUTY13*8)+0;

/* Definitions for LEDDUTY14  register */
extern volatile    bit       LEDDUTY147      @ ((unsigned)&LEDDUTY14*8)+7;
extern volatile    bit       LEDDUTY146      @ ((unsigned)&LEDDUTY14*8)+6;
extern volatile    bit       LEDDUTY145      @ ((unsigned)&LEDDUTY14*8)+5;
extern volatile    bit       LEDDUTY144      @ ((unsigned)&LEDDUTY14*8)+4;
extern volatile    bit       LEDDUTY143      @ ((unsigned)&LEDDUTY14*8)+3;
extern volatile    bit       LEDDUTY142      @ ((unsigned)&LEDDUTY14*8)+2;
extern volatile    bit       LEDDUTY141      @ ((unsigned)&LEDDUTY14*8)+1;
extern volatile    bit       LEDDUTY140      @ ((unsigned)&LEDDUTY14*8)+0;

/* Definitions for LEDDUTY15  register */
extern volatile    bit       LEDDUTY157      @ ((unsigned)&LEDDUTY15*8)+7;
extern volatile    bit       LEDDUTY156      @ ((unsigned)&LEDDUTY15*8)+6;
extern volatile    bit       LEDDUTY155      @ ((unsigned)&LEDDUTY15*8)+5;
extern volatile    bit       LEDDUTY154      @ ((unsigned)&LEDDUTY15*8)+4;
extern volatile    bit       LEDDUTY153      @ ((unsigned)&LEDDUTY15*8)+3;
extern volatile    bit       LEDDUTY152      @ ((unsigned)&LEDDUTY15*8)+2;
extern volatile    bit       LEDDUTY151      @ ((unsigned)&LEDDUTY15*8)+1;
extern volatile    bit       LEDDUTY150      @ ((unsigned)&LEDDUTY15*8)+0;

#endif

