#include <sc.h>
#include	"number.h";

#ifndef _XTAL_FREQ
#define _XTAL_FREQ 8000000			//8MHz,使用内置延时函数必须定义主频，
									//如用16M需改此参数为16000000
#endif
#define     POWER_RATIO  	(4096UL*1.2*1000)
#define		uchar		unsigned char
#define		u8t		unsigned char
#define		uint			unsigned int
#define		u16t			unsigned int
#define		ulong		unsigned long

#define		IO1 	RB6
#define		IO2		RB7

const static unsigned char numArray[]={0x3f,0x06,0x5b,0x4f,0x66,0x6d,0x7d,0x07,0x7f,0x6f,0x73,0x76,0x50};

volatile unsigned char MainTime;
volatile bit	B_MainLoop,B_OnOff;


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
u8t chrgWaitTime = 0;
u8t keyCount3 = 0;

u8t batValue = 0;
u16t firstShowCount = 0;;
u8t chrgFullFlag = 0;
u16t tempData = 0;
u8t	intCount10 = 0;
u8t protectFlag = 0;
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
u8t	ledStep = 0;
u8t	hotStep = 0;
u16t	hotData = 0;
u8t	count100us = 0;
u8t	workMode = 0;     
u8t		pwmTime = 0;
u8t	ledDuty = 0;
u8t	duty1 = 0;
u8t	duty2 = 0;
u8t	duty3 = 0;
u8t	duty4 = 0;
u8t	batStep = 0;
u8t	lhTime = 0;

extern u8t		showNumAShi;
extern u8t		showNumAge;
extern u8t		showModeStep;
extern u8t		showBatStep;     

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
void checkHotAD();
void showCtr();
void pwmCtr();

//系统初始化
void Init_System()
{
	asm("nop");
	asm("clrwdt");
	INTCON = 0;				//禁止中断
	OSCCON = 0X72;			//配置振荡为8M
	OPTION_REG = 0;
	
	
	//延时等待电源电压稳定
	//DelayXms(200);
	TRISA = 0xC0;
	PORTA = 0x00;
	WPUA = 0x00;
	TRISB = 0x00;
	PORTB = 0;
	WPUB = 0x00;
	TRISC = 0x01;
	PORTC = 0x00;

	PIE1 = 2;
	PR2 = 100;				//8M下将TMR2设置为125us中断
	//T2CON = 5;				//使能定时器2
	T2CON = 5;
	INTCON = 0XC0;			//使能中断
	ADCON0 = 0X41;
	ADON = 1;
	ADCON1 = 0x00;
}


/**********************************************************
函数名称：Refurbish_Sfr
函数功能：刷新一些特殊功能寄存器
入口参数：无
出口参数：无
备    注：每隔一定时间刷新一次SFR可增强抗干扰能力
**********************************************************/
void Refurbish_Sfr() 
{
	//刷新中断相关控制寄存器
	PIE1 = 2;
	PR2 = 100;
	INTCON = 0XC0;
	if (5 != T2CON)
		T2CON = 5;
}


/***********************************************************
中断服务函数
***********************************************************/
void interrupt Isr_Timer()
{
	if(TMR2IF)				//若只使能了一个中断源,可以略去判断
	{
		TMR2IF = 0;
		
		if(++MainTime >= 100)	//需根据你选择的触摸路数和触摸电容选择扫描一次按键的时间
		{						//一般103电容，8路触摸，8M主频检测时间约4ms，故扫描一次的时间可选5ms
			MainTime = 0;
			B_MainLoop = 1;
			if(++count1s >= 100)
			{
				count1s = 0;
			}
		}
		refreshLed();
		pwmCtr();
	}
	else
	{
		PIR1 = 0;
	}
	
}

