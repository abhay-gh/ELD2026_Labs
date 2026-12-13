//
///******************************************************************************
//*
//* Copyright (C) 2009 - 2014 Xilinx, Inc.  All rights reserved.
//*
//* Permission is hereby granted, free of charge, to any person obtaining a copy
//* of this software and associated documentation files (the "Software"), to deal
//* in the Software without restriction, including without limitation the rights
//* to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
//* copies of the Software, and to permit persons to whom the Software is
//* furnished to do so, subject to the following conditions:
//*
//* The above copyright notice and this permission notice shall be included in
//* all copies or substantial portions of the Software.
//*
//* Use of the Software is limited solely to applications:
//* (a) running on a Xilinx device, or
//* (b) that interact with a Xilinx device through a bus or interconnect.
//*
//* THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
//* IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
//* FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
//*
//******************************************************************************/
//
///*
// * FFT_8_16b.c
// */
//
//#include <stdio.h>
//#include <complex.h>
//#include <stdlib.h>
//#include "platform.h"
//#include "xil_printf.h"
//#include <xtime_l.h>
//#include "xparameters.h"
//#include "xaxidma.h"
//#include "dma_init.h"
//#include <math.h>
//
//#define N 8
//#define PI 3.14159265358979323846f
//
//
//void bitreverse(const float complex dataIn[N], float complex dataOut[N]){
//    const int rev3[N] = {0,4,2,6,1,5,3,7};
//
//    bit_reversal: for(int i=0;i<N;i++){
//        dataOut[i]=dataIn[rev3[i]];
//    }
//}
//
//
//void FFT_stages(float complex FFT_input[N],float complex FFT_output[N]){
//    float complex temp[N];
//
//    for(int i=0;i<N;i++){
//        temp[i]=FFT_input[i];
//    }
//
//    stage1: for(int stage=1;stage<=3;stage++){
//        int m=1<<stage;
//        int half=m/2;
//
//        for(int k=0;k<N;k=k+m){
//            for(int j=0;j<half;j++){
//                float angle=-2.0f*PI*j/m;
//                float complex W=cosf(angle)+I*sinf(angle);
//
//                float complex u=temp[k+j];
//                float complex t=W*temp[k+j+half];
//
//                temp[k+j]=u+t;
//                temp[k+j+half]=u-t;
//            }
//        }
//    }
//
//    for(int i=0;i<N;i++){
//        FFT_output[i]=temp[i];
//    }
//}
//
//
//float complex reciprocal(float complex input){
//    float x=crealf(input);
//    float y=cimagf(input);
//
//    float real_part,imag_part;
//
//    if(fabsf(x)<1e-10f)
//        real_part=INFINITY;
//    else
//        real_part=1.0f/x;
//
//    if(fabsf(y)<1e-10f)
//        imag_part=INFINITY;
//    else
//        imag_part=1.0f/y;
//
//    return real_part+I*imag_part;
//}
//
//
//int main()
//{
//    init_platform();
//
//    // Initializing Timer instances for PS and PL
//    XTime PL_start_time,PL_end_time;
//    XTime PS_start_time,PS_end_time;
//
//    // Initializing software and hardware output buffers
//    const float complex FFT_input[N] = {
//        11+23*I,32+10*I,91+94*I,15+69*I,
//        47+96*I,44+12*I,96+17*I,49+58*I
//    };
//
//    float complex FFT_output_sw[N],FFT_output_hw[N];
//    float complex FFT_rev_sw[N];
//    float complex FFT_reciprocal_sw[N];
//
//    ///////////// Software 8-point FFT
//    XTime_SetTime(0);
//    XTime_GetTime(&PS_start_time);
//
//    bitreverse(FFT_input,FFT_rev_sw);
//    FFT_stages(FFT_rev_sw,FFT_output_sw);
//    //////////// PS Reciprocal Output
//    for(int i=0;i<N;i++){
//            FFT_reciprocal_sw[i]=reciprocal(FFT_output_sw[i]);
//    }
//
//    XTime_GetTime(&PS_end_time);
//
//
//
//    //////////// Hardware 8-point FFT
//    int status;
//    XAxiDma AxiDMA;
//
//    status=DMA_Init(&AxiDMA,XPAR_AXI_DMA_0_DEVICE_ID);
//    if(status)
//        return 1; // DMA Init Failed
//
//    XTime_SetTime(0);
//    XTime_GetTime(&PL_start_time);
//
//    // Simple DMA Transfers
//    status=XAxiDma_SimpleTransfer(&AxiDMA,
//            (UINTPTR)FFT_output_hw,
//            (sizeof(float complex)*N),
//            XAXIDMA_DEVICE_TO_DMA);
//
//    if(status != XST_SUCCESS)return 1;
//
//    status=XAxiDma_SimpleTransfer(&AxiDMA,
//            (UINTPTR)FFT_input,
//            (sizeof(float complex)*N),
//            XAXIDMA_DMA_TO_DEVICE);
//
//    if(status != XST_SUCCESS)return 1;
//
//    // POLLING-Check whether the DMA-to-Device and Device-to-DMA transfers are complete
//    while(XAxiDma_Busy(&AxiDMA,XAXIDMA_DMA_TO_DEVICE));
//
//    while(XAxiDma_Busy(&AxiDMA,XAXIDMA_DEVICE_TO_DMA));
//
//    XTime_GetTime(&PL_end_time);
//
//    /////////// Displaying PS FFT Output
//
////    printf("\n\r------- PS FFT Output --------");
////
////    for(int i=0;i<N;i++){
////        printf("\n\rPS Output[%d] = %f + j(%f)",
////               i,
////               crealf(FFT_output_sw[i]),
////               cimagf(FFT_output_sw[i]));
////    }
//
//    /////////// Displaying PS Reciprocal Output
//
//    printf("\n\r------- PS Reciprocal Output --------");
//
//    for(int i=0;i<N;i++){
//        printf("\n\rPS Reciprocal[%d] = %f + j(%f)",
//               i,
//               crealf(FFT_reciprocal_sw[i]),
//               cimagf(FFT_reciprocal_sw[i]));
//    }
//
//    /////////// Displaying PL Output
//
//    printf("\n\r------- PL FFT Output --------");
//
//    for(int i=0;i<N;i++){
//        printf("\n\rPL Output[%d] = %f + j(%f)",
//               i,
//               crealf(FFT_output_hw[i]),
//               cimagf(FFT_output_hw[i]));
//    }
//
//    /////////// Verifying Hardware result with Software
//
//    printf("\n\r------- PS Reciprocal vs PL Output Comparison --------");
//
//    for(int i=0;i<N;i++){
//        printf("\n\rPS Reciprocal- %f+%fI, PL Output- %f+%fI",
//               crealf(FFT_reciprocal_sw[i]),
//               cimagf(FFT_reciprocal_sw[i]),
//               crealf(FFT_output_hw[i]),
//               cimagf(FFT_output_hw[i]));
//
//        float diff1=fabsf(crealf(FFT_reciprocal_sw[i])-crealf(FFT_output_hw[i]));
//        float diff2=fabsf(cimagf(FFT_reciprocal_sw[i])-cimagf(FFT_output_hw[i]));
//
//        if(diff1>=0.0001f || diff2>=0.0001f){
//            printf("\n\rData Mismatch found at index %d !",i);
//        }
//        else
//            printf(" DMA Transfer Successful!");
//    }
//
//    /////////// Software & Hardware Execution Time calculation
//
//    printf("\n\r------- Execution Time Comparison --------");
//
//    float time=0;
//
//    time=(float)1.0*(PS_end_time-PS_start_time)/(COUNTS_PER_SECOND/1000000);
//
//    printf("\n\rExecution time for PS in Micro-seconds: %f",time);
//
//    // Hardware Execution Time calculation
//
//    time=0;
//
//    time=(float)1.0*(PL_end_time-PL_start_time)/(COUNTS_PER_SECOND/1000000);
//
//    printf("\n\rExecution time for PL (DMA Burst Size = 64) in Micro-seconds: %f",time);
//
//    cleanup_platform();
//
//    return 0;
//}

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
#include <complex.h>
#include <stdlib.h>
#include "platform.h"
#include "xil_printf.h"
#include <xtime_l.h>
#include "xparameters.h"
#include "xaxidma.h"
#include "dma_init.h"
#include "math.h"

