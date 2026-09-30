#include <sc.h>
#include "Touch_Kscan_Library.h"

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



#define		A_LED5						 RB7
#define		A_LED4						 RA5
#define		A_LED3						 RA4
#define		A_LED2						 RB5
#define		A_LED1						 RB4


#define		A_LED5_OUT					 TRISB	&= 0x7F
#define		A_LED4_OUT					 TRISA	&= 0xDF
#define		A_LED3_OUT					 TRISA	&= 0xEF
#define		A_LED2_OUT					 TRISB	&= 0xDF
#define		A_LED1_OUT					 TRISB	&= 0xEF





const static unsigned char numArray[]={0x3f,0x06,0x5b,0x4f,0x66,0x6d,0x7d,0x07,0x7f,0x6f,0x73,0x38,0x50};
volatile unsigned char MainTime;
static unsigned int time;
volatile bit	B_MainLoop,B_OnOff;
u8t	count1s = 0;
u8t	workStep = 0;
u8t	wuhuaFlag = 0;
u16t		shanshuoTime = 0;
u16t		shanshuoTime2 = 0;
u16t		fanValue = 0;
u16t		wuhuaValue = 0;
u8t	fanDuty = 0;
u8t	fanOverTime = 0;
u8t	firstTime = 0;
u16t	checkTime = 0;
u16t	lowWaterTime = 0;
u8t		chrgFlag = 0;
u8t		chrgFullFlag = 0;
u8t		chrgFullTime = 0;
u8t		firstLock = 0;
u8t		lowBatLock = 0;
u16t		lowBatTime = 0;	
u8t		lowFanTime = 0;//风扇降低为1档的时间
u8t		ledCnt = 0;	
u8t		showNumShi = 0x7F;
u8t		showNumGe = 0x7F;
u8t		showNumBai = 0;
u8t		fanKeyFlag = 0;
u8t		wuhuaKeyFlag = 0;
u8t		showBatStep = 0;
u8t		curBatStep = 0;
u16t	count30s = 0;
u16t	count15s = 0;
u8t		powerFlag = 0;
u8t		longKeyFlag = 0;
u8t		showWorkMinute = 0;
u8t		modeStep = 0;
u16t	keyCount = 0;
u8t		count60s = 0;
u8t		pwmFlag = 0;
u8t		maxDuty = 0;
u8t		cDuty = 0;
u16t		showModeTime = 0;

volatile unsigned int adresult;
volatile unsigned int result;
volatile unsigned char test_adc;
volatile unsigned int power_ad;

