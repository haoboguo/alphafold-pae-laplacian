# ACP–FabZ oligomer chain- and residue-profile summary

This notebook extends the ACP–FabZ oligomer comparison from the eigenspectra to the
**chain level** and the **residue level**.

It is designed for the full stoichiometry series:

\[
1{:}1,\ 2{:}2,\ 3{:}3,\ 4{:}4,\ 5{:}5,\ 6{:}6
\]

and focuses on two questions:

1. **Chain level:**  
   Which chains carry the low PAE-derived spectral modes?

2. **Residue level:**  
   Which residue regions carry the low-subspace weight, and is the **ACP H2 helix**
   enriched as an anchor region?

## Important note on signs

For cross-model and cross-system summary plots, this notebook mainly uses:

\[
v_k(i)^2
\]

and low-subspace sums such as

\[
p_i^{\mathrm{low}}
=
\sum_{k=2}^{N_{\mathrm{low}}+1} v_k(i)^2
\]

because the signs of eigenvectors are arbitrary and can flip between AF3 models.
Squared amplitudes/participation are therefore the most robust quantities to compare.

## Outputs

The notebook will produce:

- chain × mode participation heatmaps
- ACP-total vs FabZ-total participation by mode
- low-subspace participation per chain
- averaged ACP and FabZ residue profiles across stoichiometries
- ACP residue heatmap across oligomer size
- H2-enrichment summaries


    Note: you may need to restart the kernel to use updated packages.


## 1. Settings

## 2. Auto-detect AF3 ZIPs for the 1:1 to 6:6 series

    Detected stoichiometry series:
    1:1 -> fold_e_coli_acp_febz.zip | ACP ['A'] | FabZ ['B']
    2:2 -> fold_e_coli_acp_fabz_dimer.zip | ACP ['A', 'B'] | FabZ ['C', 'D']
    3:3 -> fold_e_coli_acp_fabz_trimer.zip | ACP ['A', 'B', 'C'] | FabZ ['D', 'E', 'F']
    4:4 -> fold_e_coli_acp_fabz_tetramer.zip | ACP ['A', 'B', 'C', 'D'] | FabZ ['E', 'F', 'G', 'H']
    5:5 -> fold_e_coli_acp_fabz_5mer.zip | ACP ['A', 'B', 'C', 'D', 'E'] | FabZ ['F', 'G', 'H', 'I', 'J']
    6:6 -> fold_e_coli_acp_febz_hexamer.zip | ACP ['A', 'B', 'C', 'D', 'E', 'F'] | FabZ ['G', 'H', 'I', 'J', 'K', 'L']


## 3. Graph-Laplacian helpers

## 4. Compute spectra, chain participation, and residue-level low-subspace profiles


<div>
<style scoped>
    .dataframe tbody tr th:only-of-type {
        vertical-align: middle;
    }

    .dataframe tbody tr th {
        vertical-align: top;
    }

    .dataframe thead th {
        text-align: right;
    }
</style>
<table border="1" class="dataframe">
  <thead>
    <tr style="text-align: right;">
      <th></th>
      <th>oligomer_size</th>
      <th>system</th>
      <th>model</th>
      <th>mode</th>
      <th>eigenvalue</th>
      <th>gap_after_mode</th>
      <th>low_mode_count</th>
      <th>log_jump</th>
      <th>transition_gap</th>
      <th>lambda_before_gap</th>
      <th>lambda_after_gap</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>1</td>
      <td>7.716576e-17</td>
      <td>2</td>
      <td>1</td>
      <td>0.950921</td>
      <td>0.064771</td>
      <td>0.008165</td>
      <td>0.072937</td>
    </tr>
    <tr>
      <th>1</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>2</td>
      <td>8.165423e-03</td>
      <td>2</td>
      <td>1</td>
      <td>0.950921</td>
      <td>0.064771</td>
      <td>0.008165</td>
      <td>0.072937</td>
    </tr>
    <tr>
      <th>2</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>3</td>
      <td>7.293691e-02</td>
      <td>2</td>
      <td>1</td>
      <td>0.950921</td>
      <td>0.064771</td>
      <td>0.008165</td>
      <td>0.072937</td>
    </tr>
    <tr>
      <th>3</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>4</td>
      <td>3.471297e-01</td>
      <td>2</td>
      <td>1</td>
      <td>0.950921</td>
      <td>0.064771</td>
      <td>0.008165</td>
      <td>0.072937</td>
    </tr>
    <tr>
      <th>4</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>5</td>
      <td>4.355531e-01</td>
      <td>2</td>
      <td>1</td>
      <td>0.950921</td>
      <td>0.064771</td>
      <td>0.008165</td>
      <td>0.072937</td>
    </tr>
  </tbody>
</table>
</div>



<div>
<style scoped>
    .dataframe tbody tr th:only-of-type {
        vertical-align: middle;
    }

    .dataframe tbody tr th {
        vertical-align: top;
    }

    .dataframe thead th {
        text-align: right;
    }
</style>
<table border="1" class="dataframe">
  <thead>
    <tr style="text-align: right;">
      <th></th>
      <th>oligomer_size</th>
      <th>system</th>
      <th>model</th>
      <th>mode</th>
      <th>chain</th>
      <th>group</th>
      <th>participation</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>2</td>
      <td>A</td>
      <td>ACP</td>
      <td>6.832886e-01</td>
    </tr>
    <tr>
      <th>1</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>2</td>
      <td>B</td>
      <td>FabZ</td>
      <td>3.167114e-01</td>
    </tr>
    <tr>
      <th>2</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>3</td>
      <td>A</td>
      <td>ACP</td>
      <td>3.739340e-06</td>
    </tr>
    <tr>
      <th>3</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>3</td>
      <td>B</td>
      <td>FabZ</td>
      <td>9.999963e-01</td>
    </tr>
    <tr>
      <th>4</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>4</td>
      <td>A</td>
      <td>ACP</td>
      <td>9.350758e-07</td>
    </tr>
  </tbody>
