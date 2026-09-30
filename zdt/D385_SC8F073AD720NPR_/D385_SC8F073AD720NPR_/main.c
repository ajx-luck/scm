#include <sc.h>


#ifndef _XTAL_FREQ
#define _XTAL_FREQ 8000000			//8MHz,ʹ��������ʱ�������붨����Ƶ��
									//����16M��Ĵ˲���Ϊ16000000
#endif
#define     POWER_RATIO  	(4096UL*1.2*1000)
#define		uchar		unsigned char
#define		u8t		unsigned char
#define		uint			unsigned int
#define		u16t			unsigned int
#define		ulong		unsigned long

#define		IO1 	RB3
#define		IO2		RB4

#define		LED1		RA1
#define		LED2		RA0
#define		LED3		RC1
#define		LED4		RB6
#define		LED5		RA2
#define		LED6		RA7

volatile unsigned char MainTime;
volatile bit	B_MainLoop,B_OnOff;
const static unsigned int modeParams[8][3]=
{
	{500,250,210},    // 模式5: 600毫秒周期, PWM 300ms
	{360,180,150},    // 模式6: 500毫秒周期, PWM 350ms
	{300,150,100},   // 模式1: 1000毫秒周期, PWM 100ms
	{280,140,110},    // 模式7: 400毫秒周期, PWM 400ms
};

u8t IntFlag = 0;
u8t	chrgFlag = 0;
u16t  R_AIN2_DATA;	
u8t R_AIN2_DATA_LB;
u8t intCount = 0;
u8t	intCount3 = 0;
u16t sleepTime = 0;
u8t count200ms = 0;
u8t count1s = 0;
u16t count5s = 0;
u16t count900s = 0;
u8t workStep = 0;
u8t	longPressFlag = 0;
u8t keyCount = 0;
u8t keyCount2 = 0;
u8t keyCount3 = 0;

u8t batValue = 0;
u8t workDuty = 0;
u8t preBatValue = 0;
u16t closeCount = 0;
u16t firstShowCount = 0;
u8t maxduty = 0;
u8t chrgFullFlag = 0;
u8t fullTime = 0;
u8t subTime = 0;
u8t addMax = 0;
u8t addTime = 0;
u8t lowATime = 0;
u8t highATime = 0;
u8t chrgWaitTime = 0;
u8t checkTime = 0;
u16t	count10s = 0;
u8t		countHalfFull = 0;
u16t tempData = 0;
u8t	intCount10 = 0;
u8t chrgMode = 0;	//0Ϊ0.15A ���� 1Ϊ0.8A���� 2Ϊ8.3V��ѹ
u8t	chrgBatCount = 0;
u8t	lockCount = 0;
u8t	reChrgCount = 0;
u8t chrgMaxAD = 0;
u8t chrgMaxDuty = 0;
u8t	fullCount = 0;
u8t protectFlag = 0;
u16t	chrgAD = 0;
u8t	firstCheckTime = 0;
u8t	closeTime = 0;
u16t			sumBatValue = 0;
u8t	beepTime = 0;
u8t	modelStep = 0;
u8t	showWorkFlag = 0;
u8t	shanshuoTime = 0;
u8t	showWorkTime = 0;
u16t	workTime = 0;
u8t	motorPWMFlag = 0;
u8t	chrgPWMFlag = 0;
u8t lowBatTime = 0;
u8t	lowBatFlag = 0;
u8t	keyNum = 0;
u8t	count500ms = 0;
u8t	motorStep = 0;
u8t	dlStep = 0;
u8t	hotStep = 0;
u8t	motorDuty = 0;
u16t	zqTime = 0;
u8t		stopFlag = 0;
u8t		stopTime = 0;
u16t		xdTime = 0;		//һС�δ���
u16t		waitTime = 0;
u16t	hotData = 0;
u8t	count100us = 0;
u8t	workMode = 0;
u8t		intensity = 1;      
u16t		pwmTime = 100;
u16t zqMaxTime = 0;
u16t halfTime = 0; 
u8t		ledStep = 0;
u8t		jcTime = 0;    

#define  C_ONOFF  0x01
#define  C_Timer1  0x02
#define  C_RXOK   0x04