/***********************************************
函数名称：Sleep_Mode
函数功能：进入休眠模式
入口参数：无
出口参数：无
备注：
************************************************/
void Sleep_Mode()
{
	INTCON = 0;		
	
	OPTION_REG = 0;

	TRISA = 0xC0;
	PORTA = 0x00;
	WPUA = 0x00;
	TRISB = 0x00;
	PORTB = 0;
	WPUB = 0x00;
	TRISC = 0x01;
	PORTC = 0;
	
   	ADCON0 = 0;					//关闭所有模块
	ADCON1 = 0;
	
	PWMCON0 = 0;
		
	OSCCON = 0X70;				//配置振荡为8M,关闭WDT，需注意芯片工程选项里WDT必须选为DISABLE,否则无法软件关掉WDT
	T2CON = 0;					//关闭定时器2
	IOCA = 0B01000000;			//允许RA0的IO电平变化中断
	IOCB = 0B00000001;			//允许RB3的IO口电平变化中断
	
	RAIE = 1;					//允许PORTA的IO电平变化中断
	RBIE = 1;
	PEIE = 1;					//要用RORTA中断唤醒，则PEIE必须设为1
	//RBIE = 1;					//允许PORTB电平变化中断
	GIE = 0;					//唤醒后执行SLEEP后程序;
	

	PORTA;						//读PORTA值并锁存,用电平变化中断必须执行这一步
	RAIF = 0;					//清PORTA中断标志位
	RBIF = 0;
	PORTB;						//读PORTB值并锁存	
	//RBIF = 0;					//清PORTB中断标志位		
	asm("clrwdt");

	asm("sleep");				//进入休眠模式
	
	asm("nop");
	asm("clrwdt");
	if(RAIF)  RAIF = 0;			//清中断标志
	//if(RBIF)  RBIF = 0;			//清中断标志
	Init_System();
}



/**********************************************************
函数名称：AD_Sample
函数功能：AD检测
入口参数：adch - 检测通道
出口参数：无
备    注：采样通道需自行设置为输入口
	      采样10次,取中间八次的平均值为采样结果存于adresult中

	      adch 为输入AD通道 0-15，31
             31  检测内部1.2V
	
 		  adldo =5,开启内部LDO 2V 作为ADC 参考
 		  adldo =6,开启内部LDO 2.4V 作为ADC 参考
		  adldo =7,开启内部LDO 3V 作为ADC 参考
 		  adldo =0,VDD 作为ADC 参考
 		  AD转换结果左对齐
 		  ADC参考电压从VDD切换到LDO时需要延时100us以上，才能进行AD转换
**********************************************************/
unsigned char ADC_Sample(unsigned char adch, unsigned char adldo) 
{
	volatile unsigned long adsum = 0;
	volatile unsigned int admin = 0, admax = 0;
	volatile unsigned int ad_temp = 0;

	if ((!LDO_EN) && (adldo & 0x04) ) 
	{
								//如果AD参考从VDD换到内部LDO，需要延时100US以上
		ADCON1 = adldo;			//左对齐,AD值取12位
		__delay_us(100);		//IDE内置延时函数，延时100us
	} 
	else
		ADCON1 = adldo;			//如果ADCON1.7(ADFM)=1为右对齐，,AD值取10位

	if(adch & 0x10) 
	{
		CHS4 = 1;
		adch &= 0x0f;
	}
	unsigned char i = 0;
	for (i = 0; i < 10; i++) 
	{
		ADCON0 = (unsigned char)(0X41 | (adch << 2));	//16分频，如果主频为16M，则必须选16分频或以上
		asm("nop");
		asm("nop");
		asm("nop");
		asm("nop");				//选择通道后需延时1uS以上
		GODONE = 1;				//开始转换

		unsigned char j = 0;
		while (GODONE) 
		{
			__delay_us(2);		//延时2us(编译器内置函数)
			
			if (0 == (--j))		//延时0.5ms仍没有AD转换结束，跳出程序
			return 0;
		}

		ad_temp = (unsigned int)((ADRESH << 4) + (ADRESL >> 4));	//计算12位AD值

		if (0 == admax) 
		{
			admax = ad_temp;
			admin = ad_temp;
		} 
		else if (ad_temp > admax)
			admax = ad_temp;				//AD采样最大值
		else if (ad_temp < admin)
			admin = ad_temp;				//AD采样最小值

		adsum += ad_temp;
	}
		adsum -= admax;
		if (adsum >= admin)
			adsum -= admin;
		else
			adsum = 0;

		adresult = adsum >> 3;		//8次平均值作为最终结果

		adsum = 0;
		admin = 0;
		admax = 0;
		return 0xA5;
		
}




