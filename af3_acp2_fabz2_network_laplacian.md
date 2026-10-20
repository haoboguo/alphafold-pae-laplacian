# ACP₂–FabZ₂ AF3 network and Graph-Laplacian workflow

This notebook applies the same analysis framework used for the ACP₆–FabZ₆ complex to the uploaded **2 ACP + 2 FabZ** AlphaFold 3 prediction.

For this AF3 job:

- ACP chains: **A, B** (78 residues each)
- FabZ chains: **C, D** (151 residues each)
- five AF3 models are analyzed

The notebook includes:

1. AF3 expected contact count (ECC)
2. geometric contact count (GCC; minimum heavy-atom distance < 3.5 Å)
3. interface area (IA)
4. whole-chain and contact-restricted PAE-derived edge weights
5. residue interaction networks (RINs)
6. full/interchain/bipartite/intrachain/circular RIN plots
7. cross-model edge recurrence
8. PAE-derived Graph Laplacian
9. eigenvalues and \(v_2\)–\(v_7\) residue-level modes
10. chain participation and low-spectral-subspace analysis
11. signed-B-factor PDBs for \(v_2\)–\(v_7\)
12. residue-level visualization-only pseudo-morphs for \(v_2\)–\(v_7\)
13. chain-level coarse-grained PAE graph, signed-B-factor PDBs, and rigid-chain pseudo-morphs
14. VMD scripts for **positive = red, negative = blue**

For the 2+2 system, the relevant low-mode cutoff should be determined from the eigenspectrum rather than assumed from the 6+6 system. The notebook therefore exports \(v_2\)–\(v_7\) for comparison, while the low-subspace range used for participation analysis is controlled separately.


    Note: you may need to restart the kernel to use updated packages.


## 1. Settings

    ZIP: data/fold_e_coli_acp_fabz_dimer.zip
    Results: results/acp2_fabz2_network_laplacian
    Chains: ['A', 'B', 'C', 'D']


## 2. Detect AF3 model files

    Detected models: [0, 1, 2, 3, 4]
    0 fold_e_coli_acp_febz_dimer_full_data_0.json | fold_e_coli_acp_febz_dimer_model_0.cif
    1 fold_e_coli_acp_febz_dimer_full_data_1.json | fold_e_coli_acp_febz_dimer_model_1.cif
    2 fold_e_coli_acp_febz_dimer_full_data_2.json | fold_e_coli_acp_febz_dimer_model_2.cif
    3 fold_e_coli_acp_febz_dimer_full_data_3.json | fold_e_coli_acp_febz_dimer_model_3.cif
    4 fold_e_coli_acp_febz_dimer_full_data_4.json | fold_e_coli_acp_febz_dimer_model_4.cif


## 3. Core helper functions

