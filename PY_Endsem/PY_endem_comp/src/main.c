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

const int rev8[N] = {
    0,4,2,6,
    1,5,3,7
};

const float complex W[N/2] = {
    1.0000000000-0.0000000000*I,
    0.7071067812-0.7071067812*I,
    0.0000000000-1.0000000000*I,
   -0.7071067812-0.7071067812*I
};

void bitreverse(const float complex dataIn[N], float complex dataOut[N]){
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
    const float complex FFT_input[N] = {
		10+20*I,  20+30*I,  30+40*I,  40+50*I,
		50+60*I,  60+70*I,  70+80*I,  80+90*I
	};


    float complex FFT_output_sw[N],FFT_output_hw[N];
    float complex FFT_rev_sw[N], FFT_mid_sw[N], FFT_rev2_sw[N];

    ///////////// Software 8-point FFT
    XTime_SetTime(0);
    XTime_GetTime(&PS_start_time);
    bitreverse(FFT_input, FFT_rev_sw);
    FFT_stages(FFT_rev_sw, FFT_mid_sw);
    bitreverse(FFT_mid_sw, FFT_rev2_sw);
    FFT_stages(FFT_rev2_sw, FFT_output_sw);

    XTime_GetTime(&PS_end_time);

    //////////// Hardware 8-point FFT
    // Write the code for DMA configuration and polling

    //////////// Hardware 8-point FFT
    int status;
    XAxiDma AxiDMA;
    status=DMA_Init(&AxiDMA, XPAR_AXI_DMA_0_DEVICE_ID);
    if(status)
        return 1;// DMA Init Failed

    XTime_SetTime(0);// Setting Timer to value 0
    XTime_GetTime(&PL_start_time);// Get Start Time

    // Simple DMA Transfers
    status=XAxiDma_SimpleTransfer(&AxiDMA,(UINTPTR)FFT_output_hw,(sizeof(float complex)*N),XAXIDMA_DEVICE_TO_DMA);
    status=XAxiDma_SimpleTransfer(&AxiDMA,(UINTPTR)FFT_input,(sizeof(float complex)*N),XAXIDMA_DMA_TO_DEVICE);

    // POLLING-Check whether the DMA-to-Device and Device-to-DMA transfers are complete
    while(XAxiDma_Busy(&AxiDMA,XAXIDMA_DMA_TO_DEVICE));
//        printf("\n\rDMA-to-Device Transfer Done!");
    while(XAxiDma_Busy(&AxiDMA,XAXIDMA_DEVICE_TO_DMA));
//        printf("\n\rDevice-to-DMA Transfer Done!");
    XTime_GetTime(&PL_end_time);// Get End Time


    /////////// Verifying Hardware result with Software
   // Uncomment this code after completing the DMA code

    for(int i=0;i<N;i++){
        printf("\n\rPS Output- %f+%fI, PL Output- %f+%fI",crealf(FFT_output_sw[i]),cimagf(FFT_output_sw[i]),crealf(FFT_output_hw[i]),cimagf(FFT_output_hw[i]));
        float diff1=fabs(crealf(FFT_output_sw[i])-crealf(FFT_output_hw[i]));
        float diff2=fabs(cimagf(FFT_output_sw[i])-cimagf(FFT_output_hw[i]));
        if(diff1>=0.0001 || diff2>=0.0001){
            printf("\n\rData Mismatch found at index %d !",i);
        //	break;
        }
        else
            printf(" DMA Transfer Successful!");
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
    printf("\n\rExecution time for PL (DMA Burst Size = 8) in Micro-seconds: %f",time);

    cleanup_platform();
    return 0;
}