#define N 8

float complex reciprocal(float complex input){
    float x=crealf(input);
    float y=cimagf(input);

    float real_part,imag_part;

    if(fabsf(x)<1e-10f)
        real_part=INFINITY;
    else
        real_part=1.0f/x;

    if(fabsf(y)<1e-10f)
        imag_part=INFINITY;
    else
        imag_part=1.0f/y;

    return real_part+I*imag_part;
}

const int rev8[N] = {0,4,2,6,1,5,3,7};
const float complex W[N/2] = {1-0*I,0.7071067811865476-0.7071067811865475*I,0.0-1*I,-0.7071067811865476-0.7071067811865475*I};

void bitreverse(float complex dataIn[N], float complex dataOut[N]){
	bit_reversal: for(int i=0;i<N;i++){
		dataOut[i]=dataIn[rev8[i]];
	}
}

void FFT_stages(float complex FFT_input[N],float complex FFT_output[N]){
	float complex temp1[N], temp2[N];
	stage1: for(int i=0;i<N;i=i+2){
			temp1[i] = FFT_input[i]+FFT_input[i+1];
			temp1[i+1] = FFT_input[i]-FFT_input[i+1];
	}
	stage2: for(int i=0;i<N;i=i+4){
				for(int j=0;j<2;++j){
					temp2[i+j] = temp1[i+j]+W[2*j]*temp1[i+j+2];
					temp2[i+2+j] =temp1[i+j]-W[2*j]*temp1[i+j+2];
			}
	}
	stage3: for(int i=0;i<N/2;i=i+1){
				FFT_output[i]=temp2[i]+W[i]*temp2[i+4];
				FFT_output[i+4]=temp2[i]-W[i]*temp2[i+4];
		}
}