## 4. Chain-pair metrics and full RIN edge lists for all five models

    Processing model 0
    Processing model 1
    Processing model 2
    Processing model 3
    Processing model 4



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
      <th>model</th>
      <th>chain_a</th>
      <th>chain_b</th>
      <th>af3_ecc</th>
      <th>gcc_3p5</th>
      <th>interface_area</th>
      <th>pae_edge_weight_mean</th>
      <th>contact_restricted_pae_mean</th>
      <th>contact_restricted_pae_sum</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>0</td>
      <td>A</td>
      <td>B</td>
      <td>0.18</td>
      <td>0</td>
      <td>-1.818989e-12</td>
      <td>1.980473e-07</td>
      <td>NaN</td>
      <td>0.000000</td>
    </tr>
    <tr>
      <th>1</th>
      <td>0</td>
      <td>A</td>
      <td>C</td>
      <td>16.31</td>
      <td>11</td>
      <td>1.121728e+03</td>
      <td>7.554799e-05</td>
      <td>0.000242</td>
      <td>0.002657</td>
    </tr>
    <tr>
      <th>2</th>
      <td>0</td>
      <td>A</td>
      <td>D</td>
      <td>5.84</td>
      <td>6</td>
      <td>7.467019e+02</td>
      <td>1.726074e-05</td>
      <td>0.000257</td>
      <td>0.001543</td>
    </tr>
    <tr>
      <th>3</th>
      <td>0</td>
      <td>B</td>
      <td>C</td>
      <td>5.44</td>
      <td>5</td>
      <td>7.030733e+02</td>
      <td>1.009264e-05</td>
      <td>0.000130</td>
      <td>0.000649</td>
    </tr>
    <tr>
      <th>4</th>
      <td>0</td>
      <td>B</td>
      <td>D</td>
      <td>15.65</td>
      <td>9</td>
      <td>1.042103e+03</td>
      <td>4.577333e-05</td>
      <td>0.000130</td>
      <td>0.001170</td>
    </tr>
    <tr>
      <th>5</th>
      <td>0</td>
      <td>C</td>
      <td>D</td>
      <td>92.24</td>
      <td>40</td>
      <td>4.331640e+03</td>
      <td>6.816684e-02</td>
      <td>0.274195</td>
      <td>10.967784</td>
    </tr>
    <tr>
      <th>6</th>
      <td>1</td>
      <td>A</td>
      <td>B</td>
      <td>0.18</td>
      <td>0</td>
      <td>1.818989e-12</td>
      <td>1.780679e-07</td>
      <td>NaN</td>
      <td>0.000000</td>
    </tr>
    <tr>
      <th>7</th>
      <td>1</td>
      <td>A</td>
      <td>C</td>
      <td>16.31</td>
      <td>12</td>
      <td>1.030973e+03</td>
      <td>5.544369e-05</td>
      <td>0.000165</td>
      <td>0.001975</td>
    </tr>
    <tr>
      <th>8</th>
      <td>1</td>
      <td>A</td>
      <td>D</td>
      <td>5.84</td>
      <td>7</td>
      <td>7.851674e+02</td>
      <td>1.128657e-05</td>
      <td>0.000162</td>
      <td>0.001135</td>
    </tr>
    <tr>
      <th>9</th>
      <td>1</td>
      <td>B</td>
      <td>C</td>
      <td>5.44</td>
      <td>7</td>
      <td>7.704034e+02</td>
      <td>8.082413e-06</td>
      <td>0.000125</td>
      <td>0.000874</td>
    </tr>
    <tr>
      <th>10</th>
      <td>1</td>
      <td>B</td>
      <td>D</td>
      <td>15.65</td>
      <td>12</td>
      <td>1.050708e+03</td>
      <td>3.046986e-05</td>
      <td>0.000093</td>
      <td>0.001116</td>
    </tr>
    <tr>
      <th>11</th>
      <td>1</td>
      <td>C</td>
      <td>D</td>
      <td>92.24</td>
      <td>44</td>
      <td>4.454613e+03</td>
      <td>4.110420e-02</td>
      <td>0.165572</td>
      <td>7.285176</td>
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
      <th>model</th>
      <th>edge_type</th>
      <th>n_edges</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>0</td>
      <td>interchain</td>
      <td>71</td>
    </tr>
    <tr>
      <th>1</th>
      <td>0</td>
      <td>intrachain_nonlocal</td>
      <td>780</td>
    </tr>
    <tr>
      <th>2</th>
      <td>0</td>
      <td>peptide</td>
      <td>454</td>
    </tr>
    <tr>
      <th>3</th>
      <td>1</td>
      <td>interchain</td>
      <td>82</td>
    </tr>
    <tr>
      <th>4</th>
      <td>1</td>
      <td>intrachain_nonlocal</td>
      <td>786</td>
    </tr>
    <tr>
      <th>5</th>
      <td>1</td>
      <td>peptide</td>
      <td>454</td>
    </tr>
    <tr>
      <th>6</th>
      <td>2</td>
      <td>interchain</td>
      <td>60</td>
    </tr>
    <tr>
      <th>7</th>
      <td>2</td>
      <td>intrachain_nonlocal</td>
      <td>764</td>
    </tr>
    <tr>
      <th>8</th>
      <td>2</td>
      <td>peptide</td>
      <td>454</td>
    </tr>
    <tr>
      <th>9</th>
      <td>3</td>
      <td>interchain</td>
      <td>62</td>
    </tr>
    <tr>
      <th>10</th>
      <td>3</td>
      <td>intrachain_nonlocal</td>
      <td>811</td>
    </tr>
    <tr>
      <th>11</th>
      <td>3</td>
      <td>peptide</td>
      <td>454</td>
    </tr>
    <tr>
      <th>12</th>
      <td>4</td>
      <td>interchain</td>
      <td>78</td>
    </tr>
    <tr>
      <th>13</th>
      <td>4</td>
      <td>intrachain_nonlocal</td>
      <td>809</td>
    </tr>
    <tr>
      <th>14</th>
      <td>4</td>
      <td>peptide</td>
      <td>454</td>
    </tr>
  </tbody>
</table>
</div>


## 5. Four chain-pair descriptors for each model


    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_12_0.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_12_1.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_12_2.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_12_3.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_12_4.png)
    


