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
graphics $m cylinder {31.92000 12.43000 48.16100} {32.82359 13.18992 48.93271} radius 0.13000 resolution 8 filled yes
graphics $m cone {32.82359 13.18992 48.93271} {33.17498 13.48545 49.23282} radius 0.26000 resolution 10
graphics $m cylinder {30.17400 9.17700 49.22300} {31.08436 9.94262 50.00049} radius 0.13000 resolution 8 filled yes
graphics $m cone {31.08436 9.94262 50.00049} {31.43839 10.24036 50.30285} radius 0.26000 resolution 10
graphics $m cylinder {26.89900 11.05200 50.00000} {27.81320 11.82085 50.78077} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.81320 11.82085 50.78077} {28.16872 12.11984 51.08441} radius 0.26000 resolution 10
graphics $m cylinder {27.05200 12.99400 46.67500} {27.98448 13.77822 47.47139} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.98448 13.77822 47.47139} {28.34711 14.08320 47.78109} radius 0.26000 resolution 10
graphics $m cylinder {27.81800 9.82100 44.64300} {28.76259 10.61541 45.44973} radius 0.13000 resolution 8 filled yes
graphics $m cone {28.76259 10.61541 45.44973} {29.12993 10.92434 45.76346} radius 0.26000 resolution 10
graphics $m cylinder {25.00300 7.86100 46.38700} {25.93991 8.64895 47.18717} radius 0.13000 resolution 8 filled yes
graphics $m cone {25.93991 8.64895 47.18717} {26.30427 8.95537 47.49835} radius 0.26000 resolution 10
graphics $m cylinder {22.59500 10.76900 45.77200} {23.52384 11.55016 46.56528} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.52384 11.55016 46.56528} {23.88505 11.85394 46.87377} radius 0.26000 resolution 10
graphics $m cylinder {23.41400 10.81800 42.01200} {24.34822 11.60369 42.80987} radius 0.13000 resolution 8 filled yes
graphics $m cone {24.34822 11.60369 42.80987} {24.71153 11.90923 43.12016} radius 0.26000 resolution 10
graphics $m cylinder {23.08500 6.98300 41.83800} {24.02230 7.77128 42.63851} radius 0.13000 resolution 8 filled yes
graphics $m cone {24.02230 7.77128 42.63851} {24.38681 8.07783 42.94982} radius 0.26000 resolution 10
graphics $m cylinder {19.64900 7.11200 43.54300} {20.57369 7.88967 44.33273} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.57369 7.88967 44.33273} {20.93328 8.19209 44.63985} radius 0.26000 resolution 10
graphics $m cylinder {18.43400 9.98200 41.29700} {19.34388 10.74722 42.07409} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.34388 10.74722 42.07409} {19.69773 11.04480 42.37629} radius 0.26000 resolution 10
graphics $m cylinder {19.74100 8.43200 38.01100} {20.64810 9.19488 38.78572} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.64810 9.19488 38.78572} {21.00087 9.49156 39.08699} radius 0.26000 resolution 10
graphics $m cylinder {18.53800 4.86900 38.72000} {19.44649 5.63304 39.49590} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.44649 5.63304 39.49590} {19.79979 5.93017 39.79763} radius 0.26000 resolution 10
graphics $m cylinder {15.30200 6.12200 40.45400} {16.18622 6.86564 41.20917} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.18622 6.86564 41.20917} {16.53009 7.15483 41.50285} radius 0.26000 resolution 10
graphics $m cylinder {16.02800 3.84500 43.45700} {16.91167 4.58817 44.21170} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.91167 4.58817 44.21170} {17.25532 4.87718 44.50520} radius 0.26000 resolution 10
graphics $m cylinder {15.63700 4.81100 47.12200} {16.50389 5.54006 47.86237} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.50389 5.54006 47.86237} {16.84102 5.82359 48.15030} radius 0.26000 resolution 10
graphics $m cylinder {18.75200 6.06700 48.94900} {19.62489 6.80110 49.69449} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.62489 6.80110 49.69449} {19.96434 7.08659 49.98441} radius 0.26000 resolution 10
graphics $m cylinder {18.37500 3.10700 51.38100} {19.21935 3.81710 52.10212} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.21935 3.81710 52.10212} {19.54771 4.09326 52.38255} radius 0.26000 resolution 10
graphics $m cylinder {18.93600 0.67600 48.42100} {19.81418 1.41456 49.17101} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.81418 1.41456 49.17101} {20.15570 1.70177 49.46269} radius 0.26000 resolution 10
graphics $m cylinder {22.17100 2.51300 47.34400} {23.07625 3.27432 48.11714} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.07625 3.27432 48.11714} {23.42830 3.57039 48.41780} radius 0.26000 resolution 10
graphics $m cylinder {24.52800 0.43500 49.52800} {25.42339 1.18803 50.29271} radius 0.13000 resolution 8 filled yes
graphics $m cone {25.42339 1.18803 50.29271} {25.77160 1.48088 50.59010} radius 0.26000 resolution 10
graphics $m cylinder {28.33800 0.58000 48.98500} {29.24253 1.34072 49.75752} radius 0.13000 resolution 8 filled yes
graphics $m cone {29.24253 1.34072 49.75752} {29.59430 1.63655 50.05794} radius 0.26000 resolution 10
graphics $m cylinder {28.46000 -3.05200 47.72300} {29.34557 -2.30722 48.47933} radius 0.13000 resolution 8 filled yes
graphics $m cone {29.34557 -2.30722 48.47933} {29.68997 -2.01759 48.77346} radius 0.26000 resolution 10
graphics $m cylinder {25.37100 -2.76300 45.46600} {26.28106 -1.99764 46.24324} radius 0.13000 resolution 8 filled yes
graphics $m cone {26.28106 -1.99764 46.24324} {26.63497 -1.69999 46.54549} radius 0.26000 resolution 10
graphics $m cylinder {25.90100 -3.66400 41.79100} {26.81510 -2.89523 42.57169} radius 0.13000 resolution 8 filled yes
graphics $m cone {26.81510 -2.89523 42.57169} {27.17059 -2.59627 42.87530} radius 0.26000 resolution 10
graphics $m cylinder {24.18400 -1.17800 39.45900} {25.10664 -0.40206 40.24698} radius 0.13000 resolution 8 filled yes
graphics $m cone {25.10664 -0.40206 40.24698} {25.46544 -0.10030 40.55341} radius 0.26000 resolution 10
graphics $m cylinder {22.93000 -3.98400 37.16000} {23.83437 -3.22342 37.93238} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.83437 -3.22342 37.93238} {24.18607 -2.92764 38.23275} radius 0.26000 resolution 10
graphics $m cylinder {22.45200 -6.92300 39.58200} {23.33469 -6.18065 40.33586} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.33469 -6.18065 40.33586} {23.67796 -5.89196 40.62903} radius 0.26000 resolution 10
graphics $m cylinder {21.19200 -5.12200 42.72900} {22.08754 -4.36885 43.49384} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.08754 -4.36885 43.49384} {22.43580 -4.07595 43.79127} radius 0.26000 resolution 10
graphics $m cylinder {19.80500 -1.73000 41.53700} {20.69750 -0.97940 42.29924} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.69750 -0.97940 42.29924} {21.04458 -0.68750 42.59567} radius 0.26000 resolution 10
graphics $m cylinder {18.26900 -2.95600 38.23400} {19.12948 -2.23233 38.96889} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.12948 -2.23233 38.96889} {19.46411 -1.95091 39.25469} radius 0.26000 resolution 10
graphics $m cylinder {20.29600 -0.56700 36.02400} {21.15754 0.15756 36.75980} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.15754 0.15756 36.75980} {21.49258 0.43933 37.04594} radius 0.26000 resolution 10
graphics $m cylinder {20.71500 -1.43100 32.36100} {21.57721 -0.70588 33.09737} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.57721 -0.70588 33.09737} {21.91251 -0.42389 33.38373} radius 0.26000 resolution 10
graphics $m cylinder {23.92000 -0.70200 30.37400} {24.76146 0.00568 31.09265} radius 0.13000 resolution 8 filled yes
graphics $m cone {24.76146 0.00568 31.09265} {25.08870 0.28088 31.37213} radius 0.26000 resolution 10
graphics $m cylinder {22.51100 2.74600 29.42900} {23.36939 3.46791 30.16211} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.36939 3.46791 30.16211} {23.70321 3.74865 30.44721} radius 0.26000 resolution 10
graphics $m cylinder {21.64100 3.68500 33.04900} {22.53670 4.43829 33.81398} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.53670 4.43829 33.81398} {22.88503 4.73124 34.11147} radius 0.26000 resolution 10
graphics $m cylinder {25.27900 2.79600 33.89500} {26.17634 3.55067 34.66138} radius 0.13000 resolution 8 filled yes
graphics $m cone {26.17634 3.55067 34.66138} {26.52531 3.84415 34.95941} radius 0.26000 resolution 10
graphics $m cylinder {26.59200 5.10300 31.10300} {27.48909 5.85746 31.86916} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.48909 5.85746 31.86916} {27.83796 6.15086 32.16712} radius 0.26000 resolution 10
graphics $m cylinder {24.18600 7.92700 32.11800} {25.09461 8.69115 32.89400} radius 0.13000 resolution 8 filled yes
graphics $m cone {25.09461 8.69115 32.89400} {25.44796 8.98832 33.19578} radius 0.26000 resolution 10
graphics $m cylinder {25.28000 7.49100 35.76200} {26.20613 8.26989 36.55297} radius 0.13000 resolution 8 filled yes
graphics $m cone {26.20613 8.26989 36.55297} {26.56630 8.57278 36.86057} radius 0.26000 resolution 10
graphics $m cylinder {28.97900 7.76500 34.77500} {29.90141 8.54075 35.56279} radius 0.13000 resolution 8 filled yes
graphics $m cone {29.90141 8.54075 35.56279} {30.26012 8.84243 35.86915} radius 0.26000 resolution 10
graphics $m cylinder {28.11400 10.89100 32.71000} {29.02901 11.66053 33.49147} radius 0.13000 resolution 8 filled yes
graphics $m cone {29.02901 11.66053 33.49147} {29.38485 11.95979 33.79537} radius 0.26000 resolution 10
graphics $m cylinder {26.20300 12.40700 35.68900} {27.13349 13.18955 36.48368} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.13349 13.18955 36.48368} {27.49534 13.49387 36.79273} radius 0.26000 resolution 10
graphics $m cylinder {29.23300 11.65800 37.93600} {30.16883 12.44504 38.73525} radius 0.13000 resolution 8 filled yes
graphics $m cone {30.16883 12.44504 38.73525} {30.53276 12.75111 39.04606} radius 0.26000 resolution 10
graphics $m cylinder {31.52800 13.42800 35.40200} {32.44930 14.20282 36.18884} radius 0.13000 resolution 8 filled yes
graphics $m cone {32.44930 14.20282 36.18884} {32.80759 14.50414 36.49483} radius 0.26000 resolution 10
graphics $m cylinder {29.20600 16.48300 35.36700} {30.11515 17.24760 36.14347} radius 0.13000 resolution 8 filled yes
graphics $m cone {30.11515 17.24760 36.14347} {30.46871 17.54495 36.44542} radius 0.26000 resolution 10
graphics $m cylinder {28.69400 16.68100 39.18000} {29.61282 17.45373 39.96472} radius 0.13000 resolution 8 filled yes
graphics $m cone {29.61282 17.45373 39.96472} {29.97014 17.75424 40.26989} radius 0.26000 resolution 10
graphics $m cylinder {32.42100 16.21400 39.96100} {33.34026 16.98710 40.74609} radius 0.13000 resolution 8 filled yes
graphics $m cone {33.34026 16.98710 40.74609} {33.69774 17.28775 41.05140} radius 0.26000 resolution 10
graphics $m cylinder {33.77700 18.14500 36.89800} {34.65536 18.88371 37.64816} radius 0.13000 resolution 8 filled yes
graphics $m cone {34.65536 18.88371 37.64816} {34.99695 19.17098 37.93990} radius 0.26000 resolution 10
graphics $m cylinder {35.97800 15.17000 35.83900} {36.83007 15.88659 36.56671} radius 0.13000 resolution 8 filled yes
graphics $m cone {36.83007 15.88659 36.56671} {37.16142 16.16527 36.84971} radius 0.26000 resolution 10
graphics $m cylinder {36.40000 12.98900 32.72300} {37.26205 13.71399 33.45923} radius 0.13000 resolution 8 filled yes
graphics $m cone {37.26205 13.71399 33.45923} {37.59729 13.99593 33.74555} radius 0.26000 resolution 10
graphics $m cylinder {36.06300 9.22200 33.31000} {36.95481 9.97202 34.07166} radius 0.13000 resolution 8 filled yes
graphics $m cone {36.95481 9.97202 34.07166} {37.30163 10.26370 34.36786} radius 0.26000 resolution 10
graphics $m cylinder {37.91200 7.26000 30.54000} {38.78990 7.99832 31.28978} radius 0.13000 resolution 8 filled yes
graphics $m cone {38.78990 7.99832 31.28978} {39.13131 8.28545 31.58135} radius 0.26000 resolution 10
graphics $m cylinder {35.85700 4.40400 28.95800} {36.72304 5.13235 29.69765} radius 0.13000 resolution 8 filled yes
graphics $m cone {36.72304 5.13235 29.69765} {37.05984 5.41560 29.98529} radius 0.26000 resolution 10
graphics $m cylinder {38.34900 1.76300 30.29000} {39.21568 2.49188 31.03019} radius 0.13000 resolution 8 filled yes
graphics $m cone {39.21568 2.49188 31.03019} {39.55272 2.77533 31.31804} radius 0.26000 resolution 10
graphics $m cylinder {37.69100 3.05700 33.84900} {38.58465 3.80856 34.61222} radius 0.13000 resolution 8 filled yes
graphics $m cone {38.58465 3.80856 34.61222} {38.93217 4.10083 34.90903} radius 0.26000 resolution 10
graphics $m cylinder {33.93200 3.64700 33.30300} {34.82812 4.40065 34.06834} radius 0.13000 resolution 8 filled yes
graphics $m cone {34.82812 4.40065 34.06834} {35.17662 4.69373 34.36597} radius 0.26000 resolution 10
graphics $m cylinder {33.57200 -0.09000 32.35800} {34.46352 0.65977 33.11941} radius 0.13000 resolution 8 filled yes
graphics $m cone {34.46352 0.65977 33.11941} {34.81022 0.95135 33.41551} radius 0.26000 resolution 10
graphics $m cylinder {34.99100 -0.94400 35.86400} {35.89173 -0.18648 36.63327} radius 0.13000 resolution 8 filled yes
graphics $m cone {35.89173 -0.18648 36.63327} {36.24202 0.10811 36.93243} radius 0.26000 resolution 10
graphics $m cylinder {32.44300 1.31700 37.66200} {33.36151 2.08947 38.44645} radius 0.13000 resolution 8 filled yes
graphics $m cone {33.36151 2.08947 38.44645} {33.71871 2.38988 38.75152} radius 0.26000 resolution 10
graphics $m cylinder {29.91500 -1.53300 38.15400} {30.82797 -0.76519 38.93372} radius 0.13000 resolution 8 filled yes
graphics $m cone {30.82797 -0.76519 38.93372} {31.18301 -0.46659 39.23695} radius 0.26000 resolution 10
graphics $m cylinder {29.20800 -0.96200 41.90100} {30.13207 -0.18485 42.69020} radius 0.13000 resolution 8 filled yes
graphics $m cone {30.13207 -0.18485 42.69020} {30.49143 0.11737 42.99712} radius 0.26000 resolution 10
graphics $m cylinder {28.44200 2.01300 44.19400} {29.37919 2.80119 44.99441} radius 0.13000 resolution 8 filled yes
graphics $m cone {29.37919 2.80119 44.99441} {29.74366 3.10770 45.30568} radius 0.26000 resolution 10
graphics $m cylinder {31.83100 1.50500 45.92500} {32.75867 2.28517 46.71728} radius 0.13000 resolution 8 filled yes
graphics $m cone {32.75867 2.28517 46.71728} {33.11943 2.58858 47.02538} radius 0.26000 resolution 10
graphics $m cylinder {33.72000 1.49600 42.58100} {34.65233 2.28010 43.37726} radius 0.13000 resolution 8 filled yes
graphics $m cone {34.65233 2.28010 43.37726} {35.01491 2.58502 43.68692} radius 0.26000 resolution 10
graphics $m cylinder {32.10600 4.87200 41.70800} {33.04774 5.66401 42.51230} radius 0.13000 resolution 8 filled yes
graphics $m cone {33.04774 5.66401 42.51230} {33.41398 5.97202 42.82508} radius 0.26000 resolution 10
graphics $m cylinder {32.97700 6.31500 45.16700} {33.91733 7.10582 45.97009} radius 0.13000 resolution 8 filled yes
graphics $m cone {33.91733 7.10582 45.97009} {34.28301 7.41336 46.28240} radius 0.26000 resolution 10
graphics $m cylinder {36.57900 4.99500 44.95100} {37.50716 5.77559 45.74370} radius 0.13000 resolution 8 filled yes
graphics $m cone {37.50716 5.77559 45.74370} {37.86811 6.07916 46.05197} radius 0.26000 resolution 10
graphics $m cylinder {37.05500 6.42400 41.42600} {37.98878 7.20932 42.22350} radius 0.13000 resolution 8 filled yes
graphics $m cone {37.98878 7.20932 42.22350} {38.35192 7.51472 42.53364} radius 0.26000 resolution 10
graphics $m cylinder {35.75800 9.91300 42.37100} {36.69346 10.69973 43.16993} radius 0.13000 resolution 8 filled yes
graphics $m cone {36.69346 10.69973 43.16993} {37.05725 11.00568 43.48063} radius 0.26000 resolution 10
graphics $m cylinder {37.83200 9.95500 45.59700} {38.74310 10.72124 46.37513} radius 0.13000 resolution 8 filled yes
graphics $m cone {38.74310 10.72124 46.37513} {39.09742 11.01923 46.67773} radius 0.26000 resolution 10
graphics $m cylinder {40.95900 8.92400 43.59500} {41.82132 9.64922 44.33147} radius 0.13000 resolution 8 filled yes
graphics $m cone {41.82132 9.64922 44.33147} {42.15667 9.93125 44.61788} radius 0.26000 resolution 10
graphics $m cylinder {40.50400 11.56400 40.84100} {41.28548 12.22123 41.50842} radius 0.13000 resolution 8 filled yes
graphics $m cone {41.28548 12.22123 41.50842} {41.58939 12.47682 41.76797} radius 0.26000 resolution 10
graphics $m cylinder {19.32600 25.50700 56.29600} {20.15753 26.20632 57.00617} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.15753 26.20632 57.00617} {20.48090 26.47828 57.28235} radius 0.26000 resolution 10
graphics $m cylinder {18.19100 26.47600 52.79400} {19.35052 27.45117 53.78429} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.35052 27.45117 53.78429} {19.80145 27.83040 54.16941} radius 0.26000 resolution 10
graphics $m cylinder {15.24700 28.87400 53.09600} {17.08553 30.42022 54.66621} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.08553 30.42022 54.66621} {17.80052 31.02153 55.27684} radius 0.26000 resolution 10
graphics $m cylinder {11.89400 27.95300 51.50000} {14.41099 30.06980 53.64964} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.41099 30.06980 53.64964} {15.38981 30.89300 54.48561} radius 0.26000 resolution 10
graphics $m cylinder {12.72700 30.72300 48.96800} {15.26066 32.85382 51.13188} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.26066 32.85382 51.13188} {16.24597 33.68248 51.97338} radius 0.26000 resolution 10
graphics $m cylinder {16.11900 29.09500 48.13100} {18.66521 31.23638 50.30560} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.66521 31.23638 50.30560} {19.65541 32.06914 51.15128} radius 0.26000 resolution 10
graphics $m cylinder {14.52600 25.60100 47.78700} {17.12232 27.78452 50.00439} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.12232 27.78452 50.00439} {18.13200 28.63367 50.86671} radius 0.26000 resolution 10
graphics $m cylinder {11.65700 26.91500 45.58900} {14.28617 29.12615 47.83445} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.28617 29.12615 47.83445} {15.30863 29.98605 48.70768} radius 0.26000 resolution 10
graphics $m cylinder {14.09300 28.89500 43.36400} {16.70239 31.08951 45.59255} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.70239 31.08951 45.59255} {17.71715 31.94293 46.45921} radius 0.26000 resolution 10
graphics $m cylinder {16.33400 25.80600 43.05600} {18.92108 27.98175 45.26550} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.92108 27.98175 45.26550} {19.92717 28.82788 46.12476} radius 0.26000 resolution 10
graphics $m cylinder {13.38400 23.61500 41.90400} {15.98657 25.80378 44.12673} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.98657 25.80378 44.12673} {16.99868 26.65497 44.99113} radius 0.26000 resolution 10
graphics $m cylinder {12.24200 26.35200 39.44500} {14.85121 28.54636 41.67340} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.85121 28.54636 41.67340} {15.86591 29.39973 42.54001} radius 0.26000 resolution 10
graphics $m cylinder {15.77100 26.59800 37.94300} {18.34373 28.76169 40.14025} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.34373 28.76169 40.14025} {19.34424 29.60312 40.99474} radius 0.26000 resolution 10
graphics $m cylinder {16.13200 22.78400 37.67400} {18.66585 24.91498 39.83804} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.66585 24.91498 39.83804} {19.65123 25.74370 40.67961} radius 0.26000 resolution 10
graphics $m cylinder {12.61400 22.19100 36.18500} {15.13752 24.31330 38.34022} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.13752 24.31330 38.34022} {16.11889 25.13864 39.17836} radius 0.26000 resolution 10
graphics $m cylinder {12.71900 25.08500 33.67300} {15.24690 27.21098 35.83196} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.24690 27.21098 35.83196} {16.22997 28.03775 36.67155} radius 0.26000 resolution 10
graphics $m cylinder {16.49500 24.56500 32.94900} {18.95165 26.63106 35.04711} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.95165 26.63106 35.04711} {19.90701 27.43452 35.86303} radius 0.26000 resolution 10
graphics $m cylinder {17.15600 28.27600 33.56100} {19.61140 30.34101 35.65804} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.61140 30.34101 35.65804} {20.56628 31.14407 36.47356} radius 0.26000 resolution 10
graphics $m cylinder {20.08800 29.70900 35.53300} {22.49529 31.73355 37.58895} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.49529 31.73355 37.58895} {23.43146 32.52087 38.38849} radius 0.26000 resolution 10
graphics $m cylinder {19.50500 30.52700 39.21900} {21.93180 32.56796 41.29162} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.93180 32.56796 41.29162} {22.87556 33.36166 42.09764} radius 0.26000 resolution 10
graphics $m cylinder {20.35300 34.19500 38.42100} {22.69959 36.16850 40.42512} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.69959 36.16850 40.42512} {23.61216 36.93597 41.20449} radius 0.26000 resolution 10
graphics $m cylinder {17.26700 34.33200 36.08500} {19.70741 36.38441 38.16924} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.70741 36.38441 38.16924} {20.65646 37.18256 38.97978} radius 0.26000 resolution 10
graphics $m cylinder {14.93300 32.95000 38.85200} {17.44866 35.06569 41.00051} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.44866 35.06569 41.00051} {18.42697 35.88846 41.83604} radius 0.26000 resolution 10
graphics $m cylinder {14.00100 36.36400 40.31400} {16.49335 38.46008 42.44259} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.49335 38.46008 42.44259} {17.46259 39.27522 43.27038} radius 0.26000 resolution 10
graphics $m cylinder {11.05200 36.71100 42.76600} {13.56740 38.82646 44.91428} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.56740 38.82646 44.91428} {14.54561 39.64915 45.74972} radius 0.26000 resolution 10
graphics $m cylinder {8.97000 38.71000 40.23100} {11.43189 40.78047 42.33358} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.43189 40.78047 42.33358} {12.38929 41.58565 43.15125} radius 0.26000 resolution 10
graphics $m cylinder {9.77200 36.46100 37.22700} {12.30239 38.58908 39.38809} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.30239 38.58908 39.38809} {13.28644 39.41666 40.22851} radius 0.26000 resolution 10
graphics $m cylinder {6.75900 34.99600 35.39400} {9.30029 37.13324 37.56440} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.30029 37.13324 37.56440} {10.28857 37.96439 38.40844} radius 0.26000 resolution 10
graphics $m cylinder {7.27700 31.30900 34.53400} {9.84200 33.46619 36.72465} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.84200 33.46619 36.72465} {10.83950 34.30509 37.57657} radius 0.26000 resolution 10
graphics $m cylinder {5.75400 31.76300 31.03800} {8.26875 33.87792 33.18573} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.26875 33.87792 33.18573} {9.24671 34.70039 34.02096} radius 0.26000 resolution 10
graphics $m cylinder {6.67600 35.39300 30.17500} {9.12746 37.45470 32.26868} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.12746 37.45470 32.26868} {10.08081 38.25647 33.08289} radius 0.26000 resolution 10
graphics $m cylinder {10.15800 35.70200 31.77100} {12.64556 37.79405 33.89550} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.64556 37.79405 33.89550} {13.61294 38.60763 34.72170} radius 0.26000 resolution 10
graphics $m cylinder {11.46800 32.09700 32.16300} {13.94683 34.18171 34.28005} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.94683 34.18171 34.28005} {14.91082 34.99243 35.10335} radius 0.26000 resolution 10
graphics $m cylinder {10.01400 30.67800 28.89600} {12.40521 32.68902 30.93822} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.40521 32.68902 30.93822} {13.33512 33.47108 31.73241} radius 0.26000 resolution 10
graphics $m cylinder {7.98700 27.91200 30.61000} {10.38251 29.92664 32.65589} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.38251 29.92664 32.65589} {11.31410 30.71011 33.45152} radius 0.26000 resolution 10
graphics $m cylinder {5.07300 26.38000 28.72600} {7.47365 28.39897 30.77628} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.47365 28.39897 30.77628} {8.40724 29.18412 31.57362} radius 0.26000 resolution 10
graphics $m cylinder {1.82100 25.22800 30.41500} {4.17347 27.20644 32.42413} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.17347 27.20644 32.42413} {5.08832 27.97584 33.20546} radius 0.26000 resolution 10
graphics $m cylinder {3.34200 21.73600 30.94800} {5.74440 23.75643 32.99977} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.74440 23.75643 32.99977} {6.67866 24.54215 33.79768} radius 0.26000 resolution 10
graphics $m cylinder {6.56100 23.09900 32.53200} {9.05700 25.19815 34.66371} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.05700 25.19815 34.66371} {10.02766 26.01449 35.49271} radius 0.26000 resolution 10
graphics $m cylinder {4.27500 25.05500 34.92200} {6.77298 27.15582 37.05541} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.77298 27.15582 37.05541} {7.74442 27.97280 37.88506} radius 0.26000 resolution 10
graphics $m cylinder {2.33300 21.85900 35.84000} {4.83556 23.96367 37.97732} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.83556 23.96367 37.97732} {5.80878 24.78215 38.80850} radius 0.26000 resolution 10
graphics $m cylinder {5.57700 19.82700 36.23800} {8.10859 21.95608 38.40011} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.10859 21.95608 38.40011} {9.09309 22.78406 39.24093} radius 0.26000 resolution 10
graphics $m cylinder {7.00100 22.64500 38.42400} {9.57765 24.81198 40.62459} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.57765 24.81198 40.62459} {10.57968 25.65470 41.48038} radius 0.26000 resolution 10
graphics $m cylinder {3.88100 22.61600 40.66600} {6.45013 24.77666 42.86017} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.45013 24.77666 42.86017} {7.44924 25.61691 43.71346} radius 0.26000 resolution 10
graphics $m cylinder {4.17600 18.78800 40.89100} {6.72622 20.93276 43.06902} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.72622 20.93276 43.06902} {7.71798 21.76683 43.91603} radius 0.26000 resolution 10
graphics $m cylinder {7.90600 19.07600 41.79800} {10.49665 21.25476 44.01055} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.49665 21.25476 44.01055} {11.50413 22.10205 44.87099} radius 0.26000 resolution 10
graphics $m cylinder {6.99600 21.67200 44.49300} {9.60120 23.86299 46.71798} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.60120 23.86299 46.71798} {10.61434 24.71505 47.58325} radius 0.26000 resolution 10
graphics $m cylinder {4.35300 19.24700 45.90200} {6.91770 21.40393 48.09239} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.91770 21.40393 48.09239} {7.91509 22.24274 48.94421} radius 0.26000 resolution 10
graphics $m cylinder {6.95100 16.42500 46.02500} {9.48241 18.55393 48.18696} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.48241 18.55393 48.18696} {10.46684 19.38185 49.02771} radius 0.26000 resolution 10
graphics $m cylinder {9.81300 18.52500 47.53100} {12.37199 20.67713 49.71651} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.37199 20.67713 49.71651} {13.36716 21.51407 50.56644} radius 0.26000 resolution 10
graphics $m cylinder {7.56000 20.14800 50.18700} {10.11883 22.29999 52.37237} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.11883 22.29999 52.37237} {11.11393 23.13688 53.22224} radius 0.26000 resolution 10
graphics $m cylinder {5.28900 17.07400 50.78900} {7.73800 19.13363 52.88058} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.73800 19.13363 52.88058} {8.69039 19.93459 53.69397} radius 0.26000 resolution 10
graphics $m cylinder {2.11000 19.13900 50.14400} {4.48078 21.13284 52.16877} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.48078 21.13284 52.16877} {5.40275 21.90823 52.95618} radius 0.26000 resolution 10
graphics $m cylinder {-0.88800 18.96000 47.77300} {1.51346 20.97965 49.82397} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.51346 20.97965 49.82397} {2.44737 21.76506 50.62158} radius 0.26000 resolution 10
graphics $m cylinder {-1.51100 22.11200 45.69500} {0.96644 24.19554 47.81086} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.96644 24.19554 47.81086} {1.92989 25.00581 48.63370} radius 0.26000 resolution 10
graphics $m cylinder {-5.21100 22.28100 44.58000} {-2.76930 24.33448 46.66534} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.76930 24.33448 46.66534} {-1.81975 25.13306 47.47630} radius 0.26000 resolution 10
graphics $m cylinder {-5.72400 23.05100 40.84000} {-3.31530 25.07673 42.89716} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.31530 25.07673 42.89716} {-2.37858 25.86452 43.69716} radius 0.26000 resolution 10
graphics $m cylinder {-7.47500 26.39600 41.68300} {-5.06682 28.42129 43.73971} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.06682 28.42129 43.73971} {-4.13031 29.20891 44.53954} radius 0.26000 resolution 10
graphics $m cylinder {-4.32400 27.46500 43.60700} {-1.83893 29.55496 45.72938} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.83893 29.55496 45.72938} {-0.87251 30.36773 46.55475} radius 0.26000 resolution 10
graphics $m cylinder {-1.86000 25.90500 41.10000} {0.63314 28.00175 43.22927} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.63314 28.00175 43.22927} {1.60269 28.81715 44.05732} radius 0.26000 resolution 10
graphics $m cylinder {-3.43500 28.10000 38.32900} {-0.95389 30.18663 40.44799} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.95389 30.18663 40.44799} {0.01098 30.99809 41.27205} radius 0.26000 resolution 10
graphics $m cylinder {-2.46600 31.19600 40.45200} {0.03884 33.30259 42.59126} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.03884 33.30259 42.59126} {1.01294 34.12181 43.42320} radius 0.26000 resolution 10
graphics $m cylinder {1.19500 30.04500 40.79200} {3.75145 32.19499 42.97534} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.75145 32.19499 42.97534} {4.74562 33.03110 43.82442} radius 0.26000 resolution 10
graphics $m cylinder {2.34200 31.98300 37.68300} {4.88356 34.12047 39.85362} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.88356 34.12047 39.85362} {5.87194 34.95171 40.69775} radius 0.26000 resolution 10
graphics $m cylinder {5.41100 33.70800 39.25000} {7.98393 35.87185 41.44741} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.98393 35.87185 41.44741} {8.98451 36.71335 42.30196} radius 0.26000 resolution 10
graphics $m cylinder {8.38300 32.70300 41.44800} {10.99119 34.89651 43.67553} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.99119 34.89651 43.67553} {12.00549 35.74954 44.54180} radius 0.26000 resolution 10
graphics $m cylinder {6.96900 34.86400 44.28600} {9.55188 37.03622 46.49191} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.55188 37.03622 46.49191} {10.55633 37.88097 47.34977} radius 0.26000 resolution 10
graphics $m cylinder {3.50900 33.21700 44.03900} {6.10491 35.40018 46.25604} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.10491 35.40018 46.25604} {7.11443 36.24919 47.11823} radius 0.26000 resolution 10
graphics $m cylinder {5.17100 29.77000 44.42200} {7.79189 31.97419 46.66038} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.79189 31.97419 46.66038} {8.81113 32.83138 47.53086} radius 0.26000 resolution 10
graphics $m cylinder {7.24700 30.98400 47.43000} {9.86625 33.18681 49.66698} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.86625 33.18681 49.66698} {10.88485 34.04345 50.53691} radius 0.26000 resolution 10
graphics $m cylinder {4.17400 32.60800 49.06400} {6.75919 34.78216 51.27189} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.75919 34.78216 51.27189} {7.76454 35.62767 52.13051} radius 0.26000 resolution 10
graphics $m cylinder {2.04600 29.45200 48.56200} {4.64695 31.63941 50.78334} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.64695 31.63941 50.78334} {5.65842 32.49007 51.64720} radius 0.26000 resolution 10
graphics $m cylinder {4.68800 27.10400 50.06200} {7.29418 29.29581 52.28781} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.29418 29.29581 52.28781} {8.30769 30.14818 53.15341} radius 0.26000 resolution 10
graphics $m cylinder {5.31700 29.48700 53.00300} {7.85283 31.61965 55.16873} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.85283 31.61965 55.16873} {8.83899 32.44902 56.01096} radius 0.26000 resolution 10
graphics $m cylinder {1.52100 29.69400 53.64400} {3.91575 31.70800 55.68924} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.91575 31.70800 55.68924} {4.84704 32.49122 56.48461} radius 0.26000 resolution 10
graphics $m cylinder {0.91500 25.89900 53.50800} {3.07921 27.71911 55.35635} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.07921 27.71911 55.35635} {3.92084 28.42694 56.07515} radius 0.26000 resolution 10
graphics $m cylinder {4.09100 24.34800 55.00200} {5.34531 25.40288 56.07324} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.34531 25.40288 56.07324} {5.83309 25.81311 56.48984} radius 0.26000 resolution 10
graphics $m cylinder {3.20700 23.63800 58.60700} {3.96026 24.27150 59.25032} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.96026 24.27150 59.25032} {4.25319 24.51786 59.50050} radius 0.26000 resolution 10
graphics $m cylinder {-5.71300 40.12500 -48.04100} {-6.85906 39.16115 -49.01980} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.85906 39.16115 -49.01980} {-7.30475 38.78632 -49.40044} radius 0.26000 resolution 10
graphics $m cylinder {-7.06500 36.87700 -46.60100} {-8.68906 35.51116 -47.98803} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.68906 35.51116 -47.98803} {-9.32063 34.97999 -48.52743} radius 0.26000 resolution 10
graphics $m cylinder {-10.85300 37.17300 -46.32100} {-13.42982 35.00588 -48.52174} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.42982 35.00588 -48.52174} {-14.43192 34.16311 -49.37758} radius 0.26000 resolution 10
graphics $m cylinder {-12.51800 36.77100 -42.90100} {-16.03821 33.81048 -45.90744} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.03821 33.81048 -45.90744} {-17.40717 32.65917 -47.07661} radius 0.26000 resolution 10
graphics $m cylinder {-13.80400 33.43000 -44.29900} {-17.35295 30.44530 -47.32999} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.35295 30.44530 -47.32999} {-18.73310 29.28459 -48.50871} radius 0.26000 resolution 10
graphics $m cylinder {-10.23000 32.29400 -45.19200} {-13.79411 29.29656 -48.23594} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.79411 29.29656 -48.23594} {-15.18015 28.13089 -49.41969} radius 0.26000 resolution 10
graphics $m cylinder {-8.86800 33.37100 -41.75000} {-12.50363 30.31341 -44.85502} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.50363 30.31341 -44.85502} {-13.91748 29.12435 -46.06252} radius 0.26000 resolution 10
graphics $m cylinder {-11.75400 31.65400 -39.86600} {-15.43505 28.55821 -43.00981} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.43505 28.55821 -43.00981} {-16.86657 27.35429 -44.23241} radius 0.26000 resolution 10
graphics $m cylinder {-11.36700 28.43100 -41.92600} {-15.01755 25.36086 -45.04376} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.01755 25.36086 -45.04376} {-16.43721 24.16692 -46.25622} radius 0.26000 resolution 10
graphics $m cylinder {-7.58600 28.48300 -41.30300} {-11.20682 25.43786 -44.39537} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.20682 25.43786 -44.39537} {-12.61492 24.25365 -45.59796} radius 0.26000 resolution 10
graphics $m cylinder {-8.09100 28.76500 -37.49500} {-11.73118 25.70358 -40.60390} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.73118 25.70358 -40.60390} {-13.14681 24.51303 -41.81292} radius 0.26000 resolution 10
graphics $m cylinder {-10.75300 25.98000 -37.58200} {-14.40426 22.90927 -40.70037} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.40426 22.90927 -40.70037} {-15.82419 21.71509 -41.91306} radius 0.26000 resolution 10
graphics $m cylinder {-8.37900 23.65700 -39.51600} {-11.98117 20.62755 -42.59244} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.98117 20.62755 -42.59244} {-13.38201 19.44943 -43.78884} radius 0.26000 resolution 10
graphics $m cylinder {-5.42500 24.42200 -37.18000} {-8.96822 21.44213 -40.20609} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.96822 21.44213 -40.20609} {-10.34613 20.28329 -41.38291} radius 0.26000 resolution 10
graphics $m cylinder {-7.44900 24.06600 -33.91300} {-10.98402 21.09302 -36.93209} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.98402 21.09302 -36.93209} {-12.35875 19.93686 -38.10618} radius 0.26000 resolution 10
graphics $m cylinder {-9.33500 20.88700 -34.92300} {-12.87441 17.91033 -37.94584} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.87441 17.91033 -37.94584} {-14.25084 16.75274 -39.12139} radius 0.26000 resolution 10
graphics $m cylinder {-6.26600 19.45400 -36.80800} {-9.70934 16.55813 -39.74879} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.70934 16.55813 -39.74879} {-11.04841 15.43196 -40.89243} radius 0.26000 resolution 10
graphics $m cylinder {-8.43700 18.78400 -39.88800} {-11.87546 15.89223 -42.82463} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.87546 15.89223 -42.82463} {-13.21264 14.76765 -43.96665} radius 0.26000 resolution 10
graphics $m cylinder {-7.44800 19.48900 -43.50500} {-10.82745 16.64686 -46.39123} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.82745 16.64686 -46.39123} {-12.14168 15.54158 -47.51365} radius 0.26000 resolution 10
graphics $m cylinder {-8.56100 22.80900 -45.02400} {-11.96103 19.94955 -47.92781} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.96103 19.94955 -47.92781} {-13.28327 18.83754 -49.05706} radius 0.26000 resolution 10
graphics $m cylinder {-10.53400 20.81500 -47.66200} {-13.82626 18.04619 -50.47376} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.82626 18.04619 -50.47376} {-15.10658 16.96943 -51.56722} radius 0.26000 resolution 10
graphics $m cylinder {-12.73500 19.35700 -44.82800} {-16.15549 16.48034 -47.74928} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.15549 16.48034 -47.74928} {-17.48568 15.36164 -48.88533} radius 0.26000 resolution 10
graphics $m cylinder {-13.49500 22.88100 -43.41500} {-17.02383 19.91323 -46.42880} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.02383 19.91323 -46.42880} {-18.39615 18.75910 -47.60084} radius 0.26000 resolution 10
graphics $m cylinder {-16.61400 23.48000 -45.55600} {-20.10620 20.54303 -48.53852} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.10620 20.54303 -48.53852} {-21.46428 19.40088 -49.69839} radius 0.26000 resolution 10
graphics $m cylinder {-19.02300 26.37100 -44.74200} {-22.54760 23.40678 -47.75220} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.54760 23.40678 -47.75220} {-23.91828 22.25403 -48.92283} radius 0.26000 resolution 10
graphics $m cylinder {-21.83000 23.95300 -43.70400} {-25.28001 21.05152 -46.65049} radius 0.13000 resolution 8 filled yes
graphics $m cone {-25.28001 21.05152 -46.65049} {-26.62168 19.92316 -47.79635} radius 0.26000 resolution 10
graphics $m cylinder {-19.57000 21.62600 -41.65100} {-23.11423 18.64528 -44.67796} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.11423 18.64528 -44.67796} {-24.49254 17.48610 -45.85511} radius 0.26000 resolution 10
graphics $m cylinder {-20.60100 21.08600 -38.01000} {-24.16103 18.09199 -41.05045} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.16103 18.09199 -41.05045} {-25.54548 16.92766 -42.23284} radius 0.26000 resolution 10
graphics $m cylinder {-17.60100 21.22300 -35.65700} {-21.19672 18.19897 -38.72794} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.19672 18.19897 -38.72794} {-22.59506 17.02296 -39.92219} radius 0.26000 resolution 10
graphics $m cylinder {-18.87100 18.22300 -33.62800} {-22.39643 15.25809 -36.63890} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.39643 15.25809 -36.63890} {-23.76743 14.10506 -37.80981} radius 0.26000 resolution 10
graphics $m cylinder {-20.76400 16.15600 -36.25000} {-24.20107 13.26540 -39.18544} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.20107 13.26540 -39.18544} {-25.53770 12.14128 -40.32699} radius 0.26000 resolution 10
graphics $m cylinder {-18.58200 16.70300 -39.36700} {-22.07122 13.76854 -42.34698} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.07122 13.76854 -42.34698} {-23.42814 12.62736 -43.50586} radius 0.26000 resolution 10
graphics $m cylinder {-15.11800 17.78300 -38.06000} {-18.59377 14.85985 -41.02849} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.59377 14.85985 -41.02849} {-19.94546 13.72307 -42.18291} radius 0.26000 resolution 10
graphics $m cylinder {-15.02400 15.50900 -34.95600} {-18.37926 12.68720 -37.82157} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.37926 12.68720 -37.82157} {-19.68408 11.58984 -38.93596} radius 0.26000 resolution 10
graphics $m cylinder {-14.56300 18.38400 -32.46300} {-17.92597 15.55572 -35.33515} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.92597 15.55572 -35.33515} {-19.23379 14.45584 -36.45210} radius 0.26000 resolution 10
graphics $m cylinder {-15.47300 17.77900 -28.83100} {-18.83705 14.94981 -31.70408} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.83705 14.94981 -31.70408} {-20.14529 13.84957 -32.82138} radius 0.26000 resolution 10
graphics $m cylinder {-17.03800 20.46200 -26.57700} {-20.32586 17.69689 -29.38500} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.32586 17.69689 -29.38500} {-21.60447 16.62157 -30.47700} radius 0.26000 resolution 10
graphics $m cylinder {-13.52200 21.59100 -25.52000} {-16.86948 18.77575 -28.37892} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.86948 18.77575 -28.37892} {-18.17127 17.68093 -29.49072} radius 0.26000 resolution 10
graphics $m cylinder {-12.24700 21.89500 -29.12500} {-15.74039 18.95704 -32.10854} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.74039 18.95704 -32.10854} {-17.09893 17.81450 -33.26880} radius 0.26000 resolution 10
graphics $m cylinder {-15.32600 24.10100 -29.77200} {-18.82782 21.15595 -32.76274} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.82782 21.15595 -32.76274} {-20.18964 20.01065 -33.92580} radius 0.26000 resolution 10
graphics $m cylinder {-14.46600 26.34100 -26.75700} {-17.96794 23.39584 -29.74784} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.96794 23.39584 -29.74784} {-19.32981 22.25050 -30.91095} radius 0.26000 resolution 10
graphics $m cylinder {-10.75700 26.50600 -27.75000} {-14.29878 23.52734 -30.77487} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.29878 23.52734 -30.77487} {-15.67614 22.36897 -31.95120} radius 0.26000 resolution 10
graphics $m cylinder {-11.80800 27.37300 -31.33500} {-15.41747 24.33741 -34.41768} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.41747 24.33741 -34.41768} {-16.82116 23.15690 -35.61650} radius 0.26000 resolution 10
graphics $m cylinder {-14.05700 30.22100 -30.08200} {-17.65358 27.19625 -33.15367} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.65358 27.19625 -33.15367} {-19.05225 26.01996 -34.34820} radius 0.26000 resolution 10
graphics $m cylinder {-11.14900 31.44900 -27.88600} {-14.71523 28.44978 -30.93174} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.71523 28.44978 -30.93174} {-16.10209 27.28341 -32.11620} radius 0.26000 resolution 10
graphics $m cylinder {-8.74200 31.30000 -30.88800} {-12.36886 28.24978 -33.98553} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.36886 28.24978 -33.98553} {-13.77931 27.06359 -35.19012} radius 0.26000 resolution 10
graphics $m cylinder {-11.30500 33.27900 -32.96900} {-14.95362 30.21049 -36.08511} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.95362 30.21049 -36.08511} {-16.37252 29.01718 -37.29693} radius 0.26000 resolution 10
graphics $m cylinder {-11.50400 35.91900 -30.17000} {-15.09524 32.89874 -33.23710} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.09524 32.89874 -33.23710} {-16.49183 31.72420 -34.42987} radius 0.26000 resolution 10
graphics $m cylinder {-7.67400 36.19400 -30.11200} {-11.21586 33.21527 -33.13693} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.21586 33.21527 -33.13693} {-12.59325 32.05688 -34.31330} radius 0.26000 resolution 10
graphics $m cylinder {-7.18500 36.30100 -33.93900} {-10.76690 33.28860 -36.99813} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.76690 33.28860 -36.99813} {-12.15986 32.11711 -38.18779} radius 0.26000 resolution 10
graphics $m cylinder {-10.00100 38.85200 -34.47600} {-13.58419 35.83851 -37.53623} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.58419 35.83851 -37.53623} {-14.97765 34.66660 -38.72632} radius 0.26000 resolution 10
graphics $m cylinder {-9.45000 40.84200 -31.20900} {-12.87477 37.96174 -34.13393} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.87477 37.96174 -34.13393} {-14.20663 36.84164 -35.27141} radius 0.26000 resolution 10
graphics $m cylinder {-13.14100 40.42800 -30.20100} {-16.46094 37.63591 -33.03640} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.46094 37.63591 -33.03640} {-17.75203 36.55010 -34.13906} radius 0.26000 resolution 10
graphics $m cylinder {-15.06200 39.01400 -27.20600} {-18.41958 36.19025 -30.07355} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.41958 36.19025 -30.07355} {-19.72531 35.09212 -31.18871} radius 0.26000 resolution 10
graphics $m cylinder {-17.66800 36.34100 -28.05700} {-21.14506 33.41676 -31.02659} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.14506 33.41676 -31.02659} {-22.49726 32.27956 -32.18144} radius 0.26000 resolution 10
graphics $m cylinder {-20.37700 36.17300 -25.30200} {-23.80063 33.29370 -28.22596} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.80063 33.29370 -28.22596} {-25.13205 32.17397 -29.36306} radius 0.26000 resolution 10
graphics $m cylinder {-21.16600 32.60700 -24.05900} {-24.53814 29.77101 -26.93898} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.53814 29.77101 -26.93898} {-25.84952 28.66812 -28.05897} radius 0.26000 resolution 10
graphics $m cylinder {-24.79100 32.85100 -25.37800} {-28.16436 30.01398 -28.25903} radius 0.13000 resolution 8 filled yes
graphics $m cone {-28.16436 30.01398 -28.25903} {-29.47622 28.91070 -29.37943} radius 0.26000 resolution 10
graphics $m cylinder {-23.37700 33.55800 -28.88100} {-26.85773 30.63068 -31.85373} radius 0.13000 resolution 8 filled yes
graphics $m cone {-26.85773 30.63068 -31.85373} {-28.21135 29.49227 -33.00979} radius 0.26000 resolution 10
graphics $m cylinder {-20.46000 31.08000 -28.55900} {-23.95157 28.14356 -31.54099} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.95157 28.14356 -31.54099} {-25.30941 27.00161 -32.70065} radius 0.26000 resolution 10
graphics $m cylinder {-23.03300 28.26800 -27.89200} {-26.50632 25.34691 -30.85840} radius 0.13000 resolution 8 filled yes
graphics $m cone {-26.50632 25.34691 -30.85840} {-27.85705 24.21094 -32.01199} radius 0.26000 resolution 10
graphics $m cylinder {-24.60500 29.10800 -31.33300} {-28.11485 26.15619 -34.33060} radius 0.13000 resolution 8 filled yes
graphics $m cone {-28.11485 26.15619 -34.33060} {-29.47979 25.00826 -35.49633} radius 0.26000 resolution 10
graphics $m cylinder {-21.21400 28.86000 -33.14900} {-24.79345 25.84966 -36.20604} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.79345 25.84966 -36.20604} {-26.18546 24.67897 -37.39489} radius 0.26000 resolution 10
graphics $m cylinder {-21.67100 25.14100 -33.98700} {-25.23010 22.14777 -37.02666} radius 0.13000 resolution 8 filled yes
graphics $m cone {-25.23010 22.14777 -37.02666} {-26.61420 20.98374 -38.20875} radius 0.26000 resolution 10
graphics $m cylinder {-20.77300 25.34300 -37.72700} {-24.37593 22.31291 -40.80409} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.37593 22.31291 -40.80409} {-25.77707 21.13454 -42.00074} radius 0.26000 resolution 10
graphics $m cylinder {-18.03200 26.94500 -39.87200} {-21.68404 23.87361 -42.99104} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.68404 23.87361 -42.99104} {-23.10428 22.67918 -44.20399} radius 0.26000 resolution 10
graphics $m cylinder {-20.65000 29.30200 -41.39600} {-24.26540 26.26142 -44.48374} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.26540 26.26142 -44.48374} {-25.67139 25.07898 -45.68453} radius 0.26000 resolution 10
graphics $m cylinder {-21.91100 30.39400 -37.94000} {-25.54275 27.33967 -41.04171} radius 0.13000 resolution 8 filled yes
graphics $m cone {-25.54275 27.33967 -41.04171} {-26.95510 26.15187 -42.24793} radius 0.26000 resolution 10
graphics $m cylinder {-18.31500 31.32900 -36.96200} {-21.98554 28.24205 -40.09684} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.98554 28.24205 -40.09684} {-23.41298 27.04157 -41.31594} radius 0.26000 resolution 10
graphics $m cylinder {-17.80200 33.25700 -40.25400} {-21.46789 30.17396 -43.38487} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.46789 30.17396 -43.38487} {-22.89352 28.97500 -44.60243} radius 0.26000 resolution 10
graphics $m cylinder {-21.17300 35.06100 -39.87100} {-24.79340 32.01622 -42.96301} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.79340 32.01622 -42.96301} {-26.20134 30.83213 -44.16546} radius 0.26000 resolution 10
graphics $m cylinder {-20.42500 36.01700 -36.23300} {-24.06757 32.95357 -39.34394} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.06757 32.95357 -39.34394} {-25.48412 31.76224 -40.55376} radius 0.26000 resolution 10
graphics $m cylinder {-16.94300 37.42700 -37.03600} {-20.59339 34.35699 -40.15363} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.59339 34.35699 -40.15363} {-22.01299 33.16310 -41.36604} radius 0.26000 resolution 10
graphics $m cylinder {-18.27600 39.31400 -40.09900} {-21.82905 36.32586 -43.13349} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.82905 36.32586 -43.13349} {-23.21079 35.16380 -44.31357} radius 0.26000 resolution 10
graphics $m cylinder {-21.12000 40.78000 -37.95700} {-24.47365 37.95956 -40.82119} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.47365 37.95956 -40.82119} {-25.77784 36.86272 -41.93504} radius 0.26000 resolution 10
graphics $m cylinder {-18.86000 41.90000 -35.06100} {-21.88488 39.35606 -37.64441} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.88488 39.35606 -37.64441} {-23.06122 38.36675 -38.64906} radius 0.26000 resolution 10
graphics $m cylinder {-15.58100 42.93000 -36.75100} {-17.33032 41.45881 -38.24501} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.33032 41.45881 -38.24501} {-18.01061 40.88668 -38.82602} radius 0.26000 resolution 10
graphics $m cylinder {-15.86800 46.66100 -37.23500} {-16.90972 45.78490 -38.12469} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.90972 45.78490 -38.12469} {-17.31484 45.44420 -38.47068} radius 0.26000 resolution 10
graphics $m color gray