volatile unsigned int adresult;
volatile unsigned int result;
volatile unsigned char test_adc;
volatile unsigned int power_ad;

void Sleep_Mode();
unsigned char ADC_Sample(unsigned char adch, unsigned char adldo);
void pwmOff();
void pwmOn();
void checkJiecuAD();


void delay(int);
void gotoSleep();
void pwm1Stop();
void pwm1Init();
void initSys();
void checkBatAD();
void checkKeyAD();
void pwm2Init();
void chrgCtr();
void keyCtr();
char keyRead(char keyStatus);
char keyRead2(char keyStatus);
void pwm2Stop();
void workCtr();
void refreshNub();
void ledCtr();
void fRxDecoed(void);
void fRxFun(void);
void keyAdd();
void keySub();
void setMode(u16t zqMaxTime,u16t halfTime,u8t pwmTime);


//ϵͳ��ʼ��
void Init_System()
{
	asm("nop");
	asm("clrwdt");
	INTCON = 0;				//��ֹ�ж�
	OSCCON = 0X72;			//������Ϊ8M
	OPTION_REG = 0;
	
	
	//��ʱ�ȴ���Դ��ѹ�ȶ�
//ʱԴѹ
	//DelayXms(200);
	TRISA = 0x60;
	PORTA = 0x87;
	WPUA = 0x20;
	TRISB = 0xA4;
	PORTB = 0x40;
	WPUB = 0x20;
	TRISC = 0x00;
	PORTC = 0x02;

	PIE1 = 2;
	PR2 = 100;				//8M�½�TMR2����Ϊ125us�ж�
	//T2CON = 5;				//ʹ�ܶ�ʱ��2
	T2CON = 5;
	INTCON = 0XC0;			//ʹ���ж�
	ADCON0 = 0X41;
	ADON = 1;
	ADCON1 = 0x00;
}


/**********************************************************
�������ƣ�Refurbish_Sfr
�������ܣ�ˢ��һЩ���⹦�ܼĴ���
��ڲ�������
���ڲ�������
��    ע��ÿ��һ��ʱ��ˢ��һ��SFR����ǿ����������
**********************************************************/
void Refurbish_Sfr() 
{
	//ˢ���ж���ؿ��ƼĴ���
	PIE1 = 2;
	PR2 = 100;
	INTCON = 0XC0;
	if (5 != T2CON)
		T2CON = 5;
}


/***********************************************************
�жϷ�����
***********************************************************/
void interrupt Isr_Timer()
{
	if(TMR2IF)				//��ֻʹ����һ���ж�Դ,������ȥ�ж�
	{
		TMR2IF = 0;
		count100us = 1;
		if(++intCount10 >= 3)
		{
			intCount10 = 0;
			
			if(beepTime > 0)
			{
				PORTA ^= 0x08;
			}
			else
			{
				PORTA &= 0xF7;
			}
		}
		
		if(++MainTime >= 100)	//�������ѡ��Ĵ���·���ʹ�������ѡ��ɨ��һ�ΰ�����ʱ��
		{						//һ��103���ݣ�8·������8M��Ƶ���ʱ��Լ4ms����ɨ��һ�ε�ʱ���ѡ5ms
			MainTime = 0;
			B_MainLoop = 1;
			if(++count1s >= 100)
			{
				count1s = 0;
			}
		}

		
	}
	else
	{
		PIR1 = 0;
	}
	
}

