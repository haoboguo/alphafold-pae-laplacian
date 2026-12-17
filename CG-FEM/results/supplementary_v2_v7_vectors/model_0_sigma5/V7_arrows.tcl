set dir [file dirname [info script]]
set m [mol new [file join $dir reference.pdb] type pdb waitfor all]
mol delrep 0 $m
mol representation NewCartoon 0.3 20 4.1 0
mol selection {protein and chain A B C D E F}
mol color ColorID 0
mol addrep $m
mol selection {protein and chain G H I J K L}
mol color ColorID 2
mol addrep $m
display projection Orthographic
color Display Background white
graphics $m color blue
graphics $m cylinder {29.48000 19.38500 53.64800} {29.17382 20.43761 54.24100} radius 0.13000 resolution 8 filled yes
graphics $m cone {29.17382 20.43761 54.24100} {29.05475 20.84695 54.47161} radius 0.26000 resolution 10
graphics $m cylinder {28.09100 16.32600 51.86800} {27.59873 18.01839 52.82144} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.59873 18.01839 52.82144} {27.40729 18.67655 53.19222} radius 0.26000 resolution 10
graphics $m cylinder {30.86300 13.72100 51.60100} {30.01231 16.64561 53.24863} radius 0.13000 resolution 8 filled yes
graphics $m cone {30.01231 16.64561 53.24863} {29.68148 17.78295 53.88937} radius 0.26000 resolution 10
graphics $m cylinder {31.92000 12.43000 48.16100} {30.70328 16.61298 50.51755} radius 0.13000 resolution 8 filled yes
graphics $m cone {30.70328 16.61298 50.51755} {30.23011 18.23969 51.43399} radius 0.26000 resolution 10
graphics $m cylinder {30.17400 9.17700 49.22300} {28.94710 13.39497 51.59926} radius 0.13000 resolution 8 filled yes
graphics $m cone {28.94710 13.39497 51.59926} {28.46997 15.03529 52.52337} radius 0.26000 resolution 10
graphics $m cylinder {26.89900 11.05200 50.00000} {25.66629 15.28995 52.38752} radius 0.13000 resolution 8 filled yes
graphics $m cone {25.66629 15.28995 52.38752} {25.18690 16.93804 53.31600} radius 0.26000 resolution 10
graphics $m cylinder {27.05200 12.99400 46.67500} {25.79172 17.32673 49.11592} radius 0.13000 resolution 8 filled yes
graphics $m cone {25.79172 17.32673 49.11592} {25.30161 19.01168 50.06516} radius 0.26000 resolution 10
graphics $m cylinder {27.81800 9.82100 44.64300} {26.53958 14.21608 47.11905} radius 0.13000 resolution 8 filled yes
graphics $m cone {26.53958 14.21608 47.11905} {26.04242 15.92528 48.08195} radius 0.26000 resolution 10
graphics $m cylinder {25.00300 7.86100 46.38700} {23.73608 12.21656 48.84078} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.73608 12.21656 48.84078} {23.24339 13.91039 49.79503} radius 0.26000 resolution 10
graphics $m cylinder {22.59500 10.76900 45.77200} {21.34029 15.08257 48.20212} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.34029 15.08257 48.20212} {20.85235 16.76007 49.14717} radius 0.26000 resolution 10
graphics $m cylinder {23.41400 10.81800 42.01200} {22.15137 15.15880 44.45746} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.15137 15.15880 44.45746} {21.66035 16.84688 45.40848} radius 0.26000 resolution 10
graphics $m cylinder {23.08500 6.98300 41.83800} {21.81770 11.33984 44.29250} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.81770 11.33984 44.29250} {21.32487 13.03417 45.24703} radius 0.26000 resolution 10
graphics $m cylinder {19.64900 7.11200 43.54300} {18.40079 11.40325 45.96055} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.40079 11.40325 45.96055} {17.91537 13.07207 46.90071} radius 0.26000 resolution 10
graphics $m cylinder {18.43400 9.98200 41.29700} {17.20809 14.19658 43.67136} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.20809 14.19658 43.67136} {16.73134 15.83559 44.59472} radius 0.26000 resolution 10
graphics $m cylinder {19.74100 8.43200 38.01100} {18.51951 12.63139 40.37680} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.51951 12.63139 40.37680} {18.04448 14.26448 41.29683} radius 0.26000 resolution 10
graphics $m cylinder {18.53800 4.86900 38.72000} {17.31442 9.07557 41.08984} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.31442 9.07557 41.08984} {16.83858 10.71146 42.01145} radius 0.26000 resolution 10
graphics $m cylinder {15.30200 6.12200 40.45400} {14.11486 10.20327 42.75325} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.11486 10.20327 42.75325} {13.65320 11.79043 43.64740} radius 0.26000 resolution 10
graphics $m cylinder {16.02800 3.84500 43.45700} {14.84165 7.92356 45.75473} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.84165 7.92356 45.75473} {14.38029 9.50967 46.64829} radius 0.26000 resolution 10
graphics $m cylinder {15.63700 4.81100 47.12200} {14.47580 8.80311 49.37103} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.47580 8.80311 49.37103} {14.02422 10.35560 50.24565} radius 0.26000 resolution 10
graphics $m cylinder {18.75200 6.06700 48.94900} {17.58176 10.09020 51.21554} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.58176 10.09020 51.21554} {17.12666 11.65478 52.09697} radius 0.26000 resolution 10
graphics $m cylinder {18.37500 3.10700 51.38100} {17.24788 6.98193 53.56401} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.24788 6.98193 53.56401} {16.80956 8.48884 54.41295} radius 0.26000 resolution 10
graphics $m cylinder {18.93600 0.67600 48.42100} {17.75777 4.72667 50.70301} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.75777 4.72667 50.70301} {17.29956 6.30193 51.59046} radius 0.26000 resolution 10
graphics $m cylinder {22.17100 2.51300 47.34400} {20.95191 6.70411 49.70514} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.95191 6.70411 49.70514} {20.47782 8.33399 50.62336} radius 0.26000 resolution 10
graphics $m cylinder {24.52800 0.43500 49.52800} {23.32381 4.57490 51.86028} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.32381 4.57490 51.86028} {22.85551 6.18486 52.76728} radius 0.26000 resolution 10
graphics $m cylinder {28.33800 0.58000 48.98500} {27.11996 4.76752 51.34411} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.11996 4.76752 51.34411} {26.64628 6.39599 52.26154} radius 0.26000 resolution 10
graphics $m cylinder {28.46000 -3.05200 47.72300} {27.27059 1.03709 50.02666} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.27059 1.03709 50.02666} {26.80804 2.62729 50.92253} radius 0.26000 resolution 10
graphics $m cylinder {25.37100 -2.76300 45.46600} {24.14465 1.45308 47.84120} radius 0.13000 resolution 8 filled yes
graphics $m cone {24.14465 1.45308 47.84120} {23.66774 3.09267 48.76489} radius 0.26000 resolution 10
graphics $m cylinder {25.90100 -3.66400 41.79100} {24.66859 0.57291 44.17793} radius 0.13000 resolution 8 filled yes
graphics $m cone {24.66859 0.57291 44.17793} {24.18932 2.22059 45.10619} radius 0.26000 resolution 10
graphics $m cylinder {24.18400 -1.17800 39.45900} {22.93893 3.10245 41.87046} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.93893 3.10245 41.87046} {22.45473 4.76706 42.80825} radius 0.26000 resolution 10
graphics $m cylinder {22.93000 -3.98400 37.16000} {21.71241 0.20195 39.51823} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.71241 0.20195 39.51823} {21.23891 1.82982 40.43531} radius 0.26000 resolution 10
graphics $m cylinder {22.45200 -6.92300 39.58200} {21.26695 -2.84891 41.87721} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.26695 -2.84891 41.87721} {20.80610 -1.26454 42.76979} radius 0.26000 resolution 10
graphics $m cylinder {21.19200 -5.12200 42.72900} {19.98759 -0.98135 45.06170} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.98759 -0.98135 45.06170} {19.51921 0.62890 45.96887} radius 0.26000 resolution 10
graphics $m cylinder {19.80500 -1.73000 41.53700} {18.60534 2.39432 43.86050} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.60534 2.39432 43.86050} {18.13881 3.99822 44.76409} radius 0.26000 resolution 10
graphics $m cylinder {18.26900 -2.95600 38.23400} {17.11774 1.00194 40.46377} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.11774 1.00194 40.46377} {16.67002 2.54113 41.33091} radius 0.26000 resolution 10
graphics $m cylinder {20.29600 -0.56700 36.02400} {19.14343 3.39542 38.25630} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.14343 3.39542 38.25630} {18.69521 4.93637 39.12441} radius 0.26000 resolution 10
graphics $m cylinder {20.71500 -1.43100 32.36100} {19.56140 2.53498 34.59530} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.56140 2.53498 34.59530} {19.11277 4.07731 35.46420} radius 0.26000 resolution 10
graphics $m cylinder {23.92000 -0.70200 30.37400} {22.79780 3.15603 32.54749} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.79780 3.15603 32.54749} {22.36139 4.65637 33.39273} radius 0.26000 resolution 10
graphics $m cylinder {22.51100 2.74600 29.42900} {21.36426 6.68840 31.65002} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.36426 6.68840 31.65002} {20.91830 8.22156 32.51375} radius 0.26000 resolution 10
graphics $m cylinder {21.64100 3.68500 33.04900} {20.43718 7.82362 35.38056} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.43718 7.82362 35.38056} {19.96903 9.43309 36.28728} radius 0.26000 resolution 10
graphics $m cylinder {25.27900 2.79600 33.89500} {24.07264 6.94337 36.23149} radius 0.13000 resolution 8 filled yes
graphics $m cone {24.07264 6.94337 36.23149} {23.60349 8.55624 37.14013} radius 0.26000 resolution 10
graphics $m cylinder {26.59200 5.10300 31.10300} {25.38647 9.24751 33.43788} radius 0.13000 resolution 8 filled yes
graphics $m cone {25.38647 9.24751 33.43788} {24.91765 10.85926 34.34589} radius 0.26000 resolution 10
graphics $m cylinder {24.18600 7.92700 32.11800} {22.96266 12.13275 34.48738} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.96266 12.13275 34.48738} {22.48691 13.76831 35.40880} radius 0.26000 resolution 10
graphics $m cylinder {25.28000 7.49100 35.76200} {24.03036 11.78714 38.18230} radius 0.13000 resolution 8 filled yes
graphics $m cone {24.03036 11.78714 38.18230} {23.54439 13.45786 39.12353} radius 0.26000 resolution 10
graphics $m cylinder {28.97900 7.76500 34.77500} {27.73488 12.04216 37.18461} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.73488 12.04216 37.18461} {27.25106 13.70550 38.12168} radius 0.26000 resolution 10
graphics $m cylinder {28.11400 10.89100 32.71000} {26.88092 15.13024 35.09824} radius 0.13000 resolution 8 filled yes
graphics $m cone {26.88092 15.13024 35.09824} {26.40138 16.77883 36.02701} radius 0.26000 resolution 10
graphics $m cylinder {26.20300 12.40700 35.68900} {24.94616 16.72789 38.12325} radius 0.13000 resolution 8 filled yes
graphics $m cone {24.94616 16.72789 38.12325} {24.45739 18.40824 39.06990} radius 0.26000 resolution 10
graphics $m cylinder {29.23300 11.65800 37.93600} {27.96820 16.00628 40.38568} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.96820 16.00628 40.38568} {27.47633 17.69727 41.33833} radius 0.26000 resolution 10
graphics $m cylinder {31.52800 13.42800 35.40200} {30.28512 17.70092 37.80922} radius 0.13000 resolution 8 filled yes
graphics $m cone {30.28512 17.70092 37.80922} {29.80178 19.36261 38.74536} radius 0.26000 resolution 10
graphics $m cylinder {29.20600 16.48300 35.36700} {27.98119 20.69377 37.73921} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.98119 20.69377 37.73921} {27.50488 22.33129 38.66174} radius 0.26000 resolution 10
graphics $m cylinder {28.69400 16.68100 39.18000} {27.45442 20.94258 41.58083} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.45442 20.94258 41.58083} {26.97236 22.59985 42.51449} radius 0.26000 resolution 10
graphics $m cylinder {32.42100 16.21400 39.96100} {31.18070 20.47804 42.36322} radius 0.13000 resolution 8 filled yes
graphics $m cone {31.18070 20.47804 42.36322} {30.69836 22.13627 43.29741} radius 0.26000 resolution 10
graphics $m cylinder {33.77700 18.14500 36.89800} {32.59851 22.19653 39.18050} radius 0.13000 resolution 8 filled yes
graphics $m cone {32.59851 22.19653 39.18050} {32.14021 23.77213 40.06814} radius 0.26000 resolution 10
graphics $m cylinder {35.97800 15.17000 35.83900} {34.83943 19.08429 38.04419} radius 0.13000 resolution 8 filled yes
graphics $m cone {34.83943 19.08429 38.04419} {34.39666 20.60652 38.90176} radius 0.26000 resolution 10
graphics $m cylinder {36.40000 12.98900 32.72300} {35.24631 16.95529 34.95748} radius 0.13000 resolution 8 filled yes
graphics $m cone {35.24631 16.95529 34.95748} {34.79765 18.49774 35.82644} radius 0.26000 resolution 10
graphics $m cylinder {36.06300 9.22200 33.31000} {34.86464 13.34184 35.63099} radius 0.13000 resolution 8 filled yes
graphics $m cone {34.86464 13.34184 35.63099} {34.39861 14.94401 36.53359} radius 0.26000 resolution 10
graphics $m cylinder {37.91200 7.26000 30.54000} {36.73448 11.30822 32.82063} radius 0.13000 resolution 8 filled yes
graphics $m cone {36.73448 11.30822 32.82063} {36.27655 12.88253 33.70755} radius 0.26000 resolution 10
graphics $m cylinder {35.85700 4.40400 28.95800} {34.69752 8.39017 31.20368} radius 0.13000 resolution 8 filled yes
graphics $m cone {34.69752 8.39017 31.20368} {34.24662 9.94035 32.07700} radius 0.26000 resolution 10
graphics $m cylinder {38.34900 1.76300 30.29000} {37.18826 5.75352 32.53813} radius 0.13000 resolution 8 filled yes
graphics $m cone {37.18826 5.75352 32.53813} {36.73686 7.30540 33.41240} radius 0.26000 resolution 10
graphics $m cylinder {37.69100 3.05700 33.84900} {36.48960 7.18731 36.17588} radius 0.13000 resolution 8 filled yes
graphics $m cone {36.48960 7.18731 36.17588} {36.02239 8.79354 37.08078} radius 0.26000 resolution 10
graphics $m cylinder {33.93200 3.64700 33.30300} {32.72725 7.78882 35.63636} radius 0.13000 resolution 8 filled yes
graphics $m cone {32.72725 7.78882 35.63636} {32.25874 9.39952 36.54378} radius 0.26000 resolution 10
graphics $m cylinder {33.57200 -0.09000 32.35800} {32.37384 4.02915 34.67860} radius 0.13000 resolution 8 filled yes
graphics $m cone {32.37384 4.02915 34.67860} {31.90789 5.63105 35.58105} radius 0.26000 resolution 10
graphics $m cylinder {34.99100 -0.94400 35.86400} {33.77875 3.22361 38.21189} radius 0.13000 resolution 8 filled yes
graphics $m cone {33.77875 3.22361 38.21189} {33.30732 4.84435 39.12497} radius 0.26000 resolution 10
graphics $m cylinder {32.44300 1.31700 37.66200} {31.20411 5.57618 40.06148} radius 0.13000 resolution 8 filled yes
graphics $m cone {31.20411 5.57618 40.06148} {30.72232 7.23253 40.99461} radius 0.26000 resolution 10
graphics $m cylinder {29.91500 -1.53300 38.15400} {28.68439 2.69774 40.53746} radius 0.13000 resolution 8 filled yes
graphics $m cone {28.68439 2.69774 40.53746} {28.20582 4.34302 41.46436} radius 0.26000 resolution 10
graphics $m cylinder {29.20800 -0.96200 41.90100} {27.96054 3.32666 44.31709} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.96054 3.32666 44.31709} {27.47542 4.99447 45.25668} radius 0.26000 resolution 10
graphics $m cylinder {28.44200 2.01300 44.19400} {27.17477 6.36961 46.64837} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.17477 6.36961 46.64837} {26.68196 8.06385 47.60285} radius 0.26000 resolution 10
graphics $m cylinder {31.83100 1.50500 45.92500} {30.57797 5.81280 48.35187} radius 0.13000 resolution 8 filled yes
graphics $m cone {30.57797 5.81280 48.35187} {30.09068 7.48806 49.29566} radius 0.26000 resolution 10
graphics $m cylinder {33.72000 1.49600 42.58100} {32.46004 5.82764 45.02130} radius 0.13000 resolution 8 filled yes
graphics $m cone {32.46004 5.82764 45.02130} {31.97005 7.51216 45.97031} radius 0.26000 resolution 10
graphics $m cylinder {32.10600 4.87200 41.70800} {30.83202 9.25183 44.17545} radius 0.13000 resolution 8 filled yes
graphics $m cone {30.83202 9.25183 44.17545} {30.33658 10.95509 45.13501} radius 0.26000 resolution 10
graphics $m cylinder {32.97700 6.31500 45.16700} {31.70490 10.68837 47.63081} radius 0.13000 resolution 8 filled yes
graphics $m cone {31.70490 10.68837 47.63081} {31.21019 12.38913 48.58896} radius 0.26000 resolution 10
graphics $m cylinder {36.57900 4.99500 44.95100} {35.32520 9.30544 47.37936} radius 0.13000 resolution 8 filled yes
graphics $m cone {35.32520 9.30544 47.37936} {34.83762 10.98172 48.32372} radius 0.26000 resolution 10
graphics $m cylinder {37.05500 6.42400 41.42600} {35.79280 10.76335 43.87064} radius 0.13000 resolution 8 filled yes
graphics $m cone {35.79280 10.76335 43.87064} {35.30194 12.45087 44.82134} radius 0.26000 resolution 10
graphics $m cylinder {35.75800 9.91300 42.37100} {34.49321 14.26123 44.82065} radius 0.13000 resolution 8 filled yes
graphics $m cone {34.49321 14.26123 44.82065} {34.00135 15.95221 45.77329} radius 0.26000 resolution 10
graphics $m cylinder {37.83200 9.95500 45.59700} {36.60394 14.17698 47.97552} radius 0.13000 resolution 8 filled yes
graphics $m cone {36.60394 14.17698 47.97552} {36.12636 15.81886 48.90050} radius 0.26000 resolution 10
graphics $m cylinder {40.95900 8.92400 43.59500} {39.80477 12.89214 45.83052} radius 0.13000 resolution 8 filled yes
graphics $m cone {39.80477 12.89214 45.83052} {39.35590 14.43531 46.69989} radius 0.26000 resolution 10
graphics $m cylinder {40.50400 11.56400 40.84100} {39.47197 15.11203 42.83984} radius 0.13000 resolution 8 filled yes
graphics $m cone {39.47197 15.11203 42.83984} {39.07063 16.49181 43.61717} radius 0.26000 resolution 10
graphics $m cylinder {38.98600 14.58900 42.64500} {38.44810 16.43826 43.68681} radius 0.13000 resolution 8 filled yes
graphics $m cone {38.44810 16.43826 43.68681} {38.23891 17.15741 44.09196} radius 0.26000 resolution 10
graphics $m cylinder {41.89400 16.83100 43.53500} {41.62756 17.74701 44.05105} radius 0.12051 resolution 8 filled yes
graphics $m cone {41.62756 17.74701 44.05105} {41.52394 18.10324 44.25174} radius 0.24102 resolution 10
graphics $m cylinder {18.19100 26.47600 52.79400} {17.83386 27.70383 53.48572} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.83386 27.70383 53.48572} {17.69497 28.18132 53.75472} radius 0.26000 resolution 10
graphics $m cylinder {15.24700 28.87400 53.09600} {14.59862 31.10306 54.35178} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.59862 31.10306 54.35178} {14.34648 31.96992 54.84014} radius 0.26000 resolution 10
graphics $m cylinder {11.89400 27.95300 51.50000} {10.95467 31.18234 53.31930} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.95467 31.18234 53.31930} {10.58937 32.43819 54.02681} radius 0.26000 resolution 10
graphics $m cylinder {12.72700 30.72300 48.96800} {11.78057 33.97675 50.80106} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.78057 33.97675 50.80106} {11.41251 35.24210 51.51391} radius 0.26000 resolution 10
graphics $m cylinder {16.11900 29.09500 48.13100} {15.16717 32.36732 49.97452} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.16717 32.36732 49.97452} {14.79701 33.63988 50.69144} radius 0.26000 resolution 10
graphics $m cylinder {14.52600 25.60100 47.78700} {13.55273 28.94702 49.67203} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.55273 28.94702 49.67203} {13.17424 30.24825 50.40510} radius 0.26000 resolution 10
graphics $m cylinder {11.65700 26.91500 45.58900} {10.66982 30.30884 47.50098} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.66982 30.30884 47.50098} {10.28591 31.62867 48.24453} radius 0.26000 resolution 10
graphics $m cylinder {14.09300 28.89500 43.36400} {13.11419 32.26006 45.25976} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.11419 32.26006 45.25976} {12.73354 33.56869 45.99700} radius 0.26000 resolution 10
graphics $m cylinder {16.33400 25.80600 43.05600} {15.36473 29.13825 44.93328} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.36473 29.13825 44.93328} {14.98780 30.43412 45.66333} radius 0.26000 resolution 10
graphics $m cylinder {13.38400 23.61500 41.90400} {12.40824 26.96956 43.79385} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.40824 26.96956 43.79385} {12.02878 28.27411 44.52879} radius 0.26000 resolution 10
graphics $m cylinder {12.24200 26.35200 39.44500} {11.26350 29.71601 41.34017} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.26350 29.71601 41.34017} {10.88297 31.02424 42.07718} radius 0.26000 resolution 10
graphics $m cylinder {15.77100 26.59800 37.94300} {14.80816 29.90816 39.80784} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.80816 29.90816 39.80784} {14.43372 31.19545 40.53305} radius 0.26000 resolution 10
graphics $m cylinder {16.13200 22.78400 37.67400} {15.18565 26.03748 39.50690} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.18565 26.03748 39.50690} {14.81762 27.30272 40.21970} radius 0.26000 resolution 10
graphics $m cylinder {12.61400 22.19100 36.18500} {11.67235 25.42832 38.00880} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.67235 25.42832 38.00880} {11.30615 26.68727 38.71805} radius 0.26000 resolution 10
graphics $m cylinder {12.71900 25.08500 33.67300} {11.77549 28.32869 35.50039} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.77549 28.32869 35.50039} {11.40857 29.59012 36.21104} radius 0.26000 resolution 10
graphics $m cylinder {16.49500 24.56500 32.94900} {15.58178 27.70457 34.71773} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.58178 27.70457 34.71773} {15.22664 28.92552 35.40557} radius 0.26000 resolution 10
graphics $m cylinder {17.15600 28.27600 33.56100} {16.24334 31.41363 35.32864} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.24334 31.41363 35.32864} {15.88842 32.63382 36.01605} radius 0.26000 resolution 10
graphics $m cylinder {20.08800 29.70900 35.53300} {19.19576 32.77644 37.26110} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.19576 32.77644 37.26110} {18.84878 33.96933 37.93313} radius 0.26000 resolution 10
graphics $m cylinder {19.50500 30.52700 39.21900} {18.60440 33.62319 40.96329} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.60440 33.62319 40.96329} {18.25416 34.82726 41.64163} radius 0.26000 resolution 10
graphics $m cylinder {20.35300 34.19500 38.42100} {19.48679 37.17295 40.09868} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.48679 37.17295 40.09868} {19.14993 38.33104 40.75111} radius 0.26000 resolution 10
graphics $m cylinder {17.26700 34.33200 36.08500} {16.36059 37.44816 37.84054} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.36059 37.44816 37.84054} {16.00810 38.65999 38.52325} radius 0.26000 resolution 10
graphics $m cylinder {14.93300 32.95000 38.85200} {13.99439 36.17684 40.66990} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.99439 36.17684 40.66990} {13.62938 37.43173 41.37686} radius 0.26000 resolution 10
graphics $m cylinder {14.00100 36.36400 40.31400} {13.07237 39.55653 42.11257} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.07237 39.55653 42.11257} {12.71124 40.79807 42.81201} radius 0.26000 resolution 10
graphics $m cylinder {11.05200 36.71100 42.76600} {10.11346 39.93762 44.58377} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.11346 39.93762 44.58377} {9.74847 41.19241 45.29068} radius 0.26000 resolution 10
graphics $m cylinder {8.97000 38.71000 40.23100} {8.05439 41.85779 42.00436} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.05439 41.85779 42.00436} {7.69832 43.08194 42.69400} radius 0.26000 resolution 10
graphics $m cylinder {9.77200 36.46100 37.22700} {8.82707 39.70957 39.05714} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.82707 39.70957 39.05714} {8.45960 40.97291 39.76886} radius 0.26000 resolution 10
graphics $m cylinder {6.75900 34.99600 35.39400} {5.80947 38.26041 37.23306} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.80947 38.26041 37.23306} {5.44020 39.52990 37.94825} radius 0.26000 resolution 10
graphics $m cylinder {7.27700 31.30900 34.53400} {6.31749 34.60772 36.39239} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.31749 34.60772 36.39239} {5.94434 35.89055 37.11510} radius 0.26000 resolution 10
graphics $m cylinder {5.75400 31.76300 31.03800} {4.81593 34.98799 32.85485} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.81593 34.98799 32.85485} {4.45113 36.24216 33.56141} radius 0.26000 resolution 10
graphics $m cylinder {6.67600 35.39300 30.17500} {5.76485 38.52545 31.93972} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.76485 38.52545 31.93972} {5.41052 39.74362 32.62599} radius 0.26000 resolution 10
graphics $m cylinder {10.15800 35.70200 31.77100} {9.23143 38.88746 33.56558} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.23143 38.88746 33.56558} {8.87110 40.12624 34.26347} radius 0.26000 resolution 10
graphics $m cylinder {11.46800 32.09700 32.16300} {10.54535 35.26899 33.94999} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.54535 35.26899 33.94999} {10.18654 36.50254 34.64494} radius 0.26000 resolution 10
graphics $m cylinder {10.01400 30.67800 28.89600} {9.12885 33.72106 30.61036} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.12885 33.72106 30.61036} {8.78463 34.90447 31.27705} radius 0.26000 resolution 10
graphics $m cylinder {7.98700 27.91200 30.61000} {7.10026 30.96053 32.32744} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.10026 30.96053 32.32744} {6.75542 32.14607 32.99534} radius 0.26000 resolution 10
graphics $m cylinder {5.07300 26.38000 28.72600} {4.18397 29.43642 30.44789} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.18397 29.43642 30.44789} {3.83823 30.62503 31.11751} radius 0.26000 resolution 10
graphics $m cylinder {1.82100 25.22800 30.41500} {0.95265 28.21332 32.09683} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.95265 28.21332 32.09683} {0.61496 29.37427 32.75087} radius 0.26000 resolution 10
graphics $m cylinder {3.34200 21.73600 30.94800} {2.45292 24.79256 32.66997} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.45292 24.79256 32.66997} {2.10717 25.98122 33.33962} radius 0.26000 resolution 10
graphics $m cylinder {6.56100 23.09900 32.53200} {5.63148 26.29460 34.33230} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.63148 26.29460 34.33230} {5.27000 27.53733 35.03241} radius 0.26000 resolution 10
graphics $m cylinder {4.27500 25.05500 34.92200} {3.34453 28.25387 36.72414} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.34453 28.25387 36.72414} {2.98268 29.49788 37.42497} radius 0.26000 resolution 10
graphics $m cylinder {2.33300 21.85900 35.84000} {1.40088 25.06354 37.64534} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.40088 25.06354 37.64534} {1.03839 26.30976 38.34741} radius 0.26000 resolution 10
graphics $m cylinder {5.57700 19.82700 36.23800} {4.63211 23.07545 38.06807} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.63211 23.07545 38.06807} {4.26465 24.33874 38.77976} radius 0.26000 resolution 10
graphics $m cylinder {7.00100 22.64500 38.42400} {6.03706 25.95896 40.29097} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.03706 25.95896 40.29097} {5.66219 27.24772 41.01702} radius 0.26000 resolution 10
graphics $m cylinder {3.88100 22.61600 40.66600} {2.92014 25.91935 42.52700} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.92014 25.91935 42.52700} {2.54647 27.20399 43.25072} radius 0.26000 resolution 10
graphics $m cylinder {4.17600 18.78800 40.89100} {3.22312 22.06393 42.73655} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.22312 22.06393 42.73655} {2.85255 23.33790 43.45426} radius 0.26000 resolution 10
graphics $m cylinder {7.90600 19.07600 41.79800} {6.93547 22.41261 43.67773} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.93547 22.41261 43.67773} {6.55804 23.71017 44.40874} radius 0.26000 resolution 10
graphics $m cylinder {6.99600 21.67200 44.49300} {6.01933 25.02969 46.38461} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.01933 25.02969 46.38461} {5.63952 26.33546 47.12024} radius 0.26000 resolution 10
graphics $m cylinder {4.35300 19.24700 45.90200} {3.39370 22.54497 47.75997} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.39370 22.54497 47.75997} {3.02064 23.82752 48.48251} radius 0.26000 resolution 10
graphics $m cylinder {6.95100 16.42500 46.02500} {6.00569 19.67489 47.85588} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.00569 19.67489 47.85588} {5.63807 20.93873 48.56789} radius 0.26000 resolution 10
graphics $m cylinder {9.81300 18.52500 47.53100} {8.85577 21.81589 49.38497} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.85577 21.81589 49.38497} {8.48351 23.09567 50.10597} radius 0.26000 resolution 10
graphics $m cylinder {7.56000 20.14800 50.18700} {6.60280 23.43878 52.04092} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.60280 23.43878 52.04092} {6.23055 24.71853 52.76189} radius 0.26000 resolution 10
graphics $m cylinder {5.28900 17.07400 50.78900} {4.37889 20.20289 52.55171} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.37889 20.20289 52.55171} {4.02495 21.41968 53.23721} radius 0.26000 resolution 10
graphics $m cylinder {2.11000 19.13900 50.14400} {1.23357 22.15208 51.84147} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.23357 22.15208 51.84147} {0.89274 23.32384 52.50160} radius 0.26000 resolution 10
graphics $m cylinder {-0.88800 18.96000 47.77300} {-1.77763 22.01847 49.49604} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.77763 22.01847 49.49604} {-2.12360 23.20787 50.16611} radius 0.26000 resolution 10
graphics $m cylinder {-1.51100 22.11200 45.69500} {-2.43286 25.28127 47.48046} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.43286 25.28127 47.48046} {-2.79136 26.51376 48.17481} radius 0.26000 resolution 10
graphics $m cylinder {-5.21100 22.28100 44.58000} {-6.11772 25.39823 46.33615} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.11772 25.39823 46.33615} {-6.47034 26.61049 47.01909} radius 0.26000 resolution 10
graphics $m cylinder {-5.72400 23.05100 40.84000} {-6.61651 26.11936 42.56861} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.61651 26.11936 42.56861} {-6.96359 27.31261 43.24085} radius 0.26000 resolution 10
graphics $m cylinder {-7.47500 26.39600 41.68300} {-8.36751 29.46438 43.41162} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.36751 29.46438 43.41162} {-8.71460 30.65764 44.08386} radius 0.26000 resolution 10
graphics $m cylinder {-4.32400 27.46500 43.60700} {-5.24939 30.64641 45.39930} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.24939 30.64641 45.39930} {-5.60926 31.88362 46.09630} radius 0.26000 resolution 10
graphics $m cylinder {-1.86000 25.90500 41.10000} {-2.78855 29.09726 42.89841} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.78855 29.09726 42.89841} {-3.14965 30.33869 43.59779} radius 0.26000 resolution 10
graphics $m cylinder {-3.43500 28.10000 38.32900} {-4.35866 31.27546 40.11795} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.35866 31.27546 40.11795} {-4.71786 32.51036 40.81365} radius 0.26000 resolution 10
graphics $m cylinder {-2.46600 31.19600 40.45200} {-3.39997 34.40692 42.26093} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.39997 34.40692 42.26093} {-3.76319 35.65561 42.96440} radius 0.26000 resolution 10
graphics $m cylinder {1.19500 30.04500 40.79200} {0.23908 33.33136 42.64343} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.23908 33.33136 42.64343} {-0.13266 34.60939 43.36342} radius 0.26000 resolution 10
graphics $m cylinder {2.34200 31.98300 37.68300} {1.39240 35.24762 39.52218} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.39240 35.24762 39.52218} {1.02312 36.51720 40.23742} radius 0.26000 resolution 10
graphics $m cylinder {5.41100 33.70800 39.25000} {4.44791 37.01902 41.11532} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.44791 37.01902 41.11532} {4.07338 38.30663 41.84072} radius 0.26000 resolution 10
graphics $m cylinder {8.38300 32.70300 41.44800} {7.40482 36.06589 43.34254} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.40482 36.06589 43.34254} {7.02442 37.37368 44.07931} radius 0.26000 resolution 10
graphics $m cylinder {6.96900 34.86400 44.28600} {6.00152 38.19011 46.15982} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.00152 38.19011 46.15982} {5.62528 39.48360 46.88853} radius 0.26000 resolution 10
graphics $m cylinder {3.50900 33.21700 44.03900} {2.53604 36.56196 45.92344} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.53604 36.56196 45.92344} {2.15766 37.86278 46.65628} radius 0.26000 resolution 10
graphics $m cylinder {5.17100 29.77000 44.42200} {4.18749 33.15120 46.32686} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.18749 33.15120 46.32686} {3.80502 34.46612 47.06764} radius 0.26000 resolution 10
graphics $m cylinder {7.24700 30.98400 47.43000} {6.26398 34.36353 49.33392} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.26398 34.36353 49.33392} {5.88170 35.67780 50.07433} radius 0.26000 resolution 10
graphics $m cylinder {4.17400 32.60800 49.06400} {3.20552 35.93756 50.93976} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.20552 35.93756 50.93976} {2.82888 37.23239 51.66923} radius 0.26000 resolution 10
graphics $m cylinder {2.04600 29.45200 48.56200} {1.07083 32.80453 50.45071} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.07083 32.80453 50.45071} {0.69160 34.10830 51.18520} radius 0.26000 resolution 10
graphics $m cylinder {4.68800 27.10400 50.06200} {3.71053 30.46445 51.95517} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.71053 30.46445 51.95517} {3.33040 31.77130 52.69140} radius 0.26000 resolution 10
graphics $m cylinder {5.31700 29.48700 53.00300} {4.36962 32.74402 54.83790} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.36962 32.74402 54.83790} {4.00119 34.01064 55.55147} radius 0.26000 resolution 10
graphics $m cylinder {1.52100 29.69400 53.64400} {0.63419 32.74276 55.36157} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.63419 32.74276 55.36157} {0.28932 33.92839 56.02952} radius 0.26000 resolution 10
graphics $m cylinder {0.91500 25.89900 53.50800} {0.12701 28.60804 55.03418} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.12701 28.60804 55.03418} {-0.17943 29.66156 55.62770} radius 0.26000 resolution 10
graphics $m cylinder {4.09100 24.34800 55.00200} {3.69322 25.71554 55.77243} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.69322 25.71554 55.77243} {3.53852 26.24736 56.07204} radius 0.26000 resolution 10
graphics $m cylinder {-7.06500 36.87700 -46.60100} {-7.41534 38.08143 -45.92247} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.41534 38.08143 -45.92247} {-7.55158 38.54982 -45.65859} radius 0.26000 resolution 10
graphics $m cylinder {-10.85300 37.17300 -46.32100} {-11.48731 39.35371 -45.09246} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.48731 39.35371 -45.09246} {-11.73399 40.20176 -44.61470} radius 0.26000 resolution 10
graphics $m cylinder {-12.51800 36.77100 -42.90100} {-13.43345 39.91822 -41.12796} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.43345 39.91822 -41.12796} {-13.78945 41.14214 -40.43844} radius 0.26000 resolution 10
graphics $m cylinder {-13.80400 33.43000 -44.29900} {-14.72796 36.60650 -42.50947} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.72796 36.60650 -42.50947} {-15.08728 37.84180 -41.81354} radius 0.26000 resolution 10
graphics $m cylinder {-10.23000 32.29400 -45.19200} {-11.15849 35.48605 -43.39370} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.15849 35.48605 -43.39370} {-11.51956 36.72741 -42.69437} radius 0.26000 resolution 10
graphics $m cylinder {-8.86800 33.37100 -41.75000} {-9.81773 36.63610 -39.91055} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.81773 36.63610 -39.91055} {-10.18707 37.90586 -39.19521} radius 0.26000 resolution 10
graphics $m cylinder {-11.75400 31.65400 -39.86600} {-12.71714 34.96521 -38.00058} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.71714 34.96521 -38.00058} {-13.09170 36.25290 -37.27513} radius 0.26000 resolution 10
graphics $m cylinder {-11.36700 28.43100 -41.92600} {-12.32114 31.71123 -40.07802} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.32114 31.71123 -40.07802} {-12.69219 32.98688 -39.35937} radius 0.26000 resolution 10
graphics $m cylinder {-7.58600 28.48300 -41.30300} {-8.53126 31.73272 -39.47222} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.53126 31.73272 -39.47222} {-8.89886 32.99649 -38.76025} radius 0.26000 resolution 10
graphics $m cylinder {-8.09100 28.76500 -37.49500} {-9.04190 32.03412 -35.65329} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.04190 32.03412 -35.65329} {-9.41170 33.30544 -34.93706} radius 0.26000 resolution 10
graphics $m cylinder {-10.75300 25.98000 -37.58200} {-11.70718 29.26038 -35.73395} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.70718 29.26038 -35.73395} {-12.07825 30.53608 -35.01526} radius 0.26000 resolution 10
graphics $m cylinder {-8.37900 23.65700 -39.51600} {-9.31852 26.88699 -37.69633} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.31852 26.88699 -37.69633} {-9.68389 28.14310 -36.98868} radius 0.26000 resolution 10
graphics $m cylinder {-5.42500 24.42200 -37.18000} {-6.34704 27.59189 -35.39419} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.34704 27.59189 -35.39419} {-6.70561 28.82463 -34.69971} radius 0.26000 resolution 10
graphics $m cylinder {-7.44900 24.06600 -33.91300} {-8.36845 27.22699 -32.13220} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.36845 27.22699 -32.13220} {-8.72601 28.45626 -31.43967} radius 0.26000 resolution 10
graphics $m cylinder {-9.33500 20.88700 -34.92300} {-10.25572 24.05235 -33.13974} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.25572 24.05235 -33.13974} {-10.61378 25.28333 -32.44625} radius 0.26000 resolution 10
graphics $m cylinder {-6.26600 19.45400 -36.80800} {-7.15829 22.52161 -35.07981} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.15829 22.52161 -35.07981} {-7.50529 23.71456 -34.40774} radius 0.26000 resolution 10
graphics $m cylinder {-8.43700 18.78400 -39.88800} {-9.32784 21.84664 -38.16261} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.32784 21.84664 -38.16261} {-9.67428 23.03766 -37.49163} radius 0.26000 resolution 10
graphics $m cylinder {-7.44800 19.48900 -43.50500} {-8.32145 22.49184 -41.81330} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.32145 22.49184 -41.81330} {-8.66112 23.65960 -41.15542} radius 0.26000 resolution 10
graphics $m cylinder {-8.56100 22.80900 -45.02400} {-9.44058 25.83291 -43.32043} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.44058 25.83291 -43.32043} {-9.78264 27.00887 -42.65793} radius 0.26000 resolution 10
graphics $m cylinder {-10.53400 20.81500 -47.66200} {-11.38148 23.72856 -46.02060} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.38148 23.72856 -46.02060} {-11.71105 24.86161 -45.38228} radius 0.26000 resolution 10
graphics $m cylinder {-12.73500 19.35700 -44.82800} {-13.62066 22.40181 -43.11266} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.62066 22.40181 -43.11266} {-13.96508 23.58590 -42.44558} radius 0.26000 resolution 10
graphics $m cylinder {-13.49500 22.88100 -43.41500} {-14.41289 26.03663 -41.63723} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.41289 26.03663 -41.63723} {-14.76985 27.26381 -40.94587} radius 0.26000 resolution 10
graphics $m cylinder {-16.61400 23.48000 -45.55600} {-17.52098 26.59810 -43.79937} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.52098 26.59810 -43.79937} {-17.87369 27.81069 -43.11623} radius 0.26000 resolution 10
graphics $m cylinder {-19.02300 26.37100 -44.74200} {-19.93965 29.52236 -42.96663} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.93965 29.52236 -42.96663} {-20.29613 30.74789 -42.27620} radius 0.26000 resolution 10
graphics $m cylinder {-21.83000 23.95300 -43.70400} {-22.72445 27.02805 -41.97162} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.72445 27.02805 -41.97162} {-23.07230 28.22391 -41.29791} radius 0.26000 resolution 10
graphics $m cylinder {-19.57000 21.62600 -41.65100} {-20.49247 24.79737 -39.86435} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.49247 24.79737 -39.86435} {-20.85121 26.03069 -39.16955} radius 0.26000 resolution 10
graphics $m cylinder {-20.60100 21.08600 -38.01000} {-21.52814 24.27342 -36.21431} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.52814 24.27342 -36.21431} {-21.88869 25.51297 -35.51599} radius 0.26000 resolution 10
graphics $m cylinder {-17.60100 21.22300 -35.65700} {-18.53862 24.44645 -33.84102} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.53862 24.44645 -33.84102} {-18.90325 25.70001 -33.13480} radius 0.26000 resolution 10
graphics $m cylinder {-18.87100 18.22300 -33.62800} {-19.78773 21.37464 -31.85247} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.78773 21.37464 -31.85247} {-20.14424 22.60028 -31.16198} radius 0.26000 resolution 10
graphics $m cylinder {-20.76400 16.15600 -36.25000} {-21.65461 19.21783 -34.52507} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.65461 19.21783 -34.52507} {-22.00095 20.40854 -33.85426} radius 0.26000 resolution 10
graphics $m cylinder {-18.58200 16.70300 -39.36700} {-19.48810 19.81807 -37.61207} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.48810 19.81807 -37.61207} {-19.84047 21.02949 -36.92960} radius 0.26000 resolution 10
graphics $m cylinder {-15.11800 17.78300 -38.06000} {-16.01994 20.88378 -36.31313} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.01994 20.88378 -36.31313} {-16.37069 22.08964 -35.63379} radius 0.26000 resolution 10
graphics $m cylinder {-15.02400 15.50900 -34.95600} {-15.89006 18.48644 -33.27861} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.89006 18.48644 -33.27861} {-16.22686 19.64433 -32.62629} radius 0.26000 resolution 10
graphics $m cylinder {-14.56300 18.38400 -32.46300} {-15.43115 21.36862 -30.78156} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.43115 21.36862 -30.78156} {-15.76876 22.52931 -30.12767} radius 0.26000 resolution 10
graphics $m cylinder {-15.47300 17.77900 -28.83100} {-16.34147 20.76472 -27.14894} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.34147 20.76472 -27.14894} {-16.67921 21.92584 -26.49481} radius 0.26000 resolution 10
graphics $m cylinder {-17.03800 20.46200 -26.57700} {-17.88377 23.36968 -24.93891} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.88377 23.36968 -24.93891} {-18.21268 24.50044 -24.30188} radius 0.26000 resolution 10
graphics $m cylinder {-13.52200 21.59100 -25.52000} {-14.38474 24.55702 -23.84904} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.38474 24.55702 -23.84904} {-14.72025 25.71047 -23.19922} radius 0.26000 resolution 10
graphics $m cylinder {-12.24700 21.89500 -29.12500} {-13.15366 25.01203 -27.36897} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.15366 25.01203 -27.36897} {-13.50626 26.22421 -26.68607} radius 0.26000 resolution 10
graphics $m cylinder {-15.32600 24.10100 -29.77200} {-16.23532 27.22716 -28.01082} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.23532 27.22716 -28.01082} {-16.58894 28.44289 -27.32592} radius 0.26000 resolution 10
graphics $m cylinder {-14.46600 26.34100 -26.75700} {-15.37499 29.46602 -24.99646} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.37499 29.46602 -24.99646} {-15.72848 30.68131 -24.31181} radius 0.26000 resolution 10
graphics $m cylinder {-10.75700 26.50600 -27.75000} {-11.67814 29.67278 -25.96594} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.67814 29.67278 -25.96594} {-12.03635 30.90431 -25.27214} radius 0.26000 resolution 10
graphics $m cylinder {-11.80800 27.37300 -31.33500} {-12.74920 30.60875 -29.51208} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.74920 30.60875 -29.51208} {-13.11522 31.86710 -28.80317} radius 0.26000 resolution 10
graphics $m cylinder {-14.05700 30.22100 -30.08200} {-14.99447 33.44395 -28.26630} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.99447 33.44395 -28.26630} {-15.35904 34.69731 -27.56019} radius 0.26000 resolution 10
graphics $m cylinder {-11.14900 31.44900 -27.88600} {-12.07749 34.64106 -26.08770} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.07749 34.64106 -26.08770} {-12.43857 35.88241 -25.38836} radius 0.26000 resolution 10
graphics $m cylinder {-8.74200 31.30000 -30.88800} {-9.68885 34.55517 -29.05415} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.68885 34.55517 -29.05415} {-10.05706 35.82107 -28.34098} radius 0.26000 resolution 10
graphics $m cylinder {-11.30500 33.27900 -32.96900} {-12.25826 36.55624 -31.12271} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.25826 36.55624 -31.12271} {-12.62898 37.83072 -30.40471} radius 0.26000 resolution 10
graphics $m cylinder {-11.50400 35.91900 -30.17000} {-12.44019 39.13752 -28.35679} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.44019 39.13752 -28.35679} {-12.80426 40.38917 -27.65165} radius 0.26000 resolution 10
graphics $m cylinder {-7.67400 36.19400 -30.11200} {-8.59566 39.36260 -28.32691} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.59566 39.36260 -28.32691} {-8.95409 40.59483 -27.63271} radius 0.26000 resolution 10
graphics $m cylinder {-7.18500 36.30100 -33.93900} {-8.11871 39.51100 -32.13059} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.11871 39.51100 -32.13059} {-8.48182 40.75934 -31.42732} radius 0.26000 resolution 10
graphics $m cylinder {-10.00100 38.85200 -34.47600} {-10.93515 42.06351 -32.66674} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.93515 42.06351 -32.66674} {-11.29842 43.31243 -31.96314} radius 0.26000 resolution 10
graphics $m cylinder {-9.45000 40.84200 -31.20900} {-10.33694 43.89123 -29.49116} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.33694 43.89123 -29.49116} {-10.68187 45.07705 -28.82311} radius 0.26000 resolution 10
graphics $m cylinder {-13.14100 40.42800 -30.20100} {-13.99660 43.36946 -28.54388} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.99660 43.36946 -28.54388} {-14.32933 44.51336 -27.89944} radius 0.26000 resolution 10
graphics $m cylinder {-15.06200 39.01400 -27.20600} {-15.92884 41.99413 -25.52709} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.92884 41.99413 -25.52709} {-16.26595 43.15306 -24.87419} radius 0.26000 resolution 10
graphics $m cylinder {-17.66800 36.34100 -28.05700} {-18.57020 39.44269 -26.30961} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.57020 39.44269 -26.30961} {-18.92106 40.64891 -25.63007} radius 0.26000 resolution 10
graphics $m cylinder {-20.37700 36.17300 -25.30200} {-21.26340 39.22037 -23.58521} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.26340 39.22037 -23.58521} {-21.60811 40.40545 -22.91758} radius 0.26000 resolution 10
graphics $m cylinder {-21.16600 32.60700 -24.05900} {-22.03698 35.60133 -22.37209} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.03698 35.60133 -22.37209} {-22.37569 36.76579 -21.71607} radius 0.26000 resolution 10
graphics $m cylinder {-24.79100 32.85100 -25.37800} {-25.66257 35.84738 -23.68994} radius 0.13000 resolution 8 filled yes
graphics $m cone {-25.66257 35.84738 -23.68994} {-26.00151 37.01264 -23.03347} radius 0.26000 resolution 10
graphics $m cylinder {-23.37700 33.55800 -28.88100} {-24.28048 36.66408 -27.13113} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.28048 36.66408 -27.13113} {-24.63183 37.87201 -26.45063} radius 0.26000 resolution 10
graphics $m cylinder {-20.46000 31.08000 -28.55900} {-21.36641 34.19618 -26.80345} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.36641 34.19618 -26.80345} {-21.71891 35.40802 -26.12073} radius 0.26000 resolution 10
graphics $m cylinder {-23.03300 28.26800 -27.89200} {-23.93423 31.36635 -26.14649} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.93423 31.36635 -26.14649} {-24.28471 32.57127 -25.46768} radius 0.26000 resolution 10
graphics $m cylinder {-24.60500 29.10800 -31.33300} {-25.51724 32.24421 -29.56616} radius 0.13000 resolution 8 filled yes
graphics $m cone {-25.51724 32.24421 -29.56616} {-25.87200 33.46385 -28.87906} radius 0.26000 resolution 10
graphics $m cylinder {-21.21400 28.86000 -33.14900} {-22.14683 32.06699 -31.34229} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.14683 32.06699 -31.34229} {-22.50960 33.31415 -30.63968} radius 0.26000 resolution 10
graphics $m cylinder {-21.67100 25.14100 -33.98700} {-22.59781 28.32730 -32.19194} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.59781 28.32730 -32.19194} {-22.95824 29.56642 -31.49386} radius 0.26000 resolution 10
graphics $m cylinder {-20.77300 25.34300 -37.72700} {-21.71291 28.57434 -35.90657} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.71291 28.57434 -35.90657} {-22.07844 29.83097 -35.19863} radius 0.26000 resolution 10
graphics $m cylinder {-18.03200 26.94500 -39.87200} {-18.98652 30.22654 -38.02329} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.98652 30.22654 -38.02329} {-19.35772 31.50270 -37.30435} radius 0.26000 resolution 10
graphics $m cylinder {-20.65000 29.30200 -41.39600} {-21.59372 32.54644 -39.56819} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.59372 32.54644 -39.56819} {-21.96073 33.80817 -38.85737} radius 0.26000 resolution 10
graphics $m cylinder {-21.91100 30.39400 -37.94000} {-22.85951 33.65490 -36.10291} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.85951 33.65490 -36.10291} {-23.22838 34.92303 -35.38849} radius 0.26000 resolution 10
graphics $m cylinder {-18.31500 31.32900 -36.96200} {-19.27493 34.62914 -35.10281} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.27493 34.62914 -35.10281} {-19.64823 35.91253 -34.37979} radius 0.26000 resolution 10
graphics $m cylinder {-17.80200 33.25700 -40.25400} {-18.76072 36.55300 -38.39714} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.76072 36.55300 -38.39714} {-19.13356 37.83478 -37.67503} radius 0.26000 resolution 10
graphics $m cylinder {-21.17300 35.06100 -39.87100} {-22.11824 38.31063 -38.04026} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.11824 38.31063 -38.04026} {-22.48583 39.57438 -37.32831} radius 0.26000 resolution 10
graphics $m cylinder {-20.42500 36.01700 -36.23300} {-21.37678 39.28915 -34.38958} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.37678 39.28915 -34.38958} {-21.74692 40.56165 -33.67269} radius 0.26000 resolution 10
graphics $m cylinder {-16.94300 37.42700 -37.03600} {-17.89715 40.70728 -35.18800} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.89715 40.70728 -35.18800} {-18.26821 41.98295 -34.46933} radius 0.26000 resolution 10
graphics $m cylinder {-18.27600 39.31400 -40.09900} {-19.20121 42.49481 -38.30704} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.20121 42.49481 -38.30704} {-19.56102 43.73179 -37.61016} radius 0.26000 resolution 10
graphics $m cylinder {-21.12000 40.78000 -37.95700} {-21.98573 43.75630 -36.28025} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.98573 43.75630 -36.28025} {-22.32240 44.91375 -35.62818} radius 0.26000 resolution 10
graphics $m cylinder {-18.86000 41.90000 -35.06100} {-19.62781 44.53965 -33.57391} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.62781 44.53965 -33.57391} {-19.92640 45.56617 -32.99560} radius 0.26000 resolution 10
graphics $m cylinder {-15.58100 42.93000 -36.75100} {-15.96866 44.26276 -36.00017} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.96866 44.26276 -36.00017} {-16.11942 44.78105 -35.70818} radius 0.26000 resolution 10
graphics $m cylinder {-16.00700 -56.42700 -8.73100} {-16.43082 -54.96995 -7.91015} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.43082 -54.96995 -7.91015} {-16.59564 -54.40332 -7.59093} radius 0.26000 resolution 10
graphics $m cylinder {-12.62900 -54.64500 -8.44400} {-13.25734 -52.48482 -7.22703} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.25734 -52.48482 -7.22703} {-13.50170 -51.64475 -6.75376} radius 0.26000 resolution 10
graphics $m cylinder {-13.55700 -53.09500 -11.82900} {-14.19183 -50.91250 -10.59945} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.19183 -50.91250 -10.59945} {-14.43871 -50.06375 -10.12129} radius 0.26000 resolution 10
graphics $m cylinder {-16.90100 -51.77500 -10.44000} {-17.53894 -49.58180 -9.20442} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.53894 -49.58180 -9.20442} {-17.78703 -48.72889 -8.72392} radius 0.26000 resolution 10
graphics $m cylinder {-15.20000 -50.38000 -7.27200} {-15.85340 -48.13366 -6.00649} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.85340 -48.13366 -6.00649} {-16.10750 -47.26008 -5.51434} radius 0.26000 resolution 10
graphics $m cylinder {-12.38300 -48.71600 -9.29100} {-13.04613 -46.43620 -8.00664} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.04613 -46.43620 -8.00664} {-13.30402 -45.54962 -7.50716} radius 0.26000 resolution 10
graphics $m cylinder {-14.88900 -47.19700 -11.78100} {-15.54606 -44.93808 -10.50840} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.54606 -44.93808 -10.50840} {-15.80158 -44.05961 -10.01350} radius 0.26000 resolution 10
graphics $m cylinder {-17.03200 -45.93600 -8.86900} {-17.68235 -43.70014 -7.60939} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.68235 -43.70014 -7.60939} {-17.93527 -42.83064 -7.11954} radius 0.26000 resolution 10
graphics $m cylinder {-14.01500 -44.18800 -7.24400} {-14.66952 -41.93782 -5.97632} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.66952 -41.93782 -5.97632} {-14.92406 -41.06275 -5.48334} radius 0.26000 resolution 10
graphics $m cylinder {-12.97900 -42.69900 -10.63900} {-13.63587 -40.44075 -9.36677} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.63587 -40.44075 -9.36677} {-13.89132 -39.56253 -8.87202} radius 0.26000 resolution 10
graphics $m cylinder {-16.51900 -41.32900 -11.21900} {-17.16513 -39.10766 -9.96757} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.16513 -39.10766 -9.96757} {-17.41640 -38.24380 -9.48090} radius 0.26000 resolution 10
graphics $m cylinder {-16.74300 -39.89100 -7.65900} {-17.37659 -37.71276 -6.43185} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.37659 -37.71276 -6.43185} {-17.62299 -36.86567 -5.95463} radius 0.26000 resolution 10
graphics $m cylinder {-13.21800 -38.31600 -7.68000} {-13.84935 -36.14546 -6.45719} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.84935 -36.14546 -6.45719} {-14.09488 -35.30136 -5.98165} radius 0.26000 resolution 10
graphics $m cylinder {-13.43900 -36.82700 -11.20100} {-14.07115 -34.65373 -9.97665} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.07115 -34.65373 -9.97665} {-14.31698 -33.80858 -9.50052} radius 0.26000 resolution 10
graphics $m cylinder {-17.19800 -35.95800 -10.78500} {-17.80948 -33.85577 -9.60067} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.80948 -33.85577 -9.60067} {-18.04728 -33.03824 -9.14010} radius 0.26000 resolution 10
graphics $m cylinder {-17.98800 -37.68000 -14.10800} {-18.59832 -35.58179 -12.92594} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.59832 -35.58179 -12.92594} {-18.83566 -34.76582 -12.46625} radius 0.26000 resolution 10
graphics $m cylinder {-20.95500 -39.98300 -14.76000} {-21.55321 -37.92641 -13.60138} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.55321 -37.92641 -13.60138} {-21.78585 -37.12662 -13.15081} radius 0.26000 resolution 10
graphics $m cylinder {-20.37800 -43.74500 -14.42300} {-20.98038 -41.67407 -13.25631} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.98038 -41.67407 -13.25631} {-21.21464 -40.86871 -12.80259} radius 0.26000 resolution 10
graphics $m cylinder {-21.35000 -44.11200 -18.12800} {-21.92900 -42.12146 -17.00660} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.92900 -42.12146 -17.00660} {-22.15416 -41.34737 -16.57050} radius 0.26000 resolution 10
graphics $m cylinder {-18.28700 -41.94500 -19.08600} {-18.89313 -39.86117 -17.91204} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.89313 -39.86117 -17.91204} {-19.12885 -39.05079 -17.45550} radius 0.26000 resolution 10
graphics $m cylinder {-15.88600 -44.15400 -17.00000} {-16.51567 -41.98926 -15.78046} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.51567 -41.98926 -15.78046} {-16.76054 -41.14742 -15.30619} radius 0.26000 resolution 10
graphics $m cylinder {-15.06100 -46.60400 -19.82600} {-15.68246 -44.46748 -18.62236} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.68246 -44.46748 -18.62236} {-15.92414 -43.63661 -18.15427} radius 0.26000 resolution 10
graphics $m cylinder {-12.10900 -49.05400 -19.50000} {-12.73841 -46.89015 -18.28096} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.73841 -46.89015 -18.28096} {-12.98318 -46.04865 -17.80688} radius 0.26000 resolution 10
graphics $m cylinder {-10.10700 -47.26800 -22.25100} {-10.72017 -45.15997 -21.06340} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.72017 -45.15997 -21.06340} {-10.95863 -44.34018 -20.60156} radius 0.26000 resolution 10
graphics $m cylinder {-10.85800 -43.71900 -21.01100} {-11.49128 -41.54183 -19.78445} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.49128 -41.54183 -19.78445} {-11.73756 -40.69516 -19.30746} radius 0.26000 resolution 10
graphics $m cylinder {-7.81000 -41.53100 -20.28800} {-8.44689 -39.34142 -19.05446} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.44689 -39.34142 -19.05446} {-8.69457 -38.48991 -18.57475} radius 0.26000 resolution 10
graphics $m cylinder {-8.21400 -39.57800 -17.03800} {-8.85831 -37.36292 -15.79010} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.85831 -37.36292 -15.79010} {-9.10887 -36.50150 -15.30480} radius 0.26000 resolution 10
graphics $m cylinder {-6.73600 -36.40100 -18.59900} {-7.36531 -34.23750 -17.38016} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.36531 -34.23750 -17.38016} {-7.61004 -33.39614 -16.90616} radius 0.26000 resolution 10
graphics $m cylinder {-7.78900 -36.69400 -22.27700} {-8.39935 -34.59569 -21.09488} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.39935 -34.59569 -21.09488} {-8.63670 -33.77968 -20.63517} radius 0.26000 resolution 10
graphics $m cylinder {-11.26600 -38.29900 -21.95900} {-11.88748 -36.16241 -20.75531} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.88748 -36.16241 -20.75531} {-12.12917 -35.33151 -20.28722} radius 0.26000 resolution 10
graphics $m cylinder {-12.44900 -37.55200 -18.37000} {-13.06698 -35.42743 -17.17309} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.06698 -35.42743 -17.17309} {-13.30731 -34.60121 -16.70762} radius 0.26000 resolution 10
graphics $m cylinder {-10.98300 -34.01000 -18.09300} {-11.57457 -31.97622 -16.94724} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.57457 -31.97622 -16.94724} {-11.80463 -31.18531 -16.50166} radius 0.26000 resolution 10
graphics $m cylinder {-8.83800 -34.79100 -15.01700} {-9.43147 -32.75072 -13.86757} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.43147 -32.75072 -13.86757} {-9.66226 -31.95727 -13.42057} radius 0.26000 resolution 10
graphics $m cylinder {-5.88200 -32.53900 -14.28300} {-6.47721 -30.49271 -13.13019} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.47721 -30.49271 -13.13019} {-6.70868 -29.69694 -12.68187} radius 0.26000 resolution 10
graphics $m cylinder {-2.57500 -33.81100 -12.80000} {-3.15266 -31.82507 -11.68119} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.15266 -31.82507 -11.68119} {-3.37730 -31.05276 -11.24610} radius 0.26000 resolution 10
graphics $m cylinder {-3.96300 -33.21800 -9.26400} {-4.55435 -31.18500 -8.11868} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.55435 -31.18500 -8.11868} {-4.78432 -30.39439 -7.67327} radius 0.26000 resolution 10
graphics $m cylinder {-7.22300 -35.13300 -9.92800} {-7.84486 -32.99509 -8.72357} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.84486 -32.99509 -8.72357} {-8.08670 -32.16368 -8.25518} radius 0.26000 resolution 10
graphics $m cylinder {-4.99500 -38.02700 -11.11800} {-5.61912 -35.88135 -9.90921} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.61912 -35.88135 -9.90921} {-5.86183 -35.04693 -9.43912} radius 0.26000 resolution 10
graphics $m cylinder {-2.94200 -37.90700 -7.86300} {-3.56551 -35.76343 -6.65538} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.56551 -35.76343 -6.65538} {-3.80798 -34.92982 -6.18576} radius 0.26000 resolution 10
graphics $m cylinder {-6.11400 -37.64100 -5.70200} {-6.74690 -35.46515 -4.47620} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.74690 -35.46515 -4.47620} {-6.99303 -34.61898 -3.99950} radius 0.26000 resolution 10
graphics $m cylinder {-7.61800 -40.59000 -7.64000} {-8.26522 -38.36490 -6.38645} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.26522 -38.36490 -6.38645} {-8.51692 -37.49958 -5.89896} radius 0.26000 resolution 10
graphics $m cylinder {-4.49200 -42.72200 -7.01300} {-5.13631 -40.50692 -5.76510} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.13631 -40.50692 -5.76510} {-5.38688 -39.64550 -5.27980} radius 0.26000 resolution 10
graphics $m cylinder {-4.66500 -41.73900 -3.30000} {-5.30319 -39.54494 -2.06394} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.30319 -39.54494 -2.06394} {-5.55138 -38.69170 -1.58325} radius 0.26000 resolution 10
graphics $m cylinder {-8.39800 -42.67900 -3.16700} {-9.04936 -40.43967 -1.90544} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.04936 -40.43967 -1.90544} {-9.30267 -39.56882 -1.41483} radius 0.26000 resolution 10
graphics $m cylinder {-7.55500 -46.05200 -4.81600} {-8.21098 -43.79678 -3.54549} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.21098 -43.79678 -3.54549} {-8.46609 -42.91975 -3.05140} radius 0.26000 resolution 10
graphics $m cylinder {-4.82800 -46.64400 -2.16700} {-5.47159 -44.43138 -0.92048} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.47159 -44.43138 -0.92048} {-5.72188 -43.57092 -0.43573} radius 0.26000 resolution 10
graphics $m cylinder {-7.32800 -45.87100 0.63500} {-7.96109 -43.69451 1.86116} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.96109 -43.69451 1.86116} {-8.20729 -42.84809 2.33801} radius 0.26000 resolution 10
graphics $m cylinder {-10.24900 -47.94500 -0.78900} {-10.89085 -45.73839 0.45413} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.89085 -45.73839 0.45413} {-11.14045 -44.88027 0.93757} radius 0.26000 resolution 10
graphics $m cylinder {-8.03500 -50.97700 -1.57700} {-8.67681 -48.77051 -0.33394} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.67681 -48.77051 -0.33394} {-8.92640 -47.91243 0.14948} radius 0.26000 resolution 10
graphics $m cylinder {-5.66600 -50.61000 1.45600} {-6.27421 -48.51904 2.63398} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.27421 -48.51904 2.63398} {-6.51073 -47.70589 3.09208} radius 0.26000 resolution 10
graphics $m cylinder {-2.56900 -50.66000 -0.82100} {-3.15380 -48.64950 0.31165} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.15380 -48.64950 0.31165} {-3.38123 -47.86764 0.75212} radius 0.26000 resolution 10
graphics $m cylinder {0.41600 -48.36500 -1.48800} {-0.17746 -46.32474 -0.33859} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.17746 -46.32474 -0.33859} {-0.40825 -45.53131 0.10841} radius 0.26000 resolution 10
graphics $m cylinder {0.92500 -47.36800 -5.14700} {0.30667 -45.24225 -3.94942} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.30667 -45.24225 -3.94942} {0.06621 -44.41557 -3.48370} radius 0.26000 resolution 10
graphics $m cylinder {4.61400 -46.39500 -5.77400} {4.00689 -44.30780 -4.59814} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.00689 -44.30780 -4.59814} {3.77079 -43.49611 -4.14086} radius 0.26000 resolution 10
graphics $m cylinder {5.08900 -43.08000 -7.68500} {4.49347 -41.03262 -6.53157} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.49347 -41.03262 -6.53157} {4.26187 -40.23641 -6.08302} radius 0.26000 resolution 10
graphics $m cylinder {6.73100 -44.92400 -10.65600} {6.13462 -42.87371 -9.50094} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.13462 -42.87371 -9.50094} {5.90270 -42.07638 -9.05175} radius 0.26000 resolution 10
graphics $m cylinder {3.55400 -47.06900 -10.97000} {2.93472 -44.93997 -9.77058} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.93472 -44.93997 -9.77058} {2.69389 -44.11201 -9.30413} radius 0.26000 resolution 10
graphics $m cylinder {1.13600 -44.18700 -10.18400} {0.51513 -42.05250 -8.98149} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.51513 -42.05250 -8.98149} {0.27368 -41.22241 -8.51385} radius 0.26000 resolution 10
graphics $m cylinder {2.62000 -42.23400 -13.17500} {2.00207 -40.10962 -11.97819} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.00207 -40.10962 -11.97819} {1.76176 -39.28347 -11.51277} radius 0.26000 resolution 10
graphics $m cylinder {1.55900 -45.21000 -15.42500} {0.93252 -43.05622 -14.21163} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.93252 -43.05622 -14.21163} {0.68889 -42.21864 -13.73977} radius 0.26000 resolution 10
graphics $m cylinder {-2.05800 -45.15700 -14.10200} {-2.69892 -42.95357 -12.86066} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.69892 -42.95357 -12.86066} {-2.94817 -42.09668 -12.37792} radius 0.26000 resolution 10
graphics $m cylinder {-3.28000 -42.79300 -16.86400} {-3.91648 -40.60484 -15.63126} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.91648 -40.60484 -15.63126} {-4.16400 -39.75388 -15.15186} radius 0.26000 resolution 10
graphics $m cylinder {-6.39400 -44.79700 -17.91700} {-7.04026 -42.57522 -16.66532} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.04026 -42.57522 -16.66532} {-7.29158 -41.71119 -16.17856} radius 0.26000 resolution 10
graphics $m cylinder {-9.32000 -46.56700 -16.18200} {-9.97725 -44.30744 -14.90904} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.97725 -44.30744 -14.90904} {-10.23285 -43.42872 -14.41399} radius 0.26000 resolution 10
graphics $m cylinder {-7.95800 -49.93900 -17.40800} {-8.60748 -47.70614 -16.15008} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.60748 -47.70614 -16.15008} {-8.86006 -46.83780 -15.66089} radius 0.26000 resolution 10
graphics $m cylinder {-4.45300 -49.20900 -16.02400} {-5.10601 -46.96401 -14.75925} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.10601 -46.96401 -14.75925} {-5.35996 -46.09096 -14.26740} radius 0.26000 resolution 10
graphics $m cylinder {-6.00400 -48.50400 -12.57700} {-6.66506 -46.23134 -11.29666} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.66506 -46.23134 -11.29666} {-6.92214 -45.34753 -10.79875} radius 0.26000 resolution 10
graphics $m cylinder {-8.10500 -51.72700 -12.73600} {-8.76521 -49.45727 -11.45731} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.76521 -49.45727 -11.45731} {-9.02195 -48.57460 -10.96004} radius 0.26000 resolution 10
graphics $m cylinder {-5.07500 -53.79600 -13.87000} {-5.72534 -51.56019 -12.61042} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.72534 -51.56019 -12.61042} {-5.97825 -50.69071 -12.12058} radius 0.26000 resolution 10
graphics $m cylinder {-2.85300 -52.35600 -11.09300} {-3.50783 -50.10474 -9.82472} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.50783 -50.10474 -9.82472} {-3.76249 -49.22925 -9.33149} radius 0.26000 resolution 10
graphics $m cylinder {-5.41800 -53.04600 -8.31700} {-6.07449 -50.78905 -7.04551} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.07449 -50.78905 -7.04551} {-6.32979 -49.91135 -6.55104} radius 0.26000 resolution 10
graphics $m cylinder {-6.11700 -56.57900 -9.65800} {-6.75247 -54.39431 -8.42722} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.75247 -54.39431 -8.42722} {-6.99960 -53.54471 -7.94858} radius 0.26000 resolution 10
graphics $m cylinder {-2.32900 -57.27500 -9.77800} {-2.91990 -55.24354 -8.63354} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.91990 -55.24354 -8.63354} {-3.14970 -54.45352 -8.18847} radius 0.26000 resolution 10
graphics $m cylinder {-1.62200 -56.00400 -6.22100} {-2.14237 -54.21503 -5.21315} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.14237 -54.21503 -5.21315} {-2.34473 -53.51932 -4.82121} radius 0.26000 resolution 10
graphics $m color gray
graphics $m cylinder {24.65600 19.05600 2.00500} {25.00543 17.85470 1.32823} radius 0.13000 resolution 8 filled yes
graphics $m cone {25.00543 17.85470 1.32823} {25.14132 17.38753 1.06504} radius 0.26000 resolution 10
graphics $m cylinder {23.46600 15.46400 1.54200} {23.84497 14.16113 0.80801} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.84497 14.16113 0.80801} {23.99235 13.65446 0.52257} radius 0.26000 resolution 10
graphics $m cylinder {20.72900 14.64600 -0.99100} {21.11330 13.32482 -1.73531} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.11330 13.32482 -1.73531} {21.26274 12.81103 -2.02476} radius 0.26000 resolution 10
graphics $m cylinder {18.26200 11.73300 -0.66900} {18.65431 10.38425 -1.42884} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.65431 10.38425 -1.42884} {18.80688 9.85974 -1.72433} radius 0.26000 resolution 10
graphics $m cylinder {20.48900 9.26400 -2.63000} {20.87428 7.93943 -3.37622} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.87428 7.93943 -3.37622} {21.02412 7.42432 -3.66642} radius 0.26000 resolution 10
graphics $m cylinder {23.36900 9.79100 -0.12600} {23.75291 8.47113 -0.86957} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.75291 8.47113 -0.86957} {23.90221 7.95785 -1.15873} radius 0.26000 resolution 10
graphics $m cylinder {20.88800 9.43100 2.79500} {21.28252 8.07467 2.03089} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.28252 8.07467 2.03089} {21.43595 7.54721 1.73373} radius 0.26000 resolution 10
graphics $m cylinder {19.64300 6.10600 1.25900} {20.03507 4.75809 0.49963} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.03507 4.75809 0.49963} {20.18754 4.23391 0.20433} radius 0.26000 resolution 10
graphics $m cylinder {23.29900 4.88700 1.18900} {23.67913 3.58014 0.45276} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.67913 3.58014 0.45276} {23.82696 3.07191 0.16644} radius 0.26000 resolution 10
graphics $m cylinder {23.81700 5.83200 4.88200} {24.20365 4.50274 4.13314} radius 0.13000 resolution 8 filled yes
graphics $m cone {24.20365 4.50274 4.13314} {24.35401 3.98581 3.84192} radius 0.26000 resolution 10
graphics $m cylinder {20.49300 4.87000 6.54900} {20.88662 3.51677 5.78664} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.88662 3.51677 5.78664} {21.03969 2.99052 5.49016} radius 0.26000 resolution 10
graphics $m cylinder {18.94100 1.35400 6.29800} {19.33718 -0.00805 5.53067} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.33718 -0.00805 5.53067} {19.49126 -0.53773 5.23226} radius 0.26000 resolution 10
graphics $m cylinder {15.44000 2.91600 6.71100} {15.84443 1.52559 5.92769} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.84443 1.52559 5.92769} {16.00171 0.98487 5.62307} radius 0.26000 resolution 10
graphics $m cylinder {12.97800 2.82600 3.77500} {13.37789 1.45121 3.00049} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.37789 1.45121 3.00049} {13.53340 0.91657 2.69929} radius 0.26000 resolution 10
graphics $m cylinder {9.36400 3.78300 3.01900} {9.77104 2.38362 2.23063} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.77104 2.38362 2.23063} {9.92934 1.83941 1.92405} radius 0.26000 resolution 10
graphics $m cylinder {7.15200 4.16600 5.01900} {7.56000 2.76334 4.22879} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.56000 2.76334 4.22879} {7.71866 2.21786 3.92148} radius 0.26000 resolution 10
graphics $m cylinder {9.79500 4.79900 7.76200} {10.20748 3.38093 6.96311} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.20748 3.38093 6.96311} {10.36789 2.82946 6.65242} radius 0.26000 resolution 10
graphics $m cylinder {12.51200 7.05900 6.29100} {12.91883 5.66035 5.50305} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.91883 5.66035 5.50305} {13.07704 5.11644 5.19662} radius 0.26000 resolution 10
graphics $m cylinder {11.89800 10.54200 7.76100} {12.30752 9.13410 6.96784} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.30752 9.13410 6.96784} {12.46678 8.58658 6.65938} radius 0.26000 resolution 10
graphics $m cylinder {14.95900 12.59500 6.64100} {15.36177 11.21032 5.86092} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.36177 11.21032 5.86092} {15.51840 10.67184 5.55755} radius 0.26000 resolution 10
graphics $m cylinder {14.51400 14.19000 3.18800} {14.91417 12.81426 2.41295} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.91417 12.81426 2.41295} {15.06979 12.27925 2.11155} radius 0.26000 resolution 10
graphics $m cylinder {17.76800 16.24300 3.07900} {18.16315 14.88452 2.31368} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.16315 14.88452 2.31368} {18.31682 14.35622 2.01605} radius 0.26000 resolution 10
graphics $m cylinder {20.84000 17.21700 5.13400} {21.23389 15.86284 4.37111} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.23389 15.86284 4.37111} {21.38707 15.33622 4.07443} radius 0.26000 resolution 10
graphics $m cylinder {21.49800 20.99500 4.94400} {21.88988 19.64775 4.18500} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.88988 19.64775 4.18500} {22.04228 19.12381 3.88983} radius 0.26000 resolution 10
graphics $m cylinder {24.78700 21.12400 6.89900} {25.16321 19.83061 6.17035} radius 0.13000 resolution 8 filled yes
graphics $m cone {25.16321 19.83061 6.17035} {25.30952 19.32763 5.88698} radius 0.26000 resolution 10
graphics $m cylinder {26.92500 19.05400 9.27100} {27.30479 17.74833 8.53543} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.30479 17.74833 8.53543} {27.45248 17.24056 8.24937} radius 0.26000 resolution 10
graphics $m cylinder {30.26700 19.02000 11.10800} {30.63288 17.76214 10.39936} radius 0.13000 resolution 8 filled yes
graphics $m cone {30.63288 17.76214 10.39936} {30.77517 17.27297 10.12378} radius 0.26000 resolution 10
graphics $m cylinder {31.71100 15.58200 11.94500} {32.06751 14.35635 11.25451} radius 0.13000 resolution 8 filled yes
graphics $m cone {32.06751 14.35635 11.25451} {32.20615 13.87971 10.98599} radius 0.26000 resolution 10
graphics $m cylinder {31.59300 14.83900 15.69600} {31.94310 13.63539 15.01793} radius 0.13000 resolution 8 filled yes
graphics $m cone {31.94310 13.63539 15.01793} {32.07925 13.16732 14.75423} radius 0.26000 resolution 10
graphics $m cylinder {29.57900 18.05700 16.41500} {29.93389 16.83694 15.72766} radius 0.13000 resolution 8 filled yes
graphics $m cone {29.93389 16.83694 15.72766} {30.07190 16.36247 15.46036} radius 0.26000 resolution 10
graphics $m cylinder {26.21100 18.75100 14.75200} {26.59319 17.43706 14.01177} radius 0.13000 resolution 8 filled yes
graphics $m cone {26.59319 17.43706 14.01177} {26.74182 16.92609 13.72390} radius 0.26000 resolution 10
graphics $m cylinder {23.87600 18.02100 11.82300} {24.26454 16.68522 11.07047} radius 0.13000 resolution 8 filled yes
graphics $m cone {24.26454 16.68522 11.07047} {24.41564 16.16576 10.77782} radius 0.26000 resolution 10
graphics $m cylinder {20.95100 20.05400 10.38700} {21.34123 18.71244 9.63121} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.34123 18.71244 9.63121} {21.49298 18.19072 9.33729} radius 0.26000 resolution 10
graphics $m cylinder {18.34900 18.06100 8.44300} {18.74266 16.70763 7.68056} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.74266 16.70763 7.68056} {18.89575 16.18132 7.38405} radius 0.26000 resolution 10
graphics $m cylinder {14.98200 18.66900 6.71400} {15.37869 17.30523 5.94570} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.37869 17.30523 5.94570} {15.53295 16.77488 5.64691} radius 0.26000 resolution 10
graphics $m cylinder {11.72600 16.75200 7.02800} {12.12652 15.37503 6.25226} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.12652 15.37503 6.25226} {12.28228 14.83955 5.95059} radius 0.26000 resolution 10
graphics $m cylinder {9.13700 18.00200 4.53700} {9.53752 16.62505 3.76127} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.53752 16.62505 3.76127} {9.69328 16.08957 3.45960} radius 0.26000 resolution 10
graphics $m cylinder {5.64400 17.36800 5.96900} {6.04969 15.97329 5.18327} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.04969 15.97329 5.18327} {6.20745 15.43090 4.87770} radius 0.26000 resolution 10
graphics $m cylinder {3.08700 16.53800 3.24600} {3.48927 15.15502 2.46687} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.48927 15.15502 2.46687} {3.64571 14.61719 2.16388} radius 0.26000 resolution 10
graphics $m cylinder {-0.57300 15.44500 3.52200} {-0.16858 14.05464 2.73872} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.16858 14.05464 2.73872} {-0.01131 13.51395 2.43411} radius 0.26000 resolution 10
graphics $m cylinder {0.39700 12.65800 1.06600} {0.80682 11.24909 0.27227} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.80682 11.24909 0.27227} {0.96619 10.70118 -0.03641} radius 0.26000 resolution 10
graphics $m cylinder {2.29100 10.74700 3.81500} {2.70249 9.33233 3.01802} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.70249 9.33233 3.01802} {2.86252 8.78218 2.70808} radius 0.26000 resolution 10
graphics $m cylinder {0.57900 7.41200 4.74900} {0.98746 6.00774 3.95788} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.98746 6.00774 3.95788} {1.14631 5.46163 3.65023} radius 0.26000 resolution 10
graphics $m cylinder {0.17400 8.01500 8.52900} {0.58610 6.59823 7.73084} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.58610 6.59823 7.73084} {0.74636 6.04727 7.42045} radius 0.26000 resolution 10
graphics $m cylinder {-2.00900 11.14200 7.94800} {-1.59743 9.72705 7.15087} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.59743 9.72705 7.15087} {-1.43737 9.17680 6.84087} radius 0.26000 resolution 10
graphics $m cylinder {-4.87400 8.87200 6.82500} {-4.47486 7.49979 6.05194} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.47486 7.49979 6.05194} {-4.31964 6.96616 5.75131} radius 0.26000 resolution 10
graphics $m cylinder {-4.97100 7.54900 10.43100} {-4.57563 6.18974 9.66524} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.57563 6.18974 9.66524} {-4.42187 5.66114 9.36744} radius 0.26000 resolution 10
graphics $m cylinder {-3.60400 10.52200 12.43100} {-3.20308 9.14369 11.65450} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.20308 9.14369 11.65450} {-3.04717 8.60768 11.35253} radius 0.26000 resolution 10
graphics $m cylinder {-6.29900 11.89100 12.14700} {-5.90075 10.52187 11.37568} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.90075 10.52187 11.37568} {-5.74588 9.98943 11.07572} radius 0.26000 resolution 10
graphics $m cylinder {-9.15100 11.42800 9.58200} {-8.76764 10.11003 8.83950} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.76764 10.11003 8.83950} {-8.61855 9.59749 8.55075} radius 0.26000 resolution 10
graphics $m cylinder {-10.10300 14.98100 8.47200} {-9.73075 13.70122 7.75102} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.73075 13.70122 7.75102} {-9.58598 13.20353 7.47063} radius 0.26000 resolution 10
graphics $m cylinder {-7.47200 16.57000 10.80800} {-7.08447 15.23771 10.05743} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.08447 15.23771 10.05743} {-6.93377 14.71960 9.76555} radius 0.26000 resolution 10
graphics $m cylinder {-3.87700 15.80700 9.67500} {-3.48163 14.44776 8.90925} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.48163 14.44776 8.90925} {-3.32788 13.91917 8.61146} radius 0.26000 resolution 10
graphics $m cylinder {-1.39700 16.24000 12.57900} {-0.99814 14.86874 11.80648} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.99814 14.86874 11.80648} {-0.84302 14.33548 11.50606} radius 0.26000 resolution 10
graphics $m cylinder {2.20500 14.96800 12.33600} {2.61434 13.56074 11.54320} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.61434 13.56074 11.54320} {2.77352 13.01348 11.23489} radius 0.26000 resolution 10
graphics $m cylinder {2.69500 12.37700 15.15200} {3.09973 10.98557 14.36811} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.09973 10.98557 14.36811} {3.25713 10.44445 14.06327} radius 0.26000 resolution 10
graphics $m cylinder {5.05300 13.60500 17.92400} {5.45571 12.22053 17.14403} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.45571 12.22053 17.14403} {5.61232 11.68212 16.84071} radius 0.26000 resolution 10
graphics $m cylinder {6.73500 10.15300 18.03000} {7.13932 8.76298 17.24691} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.13932 8.76298 17.24691} {7.29656 8.22242 16.94238} radius 0.26000 resolution 10
graphics $m cylinder {7.64100 10.56300 14.30500} {8.04981 9.15754 13.51321} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.04981 9.15754 13.51321} {8.20879 8.61097 13.20529} radius 0.26000 resolution 10
graphics $m cylinder {9.38200 13.89200 15.16500} {9.78924 12.49194 14.37625} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.78924 12.49194 14.37625} {9.94762 11.94747 14.06951} radius 0.26000 resolution 10
graphics $m cylinder {11.48400 11.84900 17.64800} {11.88939 10.45531 16.86284} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.88939 10.45531 16.86284} {12.04704 9.91332 16.55750} radius 0.26000 resolution 10
graphics $m cylinder {12.10800 9.16300 14.97800} {12.51594 7.76053 14.18789} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.51594 7.76053 14.18789} {12.67459 7.21512 13.88063} radius 0.26000 resolution 10
graphics $m cylinder {13.14700 11.76400 12.35300} {13.55367 10.36592 11.56537} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.55367 10.36592 11.56537} {13.71181 9.82222 11.25907} radius 0.26000 resolution 10
graphics $m cylinder {15.57800 13.34600 14.88200} {15.98237 11.95581 14.09881} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.98237 11.95581 14.09881} {16.13963 11.41518 13.79424} radius 0.26000 resolution 10
graphics $m cylinder {16.96800 9.87300 15.77400} {17.37047 8.48936 14.99450} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.37047 8.48936 14.99450} {17.52698 7.95128 14.69137} radius 0.26000 resolution 10
graphics $m cylinder {17.55100 9.20100 12.02800} {17.95444 7.81402 11.24662} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.95444 7.81402 11.24662} {18.11133 7.27464 10.94275} radius 0.26000 resolution 10
graphics $m cylinder {19.32200 12.60200 11.68900} {19.72138 11.22896 10.91547} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.72138 11.22896 10.91547} {19.87670 10.69499 10.61466} radius 0.26000 resolution 10
graphics $m cylinder {21.51200 11.56600 14.68200} {21.90876 10.20198 13.91356} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.90876 10.20198 13.91356} {22.06305 9.67153 13.61472} radius 0.26000 resolution 10
graphics $m cylinder {22.26900 8.28200 12.86800} {22.66349 6.92579 12.10396} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.66349 6.92579 12.10396} {22.81690 6.39837 11.80683} radius 0.26000 resolution 10
graphics $m cylinder {23.48600 10.15600 9.74600} {23.87980 8.80214 8.98328} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.87980 8.80214 8.98328} {24.03295 8.27564 8.68667} radius 0.26000 resolution 10
graphics $m cylinder {25.75700 12.31000 11.97400} {26.14652 10.97088 11.21958} radius 0.13000 resolution 8 filled yes
graphics $m cone {26.14652 10.97088 11.21958} {26.29800 10.45011 10.92620} radius 0.26000 resolution 10
graphics $m cylinder {27.06800 9.18200 13.77500} {27.45418 7.85435 13.02705} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.45418 7.85435 13.02705} {27.60436 7.33804 12.73617} radius 0.26000 resolution 10
graphics $m cylinder {27.88400 7.40100 10.46200} {28.26007 6.10809 9.73362} radius 0.13000 resolution 8 filled yes
graphics $m cone {28.26007 6.10809 9.73362} {28.40633 5.60529 9.45036} radius 0.26000 resolution 10
graphics $m cylinder {29.71700 10.50100 9.12200} {30.07984 9.25360 8.41926} radius 0.13000 resolution 8 filled yes
graphics $m cone {30.07984 9.25360 8.41926} {30.22094 8.76850 8.14597} radius 0.26000 resolution 10
graphics $m cylinder {31.57300 11.09600 12.42800} {31.91088 9.93439 11.77359} radius 0.13000 resolution 8 filled yes
graphics $m cone {31.91088 9.93439 11.77359} {32.04228 9.48265 11.51909} radius 0.26000 resolution 10
graphics $m cylinder {20.24800 0.76200 18.62900} {20.51363 -0.15120 18.11453} radius 0.12014 resolution 8 filled yes
graphics $m cone {20.51363 -0.15120 18.11453} {20.61693 -0.50633 17.91446} radius 0.24028 resolution 10
graphics $m cylinder {17.80700 3.45000 19.83400} {18.09799 2.44961 19.27041} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.09799 2.44961 19.27041} {18.21115 2.06057 19.05124} radius 0.26000 resolution 10
graphics $m cylinder {18.12700 2.92000 23.59800} {18.44441 1.82877 22.98324} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.44441 1.82877 22.98324} {18.56785 1.40440 22.74416} radius 0.26000 resolution 10
graphics $m cylinder {16.32500 5.83000 25.28200} {16.66386 4.66503 24.62569} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.66386 4.66503 24.62569} {16.79564 4.21199 24.37046} radius 0.26000 resolution 10
graphics $m cylinder {14.75100 9.29000 25.10700} {15.11164 8.05014 24.40850} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.11164 8.05014 24.40850} {15.25190 7.56797 24.13686} radius 0.26000 resolution 10
graphics $m cylinder {14.72200 11.94900 27.84800} {15.07757 10.72660 27.15934} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.07757 10.72660 27.15934} {15.21584 10.25122 26.89152} radius 0.26000 resolution 10
graphics $m cylinder {12.92700 15.31600 28.13400} {13.28259 14.09350 27.44528} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.28259 14.09350 27.44528} {13.42088 13.61808 27.17745} radius 0.26000 resolution 10
graphics $m cylinder {10.90800 15.05300 24.89700} {11.27365 13.79593 24.18881} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.27365 13.79593 24.18881} {11.41584 13.30707 23.91340} radius 0.26000 resolution 10
graphics $m cylinder {8.54700 18.09000 24.68200} {8.92323 16.79655 23.95331} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.92323 16.79655 23.95331} {9.06954 16.29354 23.66993} radius 0.26000 resolution 10
graphics $m cylinder {5.96800 18.68400 21.91400} {6.33899 17.40858 21.19547} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.33899 17.40858 21.19547} {6.48326 16.91259 20.91604} radius 0.26000 resolution 10
graphics $m cylinder {5.44900 22.48100 21.98900} {5.78894 21.31233 21.33061} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.78894 21.31233 21.33061} {5.92113 20.85785 21.07457} radius 0.26000 resolution 10
graphics $m cylinder {3.17800 22.88700 18.92300} {3.53461 21.66100 18.23232} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.53461 21.66100 18.23232} {3.67329 21.18423 17.96372} radius 0.26000 resolution 10
graphics $m cylinder {1.47900 20.60300 16.35600} {1.86071 19.29071 15.61670} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.86071 19.29071 15.61670} {2.00915 18.78038 15.32920} radius 0.26000 resolution 10
graphics $m cylinder {3.29900 20.09800 13.03200} {3.69867 18.72396 12.25791} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.69867 18.72396 12.25791} {3.85410 18.18962 11.95688} radius 0.26000 resolution 10
graphics $m cylinder {0.92500 19.98500 10.02000} {1.32219 18.61950 9.25072} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.32219 18.61950 9.25072} {1.47665 18.08848 8.95156} radius 0.26000 resolution 10
graphics $m cylinder {0.97300 19.40900 6.21100} {1.37183 18.03787 5.43855} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.37183 18.03787 5.43855} {1.52693 17.50465 5.13815} radius 0.26000 resolution 10
graphics $m cylinder {2.83300 22.21200 4.39600} {3.22285 20.87171 3.64093} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.22285 20.87171 3.64093} {3.37446 20.35049 3.34729} radius 0.26000 resolution 10
graphics $m cylinder {5.34800 22.64000 7.26400} {5.74689 21.26865 6.49143} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.74689 21.26865 6.49143} {5.90202 20.73534 6.19098} radius 0.26000 resolution 10
graphics $m cylinder {9.06800 22.20400 6.55500} {9.46046 20.85477 5.79489} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.46046 20.85477 5.79489} {9.61308 20.33007 5.49929} radius 0.26000 resolution 10
graphics $m cylinder {10.56300 20.83300 9.78400} {10.95800 19.47504 9.01897} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.95800 19.47504 9.01897} {11.11161 18.94694 8.72146} radius 0.26000 resolution 10
graphics $m cylinder {14.23600 21.75100 10.34400} {14.63237 20.38831 9.57631} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.63237 20.38831 9.57631} {14.78651 19.85838 9.27776} radius 0.26000 resolution 10
graphics $m cylinder {15.95700 19.43400 12.84600} {16.34799 18.08980 12.08872} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.34799 18.08980 12.08872} {16.50004 17.56706 11.79423} radius 0.26000 resolution 10
graphics $m cylinder {19.28300 20.17300 14.56600} {19.66728 18.85189 13.82173} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.66728 18.85189 13.82173} {19.81672 18.33813 13.53230} radius 0.26000 resolution 10
graphics $m cylinder {21.11700 17.40300 16.46500} {21.50112 16.08242 15.72103} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.50112 16.08242 15.72103} {21.65050 15.56886 15.43171} radius 0.26000 resolution 10
graphics $m cylinder {24.31600 17.94100 18.49300} {24.67723 16.69912 17.79337} radius 0.13000 resolution 8 filled yes
graphics $m cone {24.67723 16.69912 17.79337} {24.81771 16.21617 17.52129} radius 0.26000 resolution 10
graphics $m cylinder {26.79400 15.38200 19.85600} {27.10960 14.29699 19.24474} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.10960 14.29699 19.24474} {27.23234 13.87504 19.00703} radius 0.26000 resolution 10
graphics $m cylinder {27.05300 15.67800 23.63600} {27.32331 14.74869 23.11246} radius 0.12226 resolution 8 filled yes
graphics $m cone {27.32331 14.74869 23.11246} {27.42843 14.38729 22.90886} radius 0.24452 resolution 10
graphics $m cylinder {-12.05800 -6.19800 28.41500} {-11.71050 -7.39267 27.74196} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.71050 -7.39267 27.74196} {-11.57536 -7.85726 27.48023} radius 0.26000 resolution 10
graphics $m cylinder {-12.49300 -3.91200 25.39200} {-12.11411 -5.21460 24.65816} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.11411 -5.21460 24.65816} {-11.96676 -5.72117 24.37277} radius 0.26000 resolution 10
graphics $m cylinder {-12.55700 -5.37400 21.87400} {-12.17367 -6.69185 21.13157} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.17367 -6.69185 21.13157} {-12.02460 -7.20434 20.84285} radius 0.26000 resolution 10
graphics $m cylinder {-11.40600 -3.50800 18.73300} {-11.01408 -4.85539 17.97392} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.01408 -4.85539 17.97392} {-10.86166 -5.37938 17.67873} radius 0.26000 resolution 10
graphics $m cylinder {-14.90300 -2.08400 17.95100} {-14.51788 -3.40802 17.20509} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.51788 -3.40802 17.20509} {-14.36810 -3.92292 16.91501} radius 0.26000 resolution 10
graphics $m cylinder {-15.04000 -0.37500 21.39800} {-14.65638 -1.69386 20.65500} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.65638 -1.69386 20.65500} {-14.50719 -2.20674 20.36606} radius 0.26000 resolution 10
graphics $m cylinder {-11.45000 0.90700 20.89600} {-11.05621 -0.44681 20.13331} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.05621 -0.44681 20.13331} {-10.90307 -0.97329 19.83671} radius 0.26000 resolution 10
graphics $m cylinder {-12.50200 2.36900 17.47400} {-12.10975 1.02049 16.71429} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.10975 1.02049 16.71429} {-11.95721 0.49606 16.41885} radius 0.26000 resolution 10
graphics $m cylinder {-15.37500 4.21900 19.25300} {-14.99510 2.91292 18.51720} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.99510 2.91292 18.51720} {-14.84735 2.40500 18.23105} radius 0.26000 resolution 10
graphics $m cylinder {-12.97200 5.66700 21.88600} {-12.58588 4.33955 21.13816} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.58588 4.33955 21.13816} {-12.43572 3.82332 20.84733} radius 0.26000 resolution 10
graphics $m cylinder {-9.81200 6.51800 19.88100} {-9.41878 5.16614 19.11941} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.41878 5.16614 19.11941} {-9.26586 4.64042 18.82323} radius 0.26000 resolution 10
graphics $m cylinder {-9.81900 8.78000 16.75600} {-9.42249 7.41683 15.98803} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.42249 7.41683 15.98803} {-9.26829 6.88670 15.68938} radius 0.26000 resolution 10
graphics $m cylinder {-6.72900 6.88400 15.43100} {-6.32453 5.49348 14.64763} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.32453 5.49348 14.64763} {-6.16724 4.95272 14.34298} radius 0.26000 resolution 10
graphics $m cylinder {-7.06200 4.69400 12.29700} {-6.66211 3.31922 11.52250} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.66211 3.31922 11.52250} {-6.50660 2.78459 11.22130} radius 0.26000 resolution 10
graphics $m cylinder {-4.85600 2.58900 10.01300} {-4.44831 1.18739 9.22338} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.44831 1.18739 9.22338} {-4.28976 0.64233 8.91631} radius 0.26000 resolution 10
graphics $m cylinder {-1.87700 2.83800 9.67300} {-1.46801 1.43194 8.88087} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.46801 1.43194 8.88087} {-1.30896 0.88514 8.57283} radius 0.26000 resolution 10
graphics $m cylinder {-1.65900 4.53800 13.12900} {-1.24584 3.11758 12.32878} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.24584 3.11758 12.32878} {-1.08516 2.56519 12.01759} radius 0.26000 resolution 10
graphics $m cylinder {-3.93900 2.61700 15.52900} {-3.53131 1.21540 14.73939} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.53131 1.21540 14.73939} {-3.37276 0.67034 14.43231} radius 0.26000 resolution 10
graphics $m cylinder {-1.62200 0.52600 17.74500} {-1.21200 -0.88354 16.95091} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.21200 -0.88354 16.95091} {-1.05256 -1.43169 16.64210} radius 0.26000 resolution 10
graphics $m cylinder {-3.94900 -0.95400 20.43500} {-3.54602 -2.33942 19.65450} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.54602 -2.33942 19.65450} {-3.38930 -2.87819 19.35097} radius 0.26000 resolution 10
graphics $m cylinder {-5.56300 -4.25900 19.37500} {-5.16276 -5.63498 18.59982} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.16276 -5.63498 18.59982} {-5.00711 -6.17009 18.29836} radius 0.26000 resolution 10
graphics $m cylinder {-7.34300 -5.11900 22.68200} {-6.94880 -6.47422 21.91851} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.94880 -6.47422 21.91851} {-6.79550 -7.00125 21.62160} radius 0.26000 resolution 10
graphics $m cylinder {-7.79600 -3.96700 26.28500} {-7.40232 -5.32045 25.52251} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.40232 -5.32045 25.52251} {-7.24922 -5.84679 25.22599} radius 0.26000 resolution 10
graphics $m cylinder {-7.38500 -6.89400 28.73700} {-6.99374 -8.23913 27.97920} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.99374 -8.23913 27.97920} {-6.84158 -8.76223 27.68450} radius 0.26000 resolution 10
graphics $m cylinder {-8.28800 -5.07300 31.97600} {-7.91294 -6.36243 31.24958} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.91294 -6.36243 31.24958} {-7.76708 -6.86387 30.96708} radius 0.26000 resolution 10
graphics $m cylinder {-8.69600 -1.57000 33.41700} {-8.31673 -2.87391 32.68242} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.31673 -2.87391 32.68242} {-8.16923 -3.38098 32.39675} radius 0.26000 resolution 10
graphics $m cylinder {-9.75500 0.32500 36.54600} {-9.38998 -0.92989 35.83904} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.38998 -0.92989 35.83904} {-9.24803 -1.41791 35.56411} radius 0.26000 resolution 10
graphics $m cylinder {-11.07100 3.87800 36.03100} {-10.71499 2.65405 35.34147} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.71499 2.65405 35.34147} {-10.57654 2.17807 35.07332} radius 0.26000 resolution 10
graphics $m cylinder {-8.63400 6.53300 37.32200} {-8.28451 5.33148 36.64510} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.28451 5.33148 36.64510} {-8.14859 4.86422 36.38186} radius 0.26000 resolution 10
graphics $m cylinder {-5.93400 3.87600 38.09000} {-5.57981 2.65831 37.40400} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.57981 2.65831 37.40400} {-5.44206 2.18477 37.13722} radius 0.26000 resolution 10
graphics $m cylinder {-4.56600 1.54500 35.38600} {-4.18479 0.23445 34.64768} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.18479 0.23445 34.64768} {-4.03655 -0.27521 34.36056} radius 0.26000 resolution 10
graphics $m cylinder {-5.14000 -0.09800 31.99300} {-4.75235 -1.43071 31.24219} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.75235 -1.43071 31.24219} {-4.60159 -1.94899 30.95021} radius 0.26000 resolution 10
graphics $m cylinder {-3.57300 -3.24000 30.43700} {-3.18332 -4.57970 29.68226} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.18332 -4.57970 29.68226} {-3.03177 -5.10070 29.38874} radius 0.26000 resolution 10
graphics $m cylinder {-3.62500 -3.41400 26.63300} {-3.23207 -4.76487 25.87196} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.23207 -4.76487 25.87196} {-3.07926 -5.29021 25.57600} radius 0.26000 resolution 10
graphics $m cylinder {-2.33300 -5.71400 23.85700} {-1.93757 -7.07347 23.09112} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.93757 -7.07347 23.09112} {-1.78379 -7.60215 22.79328} radius 0.26000 resolution 10
graphics $m cylinder {-0.38700 -4.85100 20.72200} {0.01320 -6.22686 19.94688} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.01320 -6.22686 19.94688} {0.16884 -6.76192 19.64545} radius 0.26000 resolution 10
graphics $m cylinder {0.02400 -7.89200 18.47000} {0.42415 -9.26769 17.69498} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.42415 -9.26769 17.69498} {0.57977 -9.80268 17.39358} radius 0.26000 resolution 10
graphics $m cylinder {3.22700 -7.47200 16.41300} {3.63268 -8.86670 15.62727} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.63268 -8.86670 15.62727} {3.79045 -9.40908 15.32171} radius 0.26000 resolution 10
graphics $m cylinder {2.91000 -8.98300 12.91700} {3.31253 -10.36684 12.13739} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.31253 -10.36684 12.13739} {3.46906 -10.90501 11.83420} radius 0.26000 resolution 10
graphics $m cylinder {5.32200 -8.89100 9.94000} {5.72674 -10.28247 9.15609} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.72674 -10.28247 9.15609} {5.88414 -10.82360 8.85124} radius 0.26000 resolution 10
graphics $m cylinder {2.26000 -7.81000 7.89100} {2.67042 -9.22100 7.09609} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.67042 -9.22100 7.09609} {2.83003 -9.76972 6.78696} radius 0.26000 resolution 10
graphics $m cylinder {2.34000 -4.28500 9.42800} {2.75266 -5.70367 8.62877} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.75266 -5.70367 8.62877} {2.91313 -6.25538 8.31795} radius 0.26000 resolution 10
graphics $m cylinder {3.28400 -1.56400 6.85500} {3.69303 -2.97021 6.06279} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.69303 -2.97021 6.06279} {3.85210 -3.51707 5.75470} radius 0.26000 resolution 10
graphics $m cylinder {6.28700 -0.03200 8.71300} {6.69863 -1.44714 7.91575} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.69863 -1.44714 7.91575} {6.85871 -1.99748 7.60571} radius 0.26000 resolution 10
graphics $m cylinder {8.19800 -3.38500 8.69200} {8.60937 -4.79927 7.89525} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.60937 -4.79927 7.89525} {8.76935 -5.34926 7.58540} radius 0.26000 resolution 10
graphics $m cylinder {8.81400 -2.94700 4.94200} {9.21302 -4.31878 4.16918} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.21302 -4.31878 4.16918} {9.36819 -4.85225 3.86864} radius 0.26000 resolution 10
graphics $m cylinder {10.99300 0.07300 5.87500} {11.38796 -1.28485 5.11003} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.38796 -1.28485 5.11003} {11.54156 -1.81290 4.81255} radius 0.26000 resolution 10
graphics $m cylinder {12.18100 -0.82100 9.41600} {12.58142 -2.19760 8.64047} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.58142 -2.19760 8.64047} {12.73714 -2.73295 8.33887} radius 0.26000 resolution 10
graphics $m cylinder {14.18500 -2.74500 8.19500} {14.58294 -4.11309 7.42426} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.58294 -4.11309 7.42426} {14.73770 -4.64513 7.12453} radius 0.26000 resolution 10
graphics $m cylinder {14.27900 -4.52200 4.77100} {14.66186 -5.83823 4.02948} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.66186 -5.83823 4.02948} {14.81075 -6.35010 3.74111} radius 0.26000 resolution 10
graphics $m cylinder {15.10300 -8.19400 5.55400} {15.47475 -9.47205 4.83399} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.47475 -9.47205 4.83399} {15.61932 -9.96907 4.55398} radius 0.26000 resolution 10
graphics $m cylinder {15.29800 -7.47100 9.34600} {15.68486 -8.80099 8.59673} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.68486 -8.80099 8.59673} {15.83531 -9.31821 8.30534} radius 0.26000 resolution 10
graphics $m cylinder {11.86600 -6.58000 10.82900} {12.26054 -7.93639 10.06485} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.26054 -7.93639 10.06485} {12.41397 -8.46388 9.76769} radius 0.26000 resolution 10
graphics $m cylinder {12.24600 -4.67200 14.14300} {12.64449 -6.04197 13.37121} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.64449 -6.04197 13.37121} {12.79946 -6.57473 13.07106} radius 0.26000 resolution 10
graphics $m cylinder {9.29100 -2.88400 15.78400} {9.69988 -4.28968 14.99208} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.69988 -4.28968 14.99208} {9.85889 -4.83634 14.68412} radius 0.26000 resolution 10
graphics $m cylinder {10.19300 0.86400 16.02700} {10.59761 -0.52702 15.24335} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.59761 -0.52702 15.24335} {10.75496 -1.06797 14.93859} radius 0.26000 resolution 10
graphics $m cylinder {10.76700 2.04100 19.63500} {11.16936 0.65771 18.85570} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.16936 0.65771 18.85570} {11.32584 0.11976 18.55264} radius 0.26000 resolution 10
graphics $m cylinder {8.79300 5.25900 18.91600} {9.19739 3.86875 18.13278} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.19739 3.86875 18.13278} {9.35465 3.32809 17.82819} radius 0.26000 resolution 10
graphics $m cylinder {5.75000 3.09100 17.98400} {6.15904 1.68475 17.19177} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.15904 1.68475 17.19177} {6.31811 1.13788 16.88368} radius 0.26000 resolution 10
graphics $m cylinder {5.99700 1.37900 21.42800} {6.40423 -0.02101 20.63928} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.40423 -0.02101 20.63928} {6.56259 -0.56545 20.33256} radius 0.26000 resolution 10
graphics $m cylinder {5.70800 4.91400 22.90500} {6.11368 3.51932 22.11928} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.11368 3.51932 22.11928} {6.27144 2.97694 21.81372} radius 0.26000 resolution 10
graphics $m cylinder {2.77200 5.70300 20.56100} {3.18027 4.29942 19.77027} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.18027 4.29942 19.77027} {3.33904 3.75358 19.46276} radius 0.26000 resolution 10
graphics $m cylinder {0.95300 2.44800 21.46400} {1.35925 1.05134 20.67717} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.35925 1.05134 20.67717} {1.51724 0.50820 20.37118} radius 0.26000 resolution 10
graphics $m cylinder {1.41400 3.22500 25.20900} {1.81792 1.83636 24.42669} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.81792 1.83636 24.42669} {1.97500 1.29634 24.12245} radius 0.26000 resolution 10
graphics $m cylinder {0.16100 6.82200 24.65500} {0.56361 5.43787 23.87523} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.56361 5.43787 23.87523} {0.72018 4.89960 23.57199} radius 0.26000 resolution 10
graphics $m cylinder {-2.95900 5.40600 22.88600} {-2.55591 4.02021 22.10529} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.55591 4.02021 22.10529} {-2.39915 3.48130 21.80169} radius 0.26000 resolution 10
graphics $m cylinder {-3.51500 2.97600 25.81700} {-3.11555 1.60271 25.04333} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.11555 1.60271 25.04333} {-2.96020 1.06866 24.74247} radius 0.26000 resolution 10
graphics $m cylinder {-3.26000 6.02000 28.16600} {-2.86323 4.65594 27.39753} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.86323 4.65594 27.39753} {-2.70893 4.12547 27.09868} radius 0.26000 resolution 10
graphics $m cylinder {-5.86500 7.79400 25.98600} {-5.47044 6.43753 25.22181} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.47044 6.43753 25.22181} {-5.31699 5.91001 24.92462} radius 0.26000 resolution 10
graphics $m cylinder {-8.32800 4.87000 26.36900} {-7.93453 3.51730 25.60693} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.93453 3.51730 25.60693} {-7.78152 2.99125 25.31057} radius 0.26000 resolution 10
graphics $m cylinder {-7.81500 4.98100 30.17000} {-7.42565 3.64244 29.41590} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.42565 3.64244 29.41590} {-7.27423 3.12190 29.12264} radius 0.26000 resolution 10
graphics $m cylinder {-8.31800 8.78800 30.19400} {-7.93175 7.46012 29.44592} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.93175 7.46012 29.44592} {-7.78155 6.94373 29.15500} radius 0.26000 resolution 10
graphics $m cylinder {-11.58200 8.55300 28.17300} {-11.20590 7.26002 27.44458} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.20590 7.26002 27.44458} {-11.05965 6.75719 27.16130} radius 0.26000 resolution 10
graphics $m cylinder {-12.94300 5.80800 30.49200} {-12.57939 4.55795 29.78776} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.57939 4.55795 29.78776} {-12.43799 4.07182 29.51389} radius 0.26000 resolution 10
graphics $m cylinder {-11.84000 7.65400 33.67100} {-11.50091 6.48824 33.01425} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.50091 6.48824 33.01425} {-11.36904 6.03489 32.75885} radius 0.26000 resolution 10
graphics $m cylinder {-2.54700 16.50000 23.21500} {-2.28246 15.59054 22.70264} radius 0.11965 resolution 8 filled yes
graphics $m cone {-2.28246 15.59054 22.70264} {-2.17958 15.23685 22.50339} radius 0.23930 resolution 10
graphics $m cylinder {0.64300 14.42500 23.61300} {0.93357 13.42606 23.05023} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.93357 13.42606 23.05023} {1.04656 13.03758 22.83138} radius 0.26000 resolution 10
graphics $m cylinder {2.86200 17.02100 25.31900} {3.17820 15.93395 24.70659} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.17820 15.93395 24.70659} {3.30116 15.51120 24.46843} radius 0.26000 resolution 10
graphics $m cylinder {5.98700 15.19300 26.52100} {6.32498 14.03105 25.86639} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.32498 14.03105 25.86639} {6.45642 13.57918 25.61183} radius 0.26000 resolution 10
graphics $m cylinder {7.84700 11.95500 27.27300} {8.20819 10.71326 26.57344} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.20819 10.71326 26.57344} {8.34865 10.23036 26.30139} radius 0.26000 resolution 10
graphics $m cylinder {10.41000 11.37100 30.04400} {10.76562 10.14842 29.35524} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.76562 10.14842 29.35524} {10.90391 9.67297 29.08739} radius 0.26000 resolution 10
graphics $m cylinder {12.70800 8.40700 30.81600} {13.06284 7.18709 30.12874} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.06284 7.18709 30.12874} {13.20083 6.71268 29.86148} radius 0.26000 resolution 10
graphics $m cylinder {11.82900 6.29700 27.75400} {12.19411 5.04179 27.04685} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.19411 5.04179 27.04685} {12.33610 4.55365 26.77185} radius 0.26000 resolution 10
graphics $m cylinder {14.07500 3.16000 27.74400} {14.45018 1.87016 27.01735} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.45018 1.87016 27.01735} {14.59608 1.36856 26.73476} radius 0.26000 resolution 10
graphics $m cylinder {14.13200 0.50100 24.99600} {14.50117 -0.76816 24.28100} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.50117 -0.76816 24.28100} {14.64473 -1.26172 24.00294} radius 0.26000 resolution 10
graphics $m cylinder {15.52300 -2.60200 26.76800} {15.86142 -3.76544 26.11255} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.86142 -3.76544 26.11255} {15.99302 -4.21789 25.85766} radius 0.26000 resolution 10
graphics $m cylinder {15.12300 -5.20700 23.98000} {15.47841 -6.42887 23.29164} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.47841 -6.42887 23.29164} {15.61663 -6.90405 23.02394} radius 0.26000 resolution 10
graphics $m cylinder {13.97000 -5.27900 20.32400} {14.35083 -6.58826 19.58640} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.35083 -6.58826 19.58640} {14.49893 -7.09742 19.29956} radius 0.26000 resolution 10
graphics $m cylinder {10.34000 -6.28200 19.69800} {10.73915 -7.65424 18.92493} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.73915 -7.65424 18.92493} {10.89437 -8.18789 18.62429} radius 0.26000 resolution 10
graphics $m cylinder {9.89300 -8.47500 16.58000} {10.28981 -9.83921 15.81145} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.28981 -9.83921 15.81145} {10.44413 -10.36974 15.51256} radius 0.26000 resolution 10
graphics $m cylinder {7.12100 -10.13300 14.47700} {7.51911 -11.50165 13.70595} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.51911 -11.50165 13.70595} {7.67392 -12.03390 13.40609} radius 0.26000 resolution 10
graphics $m cylinder {5.34300 -12.89600 16.43200} {5.73218 -14.23398 15.67822} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.73218 -14.23398 15.67822} {5.88353 -14.75431 15.38509} radius 0.26000 resolution 10
graphics $m cylinder {5.68700 -10.99800 19.75100} {6.08534 -12.36745 18.97950} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.08534 -12.36745 18.97950} {6.24025 -12.90001 18.67947} radius 0.26000 resolution 10
graphics $m cylinder {2.54500 -10.09700 21.71700} {2.93696 -11.44452 20.95785} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.93696 -11.44452 20.95785} {3.08939 -11.96856 20.66262} radius 0.26000 resolution 10
graphics $m cylinder {3.35400 -6.83400 23.50800} {3.74862 -8.19067 22.74370} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.74862 -8.19067 22.74370} {3.90208 -8.71826 22.44647} radius 0.26000 resolution 10
graphics $m cylinder {1.45200 -6.30500 26.78900} {1.84755 -7.66488 26.02289} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.84755 -7.66488 26.02289} {2.00138 -8.19372 25.72496} radius 0.26000 resolution 10
graphics $m cylinder {1.36300 -2.64400 27.86300} {1.75367 -3.98709 27.10635} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.75367 -3.98709 27.10635} {1.90560 -4.50940 26.81209} radius 0.26000 resolution 10
graphics $m cylinder {0.43500 -1.41600 31.35800} {0.81873 -2.73523 30.61479} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.81873 -2.73523 30.61479} {0.96796 -3.24826 30.32576} radius 0.26000 resolution 10
graphics $m cylinder {-0.26100 2.29100 31.97900} {0.12262 0.97215 31.23600} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.12262 0.97215 31.23600} {0.27180 0.45927 30.94706} radius 0.26000 resolution 10
graphics $m cylinder {-0.94000 3.81200 35.42600} {-0.57919 2.57158 34.72719} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.57919 2.57158 34.72719} {-0.43888 2.08920 34.45543} radius 0.26000 resolution 10
graphics $m cylinder {-2.37700 7.21600 36.35800} {-2.06166 6.13188 35.74725} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.06166 6.13188 35.74725} {-1.93902 5.71028 35.50973} radius 0.26000 resolution 10
graphics $m cylinder {0.09500 9.16500 38.49500} {0.36459 8.23816 37.97285} radius 0.12194 resolution 8 filled yes
graphics $m cone {0.36459 8.23816 37.97285} {0.46944 7.87772 37.76979} radius 0.24387 resolution 10
graphics $m cylinder {-3.78200 31.46700 3.38300} {-3.43289 30.26680 2.70685} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.43289 30.26680 2.70685} {-3.29713 29.80005 2.44390} radius 0.26000 resolution 10
graphics $m cylinder {-5.65400 28.14200 3.45000} {-5.27326 26.83304 2.71258} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.27326 26.83304 2.71258} {-5.12519 26.32400 2.42580} radius 0.26000 resolution 10
graphics $m cylinder {-4.50600 25.34600 5.77800} {-4.12083 24.02182 5.03200} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.12083 24.02182 5.03200} {-3.97104 23.50687 4.74189} radius 0.26000 resolution 10
graphics $m cylinder {-4.97700 21.60700 5.08200} {-4.58323 20.25326 4.31934} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.58323 20.25326 4.31934} {-4.43010 19.72680 4.02276} radius 0.26000 resolution 10
graphics $m cylinder {-8.37600 21.40500 6.89600} {-7.99007 20.07821 6.14853} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.99007 20.07821 6.14853} {-7.83999 19.56223 5.85784} radius 0.26000 resolution 10
graphics $m cylinder {-9.83500 24.11500 4.57900} {-9.44985 22.79089 3.83304} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.44985 22.79089 3.83304} {-9.30007 22.27596 3.54295} radius 0.26000 resolution 10
graphics $m cylinder {-8.30500 22.32500 1.53200} {-7.90884 20.96304 0.76472} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.90884 20.96304 0.76472} {-7.75478 20.43339 0.46633} radius 0.26000 resolution 10
graphics $m cylinder {-9.97400 19.03500 2.69500} {-9.58066 17.68274 1.93318} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.58066 17.68274 1.93318} {-9.42770 17.15686 1.63692} radius 0.26000 resolution 10
graphics $m cylinder {-13.34300 20.89900 2.81100} {-12.96188 19.58874 2.07284} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.96188 19.58874 2.07284} {-12.81366 19.07919 1.78578} radius 0.26000 resolution 10
graphics $m cylinder {-12.85100 22.26300 -0.75200} {-12.46325 20.92995 -1.50299} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.46325 20.92995 -1.50299} {-12.31246 20.41155 -1.79505} radius 0.26000 resolution 10
graphics $m cylinder {-11.24700 19.32800 -2.64700} {-10.85192 17.96975 -3.41219} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.85192 17.96975 -3.41219} {-10.69828 17.44155 -3.70977} radius 0.26000 resolution 10
graphics $m cylinder {-12.79300 15.80200 -2.79200} {-12.39536 14.43494 -3.56216} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.39536 14.43494 -3.56216} {-12.24072 13.90331 -3.86166} radius 0.26000 resolution 10
graphics $m cylinder {-9.25800 14.31500 -3.21700} {-8.85154 12.91763 -4.00423} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.85154 12.91763 -4.00423} {-8.69347 12.37420 -4.31038} radius 0.26000 resolution 10
graphics $m cylinder {-7.77200 12.16400 -0.42000} {-7.37087 10.78494 -1.19692} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.37087 10.78494 -1.19692} {-7.21487 10.24864 -1.49905} radius 0.26000 resolution 10
graphics $m cylinder {-4.64600 10.09100 0.27200} {-4.23747 8.68651 -0.51924} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.23747 8.68651 -0.51924} {-4.07860 8.14033 -0.82695} radius 0.26000 resolution 10
graphics $m cylinder {-2.78400 8.90900 -1.77900} {-2.37456 7.50138 -2.57201} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.37456 7.50138 -2.57201} {-2.21533 6.95397 -2.88040} radius 0.26000 resolution 10
graphics $m cylinder {-4.00400 11.53400 -4.33100} {-3.59003 10.11082 -5.13277} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.59003 10.11082 -5.13277} {-3.42905 9.55736 -5.44457} radius 0.26000 resolution 10
graphics $m cylinder {-4.23800 14.90300 -2.53600} {-3.82949 13.49858 -3.32721} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.82949 13.49858 -3.32721} {-3.67062 12.95241 -3.63490} radius 0.26000 resolution 10
graphics $m cylinder {-1.20500 16.93400 -3.69600} {-0.79412 15.52143 -4.49179} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.79412 15.52143 -4.49179} {-0.63433 14.97210 -4.80127} radius 0.26000 resolution 10
graphics $m cylinder {-1.80900 20.45400 -2.25600} {-1.40452 19.06343 -3.03940} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.40452 19.06343 -3.03940} {-1.24722 18.52265 -3.34406} radius 0.26000 resolution 10
graphics $m cylinder {-0.46700 20.86800 1.31000} {-0.06554 19.48781 0.53245} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.06554 19.48781 0.53245} {0.09058 18.95107 0.23007} radius 0.26000 resolution 10
graphics $m cylinder {-1.16400 24.62700 1.74100} {-0.76753 23.26398 0.97312} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.76753 23.26398 0.97312} {-0.61335 22.73392 0.67450} radius 0.26000 resolution 10
graphics $m cylinder {-2.44200 27.73400 -0.07400} {-2.04573 26.37167 -0.84149} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.04573 26.37167 -0.84149} {-1.89163 25.84187 -1.13996} radius 0.26000 resolution 10
graphics $m cylinder {-0.10700 30.72800 0.48700} {0.28634 29.37574 -0.27482} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.28634 29.37574 -0.27482} {0.43930 28.84986 -0.57108} radius 0.26000 resolution 10
graphics $m cylinder {-2.16800 33.41600 -1.29400} {-1.79080 32.11920 -2.02457} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.79080 32.11920 -2.02457} {-1.64410 31.61489 -2.30868} radius 0.26000 resolution 10
graphics $m cylinder {-5.05400 33.82400 -3.74700} {-4.67266 32.51298 -4.48558} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.67266 32.51298 -4.48558} {-4.52436 32.00314 -4.77281} radius 0.26000 resolution 10
graphics $m cylinder {-7.27400 36.43100 -5.42600} {-6.90668 35.16820 -6.13742} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.90668 35.16820 -6.13742} {-6.76384 34.67711 -6.41408} radius 0.26000 resolution 10
graphics $m cylinder {-10.75100 35.26600 -6.51800} {-10.39318 34.03586 -7.21102} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.39318 34.03586 -7.21102} {-10.25403 33.55747 -7.48053} radius 0.26000 resolution 10
graphics $m cylinder {-11.07000 35.04500 -10.32400} {-10.71839 33.83618 -11.00501} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.71839 33.83618 -11.00501} {-10.58165 33.36608 -11.26985} radius 0.26000 resolution 10
graphics $m cylinder {-7.31200 35.79500 -10.82400} {-6.95589 34.57074 -11.51371} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.95589 34.57074 -11.51371} {-6.81741 34.09463 -11.78193} radius 0.26000 resolution 10
graphics $m cylinder {-4.58200 33.62600 -9.25700} {-4.19818 32.30646 -10.00038} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.19818 32.30646 -10.00038} {-4.04892 31.79331 -10.28948} radius 0.26000 resolution 10
graphics $m cylinder {-3.65300 31.14100 -6.51400} {-3.26237 29.79806 -7.27057} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.26237 29.79806 -7.27057} {-3.11046 29.27580 -7.56479} radius 0.26000 resolution 10
graphics $m cylinder {-0.23200 30.21600 -5.03200} {0.16009 28.86801 -5.79141} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.16009 28.86801 -5.79141} {0.31258 28.34380 -6.08674} radius 0.26000 resolution 10
graphics $m cylinder {-0.01000 26.78500 -3.39200} {0.38518 25.42639 -4.15739} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.38518 25.42639 -4.15739} {0.53887 24.89804 -4.45505} radius 0.26000 resolution 10
graphics $m cylinder {2.64800 24.55600 -1.76000} {3.04538 23.18984 -2.52965} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.04538 23.18984 -2.52965} {3.19992 22.65855 -2.82896} radius 0.26000 resolution 10
graphics $m cylinder {3.45300 20.90900 -2.39100} {3.85509 19.52666 -3.16976} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.85509 19.52666 -3.16976} {4.01145 18.98909 -3.47261} radius 0.26000 resolution 10
graphics $m cylinder {6.02700 19.61700 0.09600} {6.42892 18.23524 -0.68244} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.42892 18.23524 -0.68244} {6.58522 17.69789 -0.98516} radius 0.26000 resolution 10
graphics $m cylinder {7.98700 16.76200 -1.53800} {8.39438 15.36146 -2.32702} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.39438 15.36146 -2.32702} {8.55281 14.81681 -2.63386} radius 0.26000 resolution 10
graphics $m cylinder {8.99400 14.07300 0.98400} {9.39732 12.68644 0.20286} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.39732 12.68644 0.20286} {9.55416 12.14722 -0.10092} radius 0.26000 resolution 10
graphics $m cylinder {10.68200 10.67700 0.45400} {11.08778 9.28197 -0.33191} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.08778 9.28197 -0.33191} {11.24558 8.73946 -0.63755} radius 0.26000 resolution 10
graphics $m cylinder {7.87400 9.28400 2.67300} {8.28468 7.87211 1.87759} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.28468 7.87211 1.87759} {8.44439 7.32304 1.56826} radius 0.26000 resolution 10
graphics $m cylinder {5.30400 9.64500 -0.16700} {5.71779 8.22243 -0.96843} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.71779 8.22243 -0.96843} {5.87871 7.66920 -1.28010} radius 0.26000 resolution 10
graphics $m cylinder {4.05600 6.23300 -1.48500} {4.46674 4.82092 -2.28052} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.46674 4.82092 -2.28052} {4.62647 4.27178 -2.58988} radius 0.26000 resolution 10
graphics $m cylinder {4.92200 6.70300 -5.20500} {5.33627 5.27876 -6.00737} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.33627 5.27876 -6.00737} {5.49738 4.72489 -6.31940} radius 0.26000 resolution 10
graphics $m cylinder {8.67700 7.15300 -4.43500} {9.09012 5.73274 -5.23513} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.09012 5.73274 -5.23513} {9.25077 5.18042 -5.54629} radius 0.26000 resolution 10
graphics $m cylinder {8.91100 3.41400 -3.65500} {9.31177 2.03620 -4.43121} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.31177 2.03620 -4.43121} {9.46762 1.50039 -4.73306} radius 0.26000 resolution 10
graphics $m cylinder {8.12800 2.80100 -7.36700} {8.52556 1.43423 -8.13699} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.52556 1.43423 -8.13699} {8.68016 0.90271 -8.43643} radius 0.26000 resolution 10
graphics $m cylinder {9.47000 5.99000 -9.02400} {9.87268 4.60562 -9.80391} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.87268 4.60562 -9.80391} {10.02928 4.06725 -10.10721} radius 0.26000 resolution 10
graphics $m cylinder {12.28900 4.90500 -8.72100} {12.68934 3.52866 -9.49639} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.68934 3.52866 -9.49639} {12.84503 2.99341 -9.79792} radius 0.26000 resolution 10
graphics $m cylinder {13.77500 2.25200 -6.33800} {14.15972 0.92937 -7.08313} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.15972 0.92937 -7.08313} {14.30933 0.41501 -7.37290} radius 0.26000 resolution 10
graphics $m cylinder {16.98500 3.82900 -4.93100} {17.35814 2.54619 -5.65369} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.35814 2.54619 -5.65369} {17.50325 2.04732 -5.93474} radius 0.26000 resolution 10
graphics $m cylinder {16.46700 7.05600 -6.98800} {16.85603 5.71856 -7.74147} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.85603 5.71856 -7.74147} {17.00731 5.19845 -8.03449} radius 0.26000 resolution 10
graphics $m cylinder {13.43200 9.08100 -5.78100} {13.82812 7.71916 -6.54822} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.82812 7.71916 -6.54822} {13.98217 7.18956 -6.84658} radius 0.26000 resolution 10
graphics $m cylinder {12.18200 11.46500 -8.52400} {12.58269 10.08746 -9.30006} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.58269 10.08746 -9.30006} {12.73851 9.55176 -9.60186} radius 0.26000 resolution 10
graphics $m cylinder {8.80000 13.22900 -8.25500} {9.21068 11.81712 -9.05041} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.21068 11.81712 -9.05041} {9.37039 11.26806 -9.35973} radius 0.26000 resolution 10
graphics $m cylinder {6.67100 12.12400 -11.27800} {7.07768 10.72586 -12.06567} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.07768 10.72586 -12.06567} {7.23584 10.18214 -12.37198} radius 0.26000 resolution 10
graphics $m cylinder {6.07800 14.95100 -13.81400} {6.48280 13.55935 -14.59801} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.48280 13.55935 -14.59801} {6.64022 13.01815 -14.90291} radius 0.26000 resolution 10
graphics $m cylinder {2.40500 13.87500 -14.16900} {2.81157 12.47724 -14.95645} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.81157 12.47724 -14.95645} {2.96968 11.93367 -15.26268} radius 0.26000 resolution 10
graphics $m cylinder {1.95100 14.45400 -10.38500} {2.36090 13.04480 -11.17890} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.36090 13.04480 -11.17890} {2.52031 12.49677 -11.48764} radius 0.26000 resolution 10
graphics $m cylinder {3.24900 18.05100 -10.84900} {3.65766 16.64606 -11.64050} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.65766 16.64606 -11.64050} {3.81659 16.09969 -11.94830} radius 0.26000 resolution 10
graphics $m cylinder {0.41700 18.45600 -13.41400} {0.82430 17.05573 -14.20287} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.82430 17.05573 -14.20287} {0.98270 16.51118 -14.50965} radius 0.26000 resolution 10
graphics $m cylinder {-2.08200 16.85000 -10.98300} {-1.67238 15.44177 -11.77635} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.67238 15.44177 -11.77635} {-1.51308 14.89412 -12.08488} radius 0.26000 resolution 10
graphics $m cylinder {-0.97600 19.10700 -8.08600} {-0.56792 17.70405 -8.87637} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.56792 17.70405 -8.87637} {-0.40922 17.15846 -9.18374} radius 0.26000 resolution 10
graphics $m cylinder {-1.36300 22.19900 -10.35000} {-0.95717 20.80381 -11.13601} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.95717 20.80381 -11.13601} {-0.79935 20.26123 -11.44168} radius 0.26000 resolution 10
graphics $m cylinder {-4.82400 20.97700 -11.50000} {-4.41945 19.58619 -12.28354} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.41945 19.58619 -12.28354} {-4.26212 19.04532 -12.58825} radius 0.26000 resolution 10
graphics $m cylinder {-5.85700 20.59000 -7.80700} {-5.45229 19.19863 -8.59085} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.45229 19.19863 -8.59085} {-5.29490 18.65754 -8.89568} radius 0.26000 resolution 10
graphics $m cylinder {-4.56400 24.14000 -7.07800} {-4.16302 22.76148 -7.85461} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.16302 22.76148 -7.85461} {-4.00709 22.22539 -8.15663} radius 0.26000 resolution 10
graphics $m cylinder {-6.69300 25.34000 -10.05800} {-6.29393 23.96804 -10.83092} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.29393 23.96804 -10.83092} {-6.13874 23.43450 -11.13149} radius 0.26000 resolution 10
graphics $m cylinder {-9.69400 23.51800 -8.52400} {-9.29750 22.15487 -9.29194} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.29750 22.15487 -9.29194} {-9.14331 21.62476 -9.59059} radius 0.26000 resolution 10
graphics $m cylinder {-9.25600 25.37400 -5.19400} {-8.86051 24.01433 -5.95999} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.86051 24.01433 -5.95999} {-8.70670 23.48557 -6.25788} radius 0.26000 resolution 10
graphics $m cylinder {-9.11800 28.69700 -7.11200} {-8.72628 27.35032 -7.87068} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.72628 27.35032 -7.87068} {-8.57395 26.82661 -8.16572} radius 0.26000 resolution 10
graphics $m cylinder {-12.24000 27.73600 -9.13200} {-11.85165 26.40089 -9.88416} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.85165 26.40089 -9.88416} {-11.70063 25.88168 -10.17666} radius 0.26000 resolution 10
graphics $m cylinder {-14.23500 26.83300 -5.96500} {-13.85696 25.53335 -6.69718} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.85696 25.53335 -6.69718} {-13.70995 25.02793 -6.98192} radius 0.26000 resolution 10
graphics $m cylinder {-13.23700 30.12700 -4.26800} {-12.87223 28.87296 -4.97449} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.87223 28.87296 -4.97449} {-12.73038 28.38527 -5.24923} radius 0.26000 resolution 10
graphics $m cylinder {-13.93600 32.20400 -7.42300} {-13.59553 31.03351 -8.08241} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.59553 31.03351 -8.08241} {-13.46313 30.57832 -8.33885} radius 0.26000 resolution 10
graphics $m cylinder {-13.69300 17.55900 -15.08500} {-13.42552 16.63942 -15.60306} radius 0.12098 resolution 8 filled yes
graphics $m cone {-13.42552 16.63942 -15.60306} {-13.32150 16.28181 -15.80453} radius 0.24196 resolution 10
graphics $m cylinder {-10.00800 17.67800 -16.11800} {-9.71519 16.67135 -16.68511} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.71519 16.67135 -16.68511} {-9.60132 16.27988 -16.90566} radius 0.26000 resolution 10
graphics $m cylinder {-10.44300 17.92000 -19.90500} {-10.12240 16.81780 -20.52594} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.12240 16.81780 -20.52594} {-9.99772 16.38916 -20.76742} radius 0.26000 resolution 10
graphics $m cylinder {-7.01200 18.72200 -21.37500} {-6.67004 17.54636 -22.03732} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.67004 17.54636 -22.03732} {-6.53705 17.08917 -22.29488} radius 0.26000 resolution 10
graphics $m cylinder {-3.40500 19.86700 -20.92800} {-3.04152 18.61737 -21.63200} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.04152 18.61737 -21.63200} {-2.90016 18.13141 -21.90578} radius 0.26000 resolution 10
graphics $m cylinder {-1.31100 21.90400 -23.40000} {-0.95327 20.67414 -24.09286} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.95327 20.67414 -24.09286} {-0.81415 20.19586 -24.36231} radius 0.26000 resolution 10
graphics $m cylinder {2.39600 22.86200 -23.44100} {2.75365 21.63243 -24.13370} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.75365 21.63243 -24.13370} {2.89274 21.15426 -24.40308} radius 0.26000 resolution 10
graphics $m cylinder {3.44100 20.89800 -20.33200} {3.80914 19.63238 -21.04501} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.80914 19.63238 -21.04501} {3.95230 19.14019 -21.32229} radius 0.26000 resolution 10
graphics $m cylinder {7.26400 21.19000 -19.92900} {7.64301 19.88699 -20.66307} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.64301 19.88699 -20.66307} {7.79041 19.38026 -20.94855} radius 0.26000 resolution 10
graphics $m cylinder {9.34200 19.42400 -17.23700} {9.71511 18.14127 -17.95965} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.71511 18.14127 -17.95965} {9.86021 17.64243 -18.24068} radius 0.26000 resolution 10
graphics $m cylinder {12.49200 21.59900 -16.97600} {12.83464 20.42105 -17.63962} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.83464 20.42105 -17.63962} {12.96788 19.96296 -17.89769} radius 0.26000 resolution 10
graphics $m cylinder {14.21700 19.90200 -13.99500} {14.57556 18.66931 -14.68946} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.57556 18.66931 -14.68946} {14.71500 18.18992 -14.95953} radius 0.26000 resolution 10
graphics $m cylinder {13.60300 16.86800 -11.74200} {13.98707 15.54759 -12.48588} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.98707 15.54759 -12.48588} {14.13644 15.03410 -12.77516} radius 0.26000 resolution 10
graphics $m cylinder {11.86300 17.54700 -8.40700} {12.26416 16.16784 -9.18397} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.26416 16.16784 -9.18397} {12.42017 15.63150 -9.48613} radius 0.26000 resolution 10
graphics $m cylinder {13.26600 15.44500 -5.52100} {13.66453 14.07488 -6.29288} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.66453 14.07488 -6.29288} {13.81952 13.54205 -6.59306} radius 0.26000 resolution 10
graphics $m cylinder {12.66400 14.73300 -1.77900} {13.06319 13.36061 -2.55216} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.06319 13.36061 -2.55216} {13.21843 12.82690 -2.85283} radius 0.26000 resolution 10
graphics $m cylinder {13.39900 17.81100 0.36500} {13.78969 16.46786 -0.39168} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.78969 16.46786 -0.39168} {13.94162 15.94553 -0.68595} radius 0.26000 resolution 10
graphics $m cylinder {12.11900 20.21900 -2.33900} {12.51917 18.84325 -3.11405} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.51917 18.84325 -3.11405} {12.67479 18.30823 -3.41546} radius 0.26000 resolution 10
graphics $m cylinder {9.24700 22.58000 -1.52500} {9.64088 21.22589 -2.28786} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.64088 21.22589 -2.28786} {9.79405 20.69929 -2.58453} radius 0.26000 resolution 10
graphics $m cylinder {7.35200 23.05700 -4.80400} {7.74825 21.69472 -5.57146} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.74825 21.69472 -5.57146} {7.90235 21.16495 -5.86992} radius 0.26000 resolution 10
graphics $m cylinder {5.56600 26.42700 -5.12000} {5.96353 25.06033 -5.88994} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.96353 25.06033 -5.88994} {6.11812 24.52885 -6.18936} radius 0.26000 resolution 10
graphics $m cylinder {2.79100 26.36700 -7.74600} {3.18350 25.01761 -8.50620} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.18350 25.01761 -8.50620} {3.33614 24.49284 -8.80184} radius 0.26000 resolution 10
graphics $m cylinder {1.14700 29.47100 -9.24300} {1.53269 28.14505 -9.99000} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.53269 28.14505 -9.99000} {1.68267 27.62940 -10.28050} radius 0.26000 resolution 10
graphics $m cylinder {-2.06300 29.13900 -11.30000} {-1.67735 27.81317 -12.04693} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.67735 27.81317 -12.04693} {-1.52738 27.29757 -12.33740} radius 0.26000 resolution 10
graphics $m cylinder {-3.75900 32.04300 -13.13100} {-3.39659 30.79707 -13.83291} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.39659 30.79707 -13.83291} {-3.25566 30.31254 -14.10588} radius 0.26000 resolution 10
graphics $m cylinder {-7.26500 32.28100 -14.61300} {-6.94871 31.19364 -15.22558} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.94871 31.19364 -15.22558} {-6.82571 30.77077 -15.46381} radius 0.26000 resolution 10
graphics $m cylinder {-7.07300 33.02200 -18.34000} {-6.80156 32.08881 -18.86573} radius 0.12277 resolution 8 filled yes
graphics $m cone {-6.80156 32.08881 -18.86573} {-6.69600 31.72590 -19.07018} radius 0.24555 resolution 10
graphics $m cylinder {3.55700 -9.83600 -26.92700} {3.90544 -11.03392 -27.60187} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.90544 -11.03392 -27.60187} {4.04095 -11.49978 -27.86432} radius 0.26000 resolution 10
graphics $m cylinder {5.41000 -8.92500 -23.71500} {5.78977 -10.23062 -24.45054} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.78977 -10.23062 -24.45054} {5.93746 -10.73836 -24.73659} radius 0.26000 resolution 10
graphics $m cylinder {4.23500 -10.29800 -20.35800} {4.61990 -11.62126 -21.10348} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.61990 -11.62126 -21.10348} {4.76959 -12.13586 -21.39339} radius 0.26000 resolution 10
graphics $m cylinder {4.69700 -8.51300 -16.99500} {5.09034 -9.86526 -17.75682} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.09034 -9.86526 -17.75682} {5.24330 -10.39114 -18.05308} radius 0.26000 resolution 10
graphics $m cylinder {8.08100 -10.20700 -16.24000} {8.46680 -11.53336 -16.98723} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.46680 -11.53336 -16.98723} {8.61684 -12.04916 -17.27781} radius 0.26000 resolution 10
graphics $m cylinder {9.56900 -8.81900 -19.50700} {9.95383 -10.14201 -20.25234} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.95383 -10.14201 -20.25234} {10.10349 -10.65651 -20.54219} radius 0.26000 resolution 10
graphics $m cylinder {8.06200 -5.36900 -18.72200} {8.45703 -6.72709 -19.48710} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.45703 -6.72709 -19.48710} {8.61066 -7.25524 -19.78464} radius 0.26000 resolution 10
graphics $m cylinder {9.70400 -5.50100 -15.22000} {10.09669 -6.85105 -15.98057} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.09669 -6.85105 -15.98057} {10.24941 -7.37606 -16.27635} radius 0.26000 resolution 10
graphics $m cylinder {13.08000 -6.19200 -16.94200} {13.46036 -7.49965 -17.67869} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.46036 -7.49965 -17.67869} {13.60828 -8.00818 -17.96518} radius 0.26000 resolution 10
graphics $m cylinder {12.62900 -3.19700 -19.31600} {13.01593 -4.52724 -20.06542} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.01593 -4.52724 -20.06542} {13.16641 -5.04456 -20.35685} radius 0.26000 resolution 10
graphics $m cylinder {11.03300 -0.50300 -17.09400} {11.42715 -1.85804 -17.85739} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.42715 -1.85804 -17.85739} {11.58043 -2.38501 -18.15426} radius 0.26000 resolution 10
graphics $m cylinder {12.56100 0.68800 -13.76000} {12.95865 -0.67909 -14.53017} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.95865 -0.67909 -14.53017} {13.11329 -1.21073 -14.82968} radius 0.26000 resolution 10
graphics $m cylinder {9.02400 1.55400 -12.49700} {9.42994 0.15842 -13.28322} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.42994 0.15842 -13.28322} {9.58780 -0.38430 -13.58897} radius 0.26000 resolution 10
graphics $m cylinder {7.51200 -0.46500 -9.61100} {7.91311 -1.84399 -10.38788} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.91311 -1.84399 -10.38788} {8.06910 -2.38026 -10.68999} radius 0.26000 resolution 10
graphics $m cylinder {4.37200 -0.47800 -7.44500} {4.78042 -1.88212 -8.23604} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.78042 -1.88212 -8.23604} {4.93926 -2.42817 -8.54366} radius 0.26000 resolution 10
graphics $m cylinder {2.53100 1.84900 -6.93900} {2.94103 0.43936 -7.73315} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.94103 0.43936 -7.73315} {3.10048 -0.10884 -8.04198} radius 0.26000 resolution 10
graphics $m cylinder {3.77200 3.48100 -10.20700} {4.18628 2.05674 -11.00938} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.18628 2.05674 -11.00938} {4.34739 1.50286 -11.32142} radius 0.26000 resolution 10
graphics $m cylinder {4.00600 0.75500 -12.88300} {4.41424 -0.64848 -13.67368} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.41424 -0.64848 -13.67368} {4.57300 -1.19428 -13.98116} radius 0.26000 resolution 10
graphics $m cylinder {0.99100 1.26900 -15.18500} {1.40126 -0.14143 -15.97959} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.40126 -0.14143 -15.97959} {1.56080 -0.68994 -16.28860} radius 0.26000 resolution 10
graphics $m cylinder {1.59900 -1.16400 -18.11000} {2.00305 -2.55309 -18.89257} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.00305 -2.55309 -18.89257} {2.16018 -3.09329 -19.19690} radius 0.26000 resolution 10
graphics $m cylinder {0.23000 -4.67600 -17.44200} {0.63164 -6.05681 -18.21990} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.63164 -6.05681 -18.21990} {0.78784 -6.59379 -18.52242} radius 0.26000 resolution 10
graphics $m cylinder {0.93500 -6.22200 -20.89900} {1.33083 -7.58281 -21.66564} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.33083 -7.58281 -21.66564} {1.48476 -8.11202 -21.96377} radius 0.26000 resolution 10
graphics $m cylinder {2.23600 -5.42200 -24.39900} {2.63145 -6.78153 -25.16491} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.63145 -6.78153 -25.16491} {2.78524 -7.31023 -25.46277} radius 0.26000 resolution 10
graphics $m cylinder {-0.08800 -6.83800 -27.10400} {0.30470 -8.18805 -27.86458} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.30470 -8.18805 -27.86458} {0.45741 -8.71307 -28.16035} radius 0.26000 resolution 10
graphics $m cylinder {1.98900 -5.94600 -30.19500} {2.36535 -7.23985 -30.92391} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.36535 -7.23985 -30.92391} {2.51171 -7.74302 -31.20738} radius 0.26000 resolution 10
graphics $m cylinder {4.89300 -3.73900 -31.30000} {5.27323 -5.04619 -32.03643} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.27323 -5.04619 -32.03643} {5.42110 -5.55454 -32.32282} radius 0.26000 resolution 10
graphics $m cylinder {7.13300 -2.92100 -34.26900} {7.49913 -4.17971 -34.97812} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.49913 -4.17971 -34.97812} {7.64151 -4.66921 -35.25388} radius 0.26000 resolution 10
graphics $m cylinder {10.61800 -1.55500 -33.45800} {10.97558 -2.78432 -34.15056} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.97558 -2.78432 -34.15056} {11.11463 -3.26239 -34.41988} radius 0.26000 resolution 10
graphics $m cylinder {10.97400 2.14600 -34.36000} {11.32556 0.93737 -35.04091} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.32556 0.93737 -35.04091} {11.46228 0.46734 -35.30570} radius 0.26000 resolution 10
graphics $m cylinder {7.22600 2.42900 -35.25500} {7.58108 1.20826 -35.94273} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.58108 1.20826 -35.94273} {7.71917 0.73353 -36.21017} radius 0.26000 resolution 10
graphics $m cylinder {4.47600 1.58500 -32.74500} {4.85830 0.27069 -33.48544} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.85830 0.27069 -33.48544} {5.00697 -0.24044 -33.77339} radius 0.26000 resolution 10
graphics $m cylinder {3.50900 -0.29500 -29.56200} {3.89816 -1.63290 -30.31573} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.89816 -1.63290 -30.31573} {4.04950 -2.15320 -30.60885} radius 0.26000 resolution 10
graphics $m cylinder {0.07800 -1.41700 -28.26100} {0.46910 -2.76157 -29.01849} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.46910 -2.76157 -29.01849} {0.62120 -3.28446 -29.31306} radius 0.26000 resolution 10
graphics $m cylinder {-0.17100 -1.95700 -24.49600} {0.22395 -3.31479 -25.26093} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.22395 -3.31479 -25.26093} {0.37754 -3.84282 -25.55841} radius 0.26000 resolution 10
graphics $m cylinder {-2.84700 -2.83600 -21.89700} {-2.44929 -4.20329 -22.66728} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.44929 -4.20329 -22.66728} {-2.29463 -4.73501 -22.96684} radius 0.26000 resolution 10
graphics $m cylinder {-3.66200 -1.14500 -18.60400} {-3.26117 -2.52301 -19.38033} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.26117 -2.52301 -19.38033} {-3.10529 -3.05891 -19.68223} radius 0.26000 resolution 10
graphics $m cylinder {-6.26300 -3.11200 -16.64000} {-5.86109 -4.49372 -17.41841} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.86109 -4.49372 -17.41841} {-5.70480 -5.03105 -17.72113} radius 0.26000 resolution 10
graphics $m cylinder {-8.21400 -0.68900 -14.40900} {-7.80717 -2.08765 -15.19695} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.80717 -2.08765 -15.19695} {-7.64896 -2.63157 -15.50338} radius 0.26000 resolution 10
graphics $m cylinder {-9.25700 -2.28100 -11.09100} {-8.85279 -3.67063 -11.87387} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.85279 -3.67063 -11.87387} {-8.69560 -4.21105 -12.17832} radius 0.26000 resolution 10
graphics $m cylinder {-10.94600 -0.74700 -8.01400} {-10.53982 -2.14341 -8.80069} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.53982 -2.14341 -8.80069} {-10.38186 -2.68646 -9.10663} radius 0.26000 resolution 10
graphics $m cylinder {-8.16200 -2.45700 -6.00600} {-7.75055 -3.87153 -6.80290} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.75055 -3.87153 -6.80290} {-7.59054 -4.42162 -7.11280} radius 0.26000 resolution 10
graphics $m cylinder {-5.56300 0.12000 -7.19800} {-5.14912 -1.30290 -7.99961} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.14912 -1.30290 -7.99961} {-4.98816 -1.85625 -8.31135} radius 0.26000 resolution 10
graphics $m cylinder {-4.31100 2.38800 -4.33400} {-3.90078 0.97769 -5.12852} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.90078 0.97769 -5.12852} {-3.74125 0.42924 -5.43750} radius 0.26000 resolution 10
graphics $m cylinder {-5.15200 5.80300 -5.89800} {-4.73887 4.38269 -6.69816} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.73887 4.38269 -6.69816} {-4.57820 3.83034 -7.00933} radius 0.26000 resolution 10
graphics $m cylinder {-8.90800 4.95200 -6.11200} {-8.49513 3.53258 -6.91165} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.49513 3.53258 -6.91165} {-8.33457 2.98059 -7.22263} radius 0.26000 resolution 10
graphics $m cylinder {-9.15300 5.33200 -2.31500} {-8.75261 3.95549 -3.09048} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.75261 3.95549 -3.09048} {-8.59690 3.42019 -3.39205} radius 0.26000 resolution 10
graphics $m cylinder {-8.37700 9.05600 -2.85400} {-7.98131 7.69564 -3.62038} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.98131 7.69564 -3.62038} {-7.82743 7.16661 -3.91842} radius 0.26000 resolution 10
graphics $m cylinder {-9.69900 9.66400 -6.40500} {-9.29722 8.28273 -7.18316} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.29722 8.28273 -7.18316} {-9.14098 7.74557 -7.48578} radius 0.26000 resolution 10
graphics $m cylinder {-12.52100 9.72300 -5.29000} {-12.12163 8.35001 -6.06350} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.12163 8.35001 -6.06350} {-11.96632 7.81607 -6.36430} radius 0.26000 resolution 10
graphics $m cylinder {-14.02600 8.26300 -2.04500} {-13.64205 6.94302 -2.78863} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.64205 6.94302 -2.78863} {-13.49274 6.42969 -3.07782} radius 0.26000 resolution 10
graphics $m cylinder {-17.24800 6.48100 -3.14400} {-16.87451 5.19699 -3.86737} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.87451 5.19699 -3.86737} {-16.72927 4.69765 -4.14868} radius 0.26000 resolution 10
graphics $m cylinder {-16.70200 7.47400 -6.83900} {-16.31395 6.13993 -7.59057} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.31395 6.13993 -7.59057} {-16.16305 5.62112 -7.88285} radius 0.26000 resolution 10
graphics $m cylinder {-13.65900 5.70100 -8.38300} {-13.26305 4.33975 -9.14988} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.26305 4.33975 -9.14988} {-13.10907 3.81038 -9.44812} radius 0.26000 resolution 10
graphics $m cylinder {-12.37800 7.58600 -11.48000} {-11.97830 6.21187 -12.25414} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.97830 6.21187 -12.25414} {-11.82286 5.67749 -12.55519} radius 0.26000 resolution 10
graphics $m cylinder {-8.99100 6.77800 -13.06900} {-8.58156 5.37038 -13.86201} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.58156 5.37038 -13.86201} {-8.42233 4.82297 -14.17040} radius 0.26000 resolution 10
graphics $m cylinder {-6.84700 9.98700 -12.91400} {-6.44147 8.59284 -13.69943} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.44147 8.59284 -13.69943} {-6.28377 8.05066 -14.00487} radius 0.26000 resolution 10
graphics $m cylinder {-6.22400 11.55600 -16.36300} {-5.82024 10.16791 -17.14500} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.82024 10.16791 -17.14500} {-5.66322 9.62810 -17.44912} radius 0.26000 resolution 10
graphics $m cylinder {-2.55400 12.20100 -15.42100} {-2.14844 10.80674 -16.20648} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.14844 10.80674 -16.20648} {-1.99073 10.26452 -16.51195} radius 0.26000 resolution 10
graphics $m cylinder {-2.12000 8.41500 -14.83800} {-1.71067 7.00776 -15.63079} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.71067 7.00776 -15.63079} {-1.55148 6.46050 -15.93910} radius 0.26000 resolution 10
graphics $m cylinder {-3.40100 7.78700 -18.41800} {-2.99316 6.38488 -19.20790} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.99316 6.38488 -19.20790} {-2.83456 5.83962 -19.51509} radius 0.26000 resolution 10
graphics $m cylinder {-0.55000 10.10100 -19.55600} {-0.14253 8.70017 -20.34518} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.14253 8.70017 -20.34518} {0.01592 8.15540 -20.65208} radius 0.26000 resolution 10
graphics $m cylinder {1.92800 8.24600 -17.28100} {2.33703 6.83980 -18.07321} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.33703 6.83980 -18.07321} {2.49609 6.29294 -18.38129} radius 0.26000 resolution 10
graphics $m cylinder {0.80600 4.81700 -18.58000} {1.21312 3.41737 -19.36850} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.21312 3.41737 -19.36850} {1.37144 2.87307 -19.67514} radius 0.26000 resolution 10
graphics $m cylinder {1.22200 6.05100 -22.20300} {1.62759 4.65661 -22.98855} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.62759 4.65661 -22.98855} {1.78532 4.11435 -23.29405} radius 0.26000 resolution 10
graphics $m cylinder {4.68600 7.49200 -21.35300} {5.09114 6.09916 -22.13768} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.09114 6.09916 -22.13768} {5.24870 5.55750 -22.44283} radius 0.26000 resolution 10
graphics $m cylinder {5.68900 4.07600 -19.87300} {6.09314 2.68662 -20.65573} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.09314 2.68662 -20.65573} {6.25030 2.14631 -20.96013} radius 0.26000 resolution 10
graphics $m cylinder {4.40800 2.33000 -23.05200} {4.80891 0.95171 -23.82849} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.80891 0.95171 -23.82849} {4.96482 0.41570 -24.13045} radius 0.26000 resolution 10
graphics $m cylinder {6.56900 4.80000 -25.07200} {6.96822 3.42753 -25.84521} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.96822 3.42753 -25.84521} {7.12347 2.89379 -26.14590} radius 0.26000 resolution 10
graphics $m cylinder {9.54600 3.85400 -22.85100} {9.94259 2.49056 -23.61912} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.94259 2.49056 -23.61912} {10.09682 1.96033 -23.91783} radius 0.26000 resolution 10
graphics $m cylinder {9.07800 0.12600 -23.63300} {9.47254 -1.23038 -24.39714} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.47254 -1.23038 -24.39714} {9.62597 -1.75787 -24.69431} radius 0.26000 resolution 10
graphics $m cylinder {8.97500 0.96200 -27.37800} {9.36571 -0.38121 -28.13472} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.36571 -0.38121 -28.13472} {9.51765 -0.90357 -28.42900} radius 0.26000 resolution 10
graphics $m cylinder {12.11600 3.15000 -27.03800} {12.50500 1.81266 -27.79141} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.50500 1.81266 -27.79141} {12.65627 1.29258 -28.08441} radius 0.26000 resolution 10
graphics $m cylinder {14.06300 0.38100 -25.20900} {14.44082 -0.91791 -25.94076} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.44082 -0.91791 -25.94076} {14.58775 -1.42304 -26.22534} radius 0.26000 resolution 10
graphics $m cylinder {13.06200 -2.22100 -27.85100} {13.42719 -3.47650 -28.55831} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.42719 -3.47650 -28.55831} {13.56921 -3.96475 -28.83337} radius 0.26000 resolution 10
graphics $m cylinder {13.81000 0.16100 -30.77100} {14.15032 -1.00899 -31.43013} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.15032 -1.00899 -31.43013} {14.28267 -1.46399 -31.68646} radius 0.26000 resolution 10
graphics $m cylinder {17.00900 1.96100 -29.65700} {17.26491 1.08120 -30.15265} radius 0.11575 resolution 8 filled yes
graphics $m cone {17.26491 1.08120 -30.15265} {17.36443 0.73906 -30.34540} radius 0.23150 resolution 10
graphics $m cylinder {13.53300 11.84000 -19.02400} {13.80082 10.91925 -19.54272} radius 0.12114 resolution 8 filled yes
graphics $m cone {13.80082 10.91925 -19.54272} {13.90498 10.56118 -19.74445} radius 0.24227 resolution 10
graphics $m cylinder {9.87400 12.83600 -19.50600} {10.16677 11.82949 -20.07303} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.16677 11.82949 -20.07303} {10.28062 11.43807 -20.29355} radius 0.26000 resolution 10
graphics $m cylinder {10.35500 16.36800 -20.88500} {10.67540 15.26651 -21.50555} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.67540 15.26651 -21.50555} {10.79999 14.83815 -21.74687} radius 0.26000 resolution 10
graphics $m cylinder {6.94900 17.55600 -22.12900} {7.29188 16.37721 -22.79309} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.29188 16.37721 -22.79309} {7.42522 15.91880 -23.05135} radius 0.26000 resolution 10
graphics $m cylinder {3.34000 16.82000 -23.11700} {3.70445 15.56707 -23.82286} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.70445 15.56707 -23.82286} {3.84617 15.07982 -24.09736} radius 0.26000 resolution 10
graphics $m cylinder {1.28700 18.58400 -25.81800} {1.64478 17.35397 -26.51096} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.64478 17.35397 -26.51096} {1.78392 16.87562 -26.78044} radius 0.26000 resolution 10
graphics $m cylinder {-2.41200 18.36000 -26.77600} {-2.05510 17.13300 -27.46725} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.05510 17.13300 -27.46725} {-1.91630 16.65584 -27.73607} radius 0.26000 resolution 10
graphics $m cylinder {-3.49900 15.98800 -23.97600} {-3.13191 14.72598 -24.68698} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.13191 14.72598 -24.68698} {-2.98915 14.23519 -24.96347} radius 0.26000 resolution 10
graphics $m cylinder {-7.31900 15.52000 -24.17400} {-6.94219 14.22457 -24.90380} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.94219 14.22457 -24.90380} {-6.79565 13.72079 -25.18762} radius 0.26000 resolution 10
graphics $m cylinder {-9.43200 13.50400 -21.69800} {-9.06060 12.22716 -22.41733} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.06060 12.22716 -22.41733} {-8.91617 11.73061 -22.69707} radius 0.26000 resolution 10
graphics $m cylinder {-12.58100 12.62300 -23.70000} {-12.24070 11.45306 -24.35910} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.24070 11.45306 -24.35910} {-12.10836 10.99809 -24.61542} radius 0.26000 resolution 10
graphics $m cylinder {-14.33500 10.30700 -21.19100} {-13.97811 9.08005 -21.88222} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.97811 9.08005 -21.88222} {-13.83932 8.60291 -22.15103} radius 0.26000 resolution 10
graphics $m cylinder {-13.74100 9.05200 -17.61700} {-13.35839 7.73661 -18.35805} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.35839 7.73661 -18.35805} {-13.20959 7.22507 -18.64623} radius 0.26000 resolution 10
graphics $m cylinder {-12.03500 5.65200 -17.24800} {-11.63480 4.27615 -18.02311} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.63480 4.27615 -18.02311} {-11.47917 3.74109 -18.32454} radius 0.26000 resolution 10
graphics $m cylinder {-13.47100 3.54200 -14.37800} {-13.07299 2.17367 -15.14887} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.07299 2.17367 -15.14887} {-12.91820 1.64154 -15.44866} radius 0.26000 resolution 10
graphics $m cylinder {-12.89800 0.18700 -12.57100} {-12.49862 -1.18603 -13.34452} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.49862 -1.18603 -13.34452} {-12.34331 -1.71998 -13.64533} radius 0.26000 resolution 10
graphics $m cylinder {-13.63600 -2.78200 -14.86600} {-13.24485 -4.12675 -15.62359} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.24485 -4.12675 -15.62359} {-13.09273 -4.64971 -15.91821} radius 0.26000 resolution 10
graphics $m cylinder {-12.33400 -0.93400 -17.96300} {-11.93410 -2.30882 -18.73753} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.93410 -2.30882 -18.73753} {-11.77858 -2.84347 -19.03873} radius 0.26000 resolution 10
graphics $m cylinder {-9.46000 -2.43400 -19.97500} {-9.06584 -3.78910 -20.73842} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.06584 -3.78910 -20.73842} {-8.91255 -4.31608 -21.03530} radius 0.26000 resolution 10
graphics $m cylinder {-7.53900 0.53600 -21.40000} {-7.14246 -0.82728 -22.16803} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.14246 -0.82728 -22.16803} {-6.98825 -1.35745 -22.46670} radius 0.26000 resolution 10
graphics $m cylinder {-5.72900 -0.17400 -24.70000} {-5.33158 -1.54030 -25.46973} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.33158 -1.54030 -25.46973} {-5.17703 -2.07164 -25.76907} radius 0.26000 resolution 10
graphics $m cylinder {-2.93600 2.33700 -25.41600} {-2.54315 0.98642 -26.17687} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.54315 0.98642 -26.17687} {-2.39038 0.46119 -26.47277} radius 0.26000 resolution 10
graphics $m cylinder {-1.26300 2.83800 -28.81400} {-0.87773 1.51348 -29.56019} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.87773 1.51348 -29.56019} {-0.72790 0.99838 -29.85038} radius 0.26000 resolution 10
graphics $m cylinder {1.95400 4.88900 -29.09200} {2.34000 3.56195 -29.83961} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.34000 3.56195 -29.83961} {2.49012 3.04588 -30.13035} radius 0.26000 resolution 10
graphics $m cylinder {3.68800 5.77000 -32.39800} {4.05054 4.52364 -33.10016} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.05054 4.52364 -33.10016} {4.19152 4.03894 -33.37322} radius 0.26000 resolution 10
graphics $m cylinder {7.20400 7.09400 -33.03500} {7.52234 5.99956 -33.65157} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.52234 5.99956 -33.65157} {7.64615 5.57394 -33.89135} radius 0.26000 resolution 10
graphics $m cylinder {7.08000 10.44000 -34.85600} {7.35156 9.50641 -35.38195} radius 0.12282 resolution 8 filled yes
graphics $m cone {7.35156 9.50641 -35.38195} {7.45716 9.14335 -35.58649} radius 0.24565 resolution 10
graphics $m cylinder {11.63800 -22.47700 16.46400} {11.98388 -23.66609 15.79411} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.98388 -23.66609 15.79411} {12.11838 -24.12852 15.53359} radius 0.26000 resolution 10
graphics $m cylinder {12.07700 -20.27000 13.39000} {12.45423 -21.56687 12.65939} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.45423 -21.56687 12.65939} {12.60092 -22.07120 12.37526} radius 0.26000 resolution 10
graphics $m cylinder {12.14600 -16.47400 13.74500} {12.52791 -17.78697 13.00532} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.52791 -17.78697 13.00532} {12.67643 -18.29756 12.71766} radius 0.26000 resolution 10
graphics $m cylinder {11.00300 -14.02500 11.03500} {11.39336 -15.36703 10.27894} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.39336 -15.36703 10.27894} {11.54517 -15.88893 9.98492} radius 0.26000 resolution 10
graphics $m cylinder {14.50800 -13.70000 9.45400} {14.89109 -15.01703 8.71203} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.89109 -15.01703 8.71203} {15.04007 -15.52921 8.42349} radius 0.26000 resolution 10
graphics $m cylinder {14.63700 -17.50000 8.84000} {15.01876 -18.81247 8.10060} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.01876 -18.81247 8.10060} {15.16723 -19.32288 7.81305} radius 0.26000 resolution 10
graphics $m cylinder {11.04600 -17.39800 7.45900} {11.43863 -18.74784 6.69855} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.43863 -18.74784 6.69855} {11.59132 -19.27277 6.40282} radius 0.26000 resolution 10
graphics $m cylinder {12.11000 -14.56500 5.05200} {12.50035 -15.90699 4.29597} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.50035 -15.90699 4.29597} {12.65215 -16.42887 4.00196} radius 0.26000 resolution 10
graphics $m cylinder {14.98200 -16.81900 3.81700} {15.36010 -18.11888 3.08469} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.36010 -18.11888 3.08469} {15.50714 -18.62439 2.79990} radius 0.26000 resolution 10
graphics $m cylinder {12.57300 -19.76000 3.21000} {12.95756 -21.08207 2.46519} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.95756 -21.08207 2.46519} {13.10711 -21.59621 2.17554} radius 0.26000 resolution 10
graphics $m cylinder {9.41400 -18.09200 1.80100} {9.80654 -19.44151 1.04073} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.80654 -19.44151 1.04073} {9.95919 -19.96632 0.74507} radius 0.26000 resolution 10
graphics $m cylinder {9.43300 -15.78200 -1.27900} {9.82842 -17.14143 -2.04486} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.82842 -17.14143 -2.04486} {9.98220 -17.67009 -2.34269} radius 0.26000 resolution 10
graphics $m cylinder {6.34600 -13.95200 0.13500} {6.75100 -15.34435 -0.64941} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.75100 -15.34435 -0.64941} {6.90850 -15.88582 -0.95445} radius 0.26000 resolution 10
graphics $m cylinder {6.68500 -10.31600 1.29500} {7.08382 -11.68711 0.52256} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.08382 -11.68711 0.52256} {7.23892 -12.22031 0.22217} radius 0.26000 resolution 10
graphics $m cylinder {4.48200 -7.50000 2.62100} {4.88938 -8.90055 1.83198} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.88938 -8.90055 1.83198} {5.04781 -9.44520 1.52514} radius 0.26000 resolution 10
graphics $m cylinder {1.50600 -7.24100 2.28100} {1.91402 -8.64374 1.49074} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.91402 -8.64374 1.49074} {2.07270 -9.18925 1.18342} radius 0.26000 resolution 10
graphics $m cylinder {1.27700 -11.04700 1.68500} {1.69010 -12.46721 0.88490} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.69010 -12.46721 0.88490} {1.85076 -13.01952 0.57375} radius 0.26000 resolution 10
graphics $m cylinder {3.54900 -12.77600 4.23000} {3.95562 -14.17391 3.44246} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.95562 -14.17391 3.44246} {4.11375 -14.71754 3.13620} radius 0.26000 resolution 10
graphics $m cylinder {1.22500 -14.26000 6.88600} {1.63414 -15.66657 6.09358} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.63414 -15.66657 6.09358} {1.79324 -16.21357 5.78542} radius 0.26000 resolution 10
graphics $m cylinder {3.55000 -16.40000 9.09000} {3.95190 -17.78171 8.31159} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.95190 -17.78171 8.31159} {4.10820 -18.31904 8.00888} radius 0.26000 resolution 10
graphics $m cylinder {5.17300 -14.40800 11.92800} {5.57177 -15.77894 11.15566} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.57177 -15.77894 11.15566} {5.72685 -16.31209 10.85530} radius 0.26000 resolution 10
graphics $m cylinder {6.93000 -17.31900 13.73700} {7.32341 -18.67152 12.97503} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.32341 -18.67152 12.97503} {7.47641 -19.19750 12.67871} radius 0.26000 resolution 10
graphics $m cylinder {7.38400 -21.11100 13.69600} {7.77679 -22.46136 12.93525} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.77679 -22.46136 12.93525} {7.92953 -22.98650 12.63941} radius 0.26000 resolution 10
graphics $m cylinder {6.96500 -22.58700 17.21300} {7.35512 -23.92819 16.45742} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.35512 -23.92819 16.45742} {7.50683 -24.44976 16.16358} radius 0.26000 resolution 10
graphics $m cylinder {7.86700 -26.22400 16.42600} {8.24182 -27.51260 15.70005} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.24182 -27.51260 15.70005} {8.38758 -28.01372 15.41773} radius 0.26000 resolution 10
graphics $m cylinder {8.26500 -28.63400 13.51000} {8.64366 -29.93579 12.77662} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.64366 -29.93579 12.77662} {8.79091 -30.44204 12.49141} radius 0.26000 resolution 10
graphics $m cylinder {9.32100 -32.18900 12.61700} {9.68626 -33.44474 11.90956} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.68626 -33.44474 11.90956} {9.82831 -33.93308 11.63444} radius 0.26000 resolution 10
graphics $m cylinder {10.63600 -32.73200 9.06900} {10.99194 -33.95569 8.37961} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.99194 -33.95569 8.37961} {11.13036 -34.43157 8.11152} radius 0.26000 resolution 10
graphics $m cylinder {8.19500 -34.75000 6.91400} {8.54517 -35.95387 6.23578} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.54517 -35.95387 6.23578} {8.68135 -36.42204 5.97203} radius 0.26000 resolution 10
graphics $m cylinder {5.49300 -34.69600 9.67500} {5.84793 -35.91620 8.98758} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.84793 -35.91620 8.98758} {5.98595 -36.39072 8.72025} radius 0.26000 resolution 10
graphics $m cylinder {4.13100 -31.42300 11.10700} {4.51276 -32.73545 10.36761} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.51276 -32.73545 10.36761} {4.66122 -33.24585 10.08007} radius 0.26000 resolution 10
graphics $m cylinder {4.71200 -27.69900 11.67800} {5.09960 -29.03155 10.92729} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.09960 -29.03155 10.92729} {5.25034 -29.54976 10.63534} radius 0.26000 resolution 10
graphics $m cylinder {3.15200 -25.28200 14.22300} {3.54111 -26.61973 13.46937} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.54111 -26.61973 13.46937} {3.69243 -27.13996 13.17629} radius 0.26000 resolution 10
graphics $m cylinder {3.21200 -21.59600 13.27200} {3.60488 -22.94669 12.51107} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.60488 -22.94669 12.51107} {3.75767 -23.47195 12.21515} radius 0.26000 resolution 10
graphics $m cylinder {1.92700 -18.25500 14.64300} {2.32273 -19.61548 13.87655} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.32273 -19.61548 13.87655} {2.47662 -20.14455 13.57849} radius 0.26000 resolution 10
graphics $m cylinder {-0.01200 -15.51400 12.88900} {0.38825 -16.89003 12.11379} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.38825 -16.89003 12.11379} {0.54391 -17.42515 11.81232} radius 0.26000 resolution 10
graphics $m cylinder {-0.41300 -12.45300 15.11600} {-0.01394 -13.82492 14.34311} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.01394 -13.82492 14.34311} {0.14124 -14.35844 14.04254} radius 0.26000 resolution 10
graphics $m cylinder {-3.61200 -10.60500 14.10900} {-3.20701 -11.99732 13.32461} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.20701 -11.99732 13.32461} {-3.04951 -12.53878 13.01957} radius 0.26000 resolution 10
graphics $m cylinder {-3.29400 -6.81400 14.50900} {-2.89283 -8.19318 13.73201} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.89283 -8.19318 13.73201} {-2.73682 -8.72953 13.42985} radius 0.26000 resolution 10
graphics $m cylinder {-5.69400 -3.99400 13.53800} {-5.28979 -5.38365 12.75512} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.28979 -5.38365 12.75512} {-5.13259 -5.92407 12.45066} radius 0.26000 resolution 10
graphics $m cylinder {-2.63300 -2.35900 11.89700} {-2.22419 -3.76445 11.10521} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.22419 -3.76445 11.10521} {-2.06521 -4.31102 10.79730} radius 0.26000 resolution 10
graphics $m cylinder {-2.70800 -4.87600 8.99100} {-2.29585 -6.29293 8.19275} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.29585 -6.29293 8.19275} {-2.13557 -6.84396 7.88231} radius 0.26000 resolution 10
graphics $m cylinder {-3.64500 -3.22400 5.62400} {-3.23602 -4.63004 4.83189} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.23602 -4.63004 4.83189} {-3.07697 -5.17683 4.52384} radius 0.26000 resolution 10
graphics $m cylinder {-6.65600 -5.44300 4.72200} {-6.24336 -6.86163 3.92279} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.24336 -6.86163 3.92279} {-6.08289 -7.41331 3.61199} radius 0.26000 resolution 10
graphics $m cylinder {-8.56600 -4.41800 7.91100} {-8.15410 -5.83408 7.11322} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.15410 -5.83408 7.11322} {-7.99391 -6.38478 6.80298} radius 0.26000 resolution 10
graphics $m cylinder {-9.16300 -0.96600 6.38100} {-8.76447 -2.33610 5.60913} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.76447 -2.33610 5.60913} {-8.60949 -2.86892 5.30896} radius 0.26000 resolution 10
graphics $m cylinder {-11.33600 -2.74600 3.75800} {-10.94027 -4.10647 2.99155} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.94027 -4.10647 2.99155} {-10.78638 -4.63555 2.69349} radius 0.26000 resolution 10
graphics $m cylinder {-12.54600 -5.85200 5.66600} {-12.14457 -7.23207 4.88851} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.14457 -7.23207 4.88851} {-11.98846 -7.76877 4.58616} radius 0.26000 resolution 10
graphics $m cylinder {-14.55100 -4.10700 7.14300} {-14.15225 -5.47787 6.37070} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.15225 -5.47787 6.37070} {-13.99718 -6.01099 6.07036} radius 0.26000 resolution 10
graphics $m cylinder {-14.63100 -0.30700 7.81800} {-14.24877 -1.62107 7.07769} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.24877 -1.62107 7.07769} {-14.10012 -2.13210 6.78980} radius 0.26000 resolution 10
graphics $m cylinder {-15.47100 0.03100 11.54800} {-15.09961 -1.24580 10.82869} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.09961 -1.24580 10.82869} {-14.95518 -1.74234 10.54896} radius 0.26000 resolution 10
graphics $m cylinder {-15.66900 -3.80200 11.99500} {-15.28232 -5.13138 11.24607} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.28232 -5.13138 11.24607} {-15.13194 -5.64836 10.95482} radius 0.26000 resolution 10
graphics $m cylinder {-12.23900 -5.49600 11.58600} {-11.84496 -6.85066 10.82283} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.84496 -6.85066 10.82283} {-11.69173 -7.37748 10.52604} radius 0.26000 resolution 10
graphics $m cylinder {-12.63500 -9.23000 10.76600} {-12.23589 -10.60212 9.99299} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.23589 -10.60212 9.99299} {-12.08067 -11.13572 9.69238} radius 0.26000 resolution 10
graphics $m cylinder {-9.67800 -11.33600 9.54800} {-9.26896 -12.74225 8.75577} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.26896 -12.74225 8.75577} {-9.10989 -13.28912 8.44767} radius 0.26000 resolution 10
graphics $m cylinder {-10.58700 -12.68300 6.05000} {-10.18148 -14.07713 5.26459} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.18148 -14.07713 5.26459} {-10.02378 -14.61930 4.95915} radius 0.26000 resolution 10
graphics $m cylinder {-11.17200 -16.48100 6.00300} {-10.76857 -17.86797 5.22163} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.76857 -17.86797 5.22163} {-10.61167 -18.40735 4.91776} radius 0.26000 resolution 10
graphics $m cylinder {-9.20000 -16.74900 2.71900} {-8.79467 -18.14249 1.93395} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.79467 -18.14249 1.93395} {-8.63704 -18.68441 1.62866} radius 0.26000 resolution 10
graphics $m cylinder {-6.14900 -15.22200 4.51400} {-5.74007 -16.62788 3.72197} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.74007 -16.62788 3.72197} {-5.58103 -17.17461 3.41396} radius 0.26000 resolution 10
graphics $m cylinder {-6.40500 -18.00700 7.17000} {-5.99743 -19.40820 6.38061} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.99743 -19.40820 6.38061} {-5.83893 -19.95311 6.07363} radius 0.26000 resolution 10
graphics $m cylinder {-6.12600 -20.47000 4.23600} {-5.71944 -21.86773 3.44857} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.71944 -21.86773 3.44857} {-5.56133 -22.41129 3.14234} radius 0.26000 resolution 10
graphics $m cylinder {-3.18400 -18.47400 2.77900} {-2.77510 -19.87976 1.98704} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.77510 -19.87976 1.98704} {-2.61609 -20.42644 1.67906} radius 0.26000 resolution 10
graphics $m cylinder {-1.36100 -18.37500 6.15600} {-0.95396 -19.77435 5.36765} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.95396 -19.77435 5.36765} {-0.79567 -20.31855 5.06107} radius 0.26000 resolution 10
graphics $m cylinder {-1.83400 -22.18100 6.52100} {-1.42946 -23.57178 5.73748} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.42946 -23.57178 5.73748} {-1.27214 -24.11264 5.43278} radius 0.26000 resolution 10
graphics $m cylinder {-0.58300 -22.71700 2.92500} {-0.17963 -24.10374 2.14375} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.17963 -24.10374 2.14375} {-0.02277 -24.64303 1.83994} radius 0.26000 resolution 10
graphics $m cylinder {2.54000 -20.61900 3.74900} {2.94340 -22.00585 2.96770} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.94340 -22.00585 2.96770} {3.10028 -22.54517 2.66386} radius 0.26000 resolution 10
graphics $m cylinder {3.10200 -22.70100 6.93700} {3.50175 -24.07530 6.16277} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.50175 -24.07530 6.16277} {3.65720 -24.60974 5.86168} radius 0.26000 resolution 10
graphics $m cylinder {2.83600 -25.84100 4.72500} {3.23347 -27.20746 3.95518} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.23347 -27.20746 3.95518} {3.38804 -27.73886 3.65581} radius 0.26000 resolution 10
graphics $m cylinder {5.44300 -24.29000 2.38600} {5.83754 -25.64640 1.62185} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.83754 -25.64640 1.62185} {5.99098 -26.17389 1.32468} radius 0.26000 resolution 10
graphics $m cylinder {7.90900 -23.79800 5.28400} {8.30200 -25.14911 4.52283} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.30200 -25.14911 4.52283} {8.45484 -25.67454 4.22682} radius 0.26000 resolution 10
graphics $m cylinder {7.38800 -27.46500 6.30000} {7.77697 -28.80225 5.54664} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.77697 -28.80225 5.54664} {7.92824 -29.32229 5.25366} radius 0.26000 resolution 10
graphics $m cylinder {7.88200 -28.60600 2.67200} {8.26864 -29.93523 1.92315} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.26864 -29.93523 1.92315} {8.41900 -30.45216 1.63194} radius 0.26000 resolution 10
graphics $m cylinder {11.15700 -26.61800 2.30100} {11.53279 -27.90992 1.57318} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.53279 -27.90992 1.57318} {11.67892 -28.41233 1.29013} radius 0.26000 resolution 10
graphics $m cylinder {12.51500 -28.02800 5.60300} {12.87778 -29.27519 4.90038} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.87778 -29.27519 4.90038} {13.01885 -29.76021 4.62713} radius 0.26000 resolution 10
graphics $m cylinder {11.40200 -31.60800 4.76900} {11.74109 -32.77377 4.11224} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.74109 -32.77377 4.11224} {11.87296 -33.22713 3.85684} radius 0.26000 resolution 10
graphics $m cylinder {2.09700 -24.18500 -6.75200} {2.36586 -25.10933 -7.27274} radius 0.12161 resolution 8 filled yes
graphics $m cone {2.36586 -25.10933 -7.27274} {2.47042 -25.46880 -7.47525} radius 0.24321 resolution 10
graphics $m cylinder {-1.08200 -23.95100 -4.63700} {-0.78815 -24.96124 -5.20614} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.78815 -24.96124 -5.20614} {-0.67387 -25.35412 -5.42747} radius 0.26000 resolution 10
graphics $m cylinder {-3.30800 -26.36200 -6.58800} {-2.98698 -27.46564 -7.20976} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.98698 -27.46564 -7.20976} {-2.86214 -27.89484 -7.45155} radius 0.26000 resolution 10
graphics $m cylinder {-6.43200 -26.95000 -4.48300} {-6.08993 -28.12601 -5.14553} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.08993 -28.12601 -5.14553} {-5.95690 -28.58335 -5.40318} radius 0.26000 resolution 10
graphics $m cylinder {-8.28100 -26.71200 -1.16500} {-7.91761 -27.96129 -1.86881} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.91761 -27.96129 -1.86881} {-7.77630 -28.44713 -2.14251} radius 0.26000 resolution 10
graphics $m cylinder {-10.85900 -29.17500 0.21900} {-10.50161 -30.40367 -0.47319} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.50161 -30.40367 -0.47319} {-10.36263 -30.88148 -0.74238} radius 0.26000 resolution 10
graphics $m cylinder {-13.16400 -29.02900 3.26900} {-12.80708 -30.25607 2.57771} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.80708 -30.25607 2.57771} {-12.66827 -30.73327 2.30887} radius 0.26000 resolution 10
graphics $m cylinder {-12.27100 -25.48200 4.38400} {-11.90337 -26.74589 3.67196} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.90337 -26.74589 3.67196} {-11.76040 -27.23741 3.39506} radius 0.26000 resolution 10
graphics $m cylinder {-14.51800 -24.53500 7.36600} {-14.14052 -25.83274 6.63490} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.14052 -25.83274 6.63490} {-13.99372 -26.33741 6.35058} radius 0.26000 resolution 10
graphics $m cylinder {-14.55400 -21.11600 9.09600} {-14.18223 -22.39411 8.37596} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.18223 -22.39411 8.37596} {-14.03765 -22.89115 8.09594} radius 0.26000 resolution 10
graphics $m cylinder {-15.93900 -21.90400 12.57900} {-15.59800 -23.07632 11.91856} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.59800 -23.07632 11.91856} {-15.46539 -23.53222 11.66172} radius 0.26000 resolution 10
graphics $m cylinder {-15.53000 -18.46700 14.23800} {-15.17352 -19.69254 13.54757} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.17352 -19.69254 13.54757} {-15.03489 -20.16915 13.27907} radius 0.26000 resolution 10
graphics $m cylinder {-14.36800 -14.96600 13.20400} {-13.98653 -16.27745 12.46517} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.98653 -16.27745 12.46517} {-13.83818 -16.78746 12.17785} radius 0.26000 resolution 10
graphics $m cylinder {-10.73100 -14.08000 13.95700} {-10.33212 -15.45133 13.18444} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.33212 -15.45133 13.18444} {-10.17700 -15.98462 12.88400} radius 0.26000 resolution 10
graphics $m cylinder {-10.27800 -10.45100 15.11500} {-9.88187 -11.81286 14.34777} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.88187 -11.81286 14.34777} {-9.72782 -12.34248 14.04940} radius 0.26000 resolution 10
graphics $m cylinder {-7.50600 -7.95000 16.08300} {-7.10875 -9.31571 15.31361} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.10875 -9.31571 15.31361} {-6.95426 -9.84682 15.01440} radius 0.26000 resolution 10
graphics $m cylinder {-5.73300 -9.00500 19.30400} {-5.34488 -10.33931 18.55229} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.34488 -10.33931 18.55229} {-5.19395 -10.85821 18.25996} radius 0.26000 resolution 10
graphics $m cylinder {-6.07200 -12.74100 18.47500} {-5.67433 -14.10814 17.70480} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.67433 -14.10814 17.70480} {-5.51969 -14.63980 17.40528} radius 0.26000 resolution 10
graphics $m cylinder {-2.93700 -14.89400 18.19700} {-2.54603 -16.23813 17.43976} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.54603 -16.23813 17.43976} {-2.39398 -16.76084 17.14528} radius 0.26000 resolution 10
graphics $m cylinder {-3.75400 -17.57200 15.60800} {-3.35970 -18.92757 14.84432} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.35970 -18.92757 14.84432} {-3.20636 -19.45473 14.54733} radius 0.26000 resolution 10
graphics $m cylinder {-1.86200 -20.86700 16.08100} {-1.46736 -22.22374 15.31666} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.46736 -22.22374 15.31666} {-1.31389 -22.75136 15.01941} radius 0.26000 resolution 10
graphics $m cylinder {-1.78000 -22.98900 12.90100} {-1.38884 -24.33378 12.14340} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.38884 -24.33378 12.14340} {-1.23672 -24.85675 11.84877} radius 0.26000 resolution 10
graphics $m cylinder {-0.85400 -26.69500 12.76500} {-0.46984 -28.01571 12.02096} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.46984 -28.01571 12.02096} {-0.32044 -28.52931 11.73161} radius 0.26000 resolution 10
graphics $m cylinder {-0.16500 -28.38400 9.40500} {0.22016 -29.70813 8.65903} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.22016 -29.70813 8.65903} {0.36994 -30.22307 8.36893} radius 0.26000 resolution 10
graphics $m cylinder {0.51500 -32.12500 8.96600} {0.87727 -33.37044 8.26436} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.87727 -33.37044 8.26436} {1.01815 -33.85478 7.99150} radius 0.26000 resolution 10
graphics $m cylinder {1.95400 -34.01100 5.98300} {2.27175 -35.10341 5.36757} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.27175 -35.10341 5.36757} {2.39532 -35.52823 5.12824} radius 0.26000 resolution 10
graphics $m cylinder {-0.52500 -36.62500 4.75600} {-0.25226 -37.56267 4.22775} radius 0.12336 resolution 8 filled yes
graphics $m cone {-0.25226 -37.56267 4.22775} {-0.14619 -37.92731 4.02232} radius 0.24672 resolution 10
graphics $m cylinder {-24.91600 -4.64800 -15.55700} {-24.56960 -5.83888 -16.22790} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.56960 -5.83888 -16.22790} {-24.43489 -6.30200 -16.48881} radius 0.26000 resolution 10
graphics $m cylinder {-23.72500 -3.13300 -12.26000} {-23.34715 -4.43201 -12.99182} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.34715 -4.43201 -12.99182} {-23.20021 -4.93718 -13.27642} radius 0.26000 resolution 10
graphics $m cylinder {-20.98100 -0.49100 -12.24300} {-20.59803 -1.80762 -12.98474} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.59803 -1.80762 -12.98474} {-20.44910 -2.31964 -13.27320} radius 0.26000 resolution 10
graphics $m cylinder {-18.52300 0.06600 -9.35600} {-18.13227 -1.27729 -10.11276} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.13227 -1.27729 -10.11276} {-17.98032 -1.79968 -10.40706} radius 0.26000 resolution 10
graphics $m cylinder {-20.74100 2.69400 -7.60400} {-20.35767 1.37616 -8.34643} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.35767 1.37616 -8.34643} {-20.20860 0.86367 -8.63515} radius 0.26000 resolution 10
graphics $m cylinder {-23.63300 0.16600 -7.35900} {-23.25047 -1.14910 -8.09988} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.25047 -1.14910 -8.09988} {-23.10171 -1.66052 -8.38800} radius 0.26000 resolution 10
graphics $m cylinder {-21.17600 -2.52400 -6.12800} {-20.78251 -3.87680 -6.89012} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.78251 -3.87680 -6.89012} {-20.62948 -4.40289 -7.18650} radius 0.26000 resolution 10
graphics $m cylinder {-19.92600 -0.06700 -3.41300} {-19.53572 -1.40876 -4.16891} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.53572 -1.40876 -4.16891} {-19.38394 -1.93056 -4.46287} radius 0.26000 resolution 10
graphics $m cylinder {-23.57900 0.39300 -2.28300} {-23.20073 -0.90744 -3.01563} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.20073 -0.90744 -3.01563} {-23.05363 -1.41317 -3.30054} radius 0.26000 resolution 10
graphics $m cylinder {-24.12200 -3.41000 -2.07200} {-23.73697 -4.73368 -2.81772} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.73697 -4.73368 -2.81772} {-23.58724 -5.24845 -3.10772} radius 0.26000 resolution 10
graphics $m cylinder {-20.81600 -4.73600 -0.64100} {-20.42321 -6.08639 -1.40176} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.42321 -6.08639 -1.40176} {-20.27045 -6.61154 -1.69762} radius 0.26000 resolution 10
graphics $m cylinder {-19.26800 -3.46400 2.64900} {-18.87254 -4.82357 1.88306} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.87254 -4.82357 1.88306} {-18.71875 -5.35229 1.58520} radius 0.26000 resolution 10
graphics $m cylinder {-15.77000 -4.34500 1.28800} {-15.36495 -5.73754 0.50349} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.36495 -5.73754 0.50349} {-15.20743 -6.27908 0.19840} radius 0.26000 resolution 10
graphics $m cylinder {-13.28800 -1.52900 0.50300} {-12.88919 -2.90008 -0.26942} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.88919 -2.90008 -0.26942} {-12.73409 -3.43328 -0.56981} radius 0.26000 resolution 10
graphics $m cylinder {-9.67400 -1.11400 -0.63000} {-9.26708 -2.51295 -1.41812} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.26708 -2.51295 -1.41812} {-9.10884 -3.05698 -1.72461} radius 0.26000 resolution 10
graphics $m cylinder {-7.47100 -3.15300 -0.39700} {-7.06315 -4.55515 -1.18692} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.06315 -4.55515 -1.18692} {-6.90454 -5.10043 -1.49412} radius 0.26000 resolution 10
graphics $m cylinder {-10.12100 -5.94900 -0.18500} {-9.70778 -7.36961 -0.98532} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.70778 -7.36961 -0.98532} {-9.54709 -7.92206 -1.29656} radius 0.26000 resolution 10
graphics $m cylinder {-12.82600 -5.20300 -2.78400} {-12.41900 -6.60224 -3.57229} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.41900 -6.60224 -3.57229} {-12.26072 -7.14639 -3.87884} radius 0.26000 resolution 10
graphics $m cylinder {-12.21900 -7.65200 -5.66200} {-11.80943 -9.06005 -6.45525} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.80943 -9.06005 -6.45525} {-11.65016 -9.60763 -6.76374} radius 0.26000 resolution 10
graphics $m cylinder {-15.27100 -7.18400 -7.96700} {-14.86811 -8.56910 -8.74732} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.86811 -8.56910 -8.74732} {-14.71143 -9.10775 -9.05078} radius 0.26000 resolution 10
graphics $m cylinder {-14.79700 -4.37600 -10.52600} {-14.39713 -5.75071 -11.30046} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.39713 -5.75071 -11.30046} {-14.24163 -6.28531 -11.60164} radius 0.26000 resolution 10
graphics $m cylinder {-18.04900 -4.87700 -12.53000} {-17.65474 -6.23242 -13.29360} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.65474 -6.23242 -13.29360} {-17.50142 -6.75953 -13.59055} radius 0.26000 resolution 10
graphics $m cylinder {-21.12900 -7.10600 -12.84600} {-20.73544 -8.45902 -13.60824} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.73544 -8.45902 -13.60824} {-20.58239 -8.98519 -13.90467} radius 0.26000 resolution 10
graphics $m cylinder {-21.77600 -8.06700 -16.50500} {-21.38514 -9.41075 -17.26202} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.38514 -9.41075 -17.26202} {-21.23313 -9.93332 -17.55642} radius 0.26000 resolution 10
graphics $m cylinder {-25.08300 -9.93500 -16.04300} {-24.70773 -11.22516 -16.76983} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.70773 -11.22516 -16.76983} {-24.56179 -11.72689 -17.05249} radius 0.26000 resolution 10
graphics $m cylinder {-27.23600 -11.55700 -13.35000} {-26.85700 -12.85995 -14.08404} radius 0.13000 resolution 8 filled yes
graphics $m cone {-26.85700 -12.85995 -14.08404} {-26.70962 -13.36666 -14.36950} radius 0.26000 resolution 10
graphics $m cylinder {-30.58600 -13.27200 -12.76200} {-30.22025 -14.52941 -13.47038} radius 0.13000 resolution 8 filled yes
graphics $m cone {-30.22025 -14.52941 -13.47038} {-30.07802 -15.01840 -13.74586} radius 0.26000 resolution 10
graphics $m cylinder {-32.04000 -13.01900 -9.23000} {-31.68323 -14.24555 -9.92100} radius 0.13000 resolution 8 filled yes
graphics $m cone {-31.68323 -14.24555 -9.92100} {-31.54448 -14.72254 -10.18972} radius 0.26000 resolution 10
graphics $m cylinder {-31.94800 -16.37100 -7.38200} {-31.59647 -17.57952 -8.06284} radius 0.13000 resolution 8 filled yes
graphics $m cone {-31.59647 -17.57952 -8.06284} {-31.45977 -18.04950 -8.32761} radius 0.26000 resolution 10
graphics $m cylinder {-29.95000 -18.04700 -10.23400} {-29.59429 -19.26992 -10.92295} radius 0.13000 resolution 8 filled yes
graphics $m cone {-29.59429 -19.26992 -10.92295} {-29.45595 -19.74550 -11.19088} radius 0.26000 resolution 10
graphics $m cylinder {-26.57000 -16.69700 -11.39900} {-26.18818 -18.00967 -12.13851} radius 0.13000 resolution 8 filled yes
graphics $m cone {-26.18818 -18.00967 -12.13851} {-26.03969 -18.52015 -12.42610} radius 0.26000 resolution 10
graphics $m cylinder {-24.21300 -13.70000 -11.58600} {-23.82465 -15.03511 -12.33816} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.82465 -15.03511 -12.33816} {-23.67362 -15.55433 -12.63067} radius 0.26000 resolution 10
graphics $m cylinder {-21.28200 -12.96700 -13.95200} {-20.89252 -14.30600 -14.70635} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.89252 -14.30600 -14.70635} {-20.74105 -14.82672 -14.99970} radius 0.26000 resolution 10
graphics $m cylinder {-18.66700 -10.52900 -12.64300} {-18.27294 -11.88375 -13.40622} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.27294 -11.88375 -13.40622} {-18.11969 -12.41060 -13.70303} radius 0.26000 resolution 10
graphics $m cylinder {-15.29100 -9.08200 -13.73700} {-14.89485 -10.44392 -14.50426} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.89485 -10.44392 -14.50426} {-14.74079 -10.97356 -14.80264} radius 0.26000 resolution 10
graphics $m cylinder {-12.03700 -8.82500 -11.80800} {-11.63611 -10.20323 -12.58445} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.63611 -10.20323 -12.58445} {-11.48020 -10.73922 -12.88641} radius 0.26000 resolution 10
graphics $m cylinder {-9.44000 -6.83800 -13.75200} {-9.03957 -8.21465 -14.52756} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.03957 -8.21465 -14.52756} {-8.88384 -8.75002 -14.82917} radius 0.26000 resolution 10
graphics $m cylinder {-5.95400 -8.03200 -12.71000} {-5.54785 -9.42831 -13.49663} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.54785 -9.42831 -13.49663} {-5.38990 -9.97131 -13.80255} radius 0.26000 resolution 10
graphics $m cylinder {-3.37900 -5.20300 -12.73600} {-2.97659 -6.58645 -13.51539} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.97659 -6.58645 -13.51539} {-2.82010 -7.12446 -13.81849} radius 0.26000 resolution 10
graphics $m cylinder {0.28200 -5.16300 -11.60300} {0.68709 -6.55566 -12.38758} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.68709 -6.55566 -12.38758} {0.84462 -7.09725 -12.69269} radius 0.26000 resolution 10
graphics $m cylinder {-0.67000 -1.97900 -9.68400} {-0.26013 -3.38811 -10.47785} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.26013 -3.38811 -10.47785} {-0.10073 -3.93610 -10.78657} radius 0.26000 resolution 10
graphics $m cylinder {-2.59100 -4.01000 -7.03300} {-2.17829 -5.42886 -7.83234} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.17829 -5.42886 -7.83234} {-2.01779 -5.98064 -8.14319} radius 0.26000 resolution 10
graphics $m cylinder {-0.88600 -3.90200 -3.56800} {-0.47687 -5.30856 -4.36041} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.47687 -5.30856 -4.36041} {-0.31776 -5.85556 -4.66857} radius 0.26000 resolution 10
graphics $m cylinder {-0.50000 -7.68900 -3.01000} {-0.08709 -9.10856 -3.80973} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.08709 -9.10856 -3.80973} {0.07349 -9.66061 -4.12074} radius 0.26000 resolution 10
graphics $m cylinder {1.68000 -8.08800 -6.16700} {2.09186 -9.50393 -6.96469} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.09186 -9.50393 -6.96469} {2.25203 -10.05458 -7.27490} radius 0.26000 resolution 10
graphics $m cylinder {4.55500 -6.34600 -4.33700} {4.95371 -7.71671 -5.10922} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.95371 -7.71671 -5.10922} {5.10876 -8.24977 -5.40952} radius 0.26000 resolution 10
graphics $m cylinder {4.62300 -9.38800 -1.99100} {5.01836 -10.74721 -2.75673} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.01836 -10.74721 -2.75673} {5.17211 -11.27579 -3.05452} radius 0.26000 resolution 10
graphics $m cylinder {3.23700 -12.18000 -4.23400} {3.63843 -13.56007 -5.01149} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.63843 -13.56007 -5.01149} {3.79454 -14.09677 -5.31384} radius 0.26000 resolution 10
graphics $m cylinder {5.93600 -12.33500 -5.61800} {6.33447 -13.70492 -6.38977} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.33447 -13.70492 -6.38977} {6.48944 -14.23767 -6.68990} radius 0.26000 resolution 10
graphics $m cylinder {8.80200 -9.76500 -5.93400} {9.18403 -11.07839 -6.67392} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.18403 -11.07839 -6.67392} {9.33260 -11.58915 -6.96167} radius 0.26000 resolution 10
graphics $m cylinder {9.77100 -9.78400 -9.65100} {10.14285 -11.06240 -10.37121} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.14285 -11.06240 -10.37121} {10.28746 -11.55955 -10.65129} radius 0.26000 resolution 10
graphics $m cylinder {7.12300 -12.47700 -10.47200} {7.51008 -13.80776 -11.22170} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.51008 -13.80776 -11.22170} {7.66062 -14.32527 -11.51326} radius 0.26000 resolution 10
graphics $m cylinder {3.53600 -11.14200 -10.08700} {3.93073 -12.49905 -10.85151} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.93073 -12.49905 -10.85151} {4.08424 -13.02679 -11.14883} radius 0.26000 resolution 10
graphics $m cylinder {1.03900 -14.03200 -9.63600} {1.43818 -15.40434 -10.40913} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.43818 -15.40434 -10.40913} {1.59341 -15.93803 -10.70979} radius 0.26000 resolution 10
graphics $m cylinder {-2.55800 -13.40000 -8.50100} {-2.14848 -14.80791 -9.29417} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.14848 -14.80791 -9.29417} {-1.98922 -15.35543 -9.60262} radius 0.26000 resolution 10
graphics $m cylinder {-3.07000 -15.31000 -5.18500} {-2.66484 -16.70292 -5.96973} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.66484 -16.70292 -5.96973} {-2.50727 -17.24461 -6.27490} radius 0.26000 resolution 10
graphics $m cylinder {-5.44800 -18.30300 -5.52800} {-5.04446 -19.69035 -6.30959} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.04446 -19.69035 -6.30959} {-4.88752 -20.22987 -6.61353} radius 0.26000 resolution 10
graphics $m cylinder {-7.13100 -17.36000 -2.20500} {-6.72580 -18.75304 -2.98979} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.72580 -18.75304 -2.98979} {-6.56822 -19.29477 -3.29499} radius 0.26000 resolution 10
graphics $m cylinder {-8.01200 -13.92700 -3.71500} {-7.60304 -15.33296 -4.50707} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.60304 -15.33296 -4.50707} {-7.44400 -15.87973 -4.81510} radius 0.26000 resolution 10
graphics $m cylinder {-9.76100 -15.73800 -6.63300} {-9.35295 -17.14085 -7.42332} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.35295 -17.14085 -7.42332} {-9.19426 -17.68641 -7.73067} radius 0.26000 resolution 10
graphics $m cylinder {-11.87400 -17.47500 -3.93800} {-11.46687 -18.87466 -4.72652} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.46687 -18.87466 -4.72652} {-11.30855 -19.41897 -5.03317} radius 0.26000 resolution 10
graphics $m cylinder {-12.47900 -14.11900 -2.17700} {-12.07033 -15.52397 -2.96851} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.07033 -15.52397 -2.96851} {-11.91140 -16.07034 -3.27632} radius 0.26000 resolution 10
graphics $m cylinder {-13.50300 -12.39300 -5.44600} {-13.09546 -13.79409 -6.23533} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.09546 -13.79409 -6.23533} {-12.93697 -14.33896 -6.54229} radius 0.26000 resolution 10
graphics $m cylinder {-15.95200 -15.27100 -6.19500} {-15.54685 -16.66386 -6.97969} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.54685 -16.66386 -6.97969} {-15.38929 -17.20553 -7.28485} radius 0.26000 resolution 10
graphics $m cylinder {-17.34800 -15.06300 -2.61600} {-16.94380 -16.45261 -3.39886} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.94380 -16.45261 -3.39886} {-16.78661 -16.99302 -3.70331} radius 0.26000 resolution 10
graphics $m cylinder {-17.90000 -11.28000 -3.10800} {-17.49638 -12.66760 -3.88973} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.49638 -12.66760 -3.88973} {-17.33942 -13.20723 -4.19374} radius 0.26000 resolution 10
graphics $m cylinder {-19.66400 -11.97100 -6.45600} {-19.26385 -13.34668 -7.23102} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.26385 -13.34668 -7.23102} {-19.10823 -13.88167 -7.53241} radius 0.26000 resolution 10
graphics $m cylinder {-21.87900 -14.49500 -4.56800} {-21.48045 -15.86516 -5.33991} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.48045 -15.86516 -5.33991} {-21.32546 -16.39801 -5.64009} radius 0.26000 resolution 10
graphics $m cylinder {-22.62000 -11.76900 -1.98800} {-22.22435 -13.12919 -2.75429} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.22435 -13.12919 -2.75429} {-22.07049 -13.65816 -3.05229} radius 0.26000 resolution 10
graphics $m cylinder {-23.80900 -9.35100 -4.72100} {-23.41559 -10.70349 -5.48295} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.41559 -10.70349 -5.48295} {-23.26260 -11.22946 -5.77926} radius 0.26000 resolution 10
graphics $m cylinder {-26.09100 -12.10400 -6.10600} {-25.70162 -13.44265 -6.86015} radius 0.13000 resolution 8 filled yes
graphics $m cone {-25.70162 -13.44265 -6.86015} {-25.55020 -13.96324 -7.15343} radius 0.26000 resolution 10
graphics $m cylinder {-27.42100 -12.86300 -2.58500} {-27.03315 -14.19639 -3.33619} radius 0.13000 resolution 8 filled yes
graphics $m cone {-27.03315 -14.19639 -3.33619} {-26.88232 -14.71492 -3.62831} radius 0.26000 resolution 10
graphics $m cylinder {-28.20300 -9.16200 -1.89300} {-27.82686 -10.45514 -2.62151} radius 0.13000 resolution 8 filled yes
graphics $m cone {-27.82686 -10.45514 -2.62151} {-27.68058 -10.95802 -2.90482} radius 0.26000 resolution 10
graphics $m cylinder {-30.01300 -8.79800 -5.26600} {-29.64853 -10.05102 -5.97191} radius 0.13000 resolution 8 filled yes
graphics $m cone {-29.64853 -10.05102 -5.97191} {-29.50679 -10.53831 -6.24643} radius 0.26000 resolution 10
graphics $m cylinder {-31.91200 -12.10600 -4.82500} {-31.57132 -13.27722 -5.48483} radius 0.13000 resolution 8 filled yes
graphics $m cone {-31.57132 -13.27722 -5.48483} {-31.43884 -13.73269 -5.74142} radius 0.26000 resolution 10
graphics $m cylinder {-32.84400 -12.11900 -1.10600} {-32.58741 -13.00115 -1.60297} radius 0.11606 resolution 8 filled yes
graphics $m cone {-32.58741 -13.00115 -1.60297} {-32.48762 -13.34421 -1.79624} radius 0.23211 resolution 10
graphics $m cylinder {-20.61800 -15.02400 6.95200} {-20.35054 -15.94351 6.43398} radius 0.12097 resolution 8 filled yes
graphics $m cone {-20.35054 -15.94351 6.43398} {-20.24652 -16.30110 6.23252} radius 0.24195 resolution 10
graphics $m cylinder {-18.20300 -16.99900 4.74600} {-17.91135 -18.00167 4.18113} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.91135 -18.00167 4.18113} {-17.79793 -18.39159 3.96146} radius 0.26000 resolution 10
graphics $m cylinder {-18.54300 -20.43500 6.38200} {-18.22295 -21.53531 5.76212} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.22295 -21.53531 5.76212} {-18.09848 -21.96320 5.52106} radius 0.26000 resolution 10
graphics $m cylinder {-16.77500 -22.92800 4.10400} {-16.43250 -24.10550 3.44064} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.43250 -24.10550 3.44064} {-16.29930 -24.56342 3.18266} radius 0.26000 resolution 10
graphics $m cylinder {-15.19100 -23.80800 0.75400} {-14.82707 -25.05917 0.04913} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.82707 -25.05917 0.04913} {-14.68554 -25.54573 -0.22498} radius 0.26000 resolution 10
graphics $m cylinder {-15.18100 -27.22200 -0.96300} {-14.82424 -28.44849 -1.65397} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.82424 -28.44849 -1.65397} {-14.68551 -28.92546 -1.92268} radius 0.26000 resolution 10
graphics $m cylinder {-13.37400 -28.51100 -4.08100} {-13.01790 -29.73522 -4.77069} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.01790 -29.73522 -4.77069} {-12.87942 -30.21131 -5.03890} radius 0.26000 resolution 10
graphics $m cylinder {-11.34300 -25.35100 -4.80600} {-10.97645 -26.61116 -5.51593} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.97645 -26.61116 -5.51593} {-10.83391 -27.10122 -5.79202} radius 0.26000 resolution 10
graphics $m cylinder {-8.99600 -26.06200 -7.78000} {-8.61998 -27.35472 -8.50828} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.61998 -27.35472 -8.50828} {-8.47375 -27.85744 -8.79149} radius 0.26000 resolution 10
graphics $m cylinder {-6.40300 -23.62100 -9.17500} {-6.03250 -24.89476 -9.89259} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.03250 -24.89476 -9.89259} {-5.88841 -25.39010 -10.17166} radius 0.26000 resolution 10
graphics $m cylinder {-5.88300 -24.83800 -12.77400} {-5.54314 -26.00642 -13.43225} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.54314 -26.00642 -13.43225} {-5.41097 -26.46080 -13.68823} radius 0.26000 resolution 10
graphics $m cylinder {-3.59800 -22.05000 -14.08900} {-3.24124 -23.27650 -14.77997} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.24124 -23.27650 -14.77997} {-3.10250 -23.75347 -15.04868} radius 0.26000 resolution 10
graphics $m cylinder {-1.86800 -18.93100 -12.67700} {-1.48637 -20.24302 -13.41615} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.48637 -20.24302 -13.41615} {-1.33795 -20.75326 -13.70360} radius 0.26000 resolution 10
graphics $m cylinder {-3.66300 -15.59800 -13.19000} {-3.26339 -16.97181 -13.96396} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.26339 -16.97181 -13.96396} {-3.10799 -17.50606 -14.26494} radius 0.26000 resolution 10
graphics $m cylinder {-1.26800 -12.70600 -13.98000} {-0.87094 -14.07107 -14.74904} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.87094 -14.07107 -14.74904} {-0.71652 -14.60193 -15.04811} radius 0.26000 resolution 10
graphics $m cylinder {-1.28500 -8.90100 -14.58000} {-0.88710 -10.26896 -15.35066} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.88710 -10.26896 -15.35066} {-0.73236 -10.80094 -15.65037} radius 0.26000 resolution 10
graphics $m cylinder {-3.12400 -8.00300 -17.81100} {-2.73430 -9.34277 -18.56578} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.73430 -9.34277 -18.56578} {-2.58275 -9.86379 -18.85931} radius 0.26000 resolution 10
graphics $m cylinder {-5.66200 -10.84300 -17.35900} {-5.26316 -12.21418 -18.13147} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.26316 -12.21418 -18.13147} {-5.10806 -12.74741 -18.43188} radius 0.26000 resolution 10
graphics $m cylinder {-9.38000 -10.02900 -17.15900} {-8.98731 -11.37904 -17.91957} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.98731 -11.37904 -17.91957} {-8.83459 -11.90405 -18.21534} radius 0.26000 resolution 10
graphics $m cylinder {-10.89100 -12.68400 -14.87700} {-10.49542 -14.04398 -15.64317} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.49542 -14.04398 -15.64317} {-10.34158 -14.57286 -15.94112} radius 0.26000 resolution 10
graphics $m cylinder {-14.57300 -13.47700 -15.58800} {-14.17715 -14.83789 -16.35468} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.17715 -14.83789 -16.35468} {-14.02321 -15.36713 -16.65284} radius 0.26000 resolution 10
graphics $m cylinder {-16.30600 -15.15700 -12.62500} {-15.91419 -16.50402 -13.38387} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.91419 -16.50402 -13.38387} {-15.76181 -17.02786 -13.67898} radius 0.26000 resolution 10
graphics $m cylinder {-19.64900 -16.99900 -12.80800} {-19.26428 -18.32163 -13.55313} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.26428 -18.32163 -13.55313} {-19.11467 -18.83599 -13.84290} radius 0.26000 resolution 10
graphics $m cylinder {-21.48900 -17.95900 -9.59500} {-21.10347 -19.28443 -10.34171} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.10347 -19.28443 -10.34171} {-20.95354 -19.79988 -10.63209} radius 0.26000 resolution 10
graphics $m cylinder {-24.70800 -20.03400 -9.48600} {-24.34510 -21.28161 -10.18886} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.34510 -21.28161 -10.18886} {-24.20398 -21.76679 -10.46220} radius 0.26000 resolution 10
graphics $m cylinder {-27.18200 -20.53700 -6.63400} {-26.86360 -21.63164 -7.25068} radius 0.13000 resolution 8 filled yes
graphics $m cone {-26.86360 -21.63164 -7.25068} {-26.73977 -22.05733 -7.49050} radius 0.26000 resolution 10
graphics $m cylinder {-27.48600 -24.22600 -5.73900} {-27.21337 -25.16328 -6.26703} radius 0.12331 resolution 8 filled yes
graphics $m cone {-27.21337 -25.16328 -6.26703} {-27.10735 -25.52778 -6.47238} radius 0.24662 resolution 10
