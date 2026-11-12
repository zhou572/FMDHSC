# FMDHSC
We organize each experiment in the paper into a dedicated folder, with folder names matching the corresponding experiment titles. Below we detail the reproduction procedures for each experiment of STLGL:

1. Directly run `run.m` to obtain the results, mean values and standard deviations of our method over ten repeated runs on different datasets.
2. Navigate to the *Parameter analysis* folder. Run `tiaocan.m` to generate the analysis results for all parameters. Execute `beta_lambda_fx.m` and `k_fx.m` to plot the figures for beta_lambda, and k, respectively.
3. Navigate to the *Convergence evaluation* folder. Run `shoulianxing.m` to generate the convergence curves and corresponding figures.
4. Navigate to the *Visualization analysis* folder. Select the *dynamic and static hypergraph* folder and run `djsy.m` to obtain visualizations under dynamic and static hypergraphs. Select the *soft orthogonality relaxation* folder and run `sosy.m` to get visualizations of fuzzy clustering performance with different soft orthogonality degrees.
5. Navigate to the *Ablation study* folder. Run `xiaorongsy.m` to obtain the ablation results.

> 
> **Note**: The command `restoredefaultpath` is placed at the beginning of each script to initialize the MATLAB path and avoid conflicts with other files sharing identical names. Comment out this line if you do not want the path to be reset. If the code throws errors or the obtained results differ substantially from those reported in the paper, please check whether incorrect files are loaded.