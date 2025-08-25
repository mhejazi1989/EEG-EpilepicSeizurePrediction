# Seizure Analysis Project (MATLAB)

This project analyzes EEG data to study **ictal (seizure) and interictal (non-seizure) periods**. The MATLAB scripts process the data, compute averages, thresholds, and visualize results.  

## Project Structure

- **scripts/** – Contains all MATLAB scripts, organized to run in sequence:  
   1. `SplitEEGdata.m`
   2. `data_band_interiktal.m`
   3. `ave_band_iktal.m`
  4. `ave_band_interiktal.m`
  5. `sum_ave_iktal.m`
  6. `sum_ave_interiktal.m`
  7. `sum_channel_iktal.m`
  8. `sum_channel_interiktal.m`
  9. `threshold_interiktal.m`
  10. `binary_iktal.m`
  11. `compare_iktal.m`
  12. `compare_interikral.m`
  13. `FPR.m`
  14. `SENSITIVITY.m`
  15. `plot_iktal.m`
  16. `plot_interiktal.m`
  17. `resultplot.m`

- **paper/** – PDF of the published study.

## How to Use

1. Open MATLAB.
2. Set the working directory to `scripts/`.
3. Run the scripts in the order listed above.
4. Results and plots will be generated automatically.

Reference

Mona Hejazi, Ali Motie Nasrabadi. Prediction of epilepsy seizure from multi-channel electroencephalogram by effective connectivity analysis using Granger causality and directed transfer function methods. Cognitive Neurodynamics (2019) 13:461–473. https://doi.org/10.1007/s11571-019-09534-z

Note: In this project, Directed Transfer Function (DTF) was used instead of GGC to measure effective connectivity features, particularly in gamma and beta frequency bands, to improve seizure prediction accuracy.
## Author

Mona Hejazi
