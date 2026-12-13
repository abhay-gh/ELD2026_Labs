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

#define N 16

float complex divide_by_10(float complex input){
    float x=crealf(input);
    float y=cimagf(input);

    float real_part,imag_part;

    real_part=x/10.0f;
    imag_part=y/10.0f;

    return real_part+I*imag_part;
}

float complex add_2_5(float complex input){
    float x=crealf(input);
    float y=cimagf(input);

    float real_part,imag_part;

    real_part=x+2.5f;
    imag_part=y+2.5f;

    return real_part+I*imag_part;
}

const int rev8[N] = {
    0,8,4,12,
    2,10,6,14,
    1,9,5,13,
    3,11,7,15
};

const float complex W[N/2] = {
    1.0000000000-0.0000000000*I,
    0.9238795325-0.3826834324*I,
    0.7071067812-0.7071067812*I,
    0.3826834324-0.9238795325*I,
    0.0000000000-1.0000000000*I,
   -0.3826834324-0.9238795325*I,
   -0.7071067812-0.7071067812*I,
   -0.9238795325-0.3826834324*I
};

void bitreverse(float complex dataIn[N], float complex dataOut[N]){
    bit_reversal: for(int i=0;i<N;i++){
        dataOut[i]=dataIn[rev8[i]];
    }
}

void FFT_stages(float complex FFT_input[N],float complex FFT_output[N]){
    float complex temp1[N], temp2[N], temp3[N];

    stage1: for(int i=0;i<N;i=i+2){
        temp1[i] = FFT_input[i]+FFT_input[i+1];
        temp1[i+1] = FFT_input[i]-FFT_input[i+1];
    }

    stage2: for(int i=0;i<N;i=i+4){
        for(int j=0;j<2;++j){
            temp2[i+j] = temp1[i+j]+W[4*j]*temp1[i+j+2];
            temp2[i+2+j] =temp1[i+j]-W[4*j]*temp1[i+j+2];
        }
    }

    stage3: for(int i=0;i<N;i=i+8){
        for(int j=0;j<4;++j){
            temp3[i+j] = temp2[i+j]+W[2*j]*temp2[i+j+4];
            temp3[i+4+j] =temp2[i+j]-W[2*j]*temp2[i+j+4];
        }
    }

    stage4: for(int i=0;i<N/2;i=i+1){
        FFT_output[i]=temp3[i]+W[i]*temp3[i+8];
        FFT_output[i+8]=temp3[i]-W[i]*temp3[i+8];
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
		50+60*I,  60+70*I,  70+80*I,  80+90*I,
		90+10*I,  80+20*I,  70+30*I,  60+40*I,
		50+50*I,  40+60*I,  30+70*I,  20+80*I
	};


    float complex FFT_output_sw[N],FFT_output_hw[N];
    float complex FFT_rev_sw[N], FFT_div_sw[N];

    ///////////// Software 16-point FFT
    XTime_SetTime(0);
    XTime_GetTime(&PS_start_time);
    for(int i=0; i<N; i++)FFT_div_sw[i] = divide_by_10(FFT_input[i]);
    bitreverse(FFT_div_sw, FFT_rev_sw);
    FFT_stages(FFT_rev_sw, FFT_output_sw);
    for(int i=0; i<N; i++)FFT_output_sw[i] = add_2_5(FFT_output_sw[i]);

    XTime_GetTime(&PS_end_time);

    //////////// Hardware 16-point FFT
    // Write the code for DMA configuration and polling

    //////////// Hardware 16-point FFT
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
