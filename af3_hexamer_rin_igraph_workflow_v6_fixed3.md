# ACP–FabZ 6:6 analysis notebook: AF3 ECC, GCC, IA, PAE affinity, and residue interaction networks (RINs)

This notebook extends the previous AF3 hexamer workflow and adds:

## Chain-pair metrics across all 5 AF3 models

1. **AF3 ECC** — expected contact count from AF3 `contact_probs`
   \[
   ECC_{\alpha\beta}=\sum_{i\in\alpha,j\in\beta} P^{contact}_{ij}
   \]

2. **GCC (3.5 Å)** — geometric contact count from the minimum heavy-atom distance between residue pairs
   \[
   GCC_{\alpha\beta}=\sum_{i\in\alpha,j\in\beta} C^{3.5\AA}_{ij}
   \]

3. **IA** — interface area from SASA difference
   \[
   IA_{\alpha\beta}=SASA_\alpha+SASA_\beta-SASA_{\alpha\beta}
   \]

4. **Whole-chain PAE affinity**
   \[
   W_{ij}=\exp\left[-\frac{(PAE^{sym}_{ij})^2}{2\sigma^2}\right]
   \]
   averaged over all residue pairs in a chain pair.

5. **Contact-restricted PAE affinity**
   - **mean** over only the GCC-defined contact residue pairs
   - **sum** over only the GCC-defined contact residue pairs

## New RIN outputs

Using the **GCC (3.5 Å)** contact definition, the notebook also:

- prints/saves the interacting residue pairs
- saves a residue-level **edge list**
- builds **igraph** RIN visualizations with:
  - **ACP and FabZ nodes shown in different colors**
  - a **full inter-chain network**
  - a **bipartite ACP–FabZ network**


    Note: you may need to restart the kernel to use updated packages.


## 1. Settings

    ZIP: data/fold_e_coli_acp_febz_hexamer.zip
    Results: results/acp_fabz_hexamer_rin_workflow
    Selected model: 3


## 2. Detect AF3 files in the ZIP

    Detected model IDs: [0, 1, 2, 3, 4]
    0 fold_e_coli_acp_febz_hexamer_full_data_0.json | fold_e_coli_acp_febz_hexamer_model_0.cif
    1 fold_e_coli_acp_febz_hexamer_full_data_1.json | fold_e_coli_acp_febz_hexamer_model_1.cif
    2 fold_e_coli_acp_febz_hexamer_full_data_2.json | fold_e_coli_acp_febz_hexamer_model_2.cif
    3 fold_e_coli_acp_febz_hexamer_full_data_3.json | fold_e_coli_acp_febz_hexamer_model_3.cif
    4 fold_e_coli_acp_febz_hexamer_full_data_4.json | fold_e_coli_acp_febz_hexamer_model_4.cif


## 3. Helper functions

## 4. Compute chain-pair metrics and residue-level GCC edge lists for all AF3 models

    Loading cached model 0
    Loading cached model 1
    Loading cached model 2
    Loading cached model 3
    Loading cached model 4
    Edge type counts:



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
      <td>305</td>
    </tr>
    <tr>
      <th>1</th>
      <td>0</td>
      <td>intrachain_nonlocal</td>
      <td>2431</td>
    </tr>
    <tr>
      <th>2</th>
      <td>0</td>
      <td>peptide</td>
      <td>1362</td>
    </tr>
    <tr>
      <th>3</th>
      <td>1</td>
      <td>interchain</td>
      <td>263</td>
    </tr>
    <tr>
      <th>4</th>
      <td>1</td>
      <td>intrachain_nonlocal</td>
      <td>2432</td>
    </tr>
    <tr>
      <th>5</th>
      <td>1</td>
      <td>peptide</td>
      <td>1362</td>
    </tr>
    <tr>
      <th>6</th>
      <td>2</td>
      <td>interchain</td>
      <td>277</td>
    </tr>
    <tr>
      <th>7</th>
      <td>2</td>
      <td>intrachain_nonlocal</td>
      <td>2344</td>
    </tr>
    <tr>
      <th>8</th>
      <td>2</td>
      <td>peptide</td>
      <td>1362</td>
    </tr>
    <tr>
      <th>9</th>
      <td>3</td>
      <td>interchain</td>
      <td>275</td>
    </tr>
    <tr>
      <th>10</th>
      <td>3</td>
      <td>intrachain_nonlocal</td>
      <td>2366</td>
    </tr>
    <tr>
      <th>11</th>
      <td>3</td>
      <td>peptide</td>
      <td>1362</td>
    </tr>
    <tr>
      <th>12</th>
      <td>4</td>
      <td>interchain</td>
      <td>286</td>
    </tr>
    <tr>
      <th>13</th>
      <td>4</td>
      <td>intrachain_nonlocal</td>
      <td>2418</td>
    </tr>
    <tr>
      <th>14</th>
      <td>4</td>
      <td>peptide</td>
      <td>1362</td>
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
      <th>chain_a</th>
      <th>chain_b</th>
      <th>af3_ecc</th>
      <th>gcc_3p5</th>
      <th>interface_area</th>
      <th>pae_affinity_mean</th>
      <th>pae_contact_affinity_mean</th>
      <th>pae_contact_affinity_sum</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>0</td>
      <td>A</td>
      <td>B</td>
      <td>0.3</td>
      <td>0</td>
      <td>2.187177e+01</td>
      <td>1.471482e-05</td>
      <td>NaN</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>1</th>
      <td>0</td>
      <td>A</td>
      <td>C</td>
      <td>0.0</td>
      <td>0</td>
      <td>0.000000e+00</td>
      <td>1.425410e-06</td>
      <td>NaN</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>2</th>
      <td>0</td>
      <td>A</td>
      <td>D</td>
      <td>0.0</td>
      <td>0</td>
      <td>0.000000e+00</td>
      <td>8.704925e-07</td>
      <td>NaN</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>3</th>
      <td>0</td>
      <td>A</td>
      <td>E</td>
      <td>0.0</td>
      <td>0</td>
      <td>0.000000e+00</td>
      <td>8.221644e-07</td>
      <td>NaN</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>4</th>
      <td>0</td>
      <td>A</td>
      <td>F</td>
      <td>0.0</td>
      <td>0</td>
      <td>1.818989e-12</td>
      <td>8.371572e-07</td>
      <td>NaN</td>
      <td>0.0</td>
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
      <th>chain_a</th>
      <th>chain_b</th>
      <th>resid_a_local_index</th>
      <th>resid_a_number</th>
      <th>resid_a_name</th>
      <th>resid_a_label</th>
      <th>group_a</th>
      <th>resid_b_local_index</th>
      <th>resid_b_number</th>
      <th>resid_b_name</th>
      <th>resid_b_label</th>
      <th>group_b</th>
      <th>min_distance_A</th>
      <th>edge_type</th>
      <th>sequential</th>
      <th>model</th>
      <th>af3_contact_prob</th>
      <th>pae_affinity</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>A</td>
      <td>A</td>
      <td>0</td>
      <td>1</td>
      <td>MET</td>
      <td>A:MET1</td>
      <td>ACP</td>
      <td>1</td>
      <td>2</td>
      <td>SER</td>
      <td>A:SER2</td>
      <td>ACP</td>
      <td>1.313598</td>
      <td>peptide</td>
      <td>True</td>
      <td>0</td>
      <td>1.00</td>
      <td>0.873541</td>
    </tr>
    <tr>
      <th>1</th>
      <td>A</td>
      <td>A</td>
      <td>0</td>
      <td>1</td>
      <td>MET</td>
      <td>A:MET1</td>
      <td>ACP</td>
      <td>2</td>
      <td>3</td>
      <td>THR</td>
      <td>A:THR3</td>
      <td>ACP</td>
      <td>3.386047</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>0</td>
      <td>0.67</td>
      <td>0.672973</td>
    </tr>
    <tr>
      <th>2</th>
      <td>A</td>
      <td>A</td>
      <td>1</td>
      <td>2</td>
      <td>SER</td>
      <td>A:SER2</td>
      <td>ACP</td>
      <td>2</td>
      <td>3</td>
      <td>THR</td>
      <td>A:THR3</td>
      <td>ACP</td>
      <td>1.312843</td>
      <td>peptide</td>
      <td>True</td>
      <td>0</td>
      <td>1.00</td>
      <td>0.899605</td>
    </tr>
    <tr>
      <th>3</th>
      <td>A</td>
      <td>A</td>
      <td>1</td>
      <td>2</td>
      <td>SER</td>
      <td>A:SER2</td>
      <td>ACP</td>
      <td>5</td>
      <td>6</td>
      <td>GLU</td>
      <td>A:GLU6</td>
      <td>ACP</td>
      <td>3.018211</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>0</td>
      <td>0.90</td>
      <td>0.606531</td>
    </tr>
    <tr>
      <th>4</th>
      <td>A</td>
      <td>A</td>
      <td>1</td>
      <td>2</td>
      <td>SER</td>
      <td>A:SER2</td>
      <td>ACP</td>
      <td>6</td>
      <td>7</td>
      <td>ARG</td>
      <td>A:ARG7</td>
      <td>ACP</td>
      <td>3.258778</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>0</td>
      <td>0.83</td>
      <td>0.612596</td>
    </tr>
  </tbody>