/***********************************************
�������ƣ�Sleep_Mode
�������ܣ���������ģʽ
��ڲ�������
���ڲ�������
��ע��
************************************************/
void Sleep_Mode()
{
	INTCON = 0;		
	
	OPTION_REG = 0;

	TRISA = 0x60;
	PORTA = 0x87;
	WPUA = 0x20;
	TRISB = 0xA4;
	PORTB = 0x40;
	WPUB = 0x20;
	TRISC = 0x00;
	PORTC = 0x02;
	
   	ADCON0 = 0;					//�ر�����ģ��
	ADCON1 = 0;
	
	PWMCON0 = 0;
		
	OSCCON = 0X70;				//������Ϊ8M,�ر�WDT����ע��оƬ����ѡ����WDT����ѡΪDISABLE,�����޷������ص�WDT
	T2CON = 0;					//�رն�ʱ��2
	IOCA = 0B00100000;			//����RA0��IO��ƽ�仯�ж�
	IOCB = 0B00100100;			//����RB3��IO�ڵ�ƽ�仯�ж�
	
	RAIE = 1;					//����PORTA��IO��ƽ�仯�ж�
	RBIE = 1;
	PEIE = 1;					//Ҫ��RORTA�жϻ��ѣ���PEIE������Ϊ1
	//RBIE = 1;					//����PORTB��ƽ�仯�ж�
	GIE = 0;					//���Ѻ�ִ��SLEEP�����;
	

	PORTA;						//��PORTAֵ������,�õ�ƽ�仯�жϱ���ִ����һ��
	RAIF = 0;					//��PORTA�жϱ�־λ
	RBIF = 0;
	PORTB;						//��PORTBֵ������	
	//RBIF = 0;					//��PORTB�жϱ�־λ		
	asm("clrwdt");

	asm("sleep");				//��������ģʽ
	
	asm("nop");
	asm("clrwdt");
	if(RAIF)  RAIF = 0;			//���жϱ�־
	if(RBIF)  RBIF = 0;			//���жϱ�־
	Init_System();
}



/**********************************************************
�������ƣ�AD_Sample
�������ܣ�AD���
��ڲ�����adch - ���ͨ��
���ڲ�������
��    ע������ͨ������������Ϊ�����
	      ����10��,ȡ�м�˴ε�ƽ��ֵΪ�����������adresult��

	      adch Ϊ����ADͨ�� 0-15��31
             31  ����ڲ�1.2V
	
 		  adldo =5,�����ڲ�LDO 2V ��ΪADC �ο�
 		  adldo =6,�����ڲ�LDO 2.4V ��ΪADC �ο�
		  adldo =7,�����ڲ�LDO 3V ��ΪADC �ο�
 		  adldo =0,VDD ��ΪADC �ο�
 		  ADת����������
 		  ADC�ο���ѹ��VDD�л���LDOʱ��Ҫ��ʱ100us���ϣ����ܽ���ADת��
**********************************************************/
unsigned char ADC_Sample(unsigned char adch, unsigned char adldo) 
{
	volatile unsigned long adsum = 0;
	volatile unsigned int admin = 0, admax = 0;
	volatile unsigned int ad_temp = 0;

	if ((!LDO_EN) && (adldo & 0x04) ) 
	{
								//���AD�ο���VDD�����ڲ�LDO����Ҫ��ʱ100US����
		ADCON1 = adldo;			//�����,ADֵȡ12λ
		__delay_us(100);		//IDE������ʱ��������ʱ100us
	} 
	else
		ADCON1 = adldo;			//���ADCON1.7(ADFM)=1Ϊ�Ҷ��룬,ADֵȡ10λ

	if(adch & 0x10) 
	{
		CHS4 = 1;
		adch &= 0x0f;
	}
	unsigned char i = 0;
	for (i = 0; i < 10; i++) 
	{
		ADCON0 = (unsigned char)(0X41 | (adch << 2));	//16��Ƶ�������ƵΪ16M�������ѡ16��Ƶ������
		asm("nop");
		asm("nop");
		asm("nop");
		asm("nop");				//ѡ��ͨ��������ʱ1uS����
		GODONE = 1;				//��ʼת��

		unsigned char j = 0;
		while (GODONE) 
		{
			__delay_us(2);		//��ʱ2us(���������ú���)
			
			if (0 == (--j))		//��ʱ0.5ms��û��ADת����������������
			return 0;
		}

		ad_temp = (unsigned int)((ADRESH << 4) + (ADRESL >> 4));	//����12λADֵ

		if (0 == admax) 
		{
			admax = ad_temp;
			admin = ad_temp;
		} 
		else if (ad_temp > admax)
			admax = ad_temp;				//AD�������ֵ
		else if (ad_temp < admin)
			admin = ad_temp;				//AD������Сֵ

		adsum += ad_temp;
	}
		adsum -= admax;
		if (adsum >= admin)
			adsum -= admin;
		else
			adsum = 0;

		adresult = adsum >> 3;		//8��ƽ��ֵ��Ϊ���ս��

		adsum = 0;
		admin = 0;
		admax = 0;
		return 0xA5;
		
}




