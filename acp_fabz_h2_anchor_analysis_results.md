# ACP–FabZ H2 anchor analysis: GCC, ECC, and cross-model recurrence

This notebook tests the hypothesis that **ACP helix H2 is the principal anchor region
for attachment to the FabZ core**.

It deliberately separates this interface question from the PAE-derived Graph-Laplacian
analysis.

The notebook uses three complementary residue-level descriptors:

1. **GCC residue degree**

   A residue-pair contact is present when the minimum heavy-atom distance is:

   \[
   d_{ij}^{\min} < 3.5\ \text{\AA}
   \]

   For each ACP residue \(i\):

   \[
   G_i = \sum_{j \in FabZ} C_{ij}
   \]

   where \(C_{ij}=1\) for a geometric contact.

2. **AF3 expected contact contribution (ECC-like residue score)**

   For each ACP residue \(i\):

   \[
   E_i = \sum_{j \in FabZ} P^{contact}_{ij}
   \]

   using AlphaFold 3 `contact_probs`.

3. **Cross-model geometric-contact recurrence**

   For each ACP residue, the fraction of the five AF3 models in which that residue
   makes at least one GCC contact with FabZ.

The central H2 tests are based on **per-residue normalized enrichment**, not raw totals:

\[
R_{\mathrm{GCC}}
=
\frac{\langle G_i\rangle_{i\in H2}}
{\langle G_i\rangle_{i\notin H2}}
\]

and similarly for ECC.

If \(R>1\), H2 contributes more interface signal per residue than the rest of ACP.
If \(R\approx1\), H2 is not specifically enriched.


    Note: you may need to restart the kernel to use updated packages.


## 1. Settings

## 2. Auto-detect the 1:1 through 6:6 AF3 ZIP files

    Detected series:
    1:1 -> fold_e_coli_acp_febz.zip | ACP ['A'] | FabZ ['B']
    2:2 -> fold_e_coli_acp_fabz_dimer.zip | ACP ['A', 'B'] | FabZ ['C', 'D']
    3:3 -> fold_e_coli_acp_fabz_trimer.zip | ACP ['A', 'B', 'C'] | FabZ ['D', 'E', 'F']
    4:4 -> fold_e_coli_acp_fabz_tetramer.zip | ACP ['A', 'B', 'C', 'D'] | FabZ ['E', 'F', 'G', 'H']
    5:5 -> fold_e_coli_acp_fabz_5mer.zip | ACP ['A', 'B', 'C', 'D', 'E'] | FabZ ['F', 'G', 'H', 'I', 'J']
    6:6 -> fold_e_coli_acp_febz_hexamer.zip | ACP ['A', 'B', 'C', 'D', 'E', 'F'] | FabZ ['G', 'H', 'I', 'J', 'K', 'L']


## 3. AF3 contact-probability helpers


## 4. GCC helper: residue-level minimum heavy-atom contacts

For each AF3 coordinate model, this code finds interchain ACP–FabZ residue pairs
whose minimum heavy-atom distance is below 3.5 Å.

Hydrogen atoms are excluded.

The output retains the identities of both residues, allowing:

- ACP per-residue GCC degree,
- FabZ partner profiles,
- chain-pair summaries,
- and cross-model recurrence.


## 5. Compute residue-level GCC and AF3 expected-contact profiles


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
      <th>acp_chain</th>
      <th>acp_resid</th>
      <th>acp_resname</th>
      <th>gcc_degree</th>
      <th>has_gcc_contact</th>
      <th>is_h2</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>A</td>
      <td>1</td>
      <td>MET</td>
      <td>0</td>
      <td>0</td>
      <td>False</td>
    </tr>
    <tr>
      <th>1</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>A</td>
      <td>2</td>
      <td>SER</td>
      <td>0</td>
      <td>0</td>
      <td>False</td>
    </tr>
    <tr>
      <th>2</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>A</td>
      <td>3</td>
      <td>THR</td>
      <td>0</td>
      <td>0</td>
      <td>False</td>
    </tr>
    <tr>
      <th>3</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>A</td>
      <td>4</td>
      <td>ILE</td>
      <td>0</td>
      <td>0</td>
      <td>False</td>
    </tr>
    <tr>
      <th>4</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>A</td>
      <td>5</td>
      <td>GLU</td>
      <td>0</td>
      <td>0</td>
      <td>False</td>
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
      <th>acp_chain</th>
      <th>acp_resid</th>
      <th>expected_contact_score</th>
      <th>is_h2</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>A</td>
      <td>1</td>
      <td>0.0</td>
      <td>False</td>
    </tr>
    <tr>
      <th>1</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>A</td>
      <td>2</td>
      <td>0.0</td>
      <td>False</td>
    </tr>
    <tr>
      <th>2</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>A</td>
      <td>3</td>
      <td>0.0</td>
      <td>False</td>
    </tr>
    <tr>
      <th>3</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>A</td>
      <td>4</td>
      <td>0.0</td>
      <td>False</td>
    </tr>
    <tr>
      <th>4</th>
      <td>1</td>
      <td>1:1</td>
      <td>0</td>
      <td>A</td>
      <td>5</td>
      <td>0.0</td>
      <td>False</td>
    </tr>
  </tbody>