</table>
</div>


## 5. Print/save the interacting residue pairs that define the GCC-based RIN

    Number of GCC residue-level edges in model 3: 4003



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
      <th>chain_a</th>
      <th>resid_a_name</th>
      <th>resid_a_number</th>
      <th>chain_b</th>
      <th>resid_b_name</th>
      <th>resid_b_number</th>
      <th>min_distance_A</th>
      <th>af3_contact_prob</th>
      <th>pae_affinity</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>12138</th>
      <td>A</td>
      <td>MET</td>
      <td>1</td>
      <td>A</td>
      <td>SER</td>
      <td>2</td>
      <td>1.314274</td>
      <td>1.00</td>
      <td>0.859633</td>
    </tr>
    <tr>
      <th>12139</th>
      <td>A</td>
      <td>MET</td>
      <td>1</td>
      <td>A</td>
      <td>THR</td>
      <td>3</td>
      <td>3.428694</td>
      <td>0.67</td>
      <td>0.660968</td>
    </tr>
    <tr>
      <th>12140</th>
      <td>A</td>
      <td>SER</td>
      <td>2</td>
      <td>A</td>
      <td>THR</td>
      <td>3</td>
      <td>1.317117</td>
      <td>1.00</td>
      <td>0.891188</td>
    </tr>
    <tr>
      <th>12141</th>
      <td>A</td>
      <td>SER</td>
      <td>2</td>
      <td>A</td>
      <td>GLU</td>
      <td>6</td>
      <td>3.127590</td>
      <td>0.90</td>
      <td>0.564142</td>
    </tr>
    <tr>
      <th>12142</th>
      <td>A</td>
      <td>SER</td>
      <td>2</td>
      <td>A</td>
      <td>ARG</td>
      <td>7</td>
      <td>3.144876</td>
      <td>0.83</td>
      <td>0.570182</td>
    </tr>
    <tr>
      <th>...</th>
      <td>...</td>
      <td>...</td>
      <td>...</td>
      <td>...</td>
      <td>...</td>
      <td>...</td>
      <td>...</td>
      <td>...</td>
      <td>...</td>
    </tr>
    <tr>
      <th>12233</th>
      <td>A</td>
      <td>PHE</td>
      <td>29</td>
      <td>A</td>
      <td>VAL</td>
      <td>30</td>
      <td>1.332012</td>
      <td>1.00</td>
      <td>0.980199</td>
    </tr>
    <tr>
      <th>12234</th>
      <td>A</td>
      <td>PHE</td>
      <td>29</td>
      <td>A</td>
      <td>LEU</td>
      <td>33</td>
      <td>3.385474</td>
      <td>0.99</td>
      <td>0.958822</td>
    </tr>
    <tr>
      <th>12235</th>
      <td>A</td>
      <td>PHE</td>
      <td>29</td>
      <td>A</td>
      <td>GLY</td>
      <td>34</td>
      <td>3.163553</td>
      <td>0.97</td>
      <td>0.940588</td>
    </tr>
    <tr>
      <th>12236</th>
      <td>A</td>
      <td>PHE</td>
      <td>29</td>
      <td>A</td>
      <td>ALA</td>
      <td>35</td>
      <td>2.792529</td>
      <td>0.99</td>
      <td>0.940588</td>
    </tr>
    <tr>
      <th>12237</th>
      <td>A</td>
      <td>PHE</td>
      <td>29</td>
      <td>A</td>
      <td>ILE</td>
      <td>63</td>
      <td>3.119802</td>
      <td>0.14</td>
      <td>0.933840</td>
    </tr>
  </tbody>
</table>
<p>100 rows × 9 columns</p>
</div>


    A:MET1 -- A:SER2 (dmin=1.31 Å, AF3 Pcontact=1.000, W=0.860)
    A:MET1 -- A:THR3 (dmin=3.43 Å, AF3 Pcontact=0.670, W=0.661)
    A:SER2 -- A:THR3 (dmin=1.32 Å, AF3 Pcontact=1.000, W=0.891)
    A:SER2 -- A:GLU6 (dmin=3.13 Å, AF3 Pcontact=0.900, W=0.564)
    A:SER2 -- A:ARG7 (dmin=3.14 Å, AF3 Pcontact=0.830, W=0.570)
    A:THR3 -- A:ILE4 (dmin=1.34 Å, AF3 Pcontact=1.000, W=0.950)
    A:THR3 -- A:GLU5 (dmin=3.16 Å, AF3 Pcontact=0.940, W=0.810)
    A:THR3 -- A:GLU6 (dmin=2.66 Å, AF3 Pcontact=0.960, W=0.860)
    A:THR3 -- A:ARG7 (dmin=2.91 Å, AF3 Pcontact=0.980, W=0.864)
    A:ILE4 -- A:GLU5 (dmin=1.34 Å, AF3 Pcontact=1.000, W=0.978)
    A:ILE4 -- A:GLU6 (dmin=3.37 Å, AF3 Pcontact=0.980, W=0.964)
    A:ILE4 -- A:ARG7 (dmin=3.25 Å, AF3 Pcontact=1.000, W=0.964)
    A:ILE4 -- A:VAL8 (dmin=2.85 Å, AF3 Pcontact=0.990, W=0.964)
    A:ILE4 -- A:ASN74 (dmin=3.31 Å, AF3 Pcontact=0.980, W=0.916)
    A:ILE4 -- A:GLN77 (dmin=2.95 Å, AF3 Pcontact=0.550, W=0.435)
    A:GLU5 -- A:GLU6 (dmin=1.33 Å, AF3 Pcontact=1.000, W=0.982)
    A:GLU5 -- A:ARG7 (dmin=3.39 Å, AF3 Pcontact=0.990, W=0.972)
    A:GLU5 -- A:LYS9 (dmin=2.97 Å, AF3 Pcontact=0.990, W=0.967)
    A:GLU5 -- A:ASN25 (dmin=2.86 Å, AF3 Pcontact=0.430, W=0.904)
    A:GLU6 -- A:ARG7 (dmin=1.34 Å, AF3 Pcontact=1.000, W=0.984)
    A:GLU6 -- A:VAL8 (dmin=3.45 Å, AF3 Pcontact=0.990, W=0.974)
    A:GLU6 -- A:LYS10 (dmin=2.93 Å, AF3 Pcontact=0.990, W=0.967)
    A:ARG7 -- A:VAL8 (dmin=1.33 Å, AF3 Pcontact=1.000, W=0.986)
    A:ARG7 -- A:LYS9 (dmin=3.38 Å, AF3 Pcontact=0.990, W=0.974)
    A:ARG7 -- A:LYS10 (dmin=3.26 Å, AF3 Pcontact=1.000, W=0.972)
    A:ARG7 -- A:ILE11 (dmin=3.05 Å, AF3 Pcontact=1.000, W=0.974)
    A:ARG7 -- A:GLU50 (dmin=2.63 Å, AF3 Pcontact=0.980, W=0.944)
    A:ARG7 -- A:PHE51 (dmin=3.44 Å, AF3 Pcontact=0.640, W=0.944)
    A:VAL8 -- A:LYS9 (dmin=1.33 Å, AF3 Pcontact=1.000, W=0.987)
    A:VAL8 -- A:LYS10 (dmin=3.30 Å, AF3 Pcontact=1.000, W=0.976)
    A:VAL8 -- A:ILE11 (dmin=3.29 Å, AF3 Pcontact=1.000, W=0.976)
    A:VAL8 -- A:ILE12 (dmin=2.95 Å, AF3 Pcontact=1.000, W=0.978)
    A:LYS9 -- A:LYS10 (dmin=1.34 Å, AF3 Pcontact=1.000, W=0.986)
    A:LYS9 -- A:ILE11 (dmin=3.43 Å, AF3 Pcontact=0.990, W=0.976)
    A:LYS9 -- A:GLY13 (dmin=3.01 Å, AF3 Pcontact=0.990, W=0.974)
    A:LYS9 -- A:GLN20 (dmin=2.92 Å, AF3 Pcontact=0.950, W=0.930)
    A:LYS9 -- A:VAL23 (dmin=3.47 Å, AF3 Pcontact=0.990, W=0.953)
    A:LYS9 -- A:ASN25 (dmin=2.50 Å, AF3 Pcontact=0.100, W=0.934)
    A:LYS10 -- A:ILE11 (dmin=1.34 Å, AF3 Pcontact=1.000, W=0.986)
    A:LYS10 -- A:ILE12 (dmin=3.35 Å, AF3 Pcontact=1.000, W=0.978)


## 6. Heatmaps for each model


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_14_0.png)
    


    Saved: results/acp_fabz_hexamer_rin_workflow/model_0_five_heatmaps.png



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_14_2.png)
    


    Saved: results/acp_fabz_hexamer_rin_workflow/model_1_five_heatmaps.png



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_14_4.png)
    


    Saved: results/acp_fabz_hexamer_rin_workflow/model_2_five_heatmaps.png



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_14_6.png)
    


    Saved: results/acp_fabz_hexamer_rin_workflow/model_3_five_heatmaps.png



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_14_8.png)
    


    Saved: results/acp_fabz_hexamer_rin_workflow/model_4_five_heatmaps.png


