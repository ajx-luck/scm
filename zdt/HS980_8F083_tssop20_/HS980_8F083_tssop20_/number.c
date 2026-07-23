#include <sc.h>
#include	"number.h";


u8t		ledCnt = 0;
u8t		showNumAShi = 0x7F;
u8t		showNumAge = 0x7F;
u8t		showNumBai = 0x7F;
u8t		showNumOpt = 0x7F;


void ledOpen(u8t low,u8t hight)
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
		case 6:
		A_LED6_OUT;
		A_LED6 = 1;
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
		case 6:
		A_LED6_OUT;
		A_LED6 = 0;
		break;
		default:
		break;
	}
}




void refreshLed()
{


    TRISA |= 0x1F;
    PORTA &= 0xE0;
	TRISC |= 0x02;
    PORTC &= 0xFD;
    switch(ledCnt)
    {
		case 0:
        if(showNumBai & 0x20)
        {
			ledOpen(2,1);	//LED6
        }
		break;
		case 12:
		if(showNumAShi & 0x08)
        {
			ledOpen(3,1);	//LED11
        }
        break;
        case 1:
        if(showNumAge & 0x02)
        {
			ledOpen(4,1);	//LED16
        }
		break;
		case 13:
		if(showNumAge & 0x40)
        {
			ledOpen(5,1);	//LED21
        }
		break;
		case 14:
		if(showNumOpt & 0x10)
        {
			ledOpen(6,1);	//LED26
        }
        break;
        case 2:
        if(showNumBai & 0x01)
        {
			ledOpen(1,2);	//LED1
        }
		break;
		case 15:
		if(showNumAShi & 0x10)
        {
			ledOpen(3,2);	//LED12
        }
        break;
             case 3:
        if(showNumAge & 0x04)
        {
			ledOpen(4,2);		//LED17
        }
		break;
		case 16:
		if(showNumOpt & 0x01)
        {
			ledOpen(5,2);	//LED22
        }
		break;
		case 17:
		if(showNumOpt & 0x20)
        {
			ledOpen(6,2);	//LED27
        }
        break;
             case 4:
        if(showNumBai & 0x02)
        {
			ledOpen(1,3);	//LED2
        }
		break;
		case 18:
		 if(showNumBai & 0x40)
        {
			ledOpen(2,3);	//LED7
        }
        break;
             case 5:
        if(showNumAge & 0x08)
        {
			ledOpen(4,3);		//LED18
        }
		break;
		case 19:
		if(showNumOpt & 0x02)
        {
			ledOpen(5,3);	//LED23
        }
		break;
		case 20:
		if(showNumOpt & 0x40)
        {
			ledOpen(6,3);	//LED28
        }
        break;
             case 6:
        if(showNumBai & 0x04)
        {
			ledOpen(1,4);	//LED3
        }
		break;
		case 21:
		if(showNumAShi & 0x01)
        {
			ledOpen(2,4);	//LED8
        }
        break;
         case 7:
        if(showNumAShi & 0x20)
        {
			ledOpen(3,4);	//LED13
        }
		break;
		case 22:
		if(showNumOpt & 0x04)
        {
			ledOpen(5,4);	//LED24
        }
        break;
            case 8:
        if(showNumBai & 0x08)
        {
			ledOpen(1,5);	//LED4
        }
		break;
		case 23:
		if(showNumAShi & 0x02)
        {
			ledOpen(2,5);	//LED9
        }
        break;
        case 9:
        if(showNumAShi & 0x40)
        {
			ledOpen(3,5);	//LED14
        }
		break;
		case 24:
		if(showNumAge & 0x10)
        {
			ledOpen(4,5);		//LED19
        }
        break;
           case 10:
         if(showNumBai & 0x10)
        {
			ledOpen(1,6);	//LED5
        }
		break;
		case 25:
		if(showNumAShi & 0x04)
        {
			ledOpen(2,6);	//LED10
        }
        break;
           case 11:
        if(showNumAge & 0x01)
        {
			ledOpen(3,6);	//LED15
        }
		break;
		case 26:
		if(showNumAge & 0x20)
        {
			ledOpen(4,6);		//LED20
        }
		break;
		case 27:
		if(showNumOpt & 0x08)
        {
			ledOpen(5,6);		//LED25
        }
        break;
        default:
        break;
    }
    if(++ledCnt > 27)
    {
		ledCnt = 0;
    }
}

/*-------------------------------------------------
 *	函数名：	DelayUs
 *	功能： 	 	短延时函数
 *	输入参数：Time延时时间长度 延时时长Time Us
 *	返回参数： 无
 --------------------------------------------------*/
 void DelayUs(u8t Time)
 {
     u8t a;
     for(a=0;a<Time;a++)
     {
        NOP();
	 } 
}



 /*-------------------------------------------------
 *	函数名：	DelayMs
 *	功能： 	 	短延时函数
 *	输入参数：Time延时时间长度 延时时长Time ms
 *	返回参数： 无
 --------------------------------------------------*/
 void DelayMs(uchar Time)
 {
     uchar a,b;
     for(a=0;a<Time;a++)
     {
         for(b=0;b<5;b++)
         {
             DelayUs(197);
         }
     }
 }
 /*-------------------------------------------------
 *	函数名：	DelayS
 *	功能： 	 	短延时函数
 *	输入参数：Time延时时间长度 延时时长Time S
 *	返回参数： 无
 --------------------------------------------------*/
 void DelayS(uchar Time)
 {
     uchar a,b;
     for(a=0;a<Time;a++)
     {
         for(b=0;b<10;b++)
         {
             DelayMs(100);
         }
     }
 }
 