int main()
{
    init_platform();
    // Initializing Timer instances for PS and PL
    XTime PL_start_time,PL_end_time;
    XTime PS_start_time,PS_end_time;
    // Initializing software and hardware output buffers
    const float complex FFT_input[N] = {11+23*I,32+10*I,91+94*I,15+69*I,47+96*I,44+12*I,96+17*I,49+58*I};
 	float complex FFT_output_sw[N],FFT_output_hw[N];
    float complex FFT_rev_sw[N];

    ///////////// Software 8-point FFT
    XTime_SetTime(0); // Setting Timer to value 0
    XTime_GetTime(&PS_start_time);// Get Start Time
    bitreverse(FFT_input,FFT_rev_sw);
    FFT_stages(FFT_rev_sw,FFT_output_sw);
    for(int i=0;i<N;i++){
                FFT_output_sw[i]=reciprocal(FFT_output_sw[i]);
    }
    XTime_GetTime(&PS_end_time);// Get End Time

    //////////// Hardware 8-point FFT
    // Write the code for DMA configuration and polling
    int status;
        XAxiDma AxiDMA;

        status=DMA_Init(&AxiDMA,XPAR_AXI_DMA_0_DEVICE_ID);
        if(status)
            return 1; // DMA Init Failed

        XTime_SetTime(0);
        XTime_GetTime(&PL_start_time);

        // Simple DMA Transfers
        status=XAxiDma_SimpleTransfer(&AxiDMA,
                (UINTPTR)FFT_output_hw,
                (sizeof(float complex)*N),
                XAXIDMA_DEVICE_TO_DMA);

        if(status != XST_SUCCESS)return 1;

        status=XAxiDma_SimpleTransfer(&AxiDMA,
                (UINTPTR)FFT_input,
                (sizeof(float complex)*N),
                XAXIDMA_DMA_TO_DEVICE);

        if(status != XST_SUCCESS)return 1;

        // POLLING-Check whether the DMA-to-Device and Device-to-DMA transfers are complete
        while(XAxiDma_Busy(&AxiDMA,XAXIDMA_DMA_TO_DEVICE));

        while(XAxiDma_Busy(&AxiDMA,XAXIDMA_DEVICE_TO_DMA));

        XTime_GetTime(&PL_end_time);
    //


    /////////// Verifying Hardware result with Software
   // Uncomment this code after completing the DMA code

    for(int i=0;i<N;i++){
    	printf("\n\rPS Output- %f+%fI, PL Output- %f+%fI",crealf(FFT_output_sw[i]),cimagf(FFT_output_sw[i]),crealf(FFT_output_hw[i]),cimagf(FFT_output_hw[i]));
        float diff1=abs(crealf(FFT_output_sw[i])-crealf(FFT_output_hw[i]));
        float diff2=abs(cimagf(FFT_output_sw[i])-cimagf(FFT_output_hw[i]));
        if(diff1>=0.0001 && diff2>=0.0001){
        	printf("\n\rData Mismatch found at index %d !",i);
        //	break;
        }
        else
        	printf("DMA Transfer Successful!");
    }

    /////////// Software & Hardware Exceution Time calculation
    printf("\n\r------- Execution Time Comparison --------");
    float time=0;
    time= (float)1.0 * (PS_end_time-PS_start_time)/(COUNTS_PER_SECOND/1000000);
    printf("\n\rExecution time for PS in Micro-seconds: %f",time);
    // Hardware Exceution Time calculation
	// Add your Code here
    time=0;

        time=(float)1.0*(PL_end_time-PL_start_time)/(COUNTS_PER_SECOND/1000000);

        printf("\n\rExecution time for PL (DMA Burst Size = 64) in Micro-seconds: %f",time);

        cleanup_platform();

    return 0;
}