void checkKeyAD()
{

	test_adc = ADC_Sample(12, 0);
	if (0xA5 == test_adc)
	{
		 if(adresult < 150)
		 {
			keyNum = 1;
		 }
		 else
		 {
			keyNum = 2;
		 }
		

	}
	
}



void checkBatAD()
{

	test_adc = ADC_Sample(31, 0);
	if (0xA5 == test_adc)
	{
		tempData = adresult;
		

	}
	
}

void checkJiecuAD()
{
	test_adc = ADC_Sample(15, 5);
	if (0xA5 == test_adc)
	{
		hotData = adresult;
		

	}
}



//�缫Ƭ���
void pwmOn()
{
	if(chrgPWMFlag)
	{
		return;
	}
	chrgPWMFlag = 1; 
	PWMTH = 0x00;
	PWMT4L = 133;
	PWMD4L = 100;
	PWMCON1 = 0xC0;
	PWMCON2 = 0x00;
	PWMCON0 |= 0x70;
}

void pwmOff()
{
	PWMD4L = 0;
	PWMCON0 &= 0xEF;
	PORTA &= 0xEF;
	chrgPWMFlag = 0;
}


void chrgCtr()
{
	if(0x04 & PORTB)
	{
		//�����
		chrgFlag = 1;
		dlStep = 0;
		lowBatTime = 0;
		lowBatFlag = 0;
		if(0x20 & PORTB)
		{
			if(++chrgWaitTime > 200)
			{
				chrgWaitTime = 0;
				chrgFullFlag = 1;
			}
		}
		else
		{
			chrgWaitTime = 0;
		}
		if(chrgFullFlag)
		{
			ledStep = 3;
		}
		else if(count1s == 0)
		{
			if(++ledStep > 3)
			{
				ledStep = 1;
			}
		}
		
	}
	else 
	{

		chrgWaitTime = 0;
		chrgFullFlag = 0;
		chrgFlag = 0;
		if(tempData > 1638)
		{
			if(++lowBatTime > 200)
			{
				lowBatTime = 0;
				lowBatFlag = 1;
			}
		}
		else
		{
			lowBatTime = 0;
		}
		if(dlStep >= 7)
		{
			ledStep = 3;
		}
		else if(dlStep >= 4)
		{
			ledStep = 2;
		}
		else if(dlStep >= 1)
		{
			ledStep = 1;
		}
		else
		{
			ledStep = 0;
		}
		
	}
}


void setMode(u16t zqMaxTime,u16t halfTime,u8t pwmTime)
{

	if(zqTime < pwmTime)
	{
		//pwmOn();
		IO1 = 0;
		IO2 = 0;
	}
	else if(zqTime == pwmTime)
	{
		//pwmOff();
		IO1 = 1;
		IO2 = 0;
	}
	else if(zqTime == (pwmTime+1))
	{
		IO1 = 0;
		IO2 = 1;
	}
	else if(zqTime < halfTime)
	{
		IO1 = 0;
		IO2 = 0;
	}
	else if(zqTime < halfTime+pwmTime)
	{
		//pwmOn();
		IO1 = 0;
		IO2 = 0;
	}
	else if(zqTime == (halfTime + pwmTime))
	{
		//pwmOff();
		IO1 = 0;
		IO2 = 1;
	}
	else if(zqTime == (halfTime + (pwmTime + 1)))
	{
		IO1 = 1;
		IO2 = 0;
	}
	else
	{
		IO1 = 0;
		IO2 = 0;
	}

	if(++zqTime >= zqMaxTime)
	{
		zqTime = 0;
		xdTime++;
	}
}

void ledCtr()
{
	
	if(dlStep > 0)
	{
		LED4 = 0;
		LED5 = 0;
		LED6 = 0;
		if(ledStep == 3)
		{
			LED3 = 0;
		}
		else
		{
			LED3 = 1;
		}
		if(ledStep == 2)
		{
			LED2 = 0;
		}
		else
		{
			LED2 = 1;
		}
		if(ledStep == 1)
		{
			LED1 = 0;
		}
		else
		{
			LED1 = 1;
		}
	}
	else
	{
		if(ledStep >= 3)
		{
			LED3 = 0;
		}
		else
		{
			LED3 = 1;
		}
		if(ledStep >= 2)
		{
			LED2 = 0;
		}
		else
		{
			LED2 = 1;
		}
		if(ledStep >= 1)
		{
			LED1 = 0;
		}
		else
		{
			LED1 = 1;
		}
		
		LED4 = 1;
		LED5 = 1;
		LED6 = 1;
	}
}