## 7. Five-model mean summary


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_16_0.png)
    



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
      <th>chain_a</th>
      <th>chain_b</th>
      <th>af3_ecc_mean</th>
      <th>gcc_3p5_mean</th>
      <th>interface_area_mean</th>
      <th>pae_affinity_mean_mean</th>
      <th>pae_contact_affinity_mean_mean</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>A</td>
      <td>B</td>
      <td>0.3</td>
      <td>0.0</td>
      <td>4.374354e+00</td>
      <td>1.429984e-05</td>
      <td>NaN</td>
    </tr>
    <tr>
      <th>1</th>
      <td>A</td>
      <td>C</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>-3.637979e-13</td>
      <td>1.256440e-06</td>
      <td>NaN</td>
    </tr>
    <tr>
      <th>2</th>
      <td>A</td>
      <td>D</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>3.637979e-13</td>
      <td>7.940832e-07</td>
      <td>NaN</td>
    </tr>
    <tr>
      <th>3</th>
      <td>A</td>
      <td>E</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>-3.637979e-13</td>
      <td>6.810105e-07</td>
      <td>NaN</td>
    </tr>
    <tr>
      <th>4</th>
      <td>A</td>
      <td>F</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>7.275958e-13</td>
      <td>7.161114e-07</td>
      <td>NaN</td>
    </tr>
  </tbody>
</table>
</div>


## 8. Correlation analysis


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
      <th>pearson_ECC_GCC</th>
      <th>pearson_ECC_IA</th>
      <th>pearson_GCC_IA</th>
      <th>pearson_PAEwhole_IA</th>
      <th>pearson_PAEcontact_IA</th>
      <th>spearman_ECC_GCC</th>
      <th>spearman_ECC_IA</th>
      <th>spearman_GCC_IA</th>
      <th>spearman_PAEwhole_IA</th>
      <th>spearman_PAEcontact_IA</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>0</td>
      <td>0.985598</td>
      <td>0.979653</td>
      <td>0.997871</td>
      <td>0.708454</td>
      <td>0.326652</td>
      <td>0.862555</td>
      <td>0.806593</td>
      <td>0.882585</td>
      <td>0.675015</td>
      <td>0.053490</td>
    </tr>
    <tr>
      <th>1</th>
      <td>1</td>
      <td>0.968786</td>
      <td>0.977308</td>
      <td>0.990986</td>
      <td>0.706872</td>
      <td>0.363594</td>
      <td>0.861911</td>
      <td>0.762123</td>
      <td>0.907948</td>
      <td>0.668588</td>
      <td>0.104805</td>
    </tr>
    <tr>
      <th>2</th>
      <td>2</td>
      <td>0.987701</td>
      <td>0.970910</td>
      <td>0.988832</td>
      <td>0.696505</td>
      <td>0.290781</td>
      <td>0.862397</td>
      <td>0.791310</td>
      <td>0.892397</td>
      <td>0.754271</td>
      <td>0.040009</td>
    </tr>
    <tr>
      <th>3</th>
      <td>3</td>
      <td>0.962232</td>
      <td>0.965162</td>
      <td>0.980603</td>
      <td>0.701158</td>
      <td>0.350100</td>
      <td>0.858688</td>
      <td>0.766734</td>
      <td>0.912585</td>
      <td>0.665398</td>
      <td>-0.012179</td>
    </tr>
    <tr>
      <th>4</th>
      <td>4</td>
      <td>0.981114</td>
      <td>0.974115</td>
      <td>0.993166</td>
      <td>0.726099</td>
      <td>0.333067</td>
      <td>0.862337</td>
      <td>0.736124</td>
      <td>0.904194</td>
      <td>0.651066</td>
      <td>0.007828</td>
    </tr>
  </tbody>
</table>
</div>


## 9. Focus on the D/E ↔ K/L block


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
      <th>pae_affinity_mean</th>
      <th>pae_contact_affinity_mean</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>36</th>
      <td>0</td>
      <td>D</td>
      <td>K</td>
      <td>15.67</td>
      <td>11</td>
      <td>1013.715508</td>
      <td>0.000734</td>
      <td>0.003401</td>
    </tr>
    <tr>
      <th>37</th>
      <td>0</td>
      <td>D</td>
      <td>L</td>
      <td>5.14</td>
      <td>3</td>
      <td>305.550950</td>
      <td>0.000421</td>
      <td>0.002426</td>
    </tr>
    <tr>
      <th>43</th>
      <td>0</td>
      <td>E</td>
      <td>K</td>
      <td>4.63</td>
      <td>3</td>
      <td>330.941741</td>
      <td>0.000331</td>
      <td>0.001718</td>
    </tr>
    <tr>
      <th>44</th>
      <td>0</td>
      <td>E</td>
      <td>L</td>
      <td>14.95</td>
      <td>13</td>
      <td>1043.412594</td>
      <td>0.000556</td>
      <td>0.002431</td>
    </tr>
    <tr>
      <th>102</th>
      <td>1</td>
      <td>D</td>
      <td>K</td>
      <td>15.67</td>
      <td>10</td>
      <td>1049.271174</td>
      <td>0.000703</td>
      <td>0.004411</td>
    </tr>
    <tr>
      <th>103</th>
      <td>1</td>
      <td>D</td>
      <td>L</td>
      <td>5.14</td>
      <td>3</td>
      <td>272.645443</td>
      <td>0.000423</td>
      <td>0.002557</td>
    </tr>
    <tr>
      <th>109</th>
      <td>1</td>
      <td>E</td>
      <td>K</td>
      <td>4.63</td>
      <td>3</td>
      <td>278.458898</td>
      <td>0.000359</td>
      <td>0.001775</td>
    </tr>
    <tr>
      <th>110</th>
      <td>1</td>
      <td>E</td>
      <td>L</td>
      <td>14.95</td>
      <td>11</td>
      <td>1024.630054</td>
      <td>0.000578</td>
      <td>0.003489</td>
    </tr>
    <tr>
      <th>168</th>
      <td>2</td>
      <td>D</td>
      <td>K</td>
      <td>15.67</td>
      <td>7</td>
      <td>1089.823292</td>
      <td>0.000734</td>
      <td>0.003077</td>
    </tr>
    <tr>
      <th>169</th>
      <td>2</td>
      <td>D</td>
      <td>L</td>
      <td>5.14</td>
      <td>3</td>
      <td>315.966837</td>
      <td>0.000439</td>
      <td>0.002418</td>
    </tr>
    <tr>
      <th>175</th>
      <td>2</td>
      <td>E</td>
      <td>K</td>
      <td>4.63</td>
      <td>3</td>
      <td>290.811753</td>
      <td>0.000327</td>
      <td>0.001552</td>
    </tr>
    <tr>
      <th>176</th>
      <td>2</td>
      <td>E</td>
      <td>L</td>
      <td>14.95</td>
      <td>9</td>
      <td>1111.352136</td>
      <td>0.000534</td>
      <td>0.003527</td>
    </tr>
    <tr>
      <th>234</th>
      <td>3</td>
      <td>D</td>
      <td>K</td>
      <td>15.67</td>
      <td>3</td>
      <td>281.990714</td>
      <td>0.000238</td>
      <td>0.001308</td>
    </tr>
    <tr>
      <th>235</th>
      <td>3</td>
      <td>D</td>
      <td>L</td>
      <td>5.14</td>
      <td>10</td>
      <td>1049.263584</td>
      <td>0.000290</td>
      <td>0.001023</td>
    </tr>
    <tr>
      <th>241</th>
      <td>3</td>
      <td>E</td>
      <td>K</td>
      <td>4.63</td>
      <td>8</td>
      <td>1009.872285</td>
      <td>0.000128</td>
      <td>0.000548</td>
    </tr>
    <tr>
      <th>242</th>
      <td>3</td>
      <td>E</td>
      <td>L</td>
      <td>14.95</td>
      <td>2</td>
      <td>275.293014</td>
      <td>0.000104</td>
      <td>0.001041</td>
    </tr>
    <tr>
      <th>300</th>
      <td>4</td>
      <td>D</td>
      <td>K</td>
      <td>15.67</td>
      <td>10</td>
      <td>1059.867490</td>
      <td>0.000425</td>
      <td>0.002856</td>
    </tr>
    <tr>
      <th>301</th>
      <td>4</td>
      <td>D</td>
      <td>L</td>
      <td>5.14</td>
      <td>3</td>
      <td>372.319294</td>
      <td>0.000232</td>
      <td>0.001472</td>
    </tr>
    <tr>
      <th>307</th>
      <td>4</td>
      <td>E</td>
      <td>K</td>
      <td>4.63</td>
      <td>2</td>
      <td>343.788141</td>
      <td>0.000173</td>
      <td>0.001685</td>
    </tr>
    <tr>
      <th>308</th>
      <td>4</td>
      <td>E</td>
      <td>L</td>
      <td>14.95</td>
      <td>10</td>
      <td>1058.247923</td>
      <td>0.000305</td>
      <td>0.002076</td>
    </tr>
  </tbody>
</table>
</div>


## 10. Residue coupling profiles (optional summary plots)


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_22_0.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_22_1.png)
    


