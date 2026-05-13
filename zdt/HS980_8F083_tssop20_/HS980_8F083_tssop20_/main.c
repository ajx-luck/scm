#include <sc.h>
#include "Touch_Kscan_Library.h"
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

#define CHRGMAX	40
const static unsigned char numArray[]={0x3f,0x06,0x5b,0x4f,0x66,0x6d,0x7d,0x07,0x7f,0x6f,0x73,0x79,0x50};
volatile unsigned char MainTime;
volatile bit	B_MainLoop,B_OnOff;
u8t	count1s = 0;
u8t	workStep = 0;
u8t	wuhuaFlag = 0;
u16t		shanshuoTime = 0;
u16t		shanshuoTime2 = 0;
u16t		shanshuoTime3 = 0;
u16t		fanValue = 0;
u16t		wuhuaValue = 0;
u8t	fanDuty = 0;
u8t	count10s = 0;
u8t	fanOverTime = 0;
u16t	firstTime = 0;
u16t	lowWaterTime = 0;
u8t		chrgFlag = 0;
u8t		chrgFullFlag = 0;
u8t		chrgFullTime = 0;
u8t		firstLock = 0;
u8t		lowBatLock = 0;
u16t		lowBatTime = 0;	
u16t		lowFanTime = 0;//风扇降低为1档的时间
u8t		bujinFlag = 0;	
u16t	motorStep = 0;
u16t	maxMotorStep = 0;
u8t		powerFlag = 0;
u8t		longKeyFlag = 0;
u16t		keyCount = 0;
u8t batValue = 0;
u8t showBatValue = 0;
u8t	protectFlag = 0;
u8t	countHalfFull = 0;
u8t	count10 = 0;
u16t	motorTime = 0;
u16t	closeTime = 0;
u16t	checkTime = 0;
u16t	loadTime = 0;	//带负载次数
u16t	overSSTime = 0;
u8t		count10ms = 0;
u8t		ledBatTime = 0;
u8t		chrgMaxAD = 0;
u8t		chrgDuty = 0;
u8t chrgMode = 0;	//0为0.15A 恒流 1为0.8A恒流 2为8.3V恒压
u8t	chrgBatCount = 0;
u8t	lockCount = 0;
u8t subTime = 0;
u8t addMax = 0;
u8t addTime = 0;
u8t	chrgWaitTime = 0;
u16t count5s = 0;
u16t count120s = 0;
u16t	closeCount = 0;
u8t		showFlag = 0;
u8t		startTime = 0;

extern u8t		showNumAShi;
extern u8t		showNumAge;
extern u8t		showNumBai;
extern u8t		showNumOpt;

volatile unsigned int adresult;
volatile unsigned int result;
volatile unsigned char test_adc;
volatile unsigned int power_ad;
volatile unsigned int power_half_ad;
volatile unsigned int out_ad;

void chrgCtr();
void chrgInit();
void chrgStop();
void checkOutAD();
unsigned char ADC_Sample(unsigned char adch, unsigned char adldo);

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
	PORTA = 0;
	TRISB = 0xA0;
	PORTB = 0;
	WPUB = 0x00;
	TRISC = 0x01;
	PORTC = 0;
	WPUC = 0x01;
	PIE1 = 2;
	PR2 = 250;				//8M下将TMR2设置为125us中断
	T2CON = 4;				//使能定时器2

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
	PR2 = 250;
	INTCON = 0XC0;
	if (4 != T2CON)
		T2CON = 4;
}


