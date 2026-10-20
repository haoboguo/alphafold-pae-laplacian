mol new results/acp_fabz_hexamer_rin_workflow/model_1_v5_residue_morph_00.pdb type pdb waitfor all
mol addfile results/acp_fabz_hexamer_rin_workflow/model_1_v5_residue_morph_01.pdb type pdb waitfor all
mol addfile results/acp_fabz_hexamer_rin_workflow/model_1_v5_residue_morph_02.pdb type pdb waitfor all
mol addfile results/acp_fabz_hexamer_rin_workflow/model_1_v5_residue_morph_03.pdb type pdb waitfor all
mol addfile results/acp_fabz_hexamer_rin_workflow/model_1_v5_residue_morph_04.pdb type pdb waitfor all
mol addfile results/acp_fabz_hexamer_rin_workflow/model_1_v5_residue_morph_05.pdb type pdb waitfor all
mol addfile results/acp_fabz_hexamer_rin_workflow/model_1_v5_residue_morph_06.pdb type pdb waitfor all
mol addfile results/acp_fabz_hexamer_rin_workflow/model_1_v5_residue_morph_07.pdb type pdb waitfor all
mol addfile results/acp_fabz_hexamer_rin_workflow/model_1_v5_residue_morph_08.pdb type pdb waitfor all
mol addfile results/acp_fabz_hexamer_rin_workflow/model_1_v5_residue_morph_09.pdb type pdb waitfor all
mol addfile results/acp_fabz_hexamer_rin_workflow/model_1_v5_residue_morph_10.pdb type pdb waitfor all

# Display as cartoon
mol delrep 0 top
mol representation NewCartoon
mol color Chain
mol selection all
mol material Opaque
mol addrep top