## 11. Build and plot GCC-based residue interaction networks (RINs)

    Full RIN: IGRAPH UNW- 1374 4003 -- 
    + attr: chain (v), color (v), group (v), label_short (v), name (v), resname (v), resnum (v), edge_type (e), min_distance_A (e), weight (e)
    Interchain RIN: IGRAPH UNW- 331 275 -- 
    + attr: chain (v), color (v), group (v), label_short (v), name (v), resname (v), resnum (v), edge_type (e), min_distance_A (e), weight (e)
    ACP-FabZ bipartite RIN: IGRAPH UNWT 110 71 -- 
    + attr: chain (v), color (v), group (v), label_short (v), name (v), resname (v), resnum (v), type (v), edge_type (e), min_distance_A (e), weight (e)
    ACP intrachain RIN: IGRAPH UNW- 468 1420 -- 
    + attr: chain (v), color (v), group (v), label_short (v), name (v), resname (v), resnum (v), edge_type (e), min_distance_A (e), weight (e)
    FabZ intrachain RIN: IGRAPH UNW- 906 2308 -- 
    + attr: chain (v), color (v), group (v), label_short (v), name (v), resname (v), resnum (v), edge_type (e), min_distance_A (e), weight (e)


### 11a. Full RIN: intrachain + interchain


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_26_0.png)
    


### 11b. Interchain-only RIN


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_28_0.png)
    


### 11c. Bipartite ACP–FabZ RIN


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_30_0.png)
    


### 11d. ACP intrachain RIN


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_32_0.png)
    


### 11e. FabZ intrachain RIN


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_34_0.png)
    


### 11f. Individual-chain intrachain RINs


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_36_0.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_36_1.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_36_2.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_36_3.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_36_4.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_36_5.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_36_6.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_36_7.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_36_8.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_36_9.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_36_10.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_36_11.png)
    


