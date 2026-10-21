mol new results/fabz_homodimer_network_laplacian/model_2_v2_signed_bfactor.pdb type pdb waitfor all

mol delrep 0 top

mol representation NewCartoon
mol color ColorID 1
mol selection {beta >= 0}
mol material Opaque
mol addrep top

mol representation NewCartoon
mol color ColorID 0
mol selection {beta < 0}
mol material Opaque
mol addrep top
