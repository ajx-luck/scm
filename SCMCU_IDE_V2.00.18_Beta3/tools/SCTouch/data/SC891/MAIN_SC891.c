#include <sc.h>
#include "Touch_Kscan_Library.h"




volatile unsigned char MainTime;
volatile bit	B_MainLoop,B_OnOff;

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
	TRISA = 0;
	PORTA = 0;
	TRISB = 0;
	PORTB = 0;	
	TRISC = 0;
	PORTC = 0;
	TRISD = 0;
	PORTD = 0;

	PIE1 = 2;
	PR2 = 250;				//8M下将TMR2设置为125us中断
	T2CON = 4;				//使能定时器2

	INTCON = 0XC0;			//使能中断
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
	static unsigned char KeyOldFlag[2] = 0;
	if (KeyFlag[0]) 
	{
		if (KeyFlag[0] != KeyOldFlag[0]) 
		{
			//确定状态改变的按键
			KeyOldFlag[0] ^= KeyFlag[0];
			if ((KeyOldFlag[0] & 0x1) && (KeyFlag[0] & 0x1)) 
			{
				//KEY1被按下
				PORTD ^= 0x04;
				B_OnOff = !B_OnOff;
			}
			if ((KeyOldFlag[0] & 0x2) && (KeyFlag[0] & 0x2)) 
			{
				//KEY2被按下
				PORTD ^= 0X04;
				B_OnOff = !B_OnOff;
			}
			if ((KeyOldFlag[0] & 0x4) && (KeyFlag[0] & 0x4)) 
			{
				//KEY3被按下
				PORTD ^= 0X04;
				B_OnOff = !B_OnOff;
			}
			if ((KeyOldFlag[0] & 0x8) && (KeyFlag[0] & 0x8)) 
			{
				//KEY4被按下
				PORTD ^= 0X04;
				B_OnOff = !B_OnOff;
			}

			if ((KeyOldFlag[0] & 0x10) && (KeyFlag[0] & 0x10)) 
			{
				//KEY5被按下
				PORTD ^= 0X04;
				B_OnOff = !B_OnOff;
			}
			if ((KeyOldFlag[0] & 0X20) && (KeyFlag[0] & 0x20))
			{
				//KEY6被按下
				PORTD ^= 0x04;
				B_OnOff = !B_OnOff;
			}
			if ((KeyOldFlag[0] & 0x40) && (KeyFlag[0] & 0x40)) 
			{
				//KEY7被按下
				PORTD ^= 0X04;
				B_OnOff = !B_OnOff;
			}
			if ((KeyOldFlag[0] & 0x80) && (KeyFlag[0] & 0x80)) 
			{
				//KEY8被按下
				PORTD ^= 0X04;
				B_OnOff = !B_OnOff;
			}
			
			KeyOldFlag[0] = KeyFlag[0];
		}
	} 
	else 
	{
		KeyOldFlag[0] = 0;
	}
	if (KeyFlag[1]) 
	{
		if (KeyFlag[1] != KeyOldFlag[1]) 
		{
			//确定状态改变的按键
			KeyOldFlag[1] ^= KeyFlag[1];
			if ((KeyOldFlag[1] & 0x1) && (KeyFlag[1] & 0x1)) 
			{
				//KEY9被按下
				PORTD ^= 0X04;
				B_OnOff = !B_OnOff;
			}
			if ((KeyOldFlag[1] & 0x2) && (KeyFlag[1] & 0x2)) 
			{
				//KEY10被按下
				PORTD ^= 0X04;
				B_OnOff = !B_OnOff;
			}
			if ((KeyOldFlag[1] & 0x4) && (KeyFlag[1] & 0x4)) 
			{
				//KEY11被按下
				PORTD ^= 0X04;
				B_OnOff = !B_OnOff;
			}
			if ((KeyOldFlag[1] & 0x8) && (KeyFlag[1] & 0x8)) 
			{
				//KEY12被按下
				PORTD ^= 0X04;
				B_OnOff = !B_OnOff;
			}

			if ((KeyOldFlag[1] & 0x10) && (KeyFlag[1] & 0x10)) 
			{
				//KEY13被按下
				PORTD ^= 0X04;
				B_OnOff = !B_OnOff;
			}
			if ((KeyOldFlag[1] & 0X20) && (KeyFlag[1] & 0x20))
			{
				//KEY14被按下
				PORTD ^= 0x04;
				B_OnOff = !B_OnOff;
			}
			if ((KeyOldFlag[1] & 0x40) && (KeyFlag[1] & 0x40)) 
			{
				//KEY15被按下
				PORTD ^= 0x04;
				B_OnOff = !B_OnOff;
			}
					
			KeyOldFlag[1] = KeyFlag[1];
		}
	} 
	else 
	{
		KeyOldFlag[1] = 0;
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
		TRISA = 0;
		PORTA = 0;
		TRISB = 0;
		PORTB = 0;
		TRISC = 0;
		PORTC = 0;
		TRISD = 0;
		PORTD = 0;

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
	}
#endif
}

/***********************************************************
主循环
***********************************************************/
void main()
{
	Init_System();
	while(1)
	{
		if(B_MainLoop)
		{
			B_MainLoop = 0;
			CLRWDT();
			
			CheckTouchKey();
			
			Refurbish_Sfr();
			KeyServer();

			WorkSleep();
		}
	}
}

/********************************************************
在休眠库执行自定义程序,自定义的程序名称Jump_Code不能修改
RAM定义Jump_Data名称不能改，=0XA5跳出休眠库，其他数据则继续休眠
********************************************************/

void Jump_Code()
{
	#if Jump_Code_En != 0
	CMP1CON0 = 0B00111000;			//配置比较器1正端为VDD分压，负端为BG1.2V，禁止比较器输出
	
	CMP1CON1 = 0B10010111;			//	测试VDD电压低于3.6V中断，故为下降沿触发
									//Bit5~0对应的电压值可参考芯片说明书
	
	CMP1EN = 1;						//比较器使能
	CMP1IF =0;						//清比较器中断标志位
	__delay_us(8);					//延时8us,判断比较器
	if(CMP1OUT)
	{
		Jump_Data = 0;
	}
	else
	{
		Jump_Data = 0XA5;
		//如果电压低于3.6V，则跳出休眠库
	}
	CMP1CON0 = 0;
	CMP1CON1 = 0;
	#endif
}