## 12. Cross-model edge recurrence across the five AF3 predictions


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
      <th>resid_a_label</th>
      <th>resid_b_label</th>
      <th>chain_a</th>
      <th>chain_b</th>
      <th>resid_a_name</th>
      <th>resid_a_number</th>
      <th>resid_b_name</th>
      <th>resid_b_number</th>
      <th>group_a</th>
      <th>group_b</th>
      <th>edge_type</th>
      <th>models_present</th>
      <th>mean_min_distance_A</th>
      <th>mean_af3_contact_prob</th>
      <th>mean_pae_affinity</th>
      <th>cross_model_frequency</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>80</th>
      <td>A:GLU42</td>
      <td>H:ARG100</td>
      <td>A</td>
      <td>H</td>
      <td>GLU</td>
      <td>42</td>
      <td>ARG</td>
      <td>100</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.975995</td>
      <td>0.06</td>
      <td>0.007201</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>87</th>
      <td>A:GLU48</td>
      <td>G:ARG121</td>
      <td>A</td>
      <td>G</td>
      <td>GLU</td>
      <td>48</td>
      <td>ARG</td>
      <td>121</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.455060</td>
      <td>0.04</td>
      <td>0.004126</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>88</th>
      <td>A:GLU48</td>
      <td>G:LYS119</td>
      <td>A</td>
      <td>G</td>
      <td>GLU</td>
      <td>48</td>
      <td>LYS</td>
      <td>119</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.675812</td>
      <td>0.03</td>
      <td>0.003887</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>113</th>
      <td>A:GLU61</td>
      <td>G:ARG122</td>
      <td>A</td>
      <td>G</td>
      <td>GLU</td>
      <td>61</td>
      <td>ARG</td>
      <td>122</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.794354</td>
      <td>0.16</td>
      <td>0.001843</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>142</th>
      <td>A:ILE55</td>
      <td>G:ARG121</td>
      <td>A</td>
      <td>G</td>
      <td>ILE</td>
      <td>55</td>
      <td>ARG</td>
      <td>121</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.666268</td>
      <td>0.02</td>
      <td>0.004079</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>226</th>
      <td>A:SER37</td>
      <td>G:LYS138</td>
      <td>A</td>
      <td>G</td>
      <td>SER</td>
      <td>37</td>
      <td>LYS</td>
      <td>138</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.916510</td>
      <td>0.15</td>
      <td>0.001988</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>321</th>
      <td>B:ASP57</td>
      <td>H:ARG121</td>
      <td>B</td>
      <td>H</td>
      <td>ASP</td>
      <td>57</td>
      <td>ARG</td>
      <td>121</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.721824</td>
      <td>0.39</td>
      <td>0.005715</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>351</th>
      <td>B:GLU42</td>
      <td>G:ARG100</td>
      <td>B</td>
      <td>G</td>
      <td>GLU</td>
      <td>42</td>
      <td>ARG</td>
      <td>100</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>3.046748</td>
      <td>0.07</td>
      <td>0.005927</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>359</th>
      <td>B:GLU48</td>
      <td>H:ARG121</td>
      <td>B</td>
      <td>H</td>
      <td>GLU</td>
      <td>48</td>
      <td>ARG</td>
      <td>121</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.549137</td>
      <td>0.03</td>
      <td>0.003834</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>360</th>
      <td>B:GLU48</td>
      <td>H:LYS119</td>
      <td>B</td>
      <td>H</td>
      <td>GLU</td>
      <td>48</td>
      <td>LYS</td>
      <td>119</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.845881</td>
      <td>0.03</td>
      <td>0.003726</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>385</th>
      <td>B:GLU61</td>
      <td>H:ARG122</td>
      <td>B</td>
      <td>H</td>
      <td>GLU</td>
      <td>61</td>
      <td>ARG</td>
      <td>122</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.774740</td>
      <td>0.14</td>
      <td>0.001461</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>414</th>
      <td>B:ILE55</td>
      <td>H:ARG121</td>
      <td>B</td>
      <td>H</td>
      <td>ILE</td>
      <td>55</td>
      <td>ARG</td>
      <td>121</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.759739</td>
      <td>0.02</td>
      <td>0.003996</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>595</th>
      <td>C:ASP57</td>
      <td>I:ARG121</td>
      <td>C</td>
      <td>I</td>
      <td>ASP</td>
      <td>57</td>
      <td>ARG</td>
      <td>121</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.774646</td>
      <td>0.39</td>
      <td>0.006515</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>625</th>
      <td>C:GLU42</td>
      <td>J:ARG100</td>
      <td>C</td>
      <td>J</td>
      <td>GLU</td>
      <td>42</td>
      <td>ARG</td>
      <td>100</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>3.009188</td>
      <td>0.06</td>
      <td>0.006187</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>632</th>
      <td>C:GLU48</td>
      <td>I:ARG121</td>
      <td>C</td>
      <td>I</td>
      <td>GLU</td>
      <td>48</td>
      <td>ARG</td>
      <td>121</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.500501</td>
      <td>0.03</td>
      <td>0.003701</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>633</th>
      <td>C:GLU48</td>
      <td>I:LYS119</td>
      <td>C</td>
      <td>I</td>
      <td>GLU</td>
      <td>48</td>
      <td>LYS</td>
      <td>119</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.668310</td>
      <td>0.03</td>
      <td>0.003526</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>658</th>
      <td>C:GLU61</td>
      <td>I:ARG122</td>
      <td>C</td>
      <td>I</td>
      <td>GLU</td>
      <td>61</td>
      <td>ARG</td>
      <td>122</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.754383</td>
      <td>0.15</td>
      <td>0.001661</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>687</th>
      <td>C:ILE55</td>
      <td>I:ARG121</td>
      <td>C</td>
      <td>I</td>
      <td>ILE</td>
      <td>55</td>
      <td>ARG</td>
      <td>121</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.649211</td>
      <td>0.02</td>
      <td>0.003648</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1462</th>
      <td>F:GLU42</td>
      <td>I:ARG100</td>
      <td>F</td>
      <td>I</td>
      <td>GLU</td>
      <td>42</td>
      <td>ARG</td>
      <td>100</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.982629</td>
      <td>0.06</td>
      <td>0.004188</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1470</th>
      <td>F:GLU48</td>
      <td>J:ARG121</td>
      <td>F</td>
      <td>J</td>
      <td>GLU</td>
      <td>48</td>
      <td>ARG</td>
      <td>121</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.577042</td>
      <td>0.03</td>
      <td>0.002757</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1471</th>
      <td>F:GLU48</td>
      <td>J:LYS119</td>
      <td>F</td>
      <td>J</td>
      <td>GLU</td>
      <td>48</td>
      <td>LYS</td>
      <td>119</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.608866</td>
      <td>0.03</td>
      <td>0.002834</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1496</th>
      <td>F:GLU61</td>
      <td>J:ARG122</td>
      <td>F</td>
      <td>J</td>
      <td>GLU</td>
      <td>61</td>
      <td>ARG</td>
      <td>122</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.739780</td>
      <td>0.13</td>
      <td>0.001201</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1525</th>
      <td>F:ILE55</td>
      <td>J:ARG121</td>
      <td>F</td>
      <td>J</td>
      <td>ILE</td>
      <td>55</td>
      <td>ARG</td>
      <td>121</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.759815</td>
      <td>0.01</td>
      <td>0.003326</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1612</th>
      <td>F:SER37</td>
      <td>J:LYS138</td>
      <td>F</td>
      <td>J</td>
      <td>SER</td>
      <td>37</td>
      <td>LYS</td>
      <td>138</td>
      <td>ACP</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.938488</td>
      <td>0.14</td>
      <td>0.000959</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1684</th>
      <td>G:ALA94</td>
      <td>H:PHE101</td>
      <td>G</td>
      <td>H</td>
      <td>ALA</td>
      <td>94</td>
      <td>PHE</td>
      <td>101</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.807960</td>
      <td>0.96</td>
      <td>0.892009</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1686</th>
      <td>G:ALA99</td>
      <td>H:GLY95</td>
      <td>G</td>
      <td>H</td>
      <td>ALA</td>
      <td>99</td>
      <td>GLY</td>
      <td>95</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.974081</td>
      <td>0.98</td>
      <td>0.919339</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1687</th>
      <td>G:ALA99</td>
      <td>H:ILE96</td>
      <td>G</td>
      <td>H</td>
      <td>ALA</td>
      <td>99</td>
      <td>ILE</td>
      <td>96</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.904442</td>
      <td>0.98</td>
      <td>0.941872</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1689</th>
      <td>G:ARG100</td>
      <td>H:ALA94</td>
      <td>G</td>
      <td>H</td>
      <td>ARG</td>
      <td>100</td>
      <td>ALA</td>
      <td>94</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>3.453750</td>
      <td>0.94</td>
      <td>0.908514</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1690</th>
      <td>G:ARG100</td>
      <td>H:ASP97</td>
      <td>G</td>
      <td>H</td>
      <td>ARG</td>
      <td>100</td>
      <td>ASP</td>
      <td>97</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.672383</td>
      <td>0.01</td>
      <td>0.909320</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1710</th>
      <td>G:ARG20</td>
      <td>H:GLY53</td>
      <td>G</td>
      <td>H</td>
      <td>ARG</td>
      <td>20</td>
      <td>GLY</td>
      <td>53</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.991325</td>
      <td>0.97</td>
      <td>0.892830</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1714</th>
      <td>G:ARG28</td>
      <td>I:ASP109</td>
      <td>G</td>
      <td>I</td>
      <td>ARG</td>
      <td>28</td>
      <td>ASP</td>
      <td>109</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.801994</td>
      <td>0.00</td>
      <td>0.758049</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1715</th>
      <td>G:ARG28</td>
      <td>I:GLY108</td>
      <td>G</td>
      <td>I</td>
      <td>ARG</td>
      <td>28</td>
      <td>GLY</td>
      <td>108</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>3.430208</td>
      <td>0.82</td>
      <td>0.780407</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1716</th>
      <td>G:ARG28</td>
      <td>I:PRO107</td>
      <td>G</td>
      <td>I</td>
      <td>ARG</td>
      <td>28</td>
      <td>PRO</td>
      <td>107</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>3.226768</td>
      <td>0.87</td>
      <td>0.762557</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1729</th>
      <td>G:ASN43</td>
      <td>I:ASP109</td>
      <td>G</td>
      <td>I</td>
      <td>ASN</td>
      <td>43</td>
      <td>ASP</td>
      <td>109</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.763997</td>
      <td>0.66</td>
      <td>0.782619</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1730</th>
      <td>G:ASN43</td>
      <td>I:GLY108</td>
      <td>G</td>
      <td>I</td>
      <td>ASN</td>
      <td>43</td>
      <td>GLY</td>
      <td>108</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>3.186624</td>
      <td>0.90</td>
      <td>0.818819</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1731</th>
      <td>G:ASN43</td>
      <td>I:SER45</td>
      <td>G</td>
      <td>I</td>
      <td>ASN</td>
      <td>43</td>
      <td>SER</td>
      <td>45</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>3.364291</td>
      <td>0.93</td>
      <td>0.846990</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1732</th>
      <td>G:ASN43</td>
      <td>I:VAL44</td>
      <td>G</td>
      <td>I</td>
      <td>ASN</td>
      <td>43</td>
      <td>VAL</td>
      <td>44</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.953580</td>
      <td>0.91</td>
      <td>0.809471</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1734</th>
      <td>G:ASN47</td>
      <td>I:GLU48</td>
      <td>G</td>
      <td>I</td>
      <td>ASN</td>
      <td>47</td>
      <td>GLU</td>
      <td>48</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.984336</td>
      <td>0.93</td>
      <td>0.849880</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1735</th>
      <td>G:ASN47</td>
      <td>I:PHE21</td>
      <td>G</td>
      <td>I</td>
      <td>ASN</td>
      <td>47</td>
      <td>PHE</td>
      <td>21</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>3.395078</td>
      <td>0.88</td>
      <td>0.785869</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1737</th>
      <td>G:ASN47</td>
      <td>I:PRO22</td>
      <td>G</td>
      <td>I</td>
      <td>ASN</td>
      <td>47</td>
      <td>PRO</td>
      <td>22</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>3.151093</td>
      <td>0.87</td>
      <td>0.787982</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1738</th>
      <td>G:ASN47</td>
      <td>I:PRO49</td>
      <td>G</td>
      <td>I</td>
      <td>ASN</td>
      <td>47</td>
      <td>PRO</td>
      <td>49</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>3.319055</td>
      <td>0.84</td>
      <td>0.795517</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1740</th>
      <td>G:ASP109</td>
      <td>I:ARG28</td>
      <td>G</td>
      <td>I</td>
      <td>ASP</td>
      <td>109</td>
      <td>ARG</td>
      <td>28</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.802478</td>
      <td>0.00</td>
      <td>0.755812</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1741</th>
      <td>G:ASP109</td>
      <td>I:ASN43</td>
      <td>G</td>
      <td>I</td>
      <td>ASP</td>
      <td>109</td>
      <td>ASN</td>
      <td>43</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.759033</td>
      <td>0.66</td>
      <td>0.782619</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1750</th>
      <td>G:ASP27</td>
      <td>I:SER45</td>
      <td>G</td>
      <td>I</td>
      <td>ASP</td>
      <td>27</td>
      <td>SER</td>
      <td>45</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>3.089518</td>
      <td>0.92</td>
      <td>0.827037</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1751</th>
      <td>G:ASP27</td>
      <td>I:VAL46</td>
      <td>G</td>
      <td>I</td>
      <td>ASP</td>
      <td>27</td>
      <td>VAL</td>
      <td>46</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.711434</td>
      <td>0.74</td>
      <td>0.813623</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1759</th>
      <td>G:ASP97</td>
      <td>H:ARG100</td>
      <td>G</td>
      <td>H</td>
      <td>ASP</td>
      <td>97</td>
      <td>ARG</td>
      <td>100</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.678231</td>
      <td>0.01</td>
      <td>0.909320</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1760</th>
      <td>G:ASP97</td>
      <td>H:GLU98</td>
      <td>G</td>
      <td>H</td>
      <td>ASP</td>
      <td>97</td>
      <td>GLU</td>
      <td>98</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>3.251461</td>
      <td>0.97</td>
      <td>0.922355</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1768</th>
      <td>G:GLN52</td>
      <td>J:GLN52</td>
      <td>G</td>
      <td>J</td>
      <td>GLN</td>
      <td>52</td>
      <td>GLN</td>
      <td>52</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.884459</td>
      <td>0.03</td>
      <td>0.695489</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1769</th>
      <td>G:GLN52</td>
      <td>K:GLN52</td>
      <td>G</td>
      <td>K</td>
      <td>GLN</td>
      <td>52</td>
      <td>GLN</td>
      <td>52</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.917261</td>
      <td>0.02</td>
      <td>0.665677</td>
      <td>1.0</td>
    </tr>
    <tr>
      <th>1814</th>
      <td>G:GLU48</td>
      <td>I:ASN47</td>
      <td>G</td>
      <td>I</td>
      <td>GLU</td>
      <td>48</td>
      <td>ASN</td>
      <td>47</td>
      <td>FabZ</td>
      <td>FabZ</td>
      <td>interchain</td>
      <td>5</td>
      <td>2.979530</td>
      <td>0.93</td>
      <td>0.853797</td>
      <td>1.0</td>
    </tr>
  </tbody>
</table>
</div>



`cross_model_frequency` is deliberately **not** called persistence.  
For MD trajectories, persistence has a temporal interpretation. Here it only reports how often the same geometric RIN edge recurs across the finite set of AF3 prediction models.



## 13. Non-peptide edge recurrence histograms

For structural comparison between ACP and FabZ, peptide-bond edges are excluded so that the distributions reflect **nonlocal intrachain organization** rather than the covalent backbone.

Because there are five AF3 models, the recurrence frequency can only take the discrete values:

\[
0.2,\ 0.4,\ 0.6,\ 0.8,\ 1.0
\]

Two views are generated:

1. **raw edge counts**
2. **normalized edge fractions**