## 6. RIN graph construction and visualization


    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_14_0.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_14_1.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_14_2.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_14_3.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_14_4.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_14_5.png)
    


## 7. Cross-model recurrence of non-peptide RIN edges


    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_16_0.png)
    


## 8. Residue-level PAE Graph Laplacian for all five models


    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_18_0.png)
    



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
      <th>model</th>
      <th>0</th>
      <th>1</th>
      <th>2</th>
      <th>3</th>
      <th>4</th>
    </tr>
    <tr>
      <th>mode</th>
      <th></th>
      <th></th>
      <th></th>
      <th></th>
      <th></th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>1</th>
      <td>-5.900786e-17</td>
      <td>-2.316802e-16</td>
      <td>-2.090548e-17</td>
      <td>2.651949e-16</td>
      <td>-1.614847e-16</td>
    </tr>
    <tr>
      <th>2</th>
      <td>1.542461e-04</td>
      <td>1.073963e-04</td>
      <td>1.692164e-04</td>
      <td>1.507495e-04</td>
      <td>1.243071e-04</td>
    </tr>
    <tr>
      <th>3</th>
      <td>2.863791e-04</td>
      <td>2.085935e-04</td>
      <td>3.547124e-04</td>
      <td>3.010938e-04</td>
      <td>2.361659e-04</td>
    </tr>
    <tr>
      <th>4</th>
      <td>5.003426e-02</td>
      <td>5.086386e-02</td>
      <td>5.173850e-02</td>
      <td>7.433984e-02</td>
      <td>6.071386e-02</td>
    </tr>
    <tr>
      <th>5</th>
      <td>5.120398e-02</td>
      <td>5.170103e-02</td>
      <td>5.209642e-02</td>
      <td>7.584731e-02</td>
      <td>6.119479e-02</td>
    </tr>
    <tr>
      <th>6</th>
      <td>2.463761e-01</td>
      <td>1.652748e-01</td>
      <td>1.978920e-01</td>
      <td>2.265474e-01</td>
      <td>2.174520e-01</td>
    </tr>
    <tr>
      <th>7</th>
      <td>2.908894e-01</td>
      <td>2.726389e-01</td>
      <td>3.036631e-01</td>
      <td>3.293523e-01</td>
      <td>3.034360e-01</td>
    </tr>
    <tr>
      <th>8</th>
      <td>3.011254e-01</td>
      <td>2.796317e-01</td>
      <td>3.103279e-01</td>
      <td>3.375647e-01</td>
      <td>3.123093e-01</td>
    </tr>
  </tbody>
</table>
</div>



### Interpretation note

For this 2+2 prediction, inspect the spectral gap before choosing the low subspace.  
The notebook defaults to \(v_2\)–\(v_3\) for the participation summary, but still exports \(v_2\)–\(v_7\) so that the 2+2 and 6+6 systems can be compared directly.


## 9. \(v_2\)–\(v_7\) profiles and chain participation


    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_21_0.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_21_1.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_21_2.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_21_3.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_21_4.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_21_5.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_21_6.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_21_7.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_21_8.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_21_9.png)
    



    
![png](af3_acp2_fabz2_network_laplacian_files/af3_acp2_fabz2_network_laplacian_21_10.png)
    


## 10. PDB B-factors and residue-level pseudo-morphs for \(v_2\)–\(v_7\)

    Saved residue-level B-factor PDBs and morphs for all models, v2-v7.


## 11. Chain-level coarse-grained PAE Graph Laplacian

    model 0 chain-level eigenvalues: [4.66293670e-15 9.98321840e-01 1.00233202e+00 1.99934614e+00]
    model 1 chain-level eigenvalues: [4.44089210e-15 9.97737060e-01 1.00302868e+00 1.99923426e+00]
    model 2 chain-level eigenvalues: [4.88498131e-15 9.98874255e-01 1.00205192e+00 1.99907383e+00]
    model 3 chain-level eigenvalues: [5.10702591e-15 9.98992636e-01 1.00166203e+00 1.99934533e+00]
    model 4 chain-level eigenvalues: [4.88498131e-15 9.97852804e-01 1.00277836e+00 1.99936884e+00]