/***********************************************************
键处理函数
***********************************************************/
void KeyServer() 
{
	static unsigned char KeyOldFlag = 0;
	if (KeyFlag[0]) 
	{
		if (KeyFlag[0] != KeyOldFlag) 
		{
			//确定状态改变的按键
			KeyOldFlag ^= KeyFlag[0];
			if ((KeyOldFlag & 0x2) && (KeyFlag[0] & 0x2) && firstLock == 0 && lowBatLock == 0 && closeTime > 0) 
			{
				//KEY1被按下
				if(++workStep > 5)
				{
					workStep = 1;
				}
				closeTime = 3000;
				motorTime = 0;
				checkTime = 0;
				loadTime = 0;
			}
			if ((KeyOldFlag & 0x1) && (KeyFlag[0] & 0x1) && firstLock == 0 && startTime == 0) 	
			{
				//KEY2被按下
				if(workStep > 0)
				{
					if(motorTime > 0)
					{
						motorTime = 0;
						checkTime = 0;
						loadTime = 0;
						closeTime = 3000;
					}
					else if(lowBatLock)
					{
						showBatValue = 0;
						motorTime = 0;
						checkTime = 0;
						loadTime = 0;
						overSSTime = 180;
						closeTime = 200;
					}
					else if(workStep < 4)
					{
						motorTime = 2599 + (workStep*1000);
						checkTime = 500;
						shanshuoTime = 0;
						loadTime = 0;
					}
					else if(workStep == 4)
					{
						motorTime = 1599;
						checkTime = 0;
						shanshuoTime = 0;
						loadTime = 0;
					}
				}
				
				
			}

			KeyOldFlag = KeyFlag[0];
		}
		if(firstLock == 0 && KeyOldFlag & 0x01 && lowBatLock == 0)
		{
			if(++keyCount >= 600)
			{
				keyCount = 0;
				if(longKeyFlag == 0)
				{
					longKeyFlag = 1;
					if(workStep > 0)
					{
						workStep = 0;
						closeTime = 0;
						motorTime = 0;
						checkTime = 0;
						loadTime = 0;
					}
					else
					{
						workStep = 1;
						closeTime = 5000;
						motorTime = 0;
						checkTime = 0;
						loadTime = 0;
						overSSTime = 0;
						shanshuoTime = 0;
						startTime = 50;
					}
				}
			}
		}
		
	} 
	else 
	{
		/*
		if(keyCount < 400 && keyCount > 2 && workStep == 0 && firstLock == 0)
		{
			if(ledBatTime == 0)
			{
				ledBatTime = 200;
			}
			else
			{
				ledBatTime = 0;
			}
		}
		*/
		KeyOldFlag = 0;
		longKeyFlag = 0;
		keyCount = 0;
	}
}


/***********************************************************
中断服务函数
***********************************************************/
void interrupt Isr_Timer()
{
	if(TMR2IF)				//若只使能了一个中断源,可以略去判断
	{
		TMR2IF = 0;
		if(++MainTime >= 32)	//需根据你选择的触摸路数和触摸电容选择扫描一次按键的时间
		{						//一般103电容，8路触摸，8M主频检测时间约4ms，故扫描一次的时间可选5ms
			MainTime = 0;
			B_MainLoop = 1;
			
			
		}
		if(++count10 >= 8)
		{
			count10 = 0;
			count10ms++;
			if(showFlag)
				refreshLed();
			
		}
	}
	else
	{
		PIR1 = 0;
	}
	
}

