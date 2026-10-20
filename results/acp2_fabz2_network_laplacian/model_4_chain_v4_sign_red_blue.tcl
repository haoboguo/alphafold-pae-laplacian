mol new results/acp2_fabz2_network_laplacian/model_4_chain_v4_signed_bfactor.pdb type pdb waitfor all

mol delrep 0 top

# positive / zero = red
mol representation NewCartoon
mol color ColorID 1
mol selection {beta >= 0}
mol material Opaque
mol addrep top

# negative = blue
mol representation NewCartoon
mol color ColorID 0
mol selection {beta < 0}
mol material Opaque
mol addrep top
