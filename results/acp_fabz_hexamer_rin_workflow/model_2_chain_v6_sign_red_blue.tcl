
mol new results/acp_fabz_hexamer_rin_workflow/model_2_chain_v6_signed_bfactor.pdb type pdb waitfor all

# Representation 0: positive/zero v_k
mol delrep 0 top
mol representation NewCartoon
mol color ColorID 1
mol selection {beta >= 0}
mol material Opaque
mol addrep top

# Representation 1: negative v_k
mol representation NewCartoon
mol color ColorID 0
mol selection {beta < 0}
mol material Opaque
mol addrep top
