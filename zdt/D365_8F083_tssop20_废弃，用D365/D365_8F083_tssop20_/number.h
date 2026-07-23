#ifndef	__NUMBER__
#define __NUMBER__
#define		uchar		unsigned char
#define		u8t		unsigned char
#define		uint			unsigned int
#define		u16t			unsigned int
#define		ulong		unsigned long


#define		A_LED6						 RC1
#define		A_LED5						 RA0
#define		A_LED4						 RA1
#define		A_LED3						 RA2
#define		A_LED2						 RA3
#define		A_LED1						 RA4


#define		A_LED6_OUT					 TRISC	&= 0xFD
#define		A_LED5_OUT					 TRISA	&= 0xFE
#define		A_LED4_OUT					 TRISA	&= 0xFD
#define		A_LED3_OUT					 TRISA	&= 0xFB
#define		A_LED2_OUT					 TRISA	&= 0xF7
#define		A_LED1_OUT					 TRISA	&= 0xEF









void refreshLed();
void DelayUs(uchar Time);
void DelayMs(uchar Time);
 void DelayS(uchar Time);

#endif