void workCtr()
{
		if(beepTime > 0)
    	{
    		beepTime--;
    	}
    	else
    	{
    		PORTA &= 0xF7;
    	}
    	if(firstShowCount > 0)
    	{
    		firstShowCount--;
			PORTA &= 0x08;
			PORTB = 0x00;
			PORTC = 0x00;
    	}

		if(dlStep > 0)
		{
			checkJiecuAD();
			if(hotData > 550 + (dlStep*60))
			{
				pwmOff();
			}
			else
			{
				pwmOn();
			}
		}


		if(count1s == 0)
		{
			if(dlStep)
			{
				if(++count900s >= 600)
				{
					count900s = 0;
					dlStep = 0;
					beepTime = 50;
				}
			}
			else
			{
				count900s = 0;
			}
		}
		
}


char keyRead(char keyStatus)	
{ 
	if(keyStatus)
	{
		keyCount++;
		if(keyCount >= 120)		//1.2
		{
			keyCount = 120;
			if(longPressFlag == 0)
			{
				longPressFlag = 1;
				return 2;
			}
		}
	}
	else
	{
		if(keyCount >= 120)
		{
			keyCount = 0;
			longPressFlag = 0;
			return	0;
		}
		else if(keyCount >= 5)
		{
			keyCount = 0;
			return	1;
		}
		keyCount = 0;
		longPressFlag = 0;
	}
	return 0;
}

char keyRead2(char keyStatus)	
{ 
	if(keyStatus)
	{
		keyCount2++;
		if(keyCount2 >= 120)
		{
			keyCount2 = 120;
		}
	}
	else
	{
		if(keyCount2 >= 5)
		{
			keyCount2 = 0;
			return	1;
		}
		keyCount2 = 0;
	}
	return 0;
}

char keyRead3(char keyStatus)	
{ 
	if(keyStatus)
	{
		keyCount3++;
		if(keyCount3 >= 120)
		{
			keyCount3 = 120;
		}
	}
	else
	{
		if(keyCount3 >= 5)
		{
			keyCount3 = 0;
			return	1;
		}
		keyCount3 = 0;
	}
	return 0;
}


void keyCtr()
{
	char kclick = keyRead(0x20 & (~PORTA));	//RA5
	if(kclick == 2)
	{
		beepTime = 50;
		if(dlStep > 0)
		{
			dlStep = 0;
		}
		else
		{
			dlStep = 1;
		}
	}
	else if(kclick == 1 && dlStep > 0)
	{
		beepTime = 50;
		if(++dlStep > 10)
		{
			dlStep = 1;
		}
	}
	
}




void main()
{

	Init_System();
	beepTime = 50;
	firstShowCount = 200;
	while(1)
	{

		if(count100us)
		{
			count100us = 0;
			if(dlStep > 0)
            {
				zqMaxTime = modeParams[0][0];
                halfTime = modeParams[0][1];
                u16t basePwmTime = modeParams[0][2]; 
                pwmTime = basePwmTime; 
                setMode(zqMaxTime, halfTime, pwmTime);
            }
            else
            {
                pwmOff();
                IO1 = 0;
                IO2 = 0;
            }
		}
		if(B_MainLoop)
		{
			B_MainLoop = 0;
			CLRWDT();
			if(chrgFlag == 0)
				keyCtr();
			workCtr();
			chrgCtr();
			if(firstShowCount == 0)
			{
				ledCtr();
			}
			if(PORTB & 0x10)
			{
				checkBatAD();
			}
			if(dlStep == 0 && keyCount == 0 && chrgFlag == 0 && firstShowCount == 0)
			{
				
				if(++sleepTime > 250)
				{
					sleepTime = 0;
					Sleep_Mode();
				}
			}
			else
			{
				sleepTime = 0;
			}
			
			
		}
	}
}