The normalized plot is useful because ACP and FabZ may contain different total numbers of non-peptide intrachain edges.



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
      <th>cross_model_frequency</th>
      <th>ACP_edge_count</th>
      <th>FabZ_edge_count</th>
      <th>ACP_edge_fraction</th>
      <th>FabZ_edge_fraction</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>0.2</td>
      <td>36</td>
      <td>164</td>
      <td>0.034384</td>
      <td>0.097561</td>
    </tr>
    <tr>
      <th>1</th>
      <td>0.4</td>
      <td>36</td>
      <td>124</td>
      <td>0.034384</td>
      <td>0.073766</td>
    </tr>
    <tr>
      <th>2</th>
      <td>0.6</td>
      <td>19</td>
      <td>93</td>
      <td>0.018147</td>
      <td>0.055324</td>
    </tr>
    <tr>
      <th>3</th>
      <td>0.8</td>
      <td>42</td>
      <td>103</td>
      <td>0.040115</td>
      <td>0.061273</td>
    </tr>
    <tr>
      <th>4</th>
      <td>1.0</td>
      <td>914</td>
      <td>1197</td>
      <td>0.872970</td>
      <td>0.712076</td>
    </tr>
  </tbody>
</table>
</div>


### 13a. Raw counts


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_43_0.png)
    


### 13b. Normalized fractions


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_45_0.png)
    


### 13c. Optional cumulative high-recurrence summary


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
      <th>group</th>
      <th>threshold</th>
      <th>n_edges_total</th>
      <th>n_edges_at_or_above_threshold</th>
      <th>fraction_at_or_above_threshold</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>ACP</td>
      <td>0.4</td>
      <td>1047</td>
      <td>1011</td>
      <td>0.965616</td>
    </tr>
    <tr>
      <th>1</th>
      <td>FabZ</td>
      <td>0.4</td>
      <td>1681</td>
      <td>1517</td>
      <td>0.902439</td>
    </tr>
    <tr>
      <th>2</th>
      <td>ACP</td>
      <td>0.6</td>
      <td>1047</td>
      <td>975</td>
      <td>0.931232</td>
    </tr>
    <tr>
      <th>3</th>
      <td>FabZ</td>
      <td>0.6</td>
      <td>1681</td>
      <td>1393</td>
      <td>0.828673</td>
    </tr>
    <tr>
      <th>4</th>
      <td>ACP</td>
      <td>0.8</td>
      <td>1047</td>
      <td>956</td>
      <td>0.913085</td>
    </tr>
    <tr>
      <th>5</th>
      <td>FabZ</td>
      <td>0.8</td>
      <td>1681</td>
      <td>1300</td>
      <td>0.773349</td>
    </tr>
    <tr>
      <th>6</th>
      <td>ACP</td>
      <td>1.0</td>
      <td>1047</td>
      <td>914</td>
      <td>0.872970</td>
    </tr>
    <tr>
      <th>7</th>
      <td>FabZ</td>
      <td>1.0</td>
      <td>1681</td>
      <td>1197</td>
      <td>0.712076</td>
    </tr>
  </tbody>
</table>
</div>



### Interpretation note

This AF3-based quantity should be described as **cross-model edge recurrence** rather than persistence.

For an MD trajectory, edge persistence has a temporal interpretation:

\[
P_{ij}^{MD} =
\frac{\text{frames containing edge }(i,j)}
{\text{total trajectory frames}}
\]

For the AF3 ensemble used here:

\[
F_{ij}^{AF3} =
\frac{\text{AF3 models containing edge }(i,j)}
{\text{number of AF3 models}}
\]

The mathematics is analogous, but the physical interpretation is different.



## 14. Circos-like circular RIN layouts

These plots place residues around a circle without residue labels.

Two circular layouts are provided:

1. **chain-grouped circle** — residues are ordered by chain, with small gaps between chains.
2. **ACP/FabZ split circle** — ACP residues occupy one semicircle and FabZ residues the opposite semicircle.

This is useful for visualizing long-range, intrachain, and interchain connectivity in a compact genome/Circos-like style.


### 14a. Full RIN — chain-grouped circular layout


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_51_0.png)
    


### 14b. Full RIN — ACP/FabZ split circle


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_53_0.png)
    


### 14c. Interchain-only circular layout


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_55_0.png)
    


### 14d. ACP–FabZ bipartite circular layout


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_57_0.png)
    


### 14e. ACP intrachain circular RIN


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_59_0.png)
    


### 14f. FabZ intrachain circular RIN


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_61_0.png)
    



## 15. PAE-derived Graph Laplacian and spectral visualization

The PAE-derived residue graph is defined by

\[
W_{ij}=\exp[-(PAE^{sym}_{ij})^2/(2\sigma^2)]
\]

and the normalized Laplacian is

\[
L=I-D^{-1/2}WD^{-1/2}.
\]

Here, \(W_{ij}\) is a **PAE-derived edge weight**, not a physical interaction energy. The Fiedler vector \(v_2\) is treated as a scalar spectral partition coordinate.

This section generates residue-level and chain-level spectral analyses, signed B-factor PDBs, and visualization-only pseudo-morphs. The morphs are **not physical normal modes**; the 3D displacement direction is introduced only to visualize a scalar graph eigenvector.


    lambda_1 = 2.3368644e-16
    lambda_2 = 0.00082283621
    lambda_3 = 0.0018422968
    lambda_4 = 0.0029214726
    lambda_5 = 0.0037909574
    lambda_6 = 0.0039262686
    lambda_7 = 0.0041919481
    lambda_8 = 0.10582055


### 15a. Eigenspectrum and residue-level v2 profile


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_65_0.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_65_1.png)
    


### 15b. Spectral clustering in v2, v3, ... space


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
      <td>78</td>
    </tr>
    <tr>
      <th>1</th>
      <td>B</td>
      <td>0</td>
      <td>78</td>
    </tr>
    <tr>
      <th>2</th>
      <td>C</td>
      <td>0</td>
      <td>78</td>
    </tr>
    <tr>
      <th>3</th>
      <td>D</td>
      <td>0</td>
      <td>3</td>
    </tr>
    <tr>
      <th>4</th>
      <td>D</td>
      <td>2</td>
      <td>75</td>
    </tr>
    <tr>
      <th>5</th>
      <td>E</td>
      <td>0</td>
      <td>78</td>
    </tr>
    <tr>
      <th>6</th>
      <td>F</td>
      <td>0</td>
      <td>3</td>
    </tr>
    <tr>
      <th>7</th>
      <td>F</td>
      <td>1</td>
      <td>75</td>
    </tr>
    <tr>
      <th>8</th>
      <td>G</td>
      <td>0</td>
      <td>151</td>
    </tr>
    <tr>
      <th>9</th>
      <td>H</td>
      <td>0</td>
      <td>151</td>
    </tr>
    <tr>
      <th>10</th>
      <td>I</td>
      <td>0</td>
      <td>151</td>
    </tr>
    <tr>
      <th>11</th>
      <td>J</td>
      <td>0</td>
      <td>151</td>
    </tr>
    <tr>
      <th>12</th>
      <td>K</td>
      <td>0</td>
      <td>151</td>
    </tr>
    <tr>
      <th>13</th>
      <td>L</td>
      <td>0</td>
      <td>151</td>
    </tr>
  </tbody>
</table>
</div>


### 15c. Write signed residue-level v2 into PDB B-factors

    Saved: results/acp_fabz_hexamer_rin_workflow/model_3_v2_signed_bfactor.pdb
    Signed v2 was linearly rescaled into B-factor range [-100,+100].



In VMD, color this PDB by **Beta**. The sign of an eigenvector is arbitrary: \(v_2\) and \(-v_2\) represent the same graph partition.


### 15d. Residue-level visualization-only radial pseudo-morph

    Saved 11 residue-level pseudo-morph frames



The residue-level morph uses a radial direction from the complex center. This direction is introduced only for visualization; the Laplacian eigenvector itself has no Cartesian direction.


### 15e. 12-chain coarse-grained PAE graph and chain-level Laplacian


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
      <th>v2</th>
      <th>v3</th>
      <th>v4</th>
      <th>v5</th>
      <th>v6</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>A</td>
      <td>-0.112210</td>
      <td>0.536682</td>
      <td>0.337704</td>
      <td>-0.496427</td>
      <td>0.465834</td>
    </tr>
    <tr>
      <th>1</th>
      <td>B</td>
      <td>-0.094282</td>
      <td>0.538598</td>
      <td>0.301464</td>
      <td>0.572357</td>
      <td>-0.451070</td>
    </tr>
    <tr>
      <th>2</th>
      <td>C</td>
      <td>0.015704</td>
      <td>-0.309471</td>
      <td>0.607044</td>
      <td>-0.410086</td>
      <td>-0.530605</td>
    </tr>
    <tr>
      <th>3</th>
      <td>D</td>
      <td>0.683398</td>
      <td>0.135865</td>
      <td>0.060774</td>
      <td>-0.011928</td>
      <td>-0.006054</td>
    </tr>
    <tr>
      <th>4</th>
      <td>E</td>
      <td>0.670845</td>
      <td>0.143459</td>
      <td>0.078488</td>
      <td>-0.046249</td>
      <td>-0.008396</td>
    </tr>
    <tr>
      <th>5</th>
      <td>F</td>
      <td>0.041965</td>
      <td>-0.307131</td>
      <td>0.566346</td>
      <td>0.493984</td>
      <td>0.544806</td>
    </tr>
    <tr>
      <th>6</th>
      <td>G</td>
      <td>-0.128317</td>
      <td>0.224419</td>
      <td>0.069703</td>
      <td>-0.051236</td>
      <td>0.005254</td>
    </tr>
    <tr>
      <th>7</th>
      <td>H</td>
      <td>-0.093152</td>
      <td>0.245320</td>
      <td>-0.000791</td>
      <td>-0.000060</td>
      <td>-0.013269</td>
    </tr>
    <tr>
      <th>8</th>
      <td>I</td>
      <td>-0.055597</td>
      <td>-0.149142</td>
      <td>0.141396</td>
      <td>-0.053021</td>
      <td>-0.022400</td>
    </tr>
    <tr>
      <th>9</th>
      <td>J</td>
      <td>0.002705</td>
      <td>-0.219856</td>
      <td>0.079486</td>
      <td>-0.007358</td>
      <td>0.006781</td>
    </tr>
    <tr>
      <th>10</th>
      <td>K</td>
      <td>0.115415</td>
      <td>-0.019064</td>
      <td>-0.187951</td>
      <td>0.055514</td>
      <td>0.011283</td>
    </tr>
    <tr>
      <th>11</th>
      <td>L</td>
      <td>0.133733</td>
      <td>-0.106082</td>
      <td>-0.171684</td>
      <td>0.054075</td>
      <td>0.013871</td>
    </tr>
  </tbody>
