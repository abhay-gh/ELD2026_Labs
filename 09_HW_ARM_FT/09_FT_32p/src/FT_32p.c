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
 * helloworld.c: simple test application
 *
 * This application configures UART 16550 to baud rate 9600.
 * PS7 UART (Zynq) is not initialized by this application, since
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
#include "platform.h"
#include "xil_printf.h"
#include <math.h>
#include "xtime_l.h"


#define N 32
#define PI 3.14159265358979323846

int main()
{
    init_platform();

    double xr[N], xi[N];
	double Xr[N], Xi[N];
	int n, k;

	XTime PS_start_time, PS_end_time;
	double time_us;

	printf("Enter 32-point DFT input (Real Imaginary):\n");
	for (n = 0; n < N; n++) scanf("%lf %lf", &xr[n], &xi[n]);

	printf("\nPrinting DFT input\n");
	for (n = 0; n < N; n++) printf("%f %f\n", xr[n], xi[n]);

	XTime_GetTime(&PS_start_time);

	for (k = 0; k < N; k++){
		Xr[k] = 0.0;
		Xi[k] = 0.0;
		for (n = 0; n < N; n++){
			double angle = 2.0 * PI * k * n / N;
			Xr[k] += xr[n] * cos(angle) + xi[n] * sin(angle);
			Xi[k] += xi[n] * cos(angle) - xr[n] * sin(angle);
		}
	}

	XTime_GetTime(&PS_end_time);
	time_us = ((double)(PS_end_time - PS_start_time)* 1000000.0) / COUNTS_PER_SECOND;

	printf("\nPrinting DFT output\n");
	for (k = 0; k < N; k++) printf("%f %f\n", Xr[k], Xi[k]);

	printf("\nExecution time for PS in Micro-seconds: %f\n", time_us);

    cleanup_platform();
    return 0;
}
=
