/******************************************************************************
*
* Copyright (C) 2009 - 2014 Xilinx, Inc.  All rights reserved.
*
* Permission is hereby granted, free of charge, to any person obtaining a copy
* of this software and associated documentation files (the "Software"), to deal
* in the Software without restriction, including without limitation the rights
* to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
* copies of the Software, and to permit persons to whom the Software is
* furnished to do so, subject to the following conditions:
*
* The above copyright notice and this permission notice shall be included in
* all copies or substantial portions of the Software.
*
* Use of the Software is limited solely to applications:
* (a) running on a Xilinx device, or
* (b) that interact with a Xilinx device through a bus or interconnect.
*
* THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
* IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
* FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
* XILINX  BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
* WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF
* OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
* SOFTWARE.
*
* Except as contained in this notice, the name of the Xilinx shall not be used
* in advertising or otherwise to promote the sale, use or other dealings in
* this Software without prior written authorization from Xilinx.
*
******************************************************************************/

/*
 * 08_hw.c
 *
 * This application configures UART 16550 to baud rate 9600.
 * PS7 UART (Zynq)jt is not initialized by this application, since
 * bootrom/bsp configures it to baud rate 115200
 *
 * ------------------------------------------------
 * | UART TYPE   BAUD RATE                        |
 * ------------------------------------------------
 *   uartns550   9600
 *   uartlite    Configurable only in HW design
 *   ps7_uart    115200 (configured by bootrom/bsp)
 */


#include <stdio.h>
#include <math.h>
#include "platform.h"
#include "xil_printf.h"

int main()
{
    init_platform();

    double X[3], T[3], N[3], Q[3];

    printf("Enter values for X:\r ");
    for (int i = 0; i < 3; i++)scanf("%lf", &X[i]);
    printf("\n");

    printf("Enter values for T:\r ");
    for (int i = 0; i < 3; i++)scanf("%lf", &T[i]);
    printf("\n");

    printf("Enter values for N:\r ");
    for (int i = 0; i < 3; i++)scanf("%lf", &N[i]);
    printf("\n");

    int error = 0;

    for (int i = 0; i < 3; i++) {
        if (T[i] == 0 || (2.0 * N[i] / T[i]) < 0) {
            error = 1;
        	break;
        }
        Q[i] = X[i] / T[i] + sqrt(2.0 * N[i] / T[i]);
    }

    if(error) printf("Invalid input");
    else {
    	printf("Values for Q: \r ");
    	for (int i = 0; i < 3; i++)printf("%lf ", Q[i]);
    	printf("\n");
    }


    cleanup_platform();
    return 0;
}
