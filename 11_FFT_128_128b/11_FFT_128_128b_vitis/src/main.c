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
* XILINX BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN
* ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION
* WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
*
******************************************************************************/

/*
 * FFT_128_128b.c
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
#include <math.h>

#define N 128

const int rev8[N] = {
0,64,32,96,16,80,48,112,8,72,40,104,24,88,56,120,
4,68,36,100,20,84,52,116,12,76,44,108,28,92,60,124,
2,66,34,98,18,82,50,114,10,74,42,106,26,90,58,122,
6,70,38,102,22,86,54,118,14,78,46,110,30,94,62,126,
1,65,33,97,17,81,49,113,9,73,41,105,25,89,57,121,
5,69,37,101,21,85,53,117,13,77,45,109,29,93,61,125,
3,67,35,99,19,83,51,115,11,75,43,107,27,91,59,123,
7,71,39,103,23,87,55,119,15,79,47,111,31,95,63,127
};

const float complex W[N/2] = {
1.0000000-0.0000000*I,
0.9987955-0.0490677*I,
0.9951847-0.0980171*I,
0.9891765-0.1467305*I,
0.9807853-0.1950903*I,
0.9700313-0.2429802*I,
0.9569403-0.2902847*I,
0.9415441-0.3368899*I,
0.9238795-0.3826834*I,
0.9039893-0.4275551*I,
0.8819213-0.4713967*I,
0.8577286-0.5141027*I,
0.8314696-0.5555702*I,
0.8032075-0.5956993*I,
0.7730104-0.6343933*I,
0.7409511-0.6715589*I,
0.7071068-0.7071068*I,
0.6715589-0.7409511*I,
0.6343933-0.7730104*I,
0.5956993-0.8032075*I,
0.5555702-0.8314696*I,
0.5141027-0.8577286*I,
0.4713967-0.8819213*I,
0.4275551-0.9039893*I,
0.3826834-0.9238795*I,
0.3368899-0.9415441*I,
0.2902847-0.9569403*I,
0.2429802-0.9700313*I,
0.1950903-0.9807853*I,
0.1467305-0.9891765*I,
0.0980171-0.9951847*I,
0.0490677-0.9987955*I,
0.0000000-1.0000000*I,
-0.0490677-0.9987955*I,
-0.0980171-0.9951847*I,
-0.1467305-0.9891765*I,
-0.1950903-0.9807853*I,
-0.2429802-0.9700313*I,
-0.2902847-0.9569403*I,
-0.3368899-0.9415441*I,
-0.3826834-0.9238795*I,
-0.4275551-0.9039893*I,
-0.4713967-0.8819213*I,
-0.5141027-0.8577286*I,
-0.5555702-0.8314696*I,
-0.5956993-0.8032075*I,
-0.6343933-0.7730104*I,
-0.6715589-0.7409511*I,
-0.7071068-0.7071068*I,
-0.7409511-0.6715589*I,
-0.7730104-0.6343933*I,
-0.8032075-0.5956993*I,
-0.8314696-0.5555702*I,
-0.8577286-0.5141027*I,
-0.8819213-0.4713967*I,
-0.9039893-0.4275551*I,
-0.9238795-0.3826834*I,
-0.9415441-0.3368899*I,
-0.9569403-0.2902847*I,
-0.9700313-0.2429802*I,
-0.9807853-0.1950903*I,
-0.9891765-0.1467305*I,
-0.9951847-0.0980171*I,
-0.9987955-0.0490677*I
};

void bitreverse(const float complex dataIn[N], float complex dataOut[N]){
    bit_reversal: for(int i=0;i<N;i++){
        dataOut[i]=dataIn[rev8[i]];
    }
}

void FFT_stages(float complex FFT_input[N],float complex FFT_output[N]){
    float complex temp1[N], temp2[N], temp3[N], temp4[N], temp5[N], temp6[N];

    stage1: for(int i=0;i<N;i=i+2){
        temp1[i] = FFT_input[i]+FFT_input[i+1];
        temp1[i+1] = FFT_input[i]-FFT_input[i+1];
    }

    stage2: for(int i=0;i<N;i=i+4){
        for(int j=0;j<2;++j){
            temp2[i+j] = temp1[i+j]+W[32*j]*temp1[i+j+2];
            temp2[i+2+j] =temp1[i+j]-W[32*j]*temp1[i+j+2];
        }
    }

    stage3: for(int i=0;i<N;i=i+8){
        for(int j=0;j<4;++j){
            temp3[i+j] = temp2[i+j]+W[16*j]*temp2[i+j+4];
            temp3[i+4+j] =temp2[i+j]-W[16*j]*temp2[i+j+4];
        }
    }

    stage4: for(int i=0;i<N;i=i+16){
        for(int j=0;j<8;++j){
            temp4[i+j] = temp3[i+j]+W[8*j]*temp3[i+j+8];
            temp4[i+8+j] =temp3[i+j]-W[8*j]*temp3[i+j+8];
        }
    }

    stage5: for(int i=0;i<N;i=i+32){
        for(int j=0;j<16;++j){
            temp5[i+j] = temp4[i+j]+W[4*j]*temp4[i+j+16];
            temp5[i+16+j] =temp4[i+j]-W[4*j]*temp4[i+j+16];
        }
    }

    stage6: for(int i=0;i<N;i=i+64){
        for(int j=0;j<32;++j){
            temp6[i+j] = temp5[i+j]+W[2*j]*temp5[i+j+32];
            temp6[i+32+j] =temp5[i+j]-W[2*j]*temp5[i+j+32];
        }
    }

    stage7: for(int i=0;i<N/2;i=i+1){
        FFT_output[i]=temp6[i]+W[i]*temp6[i+64];
        FFT_output[i+64]=temp6[i]-W[i]*temp6[i+64];
    }
}

int main()
{
    init_platform();

    // Initializing Timer instances for PS and PL
    XTime PL_start_time,PL_end_time;
    XTime PS_start_time,PS_end_time;

    // Initializing software and hardware output buffers
    const float complex FFT_input[N] = {
    11+23*I,32+10*I,91+94*I,15+69*I,47+96*I,44+12*I,96+17*I,49+58*I,
    0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,
    0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,
    0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,
    0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,
    0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,
    0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,
    0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,
    0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,
    0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,
    0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,
    0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,
    0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,
    0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,
    0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,
    0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I,0+0*I
    };

    float complex FFT_output_sw[N],FFT_output_hw[N];
    float complex FFT_rev_sw[N];

    ///////////// Software 128-point FFT
    XTime_SetTime(0); // Setting Timer to value 0
    XTime_GetTime(&PS_start_time);// Get Start Time

    bitreverse(FFT_input,FFT_rev_sw);
    FFT_stages(FFT_rev_sw,FFT_output_sw);

    XTime_GetTime(&PS_end_time);// Get End Time

    //////////// Hardware 128-point FFT
    // Write the code for DMA configuration and polling
    int status;
    XAxiDma AxiDMA;

    status=DMA_Init(&AxiDMA, XPAR_AXI_DMA_0_DEVICE_ID);
    if(status)
        return 1;// DMA Init Failed

    XTime_SetTime(0);// Setting Timer to value 0
    XTime_GetTime(&PL_start_time);// Get Start Time

    // Simple DMA Transfers
    status=XAxiDma_SimpleTransfer(&AxiDMA,(UINTPTR)FFT_output_hw,(sizeof(float complex)*N),XAXIDMA_DEVICE_TO_DMA);
    if(status != XST_SUCCESS)return 1;
    status=XAxiDma_SimpleTransfer(&AxiDMA,(UINTPTR)FFT_input,(sizeof(float complex)*N),XAXIDMA_DMA_TO_DEVICE);
    if(status != XST_SUCCESS)return 1;

    // POLLING-Check whether the DMA-to-Device and Device-to-DMA transfers are complete
    while(XAxiDma_Busy(&AxiDMA,XAXIDMA_DMA_TO_DEVICE));
    //printf("\n\rDMA-to-Device Transfer Done!");

    while(XAxiDma_Busy(&AxiDMA,XAXIDMA_DEVICE_TO_DMA));
    //  printf("\n\rDevice-to-DMA Transfer Done!");

    XTime_GetTime(&PL_end_time);// Get End Time

    /////////// Verifying Hardware result with Software

    for(int i=0;i<N;i++){
        printf("\n\rPS Output- %f+%fI, PL Output- %f+%fI",crealf(FFT_output_sw[i]),cimagf(FFT_output_sw[i]),crealf(FFT_output_hw[i]),cimagf(FFT_output_hw[i]));
        float diff1=fabsf(crealf(FFT_output_sw[i])-crealf(FFT_output_hw[i]));
        float diff2=fabsf(cimagf(FFT_output_sw[i])-cimagf(FFT_output_hw[i]));
        if(diff1>=0.0001 || diff2>=0.0001){
            printf("\n\rData Mismatch found at index %d !",i);
            // break;
        }
        else
            printf(" DMA Transfer Successful!");
    }

    /////////// Software & Hardware Execution Time calculation
    printf("\n\r------- Execution Time Comparison --------");
    float time=0;
    time= (float)1.0 * (PS_end_time-PS_start_time)/(COUNTS_PER_SECOND/1000000);
    printf("\n\rExecution time for PS in Micro-seconds: %f",time);

    // Hardware Execution Time calculation
    // Add your Code here
    time=0;
    time= (float)1.0 * (PL_end_time-PL_start_time)/(COUNTS_PER_SECOND/1000000);
    printf("\n\rExecution time for PL (DMA Burst Size = 128) in Micro-seconds: %f",time);

    return 0;
}
