# ACP–FabZ 6:6 interface analysis: four complementary metrics

This notebook compares four chain-pair descriptors for all five AlphaFold 3 models:

1. **AF3 ECC** — expected contact count from the AF3 `contact_probs` matrix  
   \[
   ECC_{\alpha\beta}=\sum_{i\in\alpha,j\in\beta} P^{contact}_{ij}
   \]

2. **GCC (3.5 Å)** — geometric contact count using the minimum heavy-atom distance between two residues  
   \[
   GCC_{\alpha\beta}=\sum_{i\in\alpha,j\in\beta} C_{ij}^{3.5\AA}
   \]

3. **IA** — interface area from SASA difference  
   \[
   IA_{\alpha\beta}=SASA_\alpha+SASA_\beta-SASA_{\alpha\beta}
   \]

4. **PAE affinity** — chain-pair mean of the Gaussian affinity derived from symmetrized PAE  
   \[
   W_{ij}=\exp\left[-\frac{(PAE^{sym}_{ij})^2}{2\sigma^2}\right]
   \]

The four 12×12 heatmaps are generated for each AF3 model and for the five-model mean.

**Terminology:** the 3.5 Å quantity is called **GCC** here rather than ECC because it is a deterministic geometric count, not an expectation value.


    Note: you may need to restart the kernel to use updated packages.


    ZIP: data/fold_e_coli_acp_febz_hexamer.zip
    Results: results/acp_fabz_hexamer_four_metrics
    Chains: ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L']


    Detected models: [0, 1, 2, 3, 4]


## Calculate all four metrics for all five AF3 models

    
    === Model 0 ===
    Saved: results/acp_fabz_hexamer_four_metrics/model_0_pair_metrics_cut3p5_sigma5.csv
    
    === Model 1 ===
    Saved: results/acp_fabz_hexamer_four_metrics/model_1_pair_metrics_cut3p5_sigma5.csv
    
    === Model 2 ===
    Saved: results/acp_fabz_hexamer_four_metrics/model_2_pair_metrics_cut3p5_sigma5.csv
    
    === Model 3 ===
    Saved: results/acp_fabz_hexamer_four_metrics/model_3_pair_metrics_cut3p5_sigma5.csv
    
    === Model 4 ===
    Saved: results/acp_fabz_hexamer_four_metrics/model_4_pair_metrics_cut3p5_sigma5.csv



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
    </tr>
  </tbody>
</table>
</div>


## Four 12×12 heatmaps for each model


    
![png](af3_hexamer_four_metrics_results_files/af3_hexamer_four_metrics_results_8_0.png)
    


    Saved: results/acp_fabz_hexamer_four_metrics/model_0_four_12x12_heatmaps.png



    
![png](af3_hexamer_four_metrics_results_files/af3_hexamer_four_metrics_results_8_2.png)
    


    Saved: results/acp_fabz_hexamer_four_metrics/model_1_four_12x12_heatmaps.png



    
![png](af3_hexamer_four_metrics_results_files/af3_hexamer_four_metrics_results_8_4.png)
    


    Saved: results/acp_fabz_hexamer_four_metrics/model_2_four_12x12_heatmaps.png



    
![png](af3_hexamer_four_metrics_results_files/af3_hexamer_four_metrics_results_8_6.png)
    


    Saved: results/acp_fabz_hexamer_four_metrics/model_3_four_12x12_heatmaps.png



    
![png](af3_hexamer_four_metrics_results_files/af3_hexamer_four_metrics_results_8_8.png)
    


    Saved: results/acp_fabz_hexamer_four_metrics/model_4_four_12x12_heatmaps.png