## 12. Optional spectral clustering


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
      <th>chain</th>
      <th>cluster</th>
      <th>n_residues</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>A</td>
      <td>0</td>
      <td>2</td>
    </tr>
    <tr>
      <th>1</th>
      <td>A</td>
      <td>2</td>
      <td>76</td>
    </tr>
    <tr>
      <th>2</th>
      <td>B</td>
      <td>0</td>
      <td>2</td>
    </tr>
    <tr>
      <th>3</th>
      <td>B</td>
      <td>1</td>
      <td>76</td>
    </tr>
    <tr>
      <th>4</th>
      <td>C</td>
      <td>0</td>
      <td>151</td>
    </tr>
    <tr>
      <th>5</th>
      <td>D</td>
      <td>0</td>
      <td>151</td>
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
      <th>chain</th>
      <th>cluster</th>
      <th>n_residues</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>A</td>
      <td>0</td>
      <td>2</td>
    </tr>
    <tr>
      <th>1</th>
      <td>A</td>
      <td>2</td>
      <td>76</td>
    </tr>
    <tr>
      <th>2</th>
      <td>B</td>
      <td>0</td>
      <td>2</td>
    </tr>
    <tr>
      <th>3</th>
      <td>B</td>
      <td>1</td>
      <td>76</td>
    </tr>
    <tr>
      <th>4</th>
      <td>C</td>
      <td>0</td>
      <td>151</td>
    </tr>
    <tr>
      <th>5</th>
      <td>D</td>
      <td>0</td>
      <td>151</td>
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
      <th>chain</th>
      <th>cluster</th>
      <th>n_residues</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>A</td>
      <td>0</td>
      <td>2</td>
    </tr>
    <tr>
      <th>1</th>
      <td>A</td>
      <td>2</td>
      <td>76</td>
    </tr>
    <tr>
      <th>2</th>
      <td>B</td>
      <td>0</td>
      <td>2</td>
    </tr>
    <tr>
      <th>3</th>
      <td>B</td>
      <td>1</td>
      <td>76</td>
    </tr>
    <tr>
      <th>4</th>
      <td>C</td>
      <td>0</td>
      <td>151</td>
    </tr>
    <tr>
      <th>5</th>
      <td>D</td>
      <td>0</td>
      <td>151</td>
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
      <th>chain</th>
      <th>cluster</th>
      <th>n_residues</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>A</td>
      <td>0</td>
      <td>2</td>
    </tr>
    <tr>
      <th>1</th>
      <td>A</td>
      <td>2</td>
      <td>76</td>
    </tr>
    <tr>
      <th>2</th>
      <td>B</td>
      <td>0</td>
      <td>2</td>
    </tr>
    <tr>
      <th>3</th>
      <td>B</td>
      <td>1</td>
      <td>76</td>
    </tr>
    <tr>
      <th>4</th>
      <td>C</td>
      <td>0</td>
      <td>151</td>
    </tr>
    <tr>
      <th>5</th>
      <td>D</td>
      <td>0</td>
      <td>151</td>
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
      <th>chain</th>
      <th>cluster</th>
      <th>n_residues</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>A</td>
      <td>0</td>
      <td>2</td>
    </tr>
    <tr>
      <th>1</th>
      <td>A</td>
      <td>2</td>
      <td>76</td>
    </tr>
    <tr>
      <th>2</th>
      <td>B</td>
      <td>0</td>
      <td>2</td>
    </tr>
    <tr>
      <th>3</th>
      <td>B</td>
      <td>1</td>
      <td>76</td>
    </tr>
    <tr>
      <th>4</th>
      <td>C</td>
      <td>0</td>
      <td>151</td>
    </tr>
    <tr>
      <th>5</th>
      <td>D</td>
      <td>0</td>
      <td>151</td>
    </tr>
  </tbody>
</table>
</div>



## 13. VMD sign coloring

For any generated `*_signed_bfactor.pdb`, the notebook writes a matching Tcl script.

Example:

```tcl
source results/acp2_fabz2_network_laplacian/model_3_v2_sign_red_blue.tcl
```

The script creates two cartoon representations:

- `beta >= 0` → **red**
- `beta < 0` → **blue**

This avoids distortions from a continuous B-factor color scale.

Remember that eigenvector sign is arbitrary: \(v_k\) and \(-v_k\) are equivalent. The meaningful feature is the partition into opposite signs and the relative magnitude/participation, not which side is called positive.



## 14. Interpretation cautions

- PAE-derived edge weights are graph weights, not binding energies.
- Graph-Laplacian eigenvectors are scalar spectral coordinates, not Cartesian normal modes.
- The residue- and chain-level morphs are visualization-only pseudo-motions.
- AF3 models are prediction samples, not MD frames and not a Boltzmann ensemble.
- Cross-model contact recurrence should not be called temporal persistence.
- For the 2+2 system, identify the low spectral subspace from the eigenspectrum rather than assuming the \(v_2\)–\(v_7\) cutoff found in the 6+6 system.

