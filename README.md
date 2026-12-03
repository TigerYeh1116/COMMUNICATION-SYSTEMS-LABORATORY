# Communication Systems Laboratory (MATLAB)

MATLAB code from the Communication Systems Laboratory course,
Department of Electrical Engineering, National Cheng Kung University (Spring 2026).

| Folder | Topic | Contents |
| --- | --- | --- |
| `lab1-2` | Sampling and reconstruction | Aliasing at a fixed sampling rate, spectra under different sampling rates (FFT), and signal reconstruction by sinc interpolation |
| `lab3` | AM modulation | AM modem on recorded speech: modulation, PSD and waveform plots, full-wave rectification + FIR low-pass envelope detection |
| `lab4` | DSB-SC modulation | Coherent DSB-SC demodulation of speech with additive white Gaussian noise at a specified SNR |
| `lab5` | Matched-filter OOK | Monte Carlo BER of OOK with matched-filter detection over AWGN vs. theory, and conditional PDFs of the detector output |

## Running

Labs 3 and 4 read a mono speech file named `StarWars3.wav` from their own folder.
The course audio file is not included for copyright reasons; place any `.wav`
file with that name in `lab3/` and `lab4/` (or edit the `audioread` line).
`lab3` writes `rxAM.mat` when it runs.