</table>
</div>



<div>
<style scoped>
    .dataframe tbody tr th:only-of-type {
        vertical-align: middle;
    }

    .dataframe tbody tr th {
        vertical-align: top;
    }

    .dataframe thead th {
        text-align: right;
    }
</style>
<table border="1" class="dataframe">
  <thead>
    <tr style="text-align: right;">
      <th></th>
      <th>oligomer_size</th>
      <th>system</th>
      <th>model</th>
      <th>chain</th>
      <th>group</th>
      <th>resid</th>
      <th>low_residue_score</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>A</td>
      <td>ACP</td>
      <td>1</td>
      <td>0.000826</td>
    </tr>
    <tr>
      <th>1</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>A</td>
      <td>ACP</td>
      <td>2</td>
      <td>0.002299</td>
    </tr>
    <tr>
      <th>2</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>A</td>
      <td>ACP</td>
      <td>3</td>
      <td>0.007037</td>
    </tr>
    <tr>
      <th>3</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>A</td>
      <td>ACP</td>
      <td>4</td>
      <td>0.009373</td>
    </tr>
    <tr>
      <th>4</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>A</td>
      <td>ACP</td>
      <td>5</td>
      <td>0.009400</td>
    </tr>
  </tbody>
</table>
</div>


## 5. Chain × mode participation heatmaps


    
![png](acp_fabz_chain_residue_profiles_summary_results_files/acp_fabz_chain_residue_profiles_summary_results_12_0.png)
    


## 6. ACP-total vs FabZ-total participation by mode


    
![png](acp_fabz_chain_residue_profiles_summary_results_files/acp_fabz_chain_residue_profiles_summary_results_14_0.png)
    


## 7. Low-subspace participation per chain


    
![png](acp_fabz_chain_residue_profiles_summary_results_files/acp_fabz_chain_residue_profiles_summary_results_16_0.png)
    



## 8. Residue-level low-subspace profiles

These plots use:

\[
p_i^{\mathrm{low}}
=
\sum_{k=2}^{N_{\mathrm{low}}+1} v_k(i)^2
\]

and then average across:

- equivalent chains within a stoichiometry,
- and the five AF3 models.

This is the most robust residue-level comparison because eigenvector signs are arbitrary.



    
![png](acp_fabz_chain_residue_profiles_summary_results_files/acp_fabz_chain_residue_profiles_summary_results_18_0.png)
    


## 9. ACP residue heatmap across oligomer size


    
![png](acp_fabz_chain_residue_profiles_summary_results_files/acp_fabz_chain_residue_profiles_summary_results_20_0.png)
    


## 10. ACP H2 enrichment summary


<div>
<style scoped>
    .dataframe tbody tr th:only-of-type {
        vertical-align: middle;
    }

    .dataframe tbody tr th {
        vertical-align: top;
    }

    .dataframe thead th {
        text-align: right;
    }
</style>
<table border="1" class="dataframe">
  <thead>
    <tr style="text-align: right;">
      <th></th>
      <th>oligomer_size</th>
      <th>mean_h2_fraction</th>
      <th>sd_h2_fraction</th>
      <th>mean_h2_score</th>
      <th>mean_non_h2_score</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>1</td>
      <td>0.214314</td>
      <td>0.000903</td>
      <td>0.146303</td>
      <td>0.536360</td>
    </tr>
    <tr>
      <th>1</th>
      <td>2</td>
      <td>0.216151</td>
      <td>0.000282</td>
      <td>0.365831</td>
      <td>1.326648</td>
    </tr>
    <tr>
      <th>2</th>
      <td>3</td>
      <td>0.216952</td>
      <td>0.000291</td>
      <td>0.577865</td>
      <td>2.085690</td>
    </tr>
    <tr>
      <th>3</th>
      <td>4</td>
      <td>0.217369</td>
      <td>0.000257</td>
      <td>0.804237</td>
      <td>2.895638</td>
    </tr>
    <tr>
      <th>4</th>
      <td>5</td>
      <td>0.217848</td>
      <td>0.000199</td>
      <td>1.040035</td>
      <td>3.734088</td>
    </tr>
    <tr>
      <th>5</th>
      <td>6</td>
      <td>0.217571</td>
      <td>0.000229</td>
      <td>1.278103</td>
      <td>4.596306</td>
    </tr>
  </tbody>
</table>
</div>



    
![png](acp_fabz_chain_residue_profiles_summary_results_files/acp_fabz_chain_residue_profiles_summary_results_22_1.png)
    



    
![png](acp_fabz_chain_residue_profiles_summary_results_files/acp_fabz_chain_residue_profiles_summary_results_22_2.png)
    


## 11. Optional export tables for manuscript use

    Wrote summary outputs to: results/acp_fabz_oligomer_profiles_summary



## Interpretation notes

- If the low-subspace participation is concentrated mainly on ACP chains,
  that supports the idea that the extra low modes are associated with ACP copies.
- If the ACP residue heatmap and ACP mean profiles show persistent signal in the
  H2 region, that supports your hypothesis that **ACP H2 acts as an anchor**
  against the FabZ core.
- FabZ residue profiles can identify which FabZ regions systematically couple
  to those ACP-centered low modes.
- Because the signs of spectral modes are arbitrary, cross-model summary is best
  done with squared amplitudes/participation rather than signed profiles.