void WorkSleep()
{
#if (0 != C_KEY_WAKEUP)
	static unsigned char time;
	
	if(B_OnOff)time = 0;
	
	if(++time >= 125)
	{
		time = 0;
		INTCON = 0;			//;关断ADC模块及中断使能；
		PIE1 = 0;
		PIE2 = 0;
		PIR1 = 0;
		PIR2 = 0;
		T2CON = 0;
		ADCON1 = 0;

		//进入休眠前关掉所有功能模块,以降低休眠电流
		ADCON0 = 0;
	
		//进入休眠前,必须固定口线电平,这儿全部输出低电平,并关闭所有上拉电阻
		TRISA = 0xC0;
		PORTA = 0;
		TRISB = 0xA0;
		PORTB = 0;
		WPUB = 0x00;
		TRISC = 0x00;
		PORTC = 0;
		WPUC = 0x00;
		//WPUB7 = 1;//上拉			
		RBIF = 0;//清标志
		RBIE = 1; //允许PB口电平变化中断
		IOCB5= 1;//允许PB0电平变化中断
		PORTB;//读一次PB口
		//PORTB &= 0xFD;	
/****如需要PA口中断唤醒，使能下列程序并按需修改****
			TRISA0 =1;	//输入
			WPUA0 = 1;	//上拉			
			RAIF = 0;	//清标志
			RAIE = 1;	//允许PA口电平变化中断
			IOCA0 = 1;	//允许PA0电平变化中断
			PEIE = 1;	//允许外设中断
			PORTA;		//读一次PA口			
************************************/	

		//进入休眠模式,触摸允许唤醒的按键后恢复正常工作
		SystemEnterSleep();
		if(RAIF) 
		{
			RAIF = 0;
			PORTA;
		}
		//休眠被唤醒,重新配置中断等SFR,使系统进入正常工作
		Refurbish_Sfr();
		ADCON0 = 0X41;
		ADON = 1;
		ADCON1 = 0x00;
		TRISC = 0x01;
		WPUC = 0x01;
	}
#endif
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


void chrgCtr()
{
	
	if(PORTB & 0x20)
	{
		chrgFlag = 1;
		firstLock = 0;
		lowBatLock = 0;
		motorTime = 0;
		workStep = 0;
		ledBatTime = 0;
		if(protectFlag)
		{
			chrgStop();
			if(power_ad < 1530)
			{
				protectFlag = 0;
				chrgFullFlag = 0;
			}
			return;
		}
		if(++count5s >= 5000)
		{
			count5s = 0;
			if(chrgFlag && showBatValue < 100)
			{
				if(batValue >= showBatValue)
				{
					showBatValue = showBatValue+1;
					count120s = 0;
				}
				else if(++count120s >= 24)
				{
					showBatValue = showBatValue+1;
					count120s = 0;
				}
			}
		}
		if(power_ad < 1118)
		{
			chrgMode = 0;
			lockCount = 0;
			chrgMaxAD = 8;
		}
		else if(power_ad < 1530)
		{
			chrgMode = 1;
			chrgMaxAD = CHRGMAX;
			lockCount = 0;
			if(++chrgBatCount > 200)
			{
				chrgBatCount = 200;
				chrgFullFlag = 0;
			}

		}
		else 
		{
			
			if(++lockCount > 200)
			{
				lockCount = 200;
				chrgBatCount = 0;
				chrgMode = 2;
			}
			chrgMaxAD = CHRGMAX;
		}
		if(chrgMode == 2 && out_ad < 6)
		{
			if(++chrgFullTime >= 250)
			{
				chrgFullTime = 250;
				chrgFullFlag = 1;
			}
		}
		else
		{
			chrgFullTime = 0;
		}
		if(chrgFullFlag)
		{
			showBatValue = 100;
			chrgStop();
		}
		else
		{
			if(power_ad > 1545 || out_ad >chrgMaxAD)
			{
				if(++subTime > chrgWaitTime)
				{
					chrgDuty = chrgDuty - 1;
					subTime = 0;
					chrgWaitTime = 40;
				}
				addTime = 0;
			}
			else if(power_ad < 1545 && out_ad <chrgMaxAD)
			{
				if(++addTime > chrgWaitTime)
				{
					if(out_ad < (chrgMaxAD-3))
					{
						chrgDuty = chrgDuty + 1;
					}
					addTime = 0;
				}
				subTime = 0;
			}
			if(chrgDuty < 1)
				chrgDuty = 1;
			if(chrgDuty > 85)
				chrgDuty = 85;
			chrgInit();
				
		
			
		
		}
	}
	else
	{
		chrgStop();
		chrgFlag = 0;
		chrgFullTime = 0;
		chrgFullFlag = 0;
		chrgWaitTime = 50;
		protectFlag = 0;
		chrgDuty = 0;
		if(workStep > 0  && workStep < 5 && showBatValue > (batValue + 1))
		{
			if(++count5s >= 500)
			{
				count5s = 0;
				showBatValue = showBatValue - 1;
			}
		}
	}
}


void pwmInit()
{

	PWMTH = 0x00;
	PWMTL = 73;
	PWMD23H = 0x00;
	PWMD3L = 32;
	PWMCON1 = 0xC0;
	PWMCON2 = 0x00;
	PWMCON0 |= 0x28;
}

void pwmStop()
{
	PWMD3L = 0;
	PWMCON0 &= 0xF7;
	PORTA &= 0xF7;
}

void chrgInit()
{

	PWMTH = 0x00;
	PWMTL = 100;
	PWMD0L = chrgDuty;
	PWMCON1 = 0x40;
	PWMCON2 = 0x00;
	PWMCON0 = 0x01;
}

void chrgStop()
{
	PWMD0L = 0;
	PWMCON0 &= 0xFE;
	PORTA &= 0xDF;
}


void checkOutAD()
{
	test_adc = ADC_Sample(6, 5);		//测试AN7的AD值
	if (0xA5 == test_adc)
	{
		out_ad = adresult;		
	}
	if(chrgFlag && out_ad > (CHRGMAX*3))
	{
		protectFlag = 1;
		chrgStop();
	}
	if(workStep > 0 && out_ad > 350)
	{
		if(++count10s > 20)
		{
			count10s = 0;
			overSSTime = 300;
			closeTime = 3000;
			motorTime = 0;
			checkTime = 0;
			loadTime = 0;
			RB4 = 0;
		}
	}
	else
	{
		count10s = 0;
	}

	if(checkTime > 0)
	{
		if(--checkTime == 0)
		{
			/*
			if(loadTime < 100)
			{
				//未带负载，5秒钟关闭
				motorTime = 0;
				checkTime = 0;
				loadTime = 0;
				RB4 = 0;
				overSSTime = 240;
				closeTime = 3000;
			}
			*/
		}
		if(out_ad > 23 + (batValue/20))		//if(R_AIN4_DATA > 160 + (batValue/4))
		{
			loadTime++;
		}
	}
}

void checkBatAD()
{
	test_adc = ADC_Sample(15, 5);		//测试AN7的AD值
	if (0xA5 == test_adc)
	{
		power_ad = adresult;		
	}
	if(chrgFlag && power_ad > 1676)
	{
		protectFlag = 1;
		chrgStop();
	}
	//低电自动关机
	if(power_ad < 1024 && chrgFlag == 0)
	{
		
		if(++closeCount >= 1000)
		{
			closeCount = 0;
			if(workStep > 0)
			{
				showBatValue = 0;
				pwmStop();
				motorTime = 0;
				checkTime = 0;
				loadTime = 0;
				overSSTime = 180;
				closeTime = 200;
				lowBatLock = 1; 
			}
			else
			{
				lowBatLock = 1; 
			}
		}
	}
	else
	{
		closeCount = 0;
	}
   if(power_ad < 1118)
	{
		batValue = 0;
		if(firstTime == 0 && chrgFlag == 0 && showBatValue == 0 &&  workStep == 0)
		{
			lowBatLock = 1; 
		}
	}
	else
	{
		if(power_ad >= 1366)
		{

			batValue = ((power_ad - 1366) /2) + 16;
		}
		else
		{
			batValue = (power_ad - 1118) / 16;
		}
		if(batValue > 100)
			batValue = 100;

	}
	test_adc = ADC_Sample(7, 5);		//测试AN7的AD值
	if (0xA5 == test_adc)
	{
		power_half_ad = adresult;		
	}
	if(power_half_ad > 100)
	{
		//有电池
		if(power_half_ad > 800 || (power_ad - power_half_ad) > 800)
		{
			//有一节电池已经满了
			if(++countHalfFull > 200)
			{
				protectFlag = 2;
				chrgStop();
			}
		}
		else
		{
			countHalfFull = 0;
		}
	}
}

void showCtr()
{
	if(firstTime > 0)
	{
		showNumAShi = 0x7F;
		showNumAge = 0x7F;
		showNumBai = 0x7F;
		showNumOpt = 0x7F;
	}
	else if(chrgFlag || ledBatTime > 0 || workStep == 5)
	{
		if(showBatValue >= 100)
		{
			showNumBai = numArray[1];
			showNumAShi = numArray[0];
			showNumAge = numArray[0];
		}
		else
		{
			showNumBai = numArray[0];
			showNumAShi = numArray[showBatValue/10];
			showNumAge = numArray[showBatValue%10];
		}
		if(workStep == 5)
		{
			if(count1s < 50)
			{
				showNumOpt = 0x2F;
			}
			else
			{
				showNumOpt = 0x3F;
			}
		}
		else
		{
			showNumOpt = 0x10;
		}
	}
	else if(workStep > 0)
	{
		showNumBai = 0x00;
		if(motorTime > 0)
		{
			showNumAShi = numArray[motorTime/1000];
			showNumAge = numArray[(motorTime/100)%10];
		}
		else
		{
			showNumAShi = numArray[10];
			showNumAge = numArray[workStep];
		}
		if(overSSTime > 0)
		{
			if(overSSTime % 60 < 30)
			{
				showNumOpt = 0x7F;
			}
			else
			{
				showNumOpt = 0;
			}
		}
		else if(shanshuoTime > 0)
		{
			
			if(shanshuoTime % 60 < 30)
			{
				showNumOpt = 0x7F;
			}
			else
			{
				showNumOpt = 0;
			}
		}
		else
		{
			
			if(motorTime > 0)
			{
				if(workStep == 1)
				{
					showNumOpt = 0x21;
				}
				else if(workStep == 2)
				{
					showNumOpt = 0x22;
				}
				else if(workStep == 3)
				{
					showNumOpt = 0x24;
				}
				else if(workStep == 4)
				{
					showNumOpt = 0x28;
				}
				showNumOpt |= 0x40;
			}
			else
			{
				if(count1s < 50)
				{
					if(workStep == 1)
					{
						showNumOpt = 0x7E;
					}
					else if(workStep == 2)
					{
						showNumOpt = 0x7D;
					}
					else if(workStep == 3)
					{
						showNumOpt = 0x7B;
					}
					else if(workStep == 4)
					{
						showNumOpt = 0x77;
					}
				}
				else
				{
					showNumOpt = 0x7F;
				}
			}
		}
		
	}
	else
	{
		showNumAShi = 0x00;
		showNumAge = 0x00;
		showNumBai = 0x00;
		showNumOpt = 0x00;
	}
}



void workCtr()
{
	if(startTime > 0)
	{
		startTime--;
	}
	if(++count1s >= 100)
	{
		count1s = 0;
	}
	if(firstTime > 0)
	{
		firstTime--;
		if(showBatValue < batValue)
		{
			showBatValue = batValue;
		}
	}
	if(shanshuoTime > 0)
	{
		shanshuoTime--;
	}
	if(overSSTime > 0)
	{
		overSSTime--;
	}
	if(ledBatTime > 0)
	{
		ledBatTime--;
	}
	if(motorTime > 0)
	{
		closeTime = 510;
		motorTime--;
		if(PORTC & 0x01)
		{
			RB4 = 0;
			motorTime = 0;
			shanshuoTime = 500;
		}
		else
		{
			RB4 = 1;
		}
	}
	else
	{
		RB4 = 0;
		if(closeTime > 0)
		{
			closeTime--;
		}
		else
		{
			workStep = 0;
		}
	}
	
}

/***********************************************************
主循环
***********************************************************/
void main()
{
	Init_System();
	firstLock = 1;
	firstTime = 200;
	while(1)
	{
		if(B_MainLoop)
		{
			B_MainLoop = 0;
			CLRWDT();
			
			CheckTouchKey();
			Refurbish_Sfr();
			KeyServer();
			
		}
		if(count10ms >= 20)
		{
			checkOutAD();
			count10ms = 0;
			chrgCtr();
			workCtr();
			showCtr();
			checkBatAD();
			if(firstTime == 0 && chrgFlag == 0 && workStep == 0 && keyCount == 0  && shanshuoTime == 0 && overSSTime == 0 && ledBatTime == 0)
			{
				showFlag = 0;
				WorkSleep();
			}
			else
			{
				showFlag = 1;
			}
		}
	}
}