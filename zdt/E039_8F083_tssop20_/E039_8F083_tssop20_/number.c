#include <sc.h>
#include	"number.h";


u8t		ledCnt = 0;
u8t		showNumAShi = 0x7F;
u8t		showNumAge = 0x7F;
u8t		showModeStep = 0x07;
u8t		showWorkStep = 0x07;

void ledOpen(u8t hight,u8t low)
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

	TRISA |= 0x98;
    PORTA &= 0x67;
    TRISB |= 0xA8;
    PORTB &= 0x57;
    switch(ledCnt)
    {
		case 0:
        if(showNumAShi & 0x01)
        {
			ledOpen(2,1);
        }
        break;
        case 1:
        if(showNumAShi & 0x02)
        {
			ledOpen(1,2);
        }
        break;
        case 2:
        if(showNumAShi & 0x04)
        {
			ledOpen(2,3);
        }
        break;
             case 3:
        if(showNumAShi & 0x08)
        {
			ledOpen(3,2);
        }
        break;
             case 4:
        if(showNumAShi & 0x10)
        {
			ledOpen(2,4);
        }
        break;
             case 5:
        if(showNumAShi & 0x20)
        {
			ledOpen(4,2);
        }
        break;
             case 6:
        if(showNumAShi & 0x40)
        {
			ledOpen(2,5);
        }
        break;
         case 7:
        if(showNumAge & 0x01)
        {
			ledOpen(1,3);
        }
        break;
            case 8:
        if(showNumAge & 0x02)
        {
			ledOpen(3,1);
        }
        break;
        case 9:
        if(showNumAge & 0x04)
        {
			ledOpen(1,4);
        }
        break;
		case 10:
        if(showNumAge & 0x08)
        {
			ledOpen(4,1);
        }
        break;
		case 11:
        if(showNumAge & 0x10)
        {
			ledOpen(1,5);
        }
        break;
		case 12:
        if(showNumAge & 0x20)
        {
			ledOpen(5,1);
        }
        break;
		case 13:
        if(showNumAge & 0x40)
        {
			ledOpen(3,4);
        }
        break;
		case 14:
        if(showModeStep & 0x01)
        {
			ledOpen(6,5);
        }
        break;
		case 15:
		if(showModeStep & 0x02)
        {
			ledOpen(5,6);
        }
        break;
		case 16:
		if(showModeStep & 0x04)
        {
			ledOpen(6,4);
        }
        break;
		case 17:
		if(showWorkStep & 0x01)
        {
			ledOpen(4,6);
        }
        break;
		case 18:
		if(showWorkStep & 0x02)
        {
			ledOpen(6,3);
        }
        break;
		case 19:
		if(showWorkStep & 0x04)
        {
			ledOpen(3,6);
        }
        break;
        default:
        break;
    }
    if(++ledCnt > 19)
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
 