#include <stdio.h>
#include <math.h>

#define PI 3.14159265358979323846

typedef struct
{
    double real;
    double imag;
} Complex;


// N-point Radix-2 DIT FFT
void FFT(Complex datain[], Complex dataout[], int N)
{
    Complex W[N/2];

    int bits = 0;

    // 1. Calculate twiddle factors
    for (int k = 0; k < N/2; k++)
    {
        double angle = -2.0 * PI * k / N;

        W[k].real = cos(angle);
        W[k].imag = sin(angle);
    }


    // 2. Bit reversal
    while ((1 << bits) < N)
        bits++;

    for (int i = 0; i < N; i++)
    {
        int rev = 0;

        for (int j = 0; j < bits; j++)
        {
            if (i & (1 << j))
                rev |= (1 << (bits - 1 - j));
        }

        dataout[rev] = datain[i];
    }


    // 3. N-point FFT
    for (int stage = 1; stage <= bits; stage++)
    {
        int size = 1 << stage;
        int half = size / 2;

        for (int i = 0; i < N; i += size)
        {
            for (int j = 0; j < half; j++)
            {
                int index = j * (N / size);

                // Complex multiplication
                Complex t, u;

                t.real = W[index].real * dataout[i+j+half].real
                       - W[index].imag * dataout[i+j+half].imag;

                t.imag = W[index].real * dataout[i+j+half].imag
                       + W[index].imag * dataout[i+j+half].real;

                u = dataout[i+j];

                // Butterfly operations
                dataout[i+j].real = u.real + t.real;
                dataout[i+j].imag = u.imag + t.imag;

                dataout[i+j+half].real = u.real - t.real;
                dataout[i+j+half].imag = u.imag - t.imag;
            }
        }
    }
}

int main()
{
    int N = 8;

    Complex datain[8] = {
        {1,0}, {2,0}, {3,0}, {4,0},
        {5,0}, {6,0}, {7,0}, {8,0}
    };

    Complex dataout[8];

    FFT(datain, dataout, N);

    printf("FFT Output:\n");

    for (int i = 0; i < N; i++)
    {
        printf("X[%d] = %.4f + j%.4f\n",
               i, dataout[i].real, dataout[i].imag);
    }

    return 0;
}