## Five-model mean and SD


    
![png](af3_hexamer_four_metrics_results_files/af3_hexamer_four_metrics_results_10_0.png)
    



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
      <th>af3_ecc_sd</th>
      <th>gcc_3p5_mean</th>
      <th>gcc_3p5_sd</th>
      <th>interface_area_mean</th>
      <th>interface_area_sd</th>
      <th>pae_affinity_mean_mean</th>
      <th>pae_affinity_mean_sd</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>A</td>
      <td>B</td>
      <td>0.3</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>4.374354e+00</td>
      <td>9.781352e+00</td>
      <td>1.429984e-05</td>
      <td>2.829224e-06</td>
    </tr>
    <tr>
      <th>1</th>
      <td>A</td>
      <td>C</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>-3.637979e-13</td>
      <td>8.134768e-13</td>
      <td>1.256440e-06</td>
      <td>3.397660e-07</td>
    </tr>
    <tr>
      <th>2</th>
      <td>A</td>
      <td>D</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>3.637979e-13</td>
      <td>1.521876e-12</td>
      <td>7.940832e-07</td>
      <td>2.319361e-07</td>
    </tr>
    <tr>
      <th>3</th>
      <td>A</td>
      <td>E</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>-3.637979e-13</td>
      <td>8.134768e-13</td>
      <td>6.810105e-07</td>
      <td>2.030428e-07</td>
    </tr>
    <tr>
      <th>4</th>
      <td>A</td>
      <td>F</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>0.0</td>
      <td>7.275958e-13</td>
      <td>9.963015e-13</td>
      <td>7.161114e-07</td>
      <td>1.994432e-07</td>
    </tr>
  </tbody>
</table>
</div>


## Correlations among the four descriptors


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
      <th>pearson_PAE_ECC</th>
      <th>pearson_PAE_GCC</th>
      <th>pearson_PAE_IA</th>
      <th>spearman_ECC_GCC</th>
      <th>spearman_ECC_IA</th>
      <th>spearman_GCC_IA</th>
      <th>spearman_PAE_ECC</th>
      <th>spearman_PAE_GCC</th>
      <th>spearman_PAE_IA</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>0</td>
      <td>0.985598</td>
      <td>0.979653</td>
      <td>0.997871</td>
      <td>0.777098</td>
      <td>0.724615</td>
      <td>0.708454</td>
      <td>0.862546</td>
      <td>0.806391</td>
      <td>0.882585</td>
      <td>0.860522</td>
      <td>0.770588</td>
      <td>0.675015</td>
    </tr>
    <tr>
      <th>1</th>
      <td>1</td>
      <td>0.968786</td>
      <td>0.977308</td>
      <td>0.990986</td>
      <td>0.778210</td>
      <td>0.705367</td>
      <td>0.706872</td>
      <td>0.861902</td>
      <td>0.761695</td>
      <td>0.907948</td>
      <td>0.858679</td>
      <td>0.769698</td>
      <td>0.668588</td>
    </tr>
    <tr>
      <th>2</th>
      <td>2</td>
      <td>0.987701</td>
      <td>0.970910</td>
      <td>0.988832</td>
      <td>0.778508</td>
      <td>0.736299</td>
      <td>0.696505</td>
      <td>0.862388</td>
      <td>0.791302</td>
      <td>0.892397</td>
      <td>0.857569</td>
      <td>0.770141</td>
      <td>0.754271</td>
    </tr>
    <tr>
      <th>3</th>
      <td>3</td>
      <td>0.962232</td>
      <td>0.965162</td>
      <td>0.980603</td>
      <td>0.773540</td>
      <td>0.716610</td>
      <td>0.701158</td>
      <td>0.858679</td>
      <td>0.765835</td>
      <td>0.912585</td>
      <td>0.856711</td>
      <td>0.767219</td>
      <td>0.665398</td>
    </tr>
    <tr>
      <th>4</th>
      <td>4</td>
      <td>0.981114</td>
      <td>0.974115</td>
      <td>0.993166</td>
      <td>0.803686</td>
      <td>0.744916</td>
      <td>0.726099</td>
      <td>0.862328</td>
      <td>0.736502</td>
      <td>0.904194</td>
      <td>0.854700</td>
      <td>0.770563</td>
      <td>0.651066</td>
    </tr>
  </tbody>
</table>
</div>



## D/E ↔ K/L block

This directly tests the model-3 discrepancy previously seen between AF3 ECC and IA.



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
    </tr>
  </tbody>
</table>
</div>



## Interpretation

The four descriptors are related but not identical:

- **AF3 ECC**: AF3's probabilistic residue-pair contact signal.
- **GCC (3.5 Å)**: direct geometric count using minimum heavy-atom distance.
- **IA**: buried solvent-accessible surface.
- **PAE affinity**: confidence in relative placement, not direct physical contact.

The most informative cases may be reproducible disagreements among these metrics.