</table>
</div>



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_75_1.png)
    


### 15f. Chain-level rigid-body spectral pseudo-morph and chain-v2 B-factor PDB

    Saved 11 chain-level pseudo-morph frames
    Saved: results/acp_fabz_hexamer_rin_workflow/model_3_chain_v2_signed_bfactor.pdb


### 15g. VMD loading commands

    # Residue-level signed v2 B-factor
    mol new results/acp_fabz_hexamer_rin_workflow/model_3_v2_signed_bfactor.pdb type pdb
    mol modcolor 0 top Beta
    
    # Residue-level pseudo-morph trajectory
    mol new results/acp_fabz_hexamer_rin_workflow/model_3_v2_residue_morph_00.pdb type pdb
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_residue_morph_01.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_residue_morph_02.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_residue_morph_03.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_residue_morph_04.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_residue_morph_05.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_residue_morph_06.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_residue_morph_07.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_residue_morph_08.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_residue_morph_09.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_residue_morph_10.pdb type pdb waitfor all
    
    # Chain-level pseudo-morph trajectory
    mol new results/acp_fabz_hexamer_rin_workflow/model_3_v2_chain_morph_00.pdb type pdb
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_chain_morph_01.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_chain_morph_02.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_chain_morph_03.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_chain_morph_04.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_chain_morph_05.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_chain_morph_06.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_chain_morph_07.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_chain_morph_08.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_chain_morph_09.pdb type pdb waitfor all
    mol addfile results/acp_fabz_hexamer_rin_workflow/model_3_v2_chain_morph_10.pdb type pdb waitfor all
    



### Interpretation cautions

- \(v_2\) is a scalar graph coordinate, not a Cartesian normal-mode vector.
- The sign of \(v_2\) is arbitrary.
- B-factor coloring is the most direct 3D mapping of the signed scalar eigenvector.
- Residue- and chain-level morphs are visualization devices only.
- The chain graph uses **mean** inter-chain PAE-derived edge weights to avoid simple domination by chain size.



## 16. V6: five-model spectral analysis of \(v_2\)–\(v_7\)

The model-3 eigenspectrum shows a pronounced gap between \(\lambda_7\) and \(\lambda_8\), so this section analyzes the six-dimensional low-eigenvalue subspace spanned by:

\[
v_2,\ v_3,\ v_4,\ v_5,\ v_6,\ v_7
\]

for **all five AF3 models**.

For each model this section:

- computes the lowest Laplacian eigenvalues/eigenvectors
- saves \(v_2\)–\(v_7\) residue profiles
- computes chain participation
  \[
  P_{\alpha k}=\sum_{i\in\alpha} v_k(i)^2
  \]
- computes low-subspace participation
  \[
  P_{\alpha}^{(2:7)}
  =
  \sum_{k=2}^{7}\sum_{i\in\alpha}v_k(i)^2
  \]
- writes one signed-B-factor PDB for each of \(v_2\)–\(v_7\)
- writes residue-level radial pseudo-morph trajectories for each mode
- writes chain-level rigid-body pseudo-morph trajectories for each mode
- writes VMD Tcl scripts for loading and two-color sign visualization

The pseudo-morphs remain visualization devices only; the Laplacian eigenvectors are scalar graph coordinates, not Cartesian normal modes.


### 16a. Run \(v_2\)–\(v_7\) analysis for all AF3 models

    
    ===== Spectral analysis: model 0 =====



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_84_1.png)
    


    
    ===== Spectral analysis: model 1 =====



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_84_3.png)
    


    
    ===== Spectral analysis: model 2 =====



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_84_5.png)
    


    
    ===== Spectral analysis: model 3 =====



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_84_7.png)
    


    
    ===== Spectral analysis: model 4 =====



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_84_9.png)
    


    
    Finished all five models.


### 16b. Compare the five models


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_86_0.png)
    


### 16c. Chain × mode participation heatmaps


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_88_0.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_88_1.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_88_2.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_88_3.png)
    



    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_88_4.png)
    


### 16d. Low-subspace participation \(v_2\)–\(v_7\) by chain


    
![png](af3_hexamer_rin_igraph_workflow_v6_fixed3_files/af3_hexamer_rin_igraph_workflow_v6_fixed3_90_0.png)
    



### 16e. VMD two-color visualization: positive red, negative blue

Each `*_signed_bfactor.pdb` stores the signed eigenvector coordinate in the PDB B-factor field.

For a strict sign-based display, use **two VMD representations** instead of the continuous Beta color scale:

```tcl
mol new model_3_v2_signed_bfactor.pdb type pdb waitfor all

mol delrep 0 top

# Positive / zero: red
mol representation NewCartoon
mol color ColorID 1
mol selection {beta >= 0}
mol material Opaque
mol addrep top

# Negative: blue
mol representation NewCartoon
mol color ColorID 0
mol selection {beta < 0}
mol material Opaque
mol addrep top
```

VMD's default ColorID convention normally uses **blue = 0** and **red = 1**.

The notebook writes an equivalent `*_sign_red_blue.tcl` file automatically for every model and every mode \(v_2\)–\(v_7\).

The sign itself is arbitrary: \(v_k\) and \(-v_k\) represent the same eigenvector. The important information is the **partition into opposite signs**, not which side is called red or blue.