</table>
</div>



## 6. Cross-model GCC recurrence

This is **not MD persistence**.

For each ACP chain/residue within each stoichiometry, recurrence is:

\[
F_i^{AF3}
=
\frac{\#\{\text{AF3 models where ACP residue }i\text{ contacts FabZ}\}}
{\#\{\text{AF3 models}\}}
\]

The chain-specific recurrence is then averaged across equivalent ACP chains.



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
      <th>acp_resid</th>
      <th>is_h2</th>
      <th>mean_contact_recurrence</th>
      <th>mean_gcc_degree</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>1</td>
      <td>1:1</td>
      <td>1</td>
      <td>False</td>
      <td>0.0</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>1</th>
      <td>1</td>
      <td>1:1</td>
      <td>2</td>
      <td>False</td>
      <td>0.0</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>2</th>
      <td>1</td>
      <td>1:1</td>
      <td>3</td>
      <td>False</td>
      <td>0.0</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>3</th>
      <td>1</td>
      <td>1:1</td>
      <td>4</td>
      <td>False</td>
      <td>0.0</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>4</th>
      <td>1</td>
      <td>1:1</td>
      <td>5</td>
      <td>False</td>
      <td>0.0</td>
      <td>0.0</td>
    </tr>
  </tbody>
</table>
</div>


## 7. Mean ACP residue profiles: GCC, ECC, and recurrence


    
![png](acp_fabz_h2_anchor_analysis_results_files/acp_fabz_h2_anchor_analysis_results_16_0.png)
    


## 8. H2 versus non-H2 enrichment

    GCC H2 enrichment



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
      <th>h2_mean_per_residue</th>
      <th>non_h2_mean_per_residue</th>
      <th>h2_to_nonh2_ratio</th>
      <th>h2_total</th>
      <th>non_h2_total</th>
      <th>h2_fraction_of_total</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>1</td>
      <td>1:1</td>
      <td>0.312500</td>
      <td>0.077419</td>
      <td>4.036458</td>
      <td>5.000000</td>
      <td>4.800000</td>
      <td>0.510204</td>
    </tr>
    <tr>
      <th>1</th>
      <td>2</td>
      <td>2:2</td>
      <td>0.468750</td>
      <td>0.119355</td>
      <td>3.927365</td>
      <td>7.500000</td>
      <td>7.400000</td>
      <td>0.503356</td>
    </tr>
    <tr>
      <th>2</th>
      <td>3</td>
      <td>3:3</td>
      <td>0.520833</td>
      <td>0.069892</td>
      <td>7.451923</td>
      <td>8.333333</td>
      <td>4.333333</td>
      <td>0.657895</td>
    </tr>
    <tr>
      <th>3</th>
      <td>4</td>
      <td>4:4</td>
      <td>0.434375</td>
      <td>0.084677</td>
      <td>5.129762</td>
      <td>6.950000</td>
      <td>5.250000</td>
      <td>0.569672</td>
    </tr>
    <tr>
      <th>4</th>
      <td>5</td>
      <td>5:5</td>
      <td>0.525000</td>
      <td>0.083871</td>
      <td>6.259615</td>
      <td>8.400000</td>
      <td>5.200000</td>
      <td>0.617647</td>
    </tr>
    <tr>
      <th>5</th>
      <td>6</td>
      <td>6:6</td>
      <td>0.464583</td>
      <td>0.087634</td>
      <td>5.301380</td>
      <td>7.433333</td>
      <td>5.433333</td>
      <td>0.577720</td>
    </tr>
  </tbody>
</table>
</div>


    AF3 expected-contact H2 enrichment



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
      <th>h2_mean_per_residue</th>
      <th>non_h2_mean_per_residue</th>
      <th>h2_to_nonh2_ratio</th>
      <th>h2_total</th>
      <th>non_h2_total</th>
      <th>h2_fraction_of_total</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>1</td>
      <td>1:1</td>
      <td>0.780625</td>
      <td>0.045484</td>
      <td>17.162677</td>
      <td>12.490000</td>
      <td>2.820000</td>
      <td>0.815807</td>
    </tr>
    <tr>
      <th>1</th>
      <td>2</td>
      <td>2:2</td>
      <td>1.054688</td>
      <td>0.076532</td>
      <td>13.780954</td>
      <td>16.875000</td>
      <td>4.745000</td>
      <td>0.780527</td>
    </tr>
    <tr>
      <th>2</th>
      <td>3</td>
      <td>3:3</td>
      <td>0.933125</td>
      <td>0.063441</td>
      <td>14.708581</td>
      <td>14.930000</td>
      <td>3.933333</td>
      <td>0.791483</td>
    </tr>
    <tr>
      <th>3</th>
      <td>4</td>
      <td>4:4</td>
      <td>0.937031</td>
      <td>0.053185</td>
      <td>17.618177</td>
      <td>14.992500</td>
      <td>3.297500</td>
      <td>0.819710</td>
    </tr>
    <tr>
      <th>4</th>
      <td>5</td>
      <td>5:5</td>
      <td>0.983625</td>
      <td>0.066290</td>
      <td>14.838139</td>
      <td>15.738000</td>
      <td>4.110000</td>
      <td>0.792926</td>
    </tr>
    <tr>
      <th>5</th>
      <td>6</td>
      <td>6:6</td>
      <td>1.036458</td>
      <td>0.066989</td>
      <td>15.472010</td>
      <td>16.583333</td>
      <td>4.153333</td>
      <td>0.799711</td>
    </tr>
  </tbody>
</table>
</div>


    GCC recurrence H2 enrichment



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
      <th>h2_mean_per_residue</th>
      <th>non_h2_mean_per_residue</th>
      <th>h2_to_nonh2_ratio</th>
      <th>h2_total</th>
      <th>non_h2_total</th>
      <th>h2_fraction_of_total</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>1</td>
      <td>1:1</td>
      <td>0.275000</td>
      <td>0.070968</td>
      <td>3.875000</td>
      <td>4.400000</td>
      <td>4.400000</td>
      <td>0.500000</td>
    </tr>
    <tr>
      <th>1</th>
      <td>2</td>
      <td>2:2</td>
      <td>0.331250</td>
      <td>0.106452</td>
      <td>3.111742</td>
      <td>5.300000</td>
      <td>6.600000</td>
      <td>0.445378</td>
    </tr>
    <tr>
      <th>2</th>
      <td>3</td>
      <td>3:3</td>
      <td>0.395833</td>
      <td>0.060215</td>
      <td>6.573661</td>
      <td>6.333333</td>
      <td>3.733333</td>
      <td>0.629139</td>
    </tr>
    <tr>
      <th>3</th>
      <td>4</td>
      <td>4:4</td>
      <td>0.309375</td>
      <td>0.078226</td>
      <td>3.954897</td>
      <td>4.950000</td>
      <td>4.850000</td>
      <td>0.505102</td>
    </tr>
    <tr>
      <th>4</th>
      <td>5</td>
      <td>5:5</td>
      <td>0.417500</td>
      <td>0.080000</td>
      <td>5.218750</td>
      <td>6.680000</td>
      <td>4.960000</td>
      <td>0.573883</td>
    </tr>
    <tr>
      <th>5</th>
      <td>6</td>
      <td>6:6</td>
      <td>0.360417</td>
      <td>0.079032</td>
      <td>4.560374</td>
      <td>5.766667</td>
      <td>4.900000</td>
      <td>0.540625</td>
    </tr>
  </tbody>
</table>
</div>


## 9. H2 enrichment ratios across stoichiometry


    
![png](acp_fabz_h2_anchor_analysis_results_files/acp_fabz_h2_anchor_analysis_results_20_0.png)
    



## 10. H2 contribution relative to the sequence-length baseline

H2 contains:

\[
N_{H2}=ACP\_H2\_END-ACP\_H2\_START+1
\]

residues.

If interface signal were uniformly distributed over ACP, the expected fraction
of total ACP interface signal in H2 would simply be its fraction of ACP residues.

This plot compares the observed H2 fraction with that sequence-length baseline.



    
![png](acp_fabz_h2_anchor_analysis_results_files/acp_fabz_h2_anchor_analysis_results_22_0.png)
    


    ACP residues: 78; H2 residues: 16; H2 sequence fraction: 0.2051


## 11. Stoichiometry × residue heatmaps


    
![png](acp_fabz_h2_anchor_analysis_results_files/acp_fabz_h2_anchor_analysis_results_24_0.png)
    



    
![png](acp_fabz_h2_anchor_analysis_results_files/acp_fabz_h2_anchor_analysis_results_24_1.png)
    



    
![png](acp_fabz_h2_anchor_analysis_results_files/acp_fabz_h2_anchor_analysis_results_24_2.png)
    


## 12. Identify the strongest ACP interface residues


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
      <th>acp_resid</th>
      <th>all_system_mean_gcc_degree</th>
      <th>all_system_mean_expected_contact</th>
      <th>all_system_mean_recurrence</th>
      <th>is_h2</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>47</th>
      <td>48</td>
      <td>1.487778</td>
      <td>0.238250</td>
      <td>0.916667</td>
      <td>True</td>
    </tr>
    <tr>
      <th>56</th>
      <td>57</td>
      <td>1.328889</td>
      <td>1.309833</td>
      <td>0.883333</td>
      <td>False</td>
    </tr>
    <tr>
      <th>37</th>
      <td>38</td>
      <td>1.105000</td>
      <td>3.846639</td>
      <td>0.780556</td>
      <td>True</td>
    </tr>
    <tr>
      <th>41</th>
      <td>42</td>
      <td>1.089444</td>
      <td>1.387722</td>
      <td>0.835556</td>
      <td>True</td>
    </tr>
    <tr>
      <th>36</th>
      <td>37</td>
      <td>0.975000</td>
      <td>2.129611</td>
      <td>0.891667</td>
      <td>True</td>
    </tr>
    <tr>
      <th>60</th>
      <td>61</td>
      <td>0.897222</td>
      <td>0.283750</td>
      <td>0.897222</td>
      <td>False</td>
    </tr>
    <tr>
      <th>35</th>
      <td>36</td>
      <td>0.886667</td>
      <td>1.326889</td>
      <td>0.661111</td>
      <td>True</td>
    </tr>
    <tr>
      <th>54</th>
      <td>55</td>
      <td>0.822222</td>
      <td>0.041722</td>
      <td>0.822222</td>
      <td>False</td>
    </tr>
    <tr>
      <th>44</th>
      <td>45</td>
      <td>0.737778</td>
      <td>1.754917</td>
      <td>0.555000</td>
      <td>True</td>
    </tr>
    <tr>
      <th>13</th>
      <td>14</td>
      <td>0.622222</td>
      <td>0.126194</td>
      <td>0.622222</td>
      <td>False</td>
    </tr>
    <tr>
      <th>43</th>
      <td>44</td>
      <td>0.451111</td>
      <td>0.468028</td>
      <td>0.442778</td>
      <td>True</td>
    </tr>
    <tr>
      <th>59</th>
      <td>60</td>
      <td>0.405000</td>
      <td>0.530083</td>
      <td>0.405000</td>
      <td>False</td>
    </tr>
    <tr>
      <th>16</th>
      <td>17</td>
      <td>0.379444</td>
      <td>0.577861</td>
      <td>0.379444</td>
      <td>False</td>
    </tr>
    <tr>
      <th>40</th>
      <td>41</td>
      <td>0.266667</td>
      <td>3.009417</td>
      <td>0.251667</td>
      <td>True</td>
    </tr>
    <tr>
      <th>14</th>
      <td>15</td>
      <td>0.205556</td>
      <td>0.141083</td>
      <td>0.205556</td>
      <td>False</td>
    </tr>
    <tr>
      <th>15</th>
      <td>16</td>
      <td>0.166667</td>
      <td>0.091250</td>
      <td>0.166667</td>
      <td>False</td>
    </tr>
    <tr>
      <th>38</th>
      <td>39</td>
      <td>0.133333</td>
      <td>0.356944</td>
      <td>0.133333</td>
      <td>True</td>
    </tr>
    <tr>
      <th>48</th>
      <td>49</td>
      <td>0.116667</td>
      <td>0.393472</td>
      <td>0.083333</td>
      <td>True</td>
    </tr>
    <tr>
      <th>53</th>
      <td>54</td>
      <td>0.116667</td>
      <td>0.221222</td>
      <td>0.083333</td>
      <td>False</td>
    </tr>
    <tr>
      <th>33</th>
      <td>34</td>
      <td>0.083333</td>
      <td>0.183694</td>
      <td>0.083333</td>
      <td>False</td>
    </tr>
  </tbody>
</table>
</div>



## Interpretation guide

The H2-anchor hypothesis is strengthened if several independent observations agree:

- H2 has **GCC degree per residue** substantially above non-H2 ACP.
- H2 has **AF3 expected-contact score per residue** substantially above non-H2 ACP.
- H2 residues show high **cross-model GCC recurrence**.
- The strongest ACP interface residues cluster within H2.
- The H2 contribution remains enriched across several stoichiometries rather than
  appearing only in one assembly.

A particularly strong result would be:

\[
R_{\mathrm{GCC}}>1,\qquad
R_{\mathrm{ECC}}>1,\qquad
R_{\mathrm{recurrence}}>1
\]

with similar residue peaks across 1:1 through 6:6.

Conversely, if only one descriptor shows H2 enrichment, the evidence should be
described cautiously.

This notebook tests **structural anchoring**, not thermodynamic binding affinity.