void chrgCtr();
unsigned char ADC_Sample(unsigned char adch, unsigned char adldo);
void ledShow();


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
	TRISA = 0x08;
	PORTA = 0x03;
	TRISB = 0x01;
	PORTB = 0;
	WPUB = 0x01;
	TRISC = 0;
	PORTC = 0;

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
		time = 0;
		if (KeyFlag[0] != KeyOldFlag) 
		{
			//确定状态改变的按键
			KeyOldFlag ^= KeyFlag[0];
			if ((KeyOldFlag & 0x2) && (KeyFlag[0] & 0x2) && powerFlag > 0) 
			{
				//KEY1被按下
				if(++workStep > 4)
				{
					workStep = 1;
				}
				powerFlag = 1;
			}
			if ((KeyOldFlag & 0x4) && (KeyFlag[0] & 0x4) && powerFlag > 0) 
			{
				//KEY2被按下
				if(++modeStep > 4)
				{
					modeStep = 1;
				}
				showModeTime = 500;
				showWorkMinute = 4*modeStep;
				count60s = 0;
				powerFlag = 2;
			}
			

			KeyOldFlag = KeyFlag[0];
		}
		if(KeyOldFlag & 0x1)
		{
			if(++keyCount >= 200)
			{
				keyCount = 0;
				if(longKeyFlag == 0)
				{
					longKeyFlag = 1;
					if(powerFlag > 0)
					{
						modeStep = 0;
						workStep = 0;
						powerFlag = 0;
						showWorkMinute = 0;
						count60s = 0;
					}
					else if(lowBatLock == 0)
					{
						powerFlag = 1;
						modeStep = 1;
						workStep = 1;
						showWorkMinute = 4*modeStep;
						count60s = 0;
					}
				}
			}
		}
	} 
	else 
	{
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
		ledShow();
		if(++MainTime >= 64)	//需根据你选择的触摸路数和触摸电容选择扫描一次按键的时间
		{						//一般103电容，8路触摸，8M主频检测时间约4ms，故扫描一次的时间可选5ms
			MainTime = 0;
			B_MainLoop = 1;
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
	
	
	if(B_OnOff)time = 0;
	
	if(++time >= 1000)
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
		TRISA = 0x08;
		PORTA = 0x03;
		TRISB = 0x01;
		PORTB = 0;

		
		//WPUB7 = 1;//上拉			
		RAIF = 0;//清标志
		RAIE = 1; //允许PA口电平变化中断
		IOCA3= 1;//允许PA3电平变化中断
		PORTA;//读一次PB口	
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

void ledOpen(char hight,char low)
{
	
	switch(hight)
	{
		case 1:
		A_LED1_OUT;
		A_LED1 = 1;
		break;
		case 2:
		A_LED2_OUT;
		A_LED2 = 1;
		break;
		case 3:
		A_LED3_OUT;
		A_LED3 = 1;
		break;
		case 4:
		A_LED4_OUT;
		A_LED4 = 1;
		break;
		case 5:
		A_LED5_OUT;
		A_LED5 = 1;
		break;
		default:
		break;
	}
	switch(low)
	{
		case 1:
		A_LED1_OUT;
		A_LED1 = 0;
		break;
		case 2:
		A_LED2_OUT;
		A_LED2 = 0;
		break;
		case 3:
		A_LED3_OUT;
		A_LED3 = 0;
		break;
		case 4:
		A_LED4_OUT;
		A_LED4 = 0;
		break;
		case 5:
		A_LED5_OUT;
		A_LED5 = 0;
		break;
		default:
		break;
	}
	
}

void ledShow()
{

	if(++ledCnt > 16)
	{
		ledCnt = 0;
	
	}
	PORTA &= 0xCF;
	PORTB &= 0x4F;
	TRISA |= 0x30;
	TRISB |= 0xB0;
	PORTA |= 0x03;
	switch(ledCnt)
    {
		case 0:
        if(showNumShi & 0x01)
        {
			ledOpen(3,2);
        }
        break;
        case 1:
        if(showNumShi & 0x02)
        {
			ledOpen(2,3);
        }
        break;
        case 2:
        if(showNumShi & 0x04)
        {
			ledOpen(3,4);
        }
        break;
             case 3:
        if(showNumShi & 0x08)
        {
			ledOpen(2,4);
        }
        break;
             case 4:
        if(showNumShi & 0x10)
        {
			ledOpen(2,5);
        }
        break;
          case 5:
        if(showNumShi & 0x20)
        {
			ledOpen(3,5);
        }
        break;
          case 6:
        if(showNumShi & 0x40)
        {
			ledOpen(4,5);
        }
        break;
        case 7:
        if(showNumGe & 0x01)
        {
			ledOpen(2,1);
        }
        break;
        case 8:
        if(showNumGe & 0x02)
        {
			ledOpen(1,2);
        }
        break;
        case 9:
        if(showNumGe & 0x04)
        {
			ledOpen(3,1);
        }
        break;
             case 10:
        if(showNumGe & 0x08)
        {
			ledOpen(1,3);
        }
        break;
             case 11:
        if(showNumGe & 0x10)
        {
			ledOpen(4,1);
        }
        break;
          case 12:
        if(showNumGe & 0x20)
        {
			ledOpen(1,4);
        }
        break;
          case 13:
        if(showNumGe & 0x40)
        {
			ledOpen(1,5);
        }
        break;
		case 14:
        if(powerFlag > 0)
        {
			ledOpen(5,1);
        }
        break;
		case 15:
        if(powerFlag > 0)
        {
			RA1 = 0;
        }
        break;
		case 16:
        if(powerFlag > 0)
        {
			RA0 = 0;
        }
        break;
        default:
        break;
    }

}

void showBatLed()
{
	if(showBatStep >= 99)
	{
		showNumShi = numArray[9];
		showNumGe = numArray[9];
	}
	else
	{
		showNumShi = numArray[showBatStep/10];
		showNumGe = numArray[showBatStep%10];
	}
}

void setBatStep()
{
	if(lowBatLock == 1)
	{
		showBatStep = 0;
		curBatStep = 0;
	}
	else if(power_ad < 3000)
	{
		if(count1s == 0)
		{
			if(showBatStep > 1)
			{
				if(chrgFlag == 0)
					showBatStep--;
			}
			else
			{
				showBatStep = 1;
			}
			curBatStep = 1;
		}
		curBatStep = 1;
	}
	else
	{
		if(power_ad < 3600)
		{
			curBatStep = (power_ad - 3000)/30;
		}
		else
		{
			curBatStep = 20 + ((power_ad - 3600)/6);
		}
		if(curBatStep > 99)
		{
			curBatStep = 99;
		}

		if(chrgFlag)
		{
			if(chrgFullFlag && showBatStep < 99)
			{
				if(++count15s >= 7500)
				{
					count15s = 0;
					showBatStep++;
				}
			}
			else
			{
				count15s = 0;
			}
			if(curBatStep > showBatStep)
			{
				if(++count30s >= 7500 && showBatStep < 99)	//30s
				{	
					count30s = 0;
					showBatStep++;
				}
				
			}
			else
			{
				count30s = 0;
			}
		}
		else
		{
			u16t tempSubBatTime = 6000;
			if(showBatStep < 40)
			{
				tempSubBatTime = 4000;
			}
			if(curBatStep < showBatStep && showBatStep > 1)
			{
				if(++count30s >= tempSubBatTime && showBatStep > 1)	//60s
				{	
					count30s = 0;
					showBatStep--;
				}
			}
			else
			{
				count30s = 0;
			}
		}
		
	}
}


void showWork()
{
	if(powerFlag == 1)
	{
		showNumShi = numArray[10];
		showNumGe = numArray[workStep];
	}
	else if(powerFlag == 2)
	{
		if(showModeTime > 0)
		{
			showNumShi = numArray[11];
			showNumGe = numArray[modeStep];
		}
		else
		{
			showNumShi = numArray[showWorkMinute/10];
			showNumGe = numArray[showWorkMinute%10];
		}
	}
	else
	{
		showNumShi = 0;
		showNumGe = 0;
	}
}

void chrgCtr()
{
	if(PORTA & 0x08)
	{
		chrgFlag = 1;
		firstLock = 0;
		lowBatLock = 0;
		modeStep = 0;
		workStep = 0;
		powerFlag = 0;
		showWorkMinute = 0;
		count60s = 0;
		showBatLed();
		if(PORTB & 0x01)
		{
			if(++chrgFullTime > 200)
			{
				chrgFullTime = 0;
				chrgFullFlag = 1;
			}
		}
		else
		{
			chrgFullTime = 0;
		}

	}
	else
	{
		chrgFlag = 0;
		chrgFullTime = 0;
		chrgFullFlag = 0;
		
		if(firstTime == 0)
		{
			showWork();
		}
		else
		{
			if(showBatStep < curBatStep)
			{
				showBatStep = curBatStep;
			}
			showNumShi = 0x7F;
			showNumGe = 0x7F;
		}
	}
}


void pwmInit()
{
	if(pwmFlag)
	{
		return;
	}
	PWMTH = 0x00;
	PWMTL = 100;
	PWMD23H = 0x00;
	PWMD2L = maxDuty;
	PWMCON1 = 0xC0;
	PWMCON2 = 0x00;
	PWMCON0 |= 0x24;
	pwmFlag = 1;
}

void pwmStop()
{
	PWMD2L = 0;
	PWMCON0 &= 0xFB;
	PORTA &= 0xFB;
	pwmFlag = 0;
}

void fanInit()
{

	PWMTH = 0x00;
	PWMTL = 73;
	PWMD01H = 0x00;
	PWMD1L = fanDuty;
	PWMCON1 = 0x40;
	PWMCON2 = 0x00;
	PWMCON0 |= 0x22;
}

void fanStop()
{
	PWMD1L = 0;
	PWMCON0 &= 0xFD;
	PORTB &= 0x7F;
}


void workCtr()
{
	test_adc = ADC_Sample(31, 0);		//测试内部基准1.2V相对电源的AD值
	if (0xA5 == test_adc)
	{
		volatile unsigned long power_temp;
			
		power_temp = (unsigned long)((POWER_RATIO)/adresult);		//1.2*4096/AD=VDD，参数放大1000倍 
		power_ad = (unsigned int)(power_temp);		//通过内部基准电压推出芯片VDD电压
	}
	
	if(power_ad < 3000)
	{
		if(++lowBatTime > 1000)
		{
			lowBatTime = 0;
			lowBatLock = 1;
			modeStep = 0;
			workStep = 0;
			powerFlag = 0;
			showWorkMinute = 0;
			count60s = 0;
			showBatStep = 0;
		}
	}
	else
	{
		lowBatTime = 0;
	}
	if(firstTime > 0)
	{
		firstTime--;
	}
	if(showModeTime > 0)
	{
		showModeTime--;
	}
	if(++count1s >= 250)
	{
		count1s = 0;
		if(++count60s >= 60)
		{
			count60s = 0;
			if(showWorkMinute > 0)
			{
				showWorkMinute--;
			}
		}
	}
	if(showWorkMinute == 0)
	{
		modeStep = 0;
		workStep = 0;
		powerFlag = 0;
		showWorkMinute = 0;
		count60s = 0;
	}
	//风扇控制
	if(workStep > 1)
	{
		pwmInit();
		PWMD2L = cDuty;
	}
	else if(workStep == 1 && count1s < 175)
	{
		pwmInit();
		PWMD2L = cDuty;
	}
	else
	{
		pwmStop();
	}
	
	if(workStep == 1)
	{
		maxDuty = 70;
	}
	else if(workStep == 2)
	{
		maxDuty = 70;
	}
	else if(workStep == 3)
	{
		maxDuty = 85;
	}
	else if(workStep == 4)
	{
		maxDuty = 100;
	}
	else
	{
		maxDuty = 0;
	}
	if(cDuty < maxDuty)
	{
		cDuty++;
	}
	else
	{
		cDuty = maxDuty;
	}
}

/***********************************************************
主循环
***********************************************************/
void main()
{
	Init_System();
	firstLock = 1;
	firstTime = 250;
	while(1)
	{

		if(B_MainLoop)
		{
			B_MainLoop = 0;
			CLRWDT();
			CheckTouchKey();
			chrgCtr();
			Refurbish_Sfr();
			KeyServer();
			workCtr();
			setBatStep();
			if(firstTime == 0 && chrgFlag == 0 && workStep == 0 )
			{
				showNumShi = 0;
				showNumGe = 0;
				WorkSleep();
			}
			else
			{
				time = 0;
			}
		}
	}
}