## 17. Export edge lists for later igraph / R use if desired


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
      <th>resid_a_label</th>
      <th>resid_b_label</th>
      <th>chain_a</th>
      <th>chain_b</th>
      <th>resid_a_name</th>
      <th>resid_a_number</th>
      <th>resid_b_name</th>
      <th>resid_b_number</th>
      <th>group_a</th>
      <th>group_b</th>
      <th>edge_type</th>
      <th>sequential</th>
      <th>min_distance_A</th>
      <th>af3_contact_prob</th>
      <th>pae_affinity</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>12138</th>
      <td>A:MET1</td>
      <td>A:SER2</td>
      <td>A</td>
      <td>A</td>
      <td>MET</td>
      <td>1</td>
      <td>SER</td>
      <td>2</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>peptide</td>
      <td>True</td>
      <td>1.314274</td>
      <td>1.00</td>
      <td>0.859633</td>
    </tr>
    <tr>
      <th>12139</th>
      <td>A:MET1</td>
      <td>A:THR3</td>
      <td>A</td>
      <td>A</td>
      <td>MET</td>
      <td>1</td>
      <td>THR</td>
      <td>3</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>3.428694</td>
      <td>0.67</td>
      <td>0.660968</td>
    </tr>
    <tr>
      <th>12140</th>
      <td>A:SER2</td>
      <td>A:THR3</td>
      <td>A</td>
      <td>A</td>
      <td>SER</td>
      <td>2</td>
      <td>THR</td>
      <td>3</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>peptide</td>
      <td>True</td>
      <td>1.317117</td>
      <td>1.00</td>
      <td>0.891188</td>
    </tr>
    <tr>
      <th>12141</th>
      <td>A:SER2</td>
      <td>A:GLU6</td>
      <td>A</td>
      <td>A</td>
      <td>SER</td>
      <td>2</td>
      <td>GLU</td>
      <td>6</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>3.127590</td>
      <td>0.90</td>
      <td>0.564142</td>
    </tr>
    <tr>
      <th>12142</th>
      <td>A:SER2</td>
      <td>A:ARG7</td>
      <td>A</td>
      <td>A</td>
      <td>SER</td>
      <td>2</td>
      <td>ARG</td>
      <td>7</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>3.144876</td>
      <td>0.83</td>
      <td>0.570182</td>
    </tr>
    <tr>
      <th>12143</th>
      <td>A:THR3</td>
      <td>A:ILE4</td>
      <td>A</td>
      <td>A</td>
      <td>THR</td>
      <td>3</td>
      <td>ILE</td>
      <td>4</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>peptide</td>
      <td>True</td>
      <td>1.339360</td>
      <td>1.00</td>
      <td>0.950089</td>
    </tr>
    <tr>
      <th>12144</th>
      <td>A:THR3</td>
      <td>A:GLU5</td>
      <td>A</td>
      <td>A</td>
      <td>THR</td>
      <td>3</td>
      <td>GLU</td>
      <td>5</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>3.155420</td>
      <td>0.94</td>
      <td>0.809572</td>
    </tr>
    <tr>
      <th>12145</th>
      <td>A:THR3</td>
      <td>A:GLU6</td>
      <td>A</td>
      <td>A</td>
      <td>THR</td>
      <td>3</td>
      <td>GLU</td>
      <td>6</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>2.660980</td>
      <td>0.96</td>
      <td>0.859633</td>
    </tr>
    <tr>
      <th>12146</th>
      <td>A:THR3</td>
      <td>A:ARG7</td>
      <td>A</td>
      <td>A</td>
      <td>THR</td>
      <td>3</td>
      <td>ARG</td>
      <td>7</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>2.908369</td>
      <td>0.98</td>
      <td>0.864331</td>
    </tr>
    <tr>
      <th>12147</th>
      <td>A:ILE4</td>
      <td>A:GLU5</td>
      <td>A</td>
      <td>A</td>
      <td>ILE</td>
      <td>4</td>
      <td>GLU</td>
      <td>5</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>peptide</td>
      <td>True</td>
      <td>1.336244</td>
      <td>1.00</td>
      <td>0.978191</td>
    </tr>
    <tr>
      <th>12148</th>
      <td>A:ILE4</td>
      <td>A:GLU6</td>
      <td>A</td>
      <td>A</td>
      <td>ILE</td>
      <td>4</td>
      <td>GLU</td>
      <td>6</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>3.371127</td>
      <td>0.98</td>
      <td>0.964206</td>
    </tr>
    <tr>
      <th>12149</th>
      <td>A:ILE4</td>
      <td>A:ARG7</td>
      <td>A</td>
      <td>A</td>
      <td>ILE</td>
      <td>4</td>
      <td>ARG</td>
      <td>7</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>3.254524</td>
      <td>1.00</td>
      <td>0.964206</td>
    </tr>
    <tr>
      <th>12150</th>
      <td>A:ILE4</td>
      <td>A:VAL8</td>
      <td>A</td>
      <td>A</td>
      <td>ILE</td>
      <td>4</td>
      <td>VAL</td>
      <td>8</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>2.845701</td>
      <td>0.99</td>
      <td>0.964206</td>
    </tr>
    <tr>
      <th>12151</th>
      <td>A:ILE4</td>
      <td>A:ASN74</td>
      <td>A</td>
      <td>A</td>
      <td>ILE</td>
      <td>4</td>
      <td>ASN</td>
      <td>74</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>3.309973</td>
      <td>0.98</td>
      <td>0.915578</td>
    </tr>
    <tr>
      <th>12152</th>
      <td>A:ILE4</td>
      <td>A:GLN77</td>
      <td>A</td>
      <td>A</td>
      <td>ILE</td>
      <td>4</td>
      <td>GLN</td>
      <td>77</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>2.947279</td>
      <td>0.55</td>
      <td>0.435156</td>
    </tr>
    <tr>
      <th>12153</th>
      <td>A:GLU5</td>
      <td>A:GLU6</td>
      <td>A</td>
      <td>A</td>
      <td>GLU</td>
      <td>5</td>
      <td>GLU</td>
      <td>6</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>peptide</td>
      <td>True</td>
      <td>1.333940</td>
      <td>1.00</td>
      <td>0.982112</td>
    </tr>
    <tr>
      <th>12154</th>
      <td>A:GLU5</td>
      <td>A:ARG7</td>
      <td>A</td>
      <td>A</td>
      <td>GLU</td>
      <td>5</td>
      <td>ARG</td>
      <td>7</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>3.394243</td>
      <td>0.99</td>
      <td>0.971611</td>
    </tr>
    <tr>
      <th>12155</th>
      <td>A:GLU5</td>
      <td>A:LYS9</td>
      <td>A</td>
      <td>A</td>
      <td>GLU</td>
      <td>5</td>
      <td>LYS</td>
      <td>9</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>2.971256</td>
      <td>0.99</td>
      <td>0.966765</td>
    </tr>
    <tr>
      <th>12156</th>
      <td>A:GLU5</td>
      <td>A:ASN25</td>
      <td>A</td>
      <td>A</td>
      <td>GLU</td>
      <td>5</td>
      <td>ASN</td>
      <td>25</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>2.859854</td>
      <td>0.43</td>
      <td>0.903707</td>
    </tr>
    <tr>
      <th>12157</th>
      <td>A:GLU6</td>
      <td>A:ARG7</td>
      <td>A</td>
      <td>A</td>
      <td>GLU</td>
      <td>6</td>
      <td>ARG</td>
      <td>7</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>peptide</td>
      <td>True</td>
      <td>1.341408</td>
      <td>1.00</td>
      <td>0.983931</td>
    </tr>
    <tr>
      <th>12158</th>
      <td>A:GLU6</td>
      <td>A:VAL8</td>
      <td>A</td>
      <td>A</td>
      <td>GLU</td>
      <td>6</td>
      <td>VAL</td>
      <td>8</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>3.454744</td>
      <td>0.99</td>
      <td>0.973897</td>
    </tr>
    <tr>
      <th>12159</th>
      <td>A:GLU6</td>
      <td>A:LYS10</td>
      <td>A</td>
      <td>A</td>
      <td>GLU</td>
      <td>6</td>
      <td>LYS</td>
      <td>10</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>2.926647</td>
      <td>0.99</td>
      <td>0.966765</td>
    </tr>
    <tr>
      <th>12160</th>
      <td>A:ARG7</td>
      <td>A:VAL8</td>
      <td>A</td>
      <td>A</td>
      <td>ARG</td>
      <td>7</td>
      <td>VAL</td>
      <td>8</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>peptide</td>
      <td>True</td>
      <td>1.332946</td>
      <td>1.00</td>
      <td>0.985654</td>
    </tr>
    <tr>
      <th>12161</th>
      <td>A:ARG7</td>
      <td>A:LYS9</td>
      <td>A</td>
      <td>A</td>
      <td>ARG</td>
      <td>7</td>
      <td>LYS</td>
      <td>9</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>3.381231</td>
      <td>0.99</td>
      <td>0.973897</td>
    </tr>
    <tr>
      <th>12162</th>
      <td>A:ARG7</td>
      <td>A:LYS10</td>
      <td>A</td>
      <td>A</td>
      <td>ARG</td>
      <td>7</td>
      <td>LYS</td>
      <td>10</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>3.259789</td>
      <td>1.00</td>
      <td>0.971611</td>
    </tr>
    <tr>
      <th>12163</th>
      <td>A:ARG7</td>
      <td>A:ILE11</td>
      <td>A</td>
      <td>A</td>
      <td>ARG</td>
      <td>7</td>
      <td>ILE</td>
      <td>11</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>3.048005</td>
      <td>1.00</td>
      <td>0.973897</td>
    </tr>
    <tr>
      <th>12164</th>
      <td>A:ARG7</td>
      <td>A:GLU50</td>
      <td>A</td>
      <td>A</td>
      <td>ARG</td>
      <td>7</td>
      <td>GLU</td>
      <td>50</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>2.625954</td>
      <td>0.98</td>
      <td>0.943839</td>
    </tr>
    <tr>
      <th>12165</th>
      <td>A:ARG7</td>
      <td>A:PHE51</td>
      <td>A</td>
      <td>A</td>
      <td>ARG</td>
      <td>7</td>
      <td>PHE</td>
      <td>51</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>3.444920</td>
      <td>0.64</td>
      <td>0.943839</td>
    </tr>
    <tr>
      <th>12166</th>
      <td>A:VAL8</td>
      <td>A:LYS9</td>
      <td>A</td>
      <td>A</td>
      <td>VAL</td>
      <td>8</td>
      <td>LYS</td>
      <td>9</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>peptide</td>
      <td>True</td>
      <td>1.331662</td>
      <td>1.00</td>
      <td>0.987282</td>
    </tr>
    <tr>
      <th>12167</th>
      <td>A:VAL8</td>
      <td>A:LYS10</td>
      <td>A</td>
      <td>A</td>
      <td>VAL</td>
      <td>8</td>
      <td>LYS</td>
      <td>10</td>
      <td>ACP</td>
      <td>ACP</td>
      <td>intrachain_nonlocal</td>
      <td>False</td>
      <td>3.303599</td>
      <td>1.00</td>
      <td>0.976090</td>
    </tr>
  </tbody>
</table>
</div>



## Notes

- **AF3 ECC** and **GCC** both concern contact, but AF3 ECC is probabilistic and based on the AF3 output, whereas GCC is derived directly from the final coordinates using the 3.5 Å heavy-atom criterion.
- **IA** measures buried surface and can differ from contact counts for broad or flat interfaces.
- **Whole-chain PAE affinity** reflects global chain-pair relative-placement confidence.
- **Contact-restricted PAE affinity** focuses specifically on the close-contact residue pairs that define the GCC-based RIN.
- The RINs plotted here are **residue-level graphs built from GCC contacts**. Nodes are residues, edges are close-contact residue pairs.