void checkKeyAD()
{

	test_adc = ADC_Sample(6, 0);
	if (0xA5 == test_adc)
	{
		 if(adresult < 150)
		 {
			keyNum = 1;
		 }
		 else if(adresult < 450)
		 {
			keyNum = 2;
		 }
		 else if(adresult < 800)
		 {
			keyNum = 3;
		 }

	}
	
}



void checkBatAD()
{

	test_adc = ADC_Sample(31, 0);
	if (0xA5 == test_adc)
	{
		tempData = adresult;
		volatile unsigned long power_temp;
			
		power_temp = (unsigned long)((POWER_RATIO)/adresult);		//1.2*4096/AD=VDD，参数放大1000倍 
		power_ad = (unsigned int)(power_temp);		//通过内部基准电压推出芯片VDD电压
		
	}
	
}

void checkHotAD()
{
	test_adc = ADC_Sample(7, 0);
	if (0xA5 == test_adc)
	{
		hotData = adresult;
		

	}
}



//电极片充电
void pwmOn()
{
	if(chrgPWMFlag)
	{
		return;
	}
	chrgPWMFlag = 1; 
	PWMTH = 0x00;
	PWMT4L = 100;
	//PWMD01H = 0x00;
	PWMD4L = 25*ledStep;
	PWMCON1 = 0xC0;
	PWMCON2 = 0x00;
	PWMCON0 |= 0x90;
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
	if(0x01 & PORTC)
	{
		//充电中
		chrgFlag = 1;
		workStep = 0;
		motorStep = 0;
		hotStep = 0;
		ledStep = 0;
		lowBatTime = 0;
		lowBatFlag = 0;
		if(power_ad > 4150)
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
		if(power_ad > 3000)
		{
			if(batStep < (1 + ((power_ad-3000)/400)))
			{
				batStep++;
			}
		}
		else
		{
			batStep = 0;
		}
		
	}
	else 
	{

		chrgWaitTime = 0;
		chrgFullFlag = 0;
		chrgFlag = 0;
		//未充电
		if(power_ad < 3000)
		{
			if(++lowBatTime > 200)
			{
				lowBatTime = 0;
				lowBatFlag = 1;
				workStep = 0;
				motorStep = 0;
				hotStep = 0;
				ledStep = 0;
			}
		}
		else
		{
			lowBatTime = 0;
		}
		if(batStep > (1 + ((power_ad-3000)/400)))
		{
			batStep--;
		}
		
	}
}

