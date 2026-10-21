# ACP H2 anchor analysis in asymmetric ACP–FabZ complexes

This notebook analyzes the two asymmetric AlphaFold 3 systems:

- **2ACP:1FabZ**
- **3ACP:1FabZ**

using the uploaded AF3 ZIP files:

- `data/fold_e_coli_acp2_fabz1.zip`
- `data/fold_e_coli_acp3_fabz1.zip`

The goal is to test whether **each ACP copy independently uses helix H2 as the main
anchor region for binding the single FabZ chain**.

The analysis uses three complementary residue-level measures:

1. **GCC degree**
   \[
   G_i = \sum_{j\in FabZ} C_{ij}
   \]
   where \(C_{ij}=1\) when the minimum heavy-atom distance is below 3.5 Å.

2. **AF3 expected-contact score**
   \[
   E_i = \sum_{j\in FabZ} P_{ij}^{contact}
   \]

3. **Cross-model GCC recurrence**
   \[
   F_i^{AF3}
   =
   \frac{\#\{\text{AF3 models in which residue }i\text{ contacts FabZ}\}}
   {5}
   \]

The most important comparison is performed **per ACP chain**, rather than only after
averaging all ACP copies together:

\[
R_{\mathrm{H2}}
=
\frac{\langle X_i\rangle_{i\in H2}}
{\langle X_i\rangle_{i\notin H2}}
\]

for \(X=G,E,F\).

This lets us ask whether every ACP copy uses H2, or whether only one or two ACP chains
form the expected H2-centered interface.


    Note: you may need to restart the kernel to use updated packages.


## 1. Settings

## 2. Verify the uploaded AF3 systems

    2ACP:1FabZ
      ZIP: data/fold_e_coli_acp2_fabz1.zip
      model IDs: [0, 1, 2, 3, 4]
      chain lengths: {'A': 78, 'B': 78, 'C': 151}
    3ACP:1FabZ
      ZIP: data/fold_e_coli_acp3_fabz1.zip
      model IDs: [0, 1, 2, 3, 4]
      chain lengths: {'A': 78, 'B': 78, 'C': 78, 'D': 151}


## 3. AF3 contact-probability helpers

## 4. GCC helper: residue-level minimum heavy-atom contacts

## 5. Compute GCC and AF3 expected-contact profiles for every ACP copy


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
      <td>2ACP:1FabZ</td>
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
      <td>2ACP:1FabZ</td>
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
      <td>2ACP:1FabZ</td>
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
      <td>2ACP:1FabZ</td>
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
      <td>2ACP:1FabZ</td>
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
      <td>2ACP:1FabZ</td>
      <td>0</td>
      <td>A</td>
      <td>1</td>
      <td>0.0</td>
      <td>False</td>
    </tr>
    <tr>
      <th>1</th>
      <td>2ACP:1FabZ</td>
      <td>0</td>
      <td>A</td>
      <td>2</td>
      <td>0.0</td>
      <td>False</td>
    </tr>
    <tr>
      <th>2</th>
      <td>2ACP:1FabZ</td>
      <td>0</td>
      <td>A</td>
      <td>3</td>
      <td>0.0</td>
      <td>False</td>
    </tr>
    <tr>
      <th>3</th>
      <td>2ACP:1FabZ</td>
      <td>0</td>
      <td>A</td>
      <td>4</td>
      <td>0.0</td>
      <td>False</td>
    </tr>
    <tr>
      <th>4</th>
      <td>2ACP:1FabZ</td>
      <td>0</td>
      <td>A</td>
      <td>5</td>
      <td>0.0</td>
      <td>False</td>
    </tr>
  </tbody>
</table>
</div>


## 6. Per-chain cross-model GCC recurrence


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
      <th>system</th>
      <th>acp_chain</th>
      <th>acp_resid</th>
      <th>is_h2</th>
      <th>contact_recurrence</th>
      <th>mean_gcc_degree</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>1</td>
      <td>False</td>
      <td>0.0</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>1</th>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>2</td>
      <td>False</td>
      <td>0.0</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>2</th>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>3</td>
      <td>False</td>
      <td>0.0</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>3</th>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>4</td>
      <td>False</td>
      <td>0.0</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>4</th>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>5</td>
      <td>False</td>
      <td>0.0</td>
      <td>0.0</td>
    </tr>
  </tbody>
</table>
</div>



## 7. Per-ACP-chain H2 enrichment

This is the key analysis for the asymmetric complexes.

For every ACP chain separately, calculate H2 versus non-H2 enrichment for:

- GCC degree,
- AF3 expected-contact score,
- GCC cross-model recurrence.

If all ACP copies show \(R_{\mathrm{H2}}>1\), that supports a reusable H2-centered
attachment mechanism.

If one ACP copy has weak or absent enrichment, the asymmetric complex may contain
a non-bound or alternative-binding ACP copy.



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
      <th>system</th>
      <th>acp_chain</th>
      <th>metric</th>
      <th>h2_mean_per_residue</th>
      <th>non_h2_mean_per_residue</th>
      <th>h2_to_nonh2_ratio</th>
      <th>h2_fraction_of_total</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>GCC degree</td>
      <td>0.262500</td>
      <td>0.025806</td>
      <td>10.171875</td>
      <td>0.724138</td>
    </tr>
    <tr>
      <th>1</th>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>GCC degree</td>
      <td>0.275000</td>
      <td>0.032258</td>
      <td>8.525000</td>
      <td>0.687500</td>
    </tr>
    <tr>
      <th>2</th>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>GCC degree</td>
      <td>0.362500</td>
      <td>0.041935</td>
      <td>8.644231</td>
      <td>0.690476</td>
    </tr>
    <tr>
      <th>3</th>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>GCC degree</td>
      <td>0.150000</td>
      <td>0.003226</td>
      <td>46.500000</td>
      <td>0.923077</td>
    </tr>
    <tr>
      <th>4</th>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>GCC degree</td>
      <td>0.137500</td>
      <td>0.009677</td>
      <td>14.208333</td>
      <td>0.785714</td>
    </tr>
    <tr>
      <th>5</th>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>AF3 expected contact</td>
      <td>0.669375</td>
      <td>0.048871</td>
      <td>13.696782</td>
      <td>0.779476</td>
    </tr>
    <tr>
      <th>6</th>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>AF3 expected contact</td>
      <td>0.376875</td>
      <td>0.026774</td>
      <td>14.076054</td>
      <td>0.784135</td>
    </tr>
    <tr>
      <th>7</th>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>AF3 expected contact</td>
      <td>0.553125</td>
      <td>0.041774</td>
      <td>13.240830</td>
      <td>0.773601</td>
    </tr>
    <tr>
      <th>8</th>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>AF3 expected contact</td>
      <td>0.349375</td>
      <td>0.023548</td>
      <td>14.836473</td>
      <td>0.792908</td>
    </tr>
    <tr>
      <th>9</th>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>AF3 expected contact</td>
      <td>0.207500</td>
      <td>0.016129</td>
      <td>12.865000</td>
      <td>0.768519</td>
    </tr>
    <tr>
      <th>10</th>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>GCC recurrence</td>
      <td>0.225000</td>
      <td>0.025806</td>
      <td>8.718750</td>
      <td>0.692308</td>
    </tr>
    <tr>
      <th>11</th>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>GCC recurrence</td>
      <td>0.225000</td>
      <td>0.032258</td>
      <td>6.975000</td>
      <td>0.642857</td>
    </tr>
    <tr>
      <th>12</th>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>GCC recurrence</td>
      <td>0.300000</td>
      <td>0.038710</td>
      <td>7.750000</td>
      <td>0.666667</td>
    </tr>
    <tr>
      <th>13</th>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>GCC recurrence</td>
      <td>0.112500</td>
      <td>0.003226</td>
      <td>34.875000</td>
      <td>0.900000</td>
    </tr>
    <tr>
      <th>14</th>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>GCC recurrence</td>
      <td>0.112500</td>
      <td>0.009677</td>
      <td>11.625000</td>
      <td>0.750000</td>
    </tr>
  </tbody>
</table>
</div>


## 8. H2 enrichment ratio for every ACP copy


    
![png](acp2_3_fabz1_h2_anchor_analysis_results_files/acp2_3_fabz1_h2_anchor_analysis_results_18_0.png)
    


## 9. Per-chain residue profiles


    
![png](acp2_3_fabz1_h2_anchor_analysis_results_files/acp2_3_fabz1_h2_anchor_analysis_results_20_0.png)
    


## 10. ACP residue × FabZ residue GCC contact maps


    
![png](acp2_3_fabz1_h2_anchor_analysis_results_files/acp2_3_fabz1_h2_anchor_analysis_results_22_0.png)
    



    
![png](acp2_3_fabz1_h2_anchor_analysis_results_files/acp2_3_fabz1_h2_anchor_analysis_results_22_1.png)
    


## 11. Which ACP copies are actually attached to FabZ?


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
      <th>system</th>
      <th>model</th>
      <th>acp_chain</th>
      <th>total_gcc_contacts</th>
      <th>contacting_residue_count</th>
      <th>total_expected_contact</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>2ACP:1FabZ</td>
      <td>0</td>
      <td>A</td>
      <td>8</td>
      <td>8</td>
      <td>13.74</td>
    </tr>
    <tr>
      <th>1</th>
      <td>2ACP:1FabZ</td>
      <td>0</td>
      <td>B</td>
      <td>5</td>
      <td>5</td>
      <td>7.69</td>
    </tr>
    <tr>
      <th>2</th>
      <td>2ACP:1FabZ</td>
      <td>1</td>
      <td>A</td>
      <td>8</td>
      <td>7</td>
      <td>13.74</td>
    </tr>
    <tr>
      <th>3</th>
      <td>2ACP:1FabZ</td>
      <td>1</td>
      <td>B</td>
      <td>3</td>
      <td>3</td>
      <td>7.69</td>
    </tr>
    <tr>
      <th>4</th>
      <td>2ACP:1FabZ</td>
      <td>2</td>
      <td>A</td>
      <td>5</td>
      <td>5</td>
      <td>13.74</td>
    </tr>
    <tr>
      <th>5</th>
      <td>2ACP:1FabZ</td>
      <td>2</td>
      <td>B</td>
      <td>10</td>
      <td>7</td>
      <td>7.69</td>
    </tr>
    <tr>
      <th>6</th>
      <td>2ACP:1FabZ</td>
      <td>3</td>
      <td>A</td>
      <td>5</td>
      <td>4</td>
      <td>13.74</td>
    </tr>
    <tr>
      <th>7</th>
      <td>2ACP:1FabZ</td>
      <td>3</td>
      <td>B</td>
      <td>10</td>
      <td>9</td>
      <td>7.69</td>
    </tr>
    <tr>
      <th>8</th>
      <td>2ACP:1FabZ</td>
      <td>4</td>
      <td>A</td>
      <td>3</td>
      <td>2</td>
      <td>13.74</td>
    </tr>
    <tr>
      <th>9</th>
      <td>2ACP:1FabZ</td>
      <td>4</td>
      <td>B</td>
      <td>4</td>
      <td>4</td>
      <td>7.69</td>
    </tr>
    <tr>
      <th>10</th>
      <td>3ACP:1FabZ</td>
      <td>0</td>
      <td>A</td>
      <td>11</td>
      <td>10</td>
      <td>11.44</td>
    </tr>
    <tr>
      <th>11</th>
      <td>3ACP:1FabZ</td>
      <td>0</td>
      <td>B</td>
      <td>7</td>
      <td>4</td>
      <td>7.05</td>
    </tr>
    <tr>
      <th>12</th>
      <td>3ACP:1FabZ</td>
      <td>0</td>
      <td>C</td>
      <td>0</td>
      <td>0</td>
      <td>4.32</td>
    </tr>
    <tr>
      <th>13</th>
      <td>3ACP:1FabZ</td>
      <td>1</td>
      <td>A</td>
      <td>9</td>
      <td>9</td>
      <td>11.44</td>
    </tr>
    <tr>
      <th>14</th>
      <td>3ACP:1FabZ</td>
      <td>1</td>
      <td>B</td>
      <td>0</td>
      <td>0</td>
      <td>7.05</td>
    </tr>
    <tr>
      <th>15</th>
      <td>3ACP:1FabZ</td>
      <td>1</td>
      <td>C</td>
      <td>4</td>
      <td>3</td>
      <td>4.32</td>
    </tr>
    <tr>
      <th>16</th>
      <td>3ACP:1FabZ</td>
      <td>2</td>
      <td>A</td>
      <td>10</td>
      <td>9</td>
      <td>11.44</td>
    </tr>
    <tr>
      <th>17</th>
      <td>3ACP:1FabZ</td>
      <td>2</td>
      <td>B</td>
      <td>1</td>
      <td>1</td>
      <td>7.05</td>
    </tr>
    <tr>
      <th>18</th>
      <td>3ACP:1FabZ</td>
      <td>2</td>
      <td>C</td>
      <td>3</td>
      <td>2</td>
      <td>4.32</td>
    </tr>
    <tr>
      <th>19</th>
      <td>3ACP:1FabZ</td>
      <td>3</td>
      <td>A</td>
      <td>9</td>
      <td>6</td>
      <td>11.44</td>
    </tr>
    <tr>
      <th>20</th>
      <td>3ACP:1FabZ</td>
      <td>3</td>
      <td>B</td>
      <td>3</td>
      <td>3</td>
      <td>7.05</td>
    </tr>
    <tr>
      <th>21</th>
      <td>3ACP:1FabZ</td>
      <td>3</td>
      <td>C</td>
      <td>0</td>
      <td>0</td>
      <td>4.32</td>
    </tr>
    <tr>
      <th>22</th>
      <td>3ACP:1FabZ</td>
      <td>4</td>
      <td>A</td>
      <td>3</td>
      <td>2</td>
      <td>11.44</td>
    </tr>
    <tr>
      <th>23</th>
      <td>3ACP:1FabZ</td>
      <td>4</td>
      <td>B</td>
      <td>2</td>
      <td>2</td>
      <td>7.05</td>
    </tr>
    <tr>
      <th>24</th>
      <td>3ACP:1FabZ</td>
      <td>4</td>
      <td>C</td>
      <td>7</td>
      <td>7</td>
      <td>4.32</td>
    </tr>
  </tbody>
</table>
</div>



    
![png](acp2_3_fabz1_h2_anchor_analysis_results_files/acp2_3_fabz1_h2_anchor_analysis_results_24_1.png)
    


## 12. H2 contribution compared with sequence-length baseline


    
![png](acp2_3_fabz1_h2_anchor_analysis_results_files/acp2_3_fabz1_h2_anchor_analysis_results_26_0.png)
    


    H2 residues: 36-51 (16/78 = 0.2051)


## 13. Rank the strongest interface residues for each ACP copy

    
    2ACP:1FabZ | ACP A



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
      <th>mean_gcc_degree</th>
      <th>mean_expected_contact</th>
      <th>contact_recurrence</th>
      <th>system</th>
      <th>acp_chain</th>
      <th>is_h2</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>38</td>
      <td>1.0</td>
      <td>2.79</td>
      <td>1.0</td>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>1</th>
      <td>36</td>
      <td>0.8</td>
      <td>0.94</td>
      <td>0.6</td>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>2</th>
      <td>42</td>
      <td>0.6</td>
      <td>0.99</td>
      <td>0.4</td>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>3</th>
      <td>48</td>
      <td>0.6</td>
      <td>0.18</td>
      <td>0.4</td>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>4</th>
      <td>37</td>
      <td>0.4</td>
      <td>1.49</td>
      <td>0.4</td>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>5</th>
      <td>39</td>
      <td>0.4</td>
      <td>0.25</td>
      <td>0.4</td>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>6</th>
      <td>55</td>
      <td>0.4</td>
      <td>0.03</td>
      <td>0.4</td>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>False</td>
    </tr>
    <tr>
      <th>7</th>
      <td>45</td>
      <td>0.2</td>
      <td>1.29</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>8</th>
      <td>57</td>
      <td>0.2</td>
      <td>1.01</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>False</td>
    </tr>
    <tr>
      <th>9</th>
      <td>44</td>
      <td>0.2</td>
      <td>0.31</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>10</th>
      <td>34</td>
      <td>0.2</td>
      <td>0.22</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>False</td>
    </tr>
    <tr>
      <th>11</th>
      <td>61</td>
      <td>0.2</td>
      <td>0.19</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>False</td>
    </tr>
    <tr>
      <th>12</th>
      <td>16</td>
      <td>0.2</td>
      <td>0.11</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>False</td>
    </tr>
    <tr>
      <th>13</th>
      <td>15</td>
      <td>0.2</td>
      <td>0.10</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>False</td>
    </tr>
    <tr>
      <th>14</th>
      <td>56</td>
      <td>0.2</td>
      <td>0.03</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>A</td>
      <td>False</td>
    </tr>
  </tbody>
</table>
</div>


    
    2ACP:1FabZ | ACP B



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
      <th>mean_gcc_degree</th>
      <th>mean_expected_contact</th>
      <th>contact_recurrence</th>
      <th>system</th>
      <th>acp_chain</th>
      <th>is_h2</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>78</th>
      <td>38</td>
      <td>0.8</td>
      <td>1.53</td>
      <td>0.4</td>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>79</th>
      <td>42</td>
      <td>0.8</td>
      <td>0.65</td>
      <td>0.8</td>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>80</th>
      <td>37</td>
      <td>0.6</td>
      <td>0.68</td>
      <td>0.4</td>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>81</th>
      <td>45</td>
      <td>0.4</td>
      <td>0.75</td>
      <td>0.4</td>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>82</th>
      <td>36</td>
      <td>0.4</td>
      <td>0.58</td>
      <td>0.4</td>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>83</th>
      <td>39</td>
      <td>0.4</td>
      <td>0.19</td>
      <td>0.4</td>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>84</th>
      <td>48</td>
      <td>0.4</td>
      <td>0.11</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>85</th>
      <td>41</td>
      <td>0.2</td>
      <td>1.07</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>86</th>
      <td>57</td>
      <td>0.2</td>
      <td>0.50</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>False</td>
    </tr>
    <tr>
      <th>87</th>
      <td>17</td>
      <td>0.2</td>
      <td>0.36</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>False</td>
    </tr>
    <tr>
      <th>88</th>
      <td>44</td>
      <td>0.2</td>
      <td>0.21</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>89</th>
      <td>60</td>
      <td>0.2</td>
      <td>0.20</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>False</td>
    </tr>
    <tr>
      <th>90</th>
      <td>49</td>
      <td>0.2</td>
      <td>0.19</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>91</th>
      <td>34</td>
      <td>0.2</td>
      <td>0.12</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>False</td>
    </tr>
    <tr>
      <th>92</th>
      <td>15</td>
      <td>0.2</td>
      <td>0.08</td>
      <td>0.2</td>
      <td>2ACP:1FabZ</td>
      <td>B</td>
      <td>False</td>
    </tr>
  </tbody>
</table>
</div>


    
    3ACP:1FabZ | ACP A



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
      <th>mean_gcc_degree</th>
      <th>mean_expected_contact</th>
      <th>contact_recurrence</th>
      <th>system</th>
      <th>acp_chain</th>
      <th>is_h2</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>156</th>
      <td>38</td>
      <td>1.0</td>
      <td>2.17</td>
      <td>0.8</td>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>157</th>
      <td>42</td>
      <td>1.0</td>
      <td>0.90</td>
      <td>0.4</td>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>158</th>
      <td>37</td>
      <td>0.8</td>
      <td>1.03</td>
      <td>0.6</td>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>159</th>
      <td>57</td>
      <td>0.6</td>
      <td>1.03</td>
      <td>0.6</td>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>False</td>
    </tr>
    <tr>
      <th>160</th>
      <td>60</td>
      <td>0.6</td>
      <td>0.39</td>
      <td>0.6</td>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>False</td>
    </tr>
    <tr>
      <th>161</th>
      <td>44</td>
      <td>0.6</td>
      <td>0.27</td>
      <td>0.6</td>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>162</th>
      <td>48</td>
      <td>0.6</td>
      <td>0.20</td>
      <td>0.6</td>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>163</th>
      <td>55</td>
      <td>0.6</td>
      <td>0.02</td>
      <td>0.6</td>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>False</td>
    </tr>
    <tr>
      <th>164</th>
      <td>41</td>
      <td>0.4</td>
      <td>1.91</td>
      <td>0.4</td>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>165</th>
      <td>36</td>
      <td>0.4</td>
      <td>0.51</td>
      <td>0.4</td>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>166</th>
      <td>39</td>
      <td>0.4</td>
      <td>0.20</td>
      <td>0.4</td>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>167</th>
      <td>15</td>
      <td>0.4</td>
      <td>0.06</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>False</td>
    </tr>
    <tr>
      <th>168</th>
      <td>45</td>
      <td>0.2</td>
      <td>1.23</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>169</th>
      <td>49</td>
      <td>0.2</td>
      <td>0.32</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>True</td>
    </tr>
    <tr>
      <th>170</th>
      <td>61</td>
      <td>0.2</td>
      <td>0.22</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>A</td>
      <td>False</td>
    </tr>
  </tbody>
</table>
</div>


    
    3ACP:1FabZ | ACP B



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
      <th>mean_gcc_degree</th>
      <th>mean_expected_contact</th>
      <th>contact_recurrence</th>
      <th>system</th>
      <th>acp_chain</th>
      <th>is_h2</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>234</th>
      <td>42</td>
      <td>0.8</td>
      <td>0.71</td>
      <td>0.6</td>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>235</th>
      <td>38</td>
      <td>0.6</td>
      <td>1.31</td>
      <td>0.4</td>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>236</th>
      <td>39</td>
      <td>0.4</td>
      <td>0.14</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>237</th>
      <td>41</td>
      <td>0.2</td>
      <td>0.97</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>238</th>
      <td>37</td>
      <td>0.2</td>
      <td>0.67</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>239</th>
      <td>36</td>
      <td>0.2</td>
      <td>0.41</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>240</th>
      <td>17</td>
      <td>0.2</td>
      <td>0.24</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>False</td>
    </tr>
    <tr>
      <th>241</th>
      <td>45</td>
      <td>0.0</td>
      <td>0.80</td>
      <td>0.0</td>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>242</th>
      <td>57</td>
      <td>0.0</td>
      <td>0.50</td>
      <td>0.0</td>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>False</td>
    </tr>
    <tr>
      <th>243</th>
      <td>49</td>
      <td>0.0</td>
      <td>0.22</td>
      <td>0.0</td>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>244</th>
      <td>60</td>
      <td>0.0</td>
      <td>0.20</td>
      <td>0.0</td>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>False</td>
    </tr>
    <tr>
      <th>245</th>
      <td>48</td>
      <td>0.0</td>
      <td>0.15</td>
      <td>0.0</td>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>246</th>
      <td>44</td>
      <td>0.0</td>
      <td>0.14</td>
      <td>0.0</td>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>True</td>
    </tr>
    <tr>
      <th>247</th>
      <td>54</td>
      <td>0.0</td>
      <td>0.11</td>
      <td>0.0</td>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>False</td>
    </tr>
    <tr>
      <th>248</th>
      <td>34</td>
      <td>0.0</td>
      <td>0.08</td>
      <td>0.0</td>
      <td>3ACP:1FabZ</td>
      <td>B</td>
      <td>False</td>
    </tr>
  </tbody>
</table>
</div>


    
    3ACP:1FabZ | ACP C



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
      <th>mean_gcc_degree</th>
      <th>mean_expected_contact</th>
      <th>contact_recurrence</th>
      <th>system</th>
      <th>acp_chain</th>
      <th>is_h2</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>312</th>
      <td>38</td>
      <td>0.4</td>
      <td>0.80</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>True</td>
    </tr>
    <tr>
      <th>313</th>
      <td>37</td>
      <td>0.4</td>
      <td>0.47</td>
      <td>0.4</td>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>True</td>
    </tr>
    <tr>
      <th>314</th>
      <td>45</td>
      <td>0.4</td>
      <td>0.43</td>
      <td>0.4</td>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>True</td>
    </tr>
    <tr>
      <th>315</th>
      <td>42</td>
      <td>0.4</td>
      <td>0.35</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>True</td>
    </tr>
    <tr>
      <th>316</th>
      <td>57</td>
      <td>0.2</td>
      <td>0.44</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>False</td>
    </tr>
    <tr>
      <th>317</th>
      <td>44</td>
      <td>0.2</td>
      <td>0.12</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>True</td>
    </tr>
    <tr>
      <th>318</th>
      <td>49</td>
      <td>0.2</td>
      <td>0.09</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>True</td>
    </tr>
    <tr>
      <th>319</th>
      <td>48</td>
      <td>0.2</td>
      <td>0.07</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>True</td>
    </tr>
    <tr>
      <th>320</th>
      <td>61</td>
      <td>0.2</td>
      <td>0.04</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>False</td>
    </tr>
    <tr>
      <th>321</th>
      <td>55</td>
      <td>0.2</td>
      <td>0.02</td>
      <td>0.2</td>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>False</td>
    </tr>
    <tr>
      <th>322</th>
      <td>41</td>
      <td>0.0</td>
      <td>0.70</td>
      <td>0.0</td>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>True</td>
    </tr>
    <tr>
      <th>323</th>
      <td>36</td>
      <td>0.0</td>
      <td>0.23</td>
      <td>0.0</td>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>True</td>
    </tr>
    <tr>
      <th>324</th>
      <td>60</td>
      <td>0.0</td>
      <td>0.16</td>
      <td>0.0</td>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>False</td>
    </tr>
    <tr>
      <th>325</th>
      <td>17</td>
      <td>0.0</td>
      <td>0.09</td>
      <td>0.0</td>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>False</td>
    </tr>
    <tr>
      <th>326</th>
      <td>54</td>
      <td>0.0</td>
      <td>0.07</td>
      <td>0.0</td>
      <td>3ACP:1FabZ</td>
      <td>C</td>
      <td>False</td>
    </tr>
  </tbody>
</table>
</div>



## Interpretation guide

The asymmetric complexes are especially informative because multiple ACP copies
compete for or share a **single FabZ chain**.

### Result supporting a reusable H2 anchor

A strong result would show, for every bound ACP copy:

\[
R_{\mathrm{GCC}}>1,
\qquad
R_{\mathrm{ECC}}>1,
\qquad
R_{\mathrm{recurrence}}>1
\]

with the strongest interface residues concentrated in H2.

### Alternative result

If one ACP chain has:

- very low total GCC/ECC attachment,
- little cross-model recurrence,
- and little H2 enrichment,

then that ACP may be a weakly associated or non-bound peripheral copy rather than
another equivalent H2-anchored partner.

This distinction is biologically useful: it separates **how ACP binds FabZ**
from **whether every ACP copy in an asymmetric AF3 assembly is truly attached**.

These quantities describe predicted structural interfaces, not binding free energies.