//模式1 4个轮流输出
void setMode(u16t maxTime,u8t halfTime,u8t waitTime,u8t	curDuty)
{
	u16t tempTime = 0;
	if(workTime < maxTime)
	{
		tempTime = workTime;
		if(tempTime < halfTime)
		{
			duty1 = 0;
			duty2 = curDuty;
			duty3 = 0;
			duty4 = 0;
		}
		else if(tempTime < (halfTime + waitTime))
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = 0;
			duty4 = 0;
		}
		else if(tempTime < ((halfTime*2) + waitTime))
		{
			duty1 = 0;
			duty2 = curDuty;
			duty3 = 0;
			duty4 = 0;
		}
		else
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = 0;
			duty4 = 0;
		}
	}
	else if(workTime < maxTime*2)
	{
		tempTime = workTime - maxTime;
		if(tempTime < halfTime)
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = curDuty;
			duty4 = 0;
		}
		else if(tempTime < (halfTime + waitTime))
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = 0;
			duty4 = 0;
		}
		else if(tempTime < ((halfTime*2) + waitTime))
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = curDuty;
			duty4 = 0;
		}
		else
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = 0;
			duty4 = 0;
		}
	}
	else if(workTime < maxTime*3)
	{
		tempTime = workTime - (maxTime*2);
		if(tempTime < halfTime)
		{
			duty1 = curDuty;
			duty2 = 0;
			duty3 = 0;
			duty4 = 0;
		}
		else if(tempTime < (halfTime + waitTime))
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = 0;
			duty4 = 0;
		}
		else if(tempTime < ((halfTime*2) + waitTime))
		{
			duty1 = curDuty;
			duty2 = 0;
			duty3 = 0;
			duty4 = 0;
		}
		else
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = 0;
			duty4 = 0;
		}
	}
	else if(workTime < maxTime*4)
	{
		tempTime = workTime - (maxTime*3);
		if(tempTime < halfTime)
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = 0;
			duty4 = curDuty;
		}
		else if(tempTime < (halfTime + waitTime))
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = 0;
			duty4 = 0;
		}
		else if(tempTime < ((halfTime*2) + waitTime))
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = 0;
			duty4 = curDuty;
		}
		else
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = 0;
			duty4 = 0;
		}
	}
	else
	{
		workTime = 0;
	}
}
//模式2	四个同时输出
void setMode2(u16t maxTime,u8t halfTime,u8t curDuty)
{
	if(workTime < maxTime)
	{
		if(workTime < halfTime)
		{
			duty1 = curDuty;
			duty2 = curDuty;
			duty3 = curDuty;
			duty4 = curDuty;
		}
		else
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = 0;
			duty4 = 0;
		}
	}
	else
	{
		workTime = 0;
	}
}
//模式3	2和4同时输出
void setMode3(u16t maxTime,u8t halfTime,u8t curDuty)
{
	if(workTime < maxTime)
	{
		if(workTime < halfTime)
		{
			duty1 = 0;
			duty2 = curDuty;
			duty3 = 0;
			duty4 = curDuty;
		}
		else
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = 0;
			duty4 = 0;
		}
	}
	else
	{
		workTime = 0;
	}
}
//模式4	1和3同时输出
void setMode4(u16t maxTime,u8t halfTime,u8t curDuty)
{
	if(workTime < maxTime)
	{
		if(workTime < halfTime)
		{
			duty1 = curDuty;
			duty2 = 0;
			duty3 = curDuty;
			duty4 = 0;
		}
		else
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = 0;
			duty4 = 0;
		}
	}
	else
	{
		workTime = 0;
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
    		PORTA &= 0xDF;
    	}
    	if(firstShowCount > 0)
    	{
    		firstShowCount--;
			if(power_ad > 3000)
			{
				if(batStep < (1 + ((power_ad-3000)/400)))
				{
					batStep++;
				}
			}
			else
			{
				batStep = 0;
			}
    	}
		
    
		
		if(count1s == 0)
		{
			if(workStep)
			{
				if(++count900s >= 1800)
				{
					count900s = 0;
					workStep = 0;
					motorStep = 0;
					hotStep = 0;
					ledStep = 0;
				}
			}
			else
			{
				count900s = 0;
			}
		}
		workTime++;
		if(motorStep == 1)
		{
			
			if(lhTime < 3)
			{
				setMode(52,26,0,6);
			}
			else if(lhTime < 6)
			{
				setMode(26,13,0,6);
			}
			else
			{
				setMode(16,8,0,6);
			}
			if(workTime == 0 && ++lhTime >= 9)
			{
				lhTime = 0;
			}
		}
		else if(motorStep == 2)
		{
			
			if(lhTime < 3)
			{
				setMode(50,21,4,6);
			}
			else if(lhTime < 6)
			{
				setMode(24,10,2,6);
			}
			else
			{
				setMode(16,6,2,6);
			}
			if(workTime == 0 && ++lhTime >= 9)
			{
				lhTime = 0;
			}
		}
		else if(motorStep == 3)
		{
			if(lhTime < 3)
			{
				setMode2(310,208,6);
			}
			else if(lhTime < 6)
			{
				setMode2(260,208,6);
			}
			else if(lhTime < 8)
			{
				setMode2(104,52,6);
			}
			else
			{
				setMode2(364,260,6);
			}
			if(workTime == 0 && ++lhTime >= 9)
			{
				lhTime = 0;
			}
		}
		else if(motorStep == 4)
		{
			if(lhTime < 3)
			{
				setMode2(310,208,6);
			}
			else if(lhTime < 6)
			{
				setMode3(156,104,6);
			}
			else 
			{
				setMode4(104,52,6);
			}
			if(workTime == 0 && ++lhTime >= 9)
			{
				lhTime = 0;
			}
		}
		else if(motorStep == 5)
		{
			if(lhTime < 1)
			{
				setMode2(240,156,6);
			}
			else if(lhTime < 2)
			{
				setMode2(168,84,6);
			}
			else if(lhTime < 3)
			{
				setMode2(240,156,6);
			}
			else if(lhTime < 4)
			{
				setMode3(240,156,6);
			}
			else if(lhTime < 5)
			{
				setMode3(168,84,6);
			}
			else if(lhTime < 6)
			{
				setMode3(240,156,6);
			}
			else if(lhTime < 7)
			{
				setMode4(240,156,6);
			}
			else if(lhTime < 8)
			{
				setMode4(168,84,6);
			}
			else if(lhTime < 9)
			{
				setMode4(240,156,6);
			}
			else if(lhTime < 10)
			{
				setMode4(84,84,6);
			}
			else if(lhTime < 11)
			{
				setMode3(84,84,6);
			}
			else if(lhTime < 12)
			{
				setMode4(84,84,6);
			}
			else if(lhTime < 13)
			{
				setMode3(84,84,6);
			}
			else if(lhTime < 14)
			{
				setMode4(84,84,6);
			}
			else if(lhTime < 15)
			{
				setMode3(84,84,6);
			}
			if(workTime == 0 && ++lhTime >= 15)
			{
				lhTime = 0;
			}
		}
		else if(motorStep == 6)
		{
			if(lhTime < 3)
			{
				setMode2(280,73,6);
			}
			else if(lhTime < 6)
			{
				setMode2(210,73,6);
			}
			else 
			{
				setMode2(104,73,6);
			}
			if(workTime == 0 && ++lhTime >= 10)
			{
				lhTime = 0;
			}
		}
		else
		{
			duty1 = 0;
			duty2 = 0;
			duty3 = 0;
			duty4 = 0;
		}
		
		if(ledStep > 0)
		{
			
			PWMD4L = 25*ledStep;
			if(ledStep == 4 && count1s < 50)
			{
				pwmOff();
			}
			else
			{
				pwmOn();
			}
		}
		else
		{
			pwmOff();
		}
		if(hotStep == 1)
		{
			checkHotAD();
			if(hotData > 3364)
			{
				RA3 = 0;
			}
			else
			{
				RA3 = 1;
			}
		}
		else if(hotStep == 2)
		{
			checkHotAD();
			if(hotData > 3473)
			{
				RA3 = 0;
			}
			else
			{
				RA3 = 1;
			}
		}
		else if(hotStep == 3)
		{
			checkHotAD();
			if(hotData > 3565)
			{
				RA3 = 0;
			}
			else
			{
				RA3 = 1;
			}
		}
		else
		{
			RA3 = 0;
		}
}


char keyRead(char keyStatus)	
{ 
	if(keyStatus)
	{
		checkKeyAD();
		keyCount++;
		if(keyCount >= 120)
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




void keyCtr()
{
	char kclick = keyRead(0x40 & (~PORTA));
	if(kclick == 2)
	{
		if(workStep > 0)
		{
			workStep = 0;
			motorStep = 0;
			hotStep = 0;
			ledStep = 0;
		}
		else
		{
			workStep = 1;
			motorStep = 1;
		}
	}
	else if(kclick == 1 && workStep > 0)
	{
		
		if(keyNum == 1)
		{
			if(++motorStep > 6)
			{
				motorStep = 0;
			}
			lhTime = 0;
			workTime = 0;
			workStep = 1;
		}
		else if(keyNum == 2)
		{
			if(++ledStep > 4)
			{
				ledStep = 0;
			}
			workStep = 2;
		}
		else if(keyNum == 3)
		{
			if(++hotStep > 3)
			{
				hotStep = 0;
			}
			workStep = 3;
		}
	}
	
}

void pwmCtr()
{
	if(++pwmTime >= 10)
	{
		pwmTime = 0;
	}
	if(duty3 > pwmTime)
	{
		RA5 = 1;
	}
	else
	{
		RA5 = 0;
	}
	if(duty2 > pwmTime)
	{
		RA0 = 1;
	}
	else
	{
		RA0 = 0;
	}
	if(duty1 > pwmTime)
	{
		RA1 = 1;
	}
	else
	{
		RA1 = 0;
	}
	if(duty4 > pwmTime)
	{
		RA2 = 1;
	}
	else
	{
		RA2 = 0;
	}

}

void showCtr()
{
	if(chrgFlag)
	{
		showNumAShi = 0;
		showNumAge = 0;
		showModeStep = 0;
		if(count1s == 0 && ++ showBatStep > 3)
		{
			if(batStep >= 3)
			{
				batStep = 3;
			}
			if(chrgFullFlag)
			{
				showBatStep = 3;
			}
			else if(batStep == 0)
			{
				showBatStep = 0;
			}
			else
			{
				showBatStep = batStep - 1;
			}
		}
	}
	else if(workStep == 0)
	{
		showNumAShi = 0;
		showNumAge = 0;
		showModeStep = 0;
		showBatStep = 0;
	}
	else if(workStep == 1)
	{
		if(showNumAShi == 0)
		{
			showNumAShi = numArray[0];
			showNumAge = numArray[0];
		}
		showModeStep = 0x01 << (motorStep-1);
		showBatStep = batStep;
	}
	else if(workStep == 2)
	{
		showNumAShi = numArray[11];
		showNumAge = numArray[ledStep];
		showBatStep = batStep;
	}
	else if(workStep == 3)
	{
		if(hotStep == 0)
		{
			showNumAShi = numArray[0];
			showNumAge = numArray[0];
		}
		else if(hotStep == 1)
		{
			showNumAShi = numArray[4];
			showNumAge = numArray[5];
		}
		else if(hotStep == 2)
		{
			showNumAShi = numArray[5];
			showNumAge = numArray[0];
		}
		else if(hotStep == 3)
		{
			showNumAShi = numArray[5];
			showNumAge = numArray[5];
		}
		showBatStep = batStep;
	}
	
}

/***********************************************************
主循环
***********************************************************/
void main()
{

	Init_System();
	beepTime = 0;
	firstShowCount = 200;
	while(1)
	{


		if(B_MainLoop)
		{
			B_MainLoop = 0;
			CLRWDT();
			if(chrgFlag == 0 && lowBatFlag == 0)
				keyCtr();
			workCtr();
			chrgCtr();
			if(firstShowCount == 0)
			{
				showCtr();
			}
			else
			{
				showNumAShi = 0x7F;
				showNumAge = 0x7F;
				showModeStep = 0x3F;
				showBatStep = 0x03;
			}
			checkBatAD();
			if(workStep == 0 && keyCount == 0 && chrgFlag == 0 && firstShowCount == 0)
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