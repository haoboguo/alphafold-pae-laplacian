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
graphics $m cylinder {29.48000 19.38500 53.64800} {30.60152 19.51004 55.11195} radius 0.13000 resolution 8 filled yes
graphics $m cone {30.60152 19.51004 55.11195} {31.03766 19.55867 55.68126} radius 0.26000 resolution 10
graphics $m cylinder {28.09100 16.32600 51.86800} {29.67200 16.50227 53.93172} radius 0.13000 resolution 8 filled yes
graphics $m cone {29.67200 16.50227 53.93172} {30.28684 16.57082 54.73428} radius 0.26000 resolution 10
graphics $m cylinder {30.86300 13.72100 51.60100} {33.32921 13.99596 54.82021} radius 0.13000 resolution 8 filled yes
graphics $m cone {33.32921 13.99596 54.82021} {34.28830 14.10289 56.07213} radius 0.26000 resolution 10
graphics $m cylinder {31.92000 12.43000 48.16100} {35.29032 12.80576 52.56036} radius 0.13000 resolution 8 filled yes
graphics $m cone {35.29032 12.80576 52.56036} {36.60100 12.95189 54.27123} radius 0.26000 resolution 10
graphics $m cylinder {30.17400 9.17700 49.22300} {33.56959 9.55558 53.65535} radius 0.13000 resolution 8 filled yes
graphics $m cone {33.56959 9.55558 53.65535} {34.89010 9.70281 55.37905} radius 0.26000 resolution 10
graphics $m cylinder {26.89900 11.05200 50.00000} {30.30891 11.43218 54.45104} radius 0.13000 resolution 8 filled yes
graphics $m cone {30.30891 11.43218 54.45104} {31.63498 11.58002 56.18200} radius 0.26000 resolution 10
graphics $m cylinder {27.05200 12.99400 46.67500} {30.53015 13.38178 51.21511} radius 0.13000 resolution 8 filled yes
graphics $m cone {30.53015 13.38178 51.21511} {31.88276 13.53259 52.98071} radius 0.26000 resolution 10
graphics $m cylinder {27.81800 9.82100 44.64300} {31.34134 10.21382 49.24211} radius 0.13000 resolution 8 filled yes
graphics $m cone {31.34134 10.21382 49.24211} {32.71153 10.36659 51.03065} radius 0.26000 resolution 10
graphics $m cylinder {25.00300 7.86100 46.38700} {28.49772 8.25063 50.94875} radius 0.13000 resolution 8 filled yes
graphics $m cone {28.49772 8.25063 50.94875} {29.85678 8.40216 52.72276} radius 0.26000 resolution 10
graphics $m cylinder {22.59500 10.76900 45.77200} {26.05947 11.15526 50.29427} radius 0.13000 resolution 8 filled yes
graphics $m cone {26.05947 11.15526 50.29427} {27.40677 11.30547 52.05293} radius 0.26000 resolution 10
graphics $m cylinder {23.41400 10.81800 42.01200} {26.89850 11.20649 46.56041} radius 0.13000 resolution 8 filled yes
graphics $m cone {26.89850 11.20649 46.56041} {28.25359 11.35757 48.32924} radius 0.26000 resolution 10
graphics $m cylinder {23.08500 6.98300 41.83800} {26.58111 7.37279 46.40157} radius 0.13000 resolution 8 filled yes
graphics $m cone {26.58111 7.37279 46.40157} {27.94071 7.52437 48.17629} radius 0.26000 resolution 10
graphics $m cylinder {19.64900 7.11200 43.54300} {23.09799 7.49653 48.04505} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.09799 7.49653 48.04505} {24.43926 7.64607 49.79585} radius 0.26000 resolution 10
graphics $m cylinder {18.43400 9.98200 41.29700} {21.82753 10.36035 45.72666} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.82753 10.36035 45.72666} {23.14724 10.50749 47.44931} radius 0.26000 resolution 10
graphics $m cylinder {19.74100 8.43200 38.01100} {23.12418 8.80920 42.42715} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.12418 8.80920 42.42715} {24.43986 8.95588 44.14455} radius 0.26000 resolution 10
graphics $m cylinder {18.53800 4.86900 38.72000} {21.92639 5.24678 43.14296} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.92639 5.24678 43.14296} {23.24410 5.39369 44.86300} radius 0.26000 resolution 10
graphics $m cylinder {15.30200 6.12200 40.45400} {18.59980 6.48968 44.75870} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.59980 6.48968 44.75870} {19.88227 6.63266 46.43275} radius 0.26000 resolution 10
graphics $m cylinder {16.02800 3.84500 43.45700} {19.32386 4.21246 47.75917} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.32386 4.21246 47.75917} {20.60558 4.35536 49.43223} radius 0.26000 resolution 10
graphics $m cylinder {15.63700 4.81100 47.12200} {18.87025 5.17148 51.34245} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.87025 5.17148 51.34245} {20.12763 5.31167 52.98373} radius 0.26000 resolution 10
graphics $m cylinder {18.75200 6.06700 48.94900} {22.00763 6.42998 53.19866} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.00763 6.42998 53.19866} {23.27371 6.57113 54.85131} radius 0.26000 resolution 10
graphics $m cylinder {18.37500 3.10700 51.38100} {21.52405 3.45809 55.49154} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.52405 3.45809 55.49154} {22.74869 3.59463 57.09008} radius 0.26000 resolution 10
graphics $m cylinder {18.93600 0.67600 48.42100} {22.21143 1.04118 52.69650} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.21143 1.04118 52.69650} {23.48520 1.18320 54.35919} radius 0.26000 resolution 10
graphics $m cylinder {22.17100 2.51300 47.34400} {25.54750 2.88945 51.75143} radius 0.13000 resolution 8 filled yes
graphics $m cone {25.54750 2.88945 51.75143} {26.86058 3.03585 53.46543} radius 0.26000 resolution 10
graphics $m cylinder {24.52800 0.43500 49.52800} {27.86770 0.80735 53.88739} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.86770 0.80735 53.88739} {29.16647 0.95215 55.58271} radius 0.26000 resolution 10
graphics $m cylinder {28.33800 0.58000 48.98500} {31.71185 0.95616 53.38898} radius 0.13000 resolution 8 filled yes
graphics $m cone {31.71185 0.95616 53.38898} {33.02391 1.10244 55.10164} radius 0.26000 resolution 10
graphics $m cylinder {28.46000 -3.05200 47.72300} {31.76307 -2.68373 52.03458} radius 0.13000 resolution 8 filled yes
graphics $m cone {31.76307 -2.68373 52.03458} {33.04760 -2.54052 53.71131} radius 0.26000 resolution 10
graphics $m cylinder {25.37100 -2.76300 45.46600} {28.76549 -2.38454 49.89692} radius 0.13000 resolution 8 filled yes
graphics $m cone {28.76549 -2.38454 49.89692} {30.08557 -2.23736 51.62005} radius 0.26000 resolution 10
graphics $m cylinder {25.90100 -3.66400 41.79100} {29.31059 -3.28386 46.24163} radius 0.13000 resolution 8 filled yes
graphics $m cone {29.31059 -3.28386 46.24163} {30.63654 -3.13603 47.97243} radius 0.26000 resolution 10
graphics $m cylinder {24.18400 -1.17800 39.45900} {27.62527 -0.79433 43.95098} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.62527 -0.79433 43.95098} {28.96354 -0.64512 45.69786} radius 0.26000 resolution 10
graphics $m cylinder {22.93000 -3.98400 37.16000} {26.30320 -3.60792 41.56313} radius 0.13000 resolution 8 filled yes
graphics $m cone {26.30320 -3.60792 41.56313} {27.61500 -3.46166 43.27545} radius 0.26000 resolution 10
graphics $m cylinder {22.45200 -6.92300 39.58200} {25.74428 -6.55594 43.87951} radius 0.13000 resolution 8 filled yes
graphics $m cone {25.74428 -6.55594 43.87951} {27.02462 -6.41319 45.55076} radius 0.26000 resolution 10
graphics $m cylinder {21.19200 -5.12200 42.72900} {24.53224 -4.74959 47.08911} radius 0.13000 resolution 8 filled yes
graphics $m cone {24.53224 -4.74959 47.08911} {25.83123 -4.60476 48.78471} radius 0.26000 resolution 10
graphics $m cylinder {19.80500 -1.73000 41.53700} {23.13383 -1.35886 45.88221} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.13383 -1.35886 45.88221} {24.42838 -1.21453 47.57201} radius 0.26000 resolution 10
graphics $m cylinder {18.26900 -2.95600 38.23400} {21.47824 -2.59820 42.42311} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.47824 -2.59820 42.42311} {22.72628 -2.45905 44.05221} radius 0.26000 resolution 10
graphics $m cylinder {20.29600 -0.56700 36.02400} {23.50907 -0.20877 40.21811} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.50907 -0.20877 40.21811} {24.75860 -0.06946 41.84915} radius 0.26000 resolution 10
graphics $m cylinder {20.71500 -1.43100 32.36100} {23.93055 -1.07249 36.55834} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.93055 -1.07249 36.55834} {25.18104 -0.93307 38.19064} radius 0.26000 resolution 10
graphics $m cylinder {23.92000 -0.70200 30.37400} {27.05811 -0.35213 34.47026} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.05811 -0.35213 34.47026} {28.27849 -0.21606 36.06325} radius 0.26000 resolution 10
graphics $m cylinder {22.51100 2.74600 29.42900} {25.71196 3.10288 33.60730} radius 0.13000 resolution 8 filled yes
graphics $m cone {25.71196 3.10288 33.60730} {26.95678 3.24167 35.23219} radius 0.26000 resolution 10
graphics $m cylinder {21.64100 3.68500 33.04900} {24.98145 4.05743 37.40937} radius 0.13000 resolution 8 filled yes
graphics $m cone {24.98145 4.05743 37.40937} {26.28051 4.20227 39.10507} radius 0.26000 resolution 10
graphics $m cylinder {25.27900 2.79600 33.89500} {28.62565 3.16912 38.26346} radius 0.13000 resolution 8 filled yes
graphics $m cone {28.62565 3.16912 38.26346} {29.92712 3.31423 39.96231} radius 0.26000 resolution 10
graphics $m cylinder {26.59200 5.10300 31.10300} {29.93762 5.47601 35.47012} radius 0.13000 resolution 8 filled yes
graphics $m cone {29.93762 5.47601 35.47012} {31.23869 5.62107 37.16845} radius 0.26000 resolution 10
graphics $m cylinder {24.18600 7.92700 32.11800} {27.57467 8.30481 36.54132} radius 0.13000 resolution 8 filled yes
graphics $m cone {27.57467 8.30481 36.54132} {28.89249 8.45173 38.26150} radius 0.26000 resolution 10
graphics $m cylinder {25.28000 7.49100 35.76200} {28.73407 7.87610 40.27069} radius 0.13000 resolution 8 filled yes
graphics $m cone {28.73407 7.87610 40.27069} {30.07733 8.02586 42.02407} radius 0.26000 resolution 10
graphics $m cylinder {28.97900 7.76500 34.77500} {32.41920 8.14855 39.26558} radius 0.13000 resolution 8 filled yes
graphics $m cone {32.41920 8.14855 39.26558} {33.75705 8.29771 41.01191} radius 0.26000 resolution 10
graphics $m cylinder {28.11400 10.89100 32.71000} {31.52664 11.27148 37.16460} radius 0.13000 resolution 8 filled yes
graphics $m cone {31.52664 11.27148 37.16460} {32.85377 11.41945 38.89695} radius 0.26000 resolution 10
graphics $m cylinder {26.20300 12.40700 35.68900} {29.67346 12.79393 40.21908} radius 0.13000 resolution 8 filled yes
graphics $m cone {29.67346 12.79393 40.21908} {31.02309 12.94440 41.98078} radius 0.26000 resolution 10
graphics $m cylinder {29.23300 11.65800 37.93600} {32.72344 12.04715 42.49216} radius 0.13000 resolution 8 filled yes
graphics $m cone {32.72344 12.04715 42.49216} {34.08083 12.19849 44.26400} radius 0.26000 resolution 10
graphics $m cylinder {31.52800 13.42800 35.40200} {34.96422 13.81111 39.88739} radius 0.13000 resolution 8 filled yes
graphics $m cone {34.96422 13.81111 39.88739} {36.30053 13.96010 41.63171} radius 0.26000 resolution 10
graphics $m cylinder {29.20600 16.48300 35.36700} {32.59687 16.86105 39.79319} radius 0.13000 resolution 8 filled yes
graphics $m cone {32.59687 16.86105 39.79319} {33.91554 17.00807 41.51448} radius 0.26000 resolution 10
graphics $m cylinder {28.69400 16.68100 39.18000} {32.12107 17.06309 43.65345} radius 0.13000 resolution 8 filled yes
graphics $m cone {32.12107 17.06309 43.65345} {33.45382 17.21168 45.39312} radius 0.26000 resolution 10
graphics $m cylinder {32.42100 16.21400 39.96100} {35.84976 16.59628 44.43664} radius 0.13000 resolution 8 filled yes
graphics $m cone {35.84976 16.59628 44.43664} {37.18316 16.74494 46.17717} radius 0.26000 resolution 10
graphics $m cylinder {33.77700 18.14500 36.89800} {37.05303 18.51025 41.17428} radius 0.13000 resolution 8 filled yes
graphics $m cone {37.05303 18.51025 41.17428} {38.32704 18.65229 42.83728} radius 0.26000 resolution 10
graphics $m cylinder {35.97800 15.17000 35.83900} {39.15577 15.52430 39.98703} radius 0.13000 resolution 8 filled yes
graphics $m cone {39.15577 15.52430 39.98703} {40.39158 15.66208 41.60015} radius 0.26000 resolution 10
graphics $m cylinder {36.40000 12.98900 32.72300} {39.61508 13.34745 36.91972} radius 0.13000 resolution 8 filled yes
graphics $m cone {39.61508 13.34745 36.91972} {40.86538 13.48685 38.55178} radius 0.26000 resolution 10
graphics $m cylinder {36.06300 9.22200 33.31000} {39.38910 9.59283 37.65165} radius 0.13000 resolution 8 filled yes
graphics $m cone {39.38910 9.59283 37.65165} {40.68259 9.73705 39.34007} radius 0.26000 resolution 10
graphics $m cylinder {37.91200 7.26000 30.54000} {41.18630 7.62506 34.81403} radius 0.13000 resolution 8 filled yes
graphics $m cone {41.18630 7.62506 34.81403} {42.45963 7.76702 36.47615} radius 0.26000 resolution 10
graphics $m cylinder {35.85700 4.40400 28.95800} {39.08699 4.76412 33.17419} radius 0.13000 resolution 8 filled yes
graphics $m cone {39.08699 4.76412 33.17419} {40.34310 4.90416 34.81382} radius 0.26000 resolution 10
graphics $m cylinder {38.34900 1.76300 30.29000} {41.58144 2.12339 34.50939} radius 0.13000 resolution 8 filled yes
graphics $m cone {41.58144 2.12339 34.50939} {42.83850 2.26354 36.15026} radius 0.26000 resolution 10
graphics $m cylinder {37.69100 3.05700 33.84900} {41.02410 3.42861 38.19978} radius 0.13000 resolution 8 filled yes
graphics $m cone {41.02410 3.42861 38.19978} {42.32030 3.57313 39.89174} radius 0.26000 resolution 10
graphics $m cylinder {33.93200 3.64700 33.30300} {37.27423 4.01963 37.66570} radius 0.13000 resolution 8 filled yes
graphics $m cone {37.27423 4.01963 37.66570} {38.57398 4.16454 39.36230} radius 0.26000 resolution 10
graphics $m cylinder {33.57200 -0.09000 32.35800} {36.89718 0.28073 36.69845} radius 0.13000 resolution 8 filled yes
graphics $m cone {36.89718 0.28073 36.69845} {38.19031 0.42490 38.38640} radius 0.26000 resolution 10
graphics $m cylinder {34.99100 -0.94400 35.86400} {38.35064 -0.56943 40.24943} radius 0.13000 resolution 8 filled yes
graphics $m cone {38.35064 -0.56943 40.24943} {39.65717 -0.42376 41.95487} radius 0.26000 resolution 10
graphics $m cylinder {32.44300 1.31700 37.66200} {35.86887 1.69896 42.13387} radius 0.13000 resolution 8 filled yes
graphics $m cone {35.86887 1.69896 42.13387} {37.20115 1.84749 43.87294} radius 0.26000 resolution 10
graphics $m cylinder {29.91500 -1.53300 38.15400} {33.32031 -1.15334 42.59903} radius 0.13000 resolution 8 filled yes
graphics $m cone {33.32031 -1.15334 42.59903} {34.64459 -1.00569 44.32766} radius 0.26000 resolution 10
graphics $m cylinder {29.20800 -0.96200 41.90100} {32.65479 -0.57771 46.40019} radius 0.13000 resolution 8 filled yes
graphics $m cone {32.65479 -0.57771 46.40019} {33.99521 -0.42827 48.14987} radius 0.26000 resolution 10
graphics $m cylinder {28.44200 2.01300 44.19400} {31.93777 2.40275 48.75712} radius 0.13000 resolution 8 filled yes
graphics $m cone {31.93777 2.40275 48.75712} {33.29724 2.55432 50.53167} radius 0.26000 resolution 10
graphics $m cylinder {31.83100 1.50500 45.92500} {35.29127 1.89079 50.44178} radius 0.13000 resolution 8 filled yes
graphics $m cone {35.29127 1.89079 50.44178} {36.63693 2.04082 52.19830} radius 0.26000 resolution 10
graphics $m cylinder {33.72000 1.49600 42.58100} {37.19767 1.88373 47.12049} radius 0.13000 resolution 8 filled yes
graphics $m cone {37.19767 1.88373 47.12049} {38.55009 2.03452 48.88585} radius 0.26000 resolution 10
graphics $m cylinder {32.10600 4.87200 41.70800} {35.61869 5.26364 46.29321} radius 0.13000 resolution 8 filled yes
graphics $m cone {35.61869 5.26364 46.29321} {36.98474 5.41594 48.07635} radius 0.26000 resolution 10
graphics $m cylinder {32.97700 6.31500 45.16700} {36.48451 6.70606 49.74545} radius 0.13000 resolution 8 filled yes
graphics $m cone {36.48451 6.70606 49.74545} {37.84855 6.85814 51.52595} radius 0.26000 resolution 10
graphics $m cylinder {36.57900 4.99500 44.95100} {40.04112 5.38100 49.47020} radius 0.13000 resolution 8 filled yes
graphics $m cone {40.04112 5.38100 49.47020} {41.38751 5.53111 51.22767} radius 0.26000 resolution 10
graphics $m cylinder {37.05500 6.42400 41.42600} {40.53805 6.81233 45.97251} radius 0.13000 resolution 8 filled yes
graphics $m cone {40.53805 6.81233 45.97251} {41.89257 6.96335 47.74060} radius 0.26000 resolution 10
graphics $m cylinder {35.75800 9.91300 42.37100} {39.24732 10.30203 46.92570} radius 0.13000 resolution 8 filled yes
graphics $m cone {39.24732 10.30203 46.92570} {40.60428 10.45332 48.69698} radius 0.26000 resolution 10
graphics $m cylinder {37.83200 9.95500 45.59700} {41.23041 10.33389 50.03303} radius 0.13000 resolution 8 filled yes
graphics $m cone {41.23041 10.33389 50.03303} {42.55201 10.48124 51.75815} radius 0.26000 resolution 10
graphics $m cylinder {40.95900 8.92400 43.59500} {44.17522 9.28258 47.79321} radius 0.13000 resolution 8 filled yes
graphics $m cone {44.17522 9.28258 47.79321} {45.42597 9.42203 49.42585} radius 0.26000 resolution 10
graphics $m cylinder {40.50400 11.56400 40.84100} {43.41824 11.88891 44.64503} radius 0.13000 resolution 8 filled yes
graphics $m cone {43.41824 11.88891 44.64503} {44.55156 12.01527 46.12438} radius 0.26000 resolution 10
graphics $m cylinder {38.98600 14.58900 42.64500} {40.67974 14.77784 44.85588} radius 0.13000 resolution 8 filled yes
graphics $m cone {40.67974 14.77784 44.85588} {41.33842 14.85127 45.71567} radius 0.26000 resolution 10
graphics $m cylinder {41.89400 16.83100 43.53500} {42.91745 16.94511 44.87093} radius 0.13000 resolution 8 filled yes
graphics $m cone {42.91745 16.94511 44.87093} {43.31546 16.98948 45.39046} radius 0.26000 resolution 10
graphics $m cylinder {19.32600 25.50700 56.29600} {18.45122 25.40947 55.15413} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.45122 25.40947 55.15413} {18.11103 25.37154 54.71007} radius 0.26000 resolution 10
graphics $m cylinder {18.19100 26.47600 52.79400} {16.95610 26.33832 51.18206} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.95610 26.33832 51.18206} {16.47587 26.28478 50.55519} radius 0.26000 resolution 10
graphics $m cylinder {15.24700 28.87400 53.09600} {13.26661 28.65320 50.51095} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.26661 28.65320 50.51095} {12.49646 28.56734 49.50565} radius 0.26000 resolution 10
graphics $m cylinder {11.89400 27.95300 51.50000} {9.16874 27.64916 47.94265} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.16874 27.64916 47.94265} {8.10892 27.53099 46.55924} radius 0.26000 resolution 10
graphics $m cylinder {12.72700 30.72300 48.96800} {9.98346 30.41712 45.38678} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.98346 30.41712 45.38678} {8.91653 30.29816 43.99409} radius 0.26000 resolution 10
graphics $m cylinder {16.11900 29.09500 48.13100} {13.36168 28.78758 44.53180} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.36168 28.78758 44.53180} {12.28939 28.66803 43.13211} radius 0.26000 resolution 10
graphics $m cylinder {14.52600 25.60100 47.78700} {11.71370 25.28745 44.11603} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.71370 25.28745 44.11603} {10.62003 25.16552 42.68844} radius 0.26000 resolution 10
graphics $m cylinder {11.65700 26.91500 45.58900} {8.80870 26.59744 41.87105} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.80870 26.59744 41.87105} {7.70103 26.47394 40.42518} radius 0.26000 resolution 10
graphics $m cylinder {14.09300 28.89500 43.36400} {11.26637 28.57985 39.67432} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.26637 28.57985 39.67432} {10.16712 28.45730 38.23944} radius 0.26000 resolution 10
graphics $m cylinder {16.33400 25.80600 43.05600} {13.53188 25.49359 39.39832} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.53188 25.49359 39.39832} {12.44216 25.37209 37.97588} radius 0.26000 resolution 10
graphics $m cylinder {13.38400 23.61500 41.90400} {10.56494 23.30070 38.22420} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.56494 23.30070 38.22420} {9.46864 23.17847 36.79317} radius 0.26000 resolution 10
graphics $m cylinder {12.24200 26.35200 39.44500} {9.41566 26.03689 35.75570} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.41566 26.03689 35.75570} {8.31652 25.91434 34.32097} radius 0.26000 resolution 10
graphics $m cylinder {15.77100 26.59800 37.94300} {12.98471 26.28735 34.30598} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.98471 26.28735 34.30598} {11.90115 26.16654 32.89158} radius 0.26000 resolution 10
graphics $m cylinder {16.13200 22.78400 37.67400} {13.38840 22.47811 34.09271} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.38840 22.47811 34.09271} {12.32145 22.35916 32.69999} radius 0.26000 resolution 10
graphics $m cylinder {12.61400 22.19100 36.18500} {9.88180 21.88638 32.61859} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.88180 21.88638 32.61859} {8.81928 21.76792 31.23165} radius 0.26000 resolution 10
graphics $m cylinder {12.71900 25.08500 33.67300} {9.98200 24.77985 30.10032} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.98200 24.77985 30.10032} {8.91761 24.66118 28.71094} radius 0.26000 resolution 10
graphics $m cylinder {16.49500 24.56500 32.94900} {13.83613 24.26856 29.47831} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.83613 24.26856 29.47831} {12.80213 24.15328 28.12860} radius 0.26000 resolution 10
graphics $m cylinder {17.15600 28.27600 33.56100} {14.49846 27.97971 30.09205} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.49846 27.97971 30.09205} {13.46497 27.86448 28.74301} radius 0.26000 resolution 10
graphics $m cylinder {20.08800 29.70900 35.53300} {17.48320 29.41859 32.13289} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.48320 29.41859 32.13289} {16.47023 29.30565 30.81063} radius 0.26000 resolution 10
graphics $m cylinder {19.50500 30.52700 39.21900} {16.87878 30.23420 35.79093} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.87878 30.23420 35.79093} {15.85747 30.12033 34.45779} radius 0.26000 resolution 10
graphics $m cylinder {20.35300 34.19500 38.42100} {17.81483 33.91201 35.10787} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.81483 33.91201 35.10787} {16.82777 33.80197 33.81942} radius 0.26000 resolution 10
graphics $m cylinder {17.26700 34.33200 36.08500} {14.62584 34.03753 32.63742} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.62584 34.03753 32.63742} {13.59872 33.92302 31.29670} radius 0.26000 resolution 10
graphics $m cylinder {14.93300 32.95000 38.85200} {12.20927 32.64633 35.29664} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.20927 32.64633 35.29664} {11.15003 32.52823 33.91400} radius 0.26000 resolution 10
graphics $m cylinder {14.00100 36.36400 40.31400} {11.30284 36.06318 36.79202} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.30284 36.06318 36.79202} {10.25355 35.94619 35.42236} radius 0.26000 resolution 10
graphics $m cylinder {11.05200 36.71100 42.76600} {8.32852 36.40735 39.21097} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.32852 36.40735 39.21097} {7.26939 36.28927 37.82846} radius 0.26000 resolution 10
graphics $m cylinder {8.97000 38.71000 40.23100} {6.30525 38.41290 36.75263} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.30525 38.41290 36.75263} {5.26896 38.29736 35.39993} radius 0.26000 resolution 10
graphics $m cylinder {9.77200 36.46100 37.22700} {7.03207 36.15552 33.65049} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.03207 36.15552 33.65049} {5.96654 36.03672 32.25963} radius 0.26000 resolution 10
graphics $m cylinder {6.75900 34.99600 35.39400} {4.00713 34.68919 31.80191} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.00713 34.68919 31.80191} {2.93695 34.56987 30.40498} radius 0.26000 resolution 10
graphics $m cylinder {7.27700 31.30900 34.53400} {4.49922 30.99930 30.90809} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.49922 30.99930 30.90809} {3.41897 30.87886 29.49801} radius 0.26000 resolution 10
graphics $m cylinder {5.75400 31.76300 31.03800} {3.03130 31.45944 27.48399} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.03130 31.45944 27.48399} {1.97247 31.34139 26.10187} radius 0.26000 resolution 10
graphics $m cylinder {6.67600 35.39300 30.17500} {4.02269 35.09718 26.71157} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.02269 35.09718 26.71157} {2.99085 34.98214 25.36468} radius 0.26000 resolution 10
graphics $m cylinder {10.15800 35.70200 31.77100} {7.46510 35.40176 28.25589} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.46510 35.40176 28.25589} {6.41786 35.28500 26.88890} radius 0.26000 resolution 10
graphics $m cylinder {11.46800 32.09700 32.16300} {8.78476 31.79784 28.66049} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.78476 31.79784 28.66049} {7.74127 31.68150 27.29841} radius 0.26000 resolution 10
graphics $m cylinder {10.01400 30.67800 28.89600} {7.42693 30.38956 25.51903} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.42693 30.38956 25.51903} {6.42084 30.27739 24.20576} radius 0.26000 resolution 10
graphics $m cylinder {7.98700 27.91200 30.61000} {5.39532 27.62305 27.22701} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.39532 27.62305 27.22701} {4.38744 27.51068 25.91141} radius 0.26000 resolution 10
graphics $m cylinder {5.07300 26.38000 28.72600} {2.47564 26.09042 25.33560} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.47564 26.09042 25.33560} {1.46556 25.97780 24.01712} radius 0.26000 resolution 10
graphics $m cylinder {1.82100 25.22800 30.41500} {-0.72346 24.94431 27.09365} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.72346 24.94431 27.09365} {-1.71297 24.83399 25.80202} radius 0.26000 resolution 10
graphics $m cylinder {3.34200 21.73600 30.94800} {0.74303 21.44624 27.55550} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.74303 21.44624 27.55550} {-0.26768 21.33355 26.23619} radius 0.26000 resolution 10
graphics $m cylinder {6.56100 23.09900 32.53200} {3.85916 22.79777 29.00523} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.85916 22.79777 29.00523} {2.80845 22.68062 27.63370} radius 0.26000 resolution 10
graphics $m cylinder {4.27500 25.05500 34.92200} {1.57093 24.75352 31.39231} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.57093 24.75352 31.39231} {0.51935 24.63628 30.01965} radius 0.26000 resolution 10
graphics $m cylinder {2.33300 21.85900 35.84000} {-0.37598 21.55697 32.30390} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.37598 21.55697 32.30390} {-1.42947 21.43951 30.92875} radius 0.26000 resolution 10
graphics $m cylinder {5.57700 19.82700 36.23800} {2.83605 19.52141 32.66017} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.83605 19.52141 32.66017} {1.77013 19.40257 31.26880} radius 0.26000 resolution 10
graphics $m cylinder {7.00100 22.64500 38.42400} {4.21068 22.33390 34.78172} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.21068 22.33390 34.78172} {3.12555 22.21292 33.36528} radius 0.26000 resolution 10
graphics $m cylinder {3.88100 22.61600 40.66600} {1.09888 22.30582 37.03443} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.09888 22.30582 37.03443} {0.01695 22.18519 35.62216} radius 0.26000 resolution 10
graphics $m cylinder {4.17600 18.78800 40.89100} {1.41456 18.48012 37.28642} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.41456 18.48012 37.28642} {0.34067 18.36039 35.88465} radius 0.26000 resolution 10
graphics $m cylinder {7.90600 19.07600 41.79800} {5.10009 18.76316 38.13537} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.10009 18.76316 38.13537} {4.00890 18.64151 36.71102} radius 0.26000 resolution 10
graphics $m cylinder {6.99600 21.67200 44.49300} {4.17413 21.35739 40.80955} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.17413 21.35739 40.80955} {3.07674 21.23504 39.37709} radius 0.26000 resolution 10
graphics $m cylinder {4.35300 19.24700 45.90200} {1.57559 18.93734 42.27657} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.57559 18.93734 42.27657} {0.49548 18.81692 40.86668} radius 0.26000 resolution 10
graphics $m cylinder {6.95100 16.42500 46.02500} {4.21005 16.11941 42.44717} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.21005 16.11941 42.44717} {3.14412 16.00056 41.05579} radius 0.26000 resolution 10
graphics $m cylinder {9.81300 18.52500 47.53100} {7.04170 18.21602 43.91355} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.04170 18.21602 43.91355} {5.96397 18.09586 42.50676} radius 0.26000 resolution 10
graphics $m cylinder {7.56000 20.14800 50.18700} {4.78885 19.83904 46.56975} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.78885 19.83904 46.56975} {3.71118 19.71889 45.16304} radius 0.26000 resolution 10
graphics $m cylinder {5.28900 17.07400 50.78900} {2.63842 16.77848 47.32913} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.63842 16.77848 47.32913} {1.60764 16.66356 45.98363} radius 0.26000 resolution 10
graphics $m cylinder {2.11000 19.13900 50.14400} {-0.45465 18.85306 46.79630} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.45465 18.85306 46.79630} {-1.45201 18.74186 45.49441} radius 0.26000 resolution 10
graphics $m cylinder {-0.88800 18.96000 47.77300} {-3.48635 18.67030 44.38130} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.48635 18.67030 44.38130} {-4.49682 18.55765 43.06231} radius 0.26000 resolution 10
graphics $m cylinder {-1.51100 22.11200 45.69500} {-4.19261 21.81302 42.19463} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.19261 21.81302 42.19463} {-5.23546 21.69675 40.83337} radius 0.26000 resolution 10
graphics $m cylinder {-5.21100 22.28100 44.58000} {-7.85347 21.98639 41.13071} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.85347 21.98639 41.13071} {-8.88110 21.87181 39.78932} radius 0.26000 resolution 10
graphics $m cylinder {-5.72400 23.05100 40.84000} {-8.33023 22.76043 37.43803} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.33023 22.76043 37.43803} {-9.34376 22.64743 36.11504} radius 0.26000 resolution 10
graphics $m cylinder {-7.47500 26.39600 41.68300} {-10.08075 26.10548 38.28165} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.08075 26.10548 38.28165} {-11.09409 25.99250 36.95890} radius 0.26000 resolution 10
graphics $m cylinder {-4.32400 27.46500 43.60700} {-7.01412 27.16507 40.09552} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.01412 27.16507 40.09552} {-8.06027 27.04844 38.72995} radius 0.26000 resolution 10
graphics $m cylinder {-1.86000 25.90500 41.10000} {-4.55884 25.60410 37.57713} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.55884 25.60410 37.57713} {-5.60839 25.48709 36.20713} radius 0.26000 resolution 10
graphics $m cylinder {-3.43500 28.10000 38.32900} {-6.12076 27.80056 34.82321} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.12076 27.80056 34.82321} {-7.16522 27.68411 33.45985} radius 0.26000 resolution 10
graphics $m cylinder {-2.46600 31.19600 40.45200} {-5.17787 30.89365 36.91212} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.17787 30.89365 36.91212} {-6.23249 30.77607 35.53550} radius 0.26000 resolution 10
graphics $m cylinder {1.19500 30.04500 40.79200} {-1.57342 29.73634 37.17831} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.57342 29.73634 37.17831} {-2.65002 29.61631 35.77299} radius 0.26000 resolution 10
graphics $m cylinder {2.34200 31.98300 37.68300} {-0.41014 31.67616 34.09056} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.41014 31.67616 34.09056} {-1.48042 31.55683 32.69350} radius 0.26000 resolution 10
graphics $m cylinder {5.41100 33.70800 39.25000} {2.62440 33.39732 35.61258} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.62440 33.39732 35.61258} {1.54073 33.27650 34.19803} radius 0.26000 resolution 10
graphics $m cylinder {8.38300 32.70300 41.44800} {5.55771 32.38800 37.76008} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.55771 32.38800 37.76008} {4.45899 32.26550 36.32589} radius 0.26000 resolution 10
graphics $m cylinder {6.96900 34.86400 44.28600} {4.17143 34.55209 40.63426} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.17143 34.55209 40.63426} {3.08348 34.43080 39.21413} radius 0.26000 resolution 10
graphics $m cylinder {3.50900 33.21700 44.03900} {0.69716 32.90350 40.36864} radius 0.13000 resolution 8 filled yes
graphics $m cone {0.69716 32.90350 40.36864} {-0.39633 32.78159 38.94128} radius 0.26000 resolution 10
graphics $m cylinder {5.17100 29.77000 44.42200} {2.33183 29.45346 40.71596} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.33183 29.45346 40.71596} {1.22771 29.33036 39.27472} radius 0.26000 resolution 10
graphics $m cylinder {7.24700 30.98400 47.43000} {4.40953 30.66765 43.72618} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.40953 30.66765 43.72618} {3.30607 30.54462 42.28581} radius 0.26000 resolution 10
graphics $m cylinder {4.17400 32.60800 49.06400} {1.37389 32.29581 45.40894} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.37389 32.29581 45.40894} {0.28496 32.17441 43.98753} radius 0.26000 resolution 10
graphics $m cylinder {2.04600 29.45200 48.56200} {-0.77136 29.13789 44.88443} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.77136 29.13789 44.88443} {-1.86700 29.01573 43.45426} radius 0.26000 resolution 10
graphics $m cylinder {4.68800 27.10400 50.06200} {1.86488 26.78925 46.37691} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.86488 26.78925 46.37691} {0.76700 26.66684 44.94382} radius 0.26000 resolution 10
graphics $m cylinder {5.31700 29.48700 53.00300} {2.57105 29.18085 49.41864} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.57105 29.18085 49.41864} {1.50319 29.06179 48.02473} radius 0.26000 resolution 10
graphics $m cylinder {1.52100 29.69400 53.64400} {-1.07003 29.40512 50.26186} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.07003 29.40512 50.26186} {-2.07765 29.29278 48.94658} radius 0.26000 resolution 10
graphics $m cylinder {0.91500 25.89900 53.50800} {-1.42294 25.63834 50.45623} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.42294 25.63834 50.45623} {-2.33214 25.53697 49.26943} radius 0.26000 resolution 10
graphics $m cylinder {4.09100 24.34800 55.00200} {2.75203 24.19872 53.25421} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.75203 24.19872 53.25421} {2.23133 24.14066 52.57452} radius 0.26000 resolution 10
graphics $m cylinder {3.20700 23.63800 58.60700} {2.41816 23.55005 57.57731} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.41816 23.55005 57.57731} {2.11139 23.51585 57.17687} radius 0.26000 resolution 10
graphics $m cylinder {-10.85300 37.17300 -46.32100} {-11.61653 37.08787 -47.31766} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.61653 37.08787 -47.31766} {-11.91346 37.05477 -47.70524} radius 0.26000 resolution 10
graphics $m cylinder {-12.51800 36.77100 -42.90100} {-13.57046 36.65366 -44.27480} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.57046 36.65366 -44.27480} {-13.97975 36.60803 -44.80906} radius 0.26000 resolution 10
graphics $m cylinder {-13.80400 33.43000 -44.29900} {-14.86525 33.31168 -45.68428} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.86525 33.31168 -45.68428} {-15.27796 33.26567 -46.22300} radius 0.26000 resolution 10
graphics $m cylinder {-10.23000 32.29400 -45.19200} {-11.29589 32.17516 -46.58334} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.29589 32.17516 -46.58334} {-11.71041 32.12895 -47.12442} radius 0.26000 resolution 10
graphics $m cylinder {-8.86800 33.37100 -41.75000} {-9.95579 33.24972 -43.16991} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.95579 33.24972 -43.16991} {-10.37881 33.20256 -43.72210} radius 0.26000 resolution 10
graphics $m cylinder {-11.75400 31.65400 -39.86600} {-12.85567 31.53117 -41.30404} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.85567 31.53117 -41.30404} {-13.28410 31.48341 -41.86328} radius 0.26000 resolution 10
graphics $m cylinder {-11.36700 28.43100 -41.92600} {-12.45935 28.30921 -43.35187} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.45935 28.30921 -43.35187} {-12.88415 28.26185 -43.90637} radius 0.26000 resolution 10
graphics $m cylinder {-7.58600 28.48300 -41.30300} {-8.66924 28.36223 -42.71698} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.66924 28.36223 -42.71698} {-9.09050 28.31526 -43.26686} radius 0.26000 resolution 10
graphics $m cylinder {-8.09100 28.76500 -37.49500} {-9.18014 28.64357 -38.91668} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.18014 28.64357 -38.91668} {-9.60370 28.59635 -39.46956} radius 0.26000 resolution 10
graphics $m cylinder {-10.75300 25.98000 -37.58200} {-11.84553 25.85819 -39.00811} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.84553 25.85819 -39.00811} {-12.27040 25.81082 -39.56271} radius 0.26000 resolution 10
graphics $m cylinder {-8.37900 23.65700 -39.51600} {-9.45649 23.53687 -40.92248} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.45649 23.53687 -40.92248} {-9.87552 23.49015 -41.46944} radius 0.26000 resolution 10
graphics $m cylinder {-5.42500 24.42200 -37.18000} {-6.48445 24.30388 -38.56293} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.48445 24.30388 -38.56293} {-6.89646 24.25794 -39.10074} radius 0.26000 resolution 10
graphics $m cylinder {-7.44900 24.06600 -33.91300} {-8.50591 23.94816 -35.29261} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.50591 23.94816 -35.29261} {-8.91693 23.90234 -35.82913} radius 0.26000 resolution 10
graphics $m cylinder {-9.33500 20.88700 -34.92300} {-10.39325 20.76901 -36.30436} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.39325 20.76901 -36.30436} {-10.80479 20.72313 -36.84156} radius 0.26000 resolution 10
graphics $m cylinder {-6.26600 19.45400 -36.80800} {-7.29487 19.33929 -38.15100} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.29487 19.33929 -38.15100} {-7.69498 19.29468 -38.67328} radius 0.26000 resolution 10
graphics $m cylinder {-8.43700 18.78400 -39.88800} {-9.46437 18.66946 -41.22906} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.46437 18.66946 -41.22906} {-9.86391 18.62491 -41.75058} radius 0.26000 resolution 10
graphics $m cylinder {-7.44800 19.48900 -43.50500} {-8.45734 19.37647 -44.82252} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.45734 19.37647 -44.82252} {-8.84986 19.33270 -45.33488} radius 0.26000 resolution 10
graphics $m cylinder {-8.56100 22.80900 -45.02400} {-9.57664 22.69576 -46.34974} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.57664 22.69576 -46.34974} {-9.97161 22.65173 -46.86531} radius 0.26000 resolution 10
graphics $m cylinder {-10.53400 20.81500 -47.66200} {-11.51664 20.70544 -48.94466} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.51664 20.70544 -48.94466} {-11.89877 20.66284 -49.44347} radius 0.26000 resolution 10
graphics $m cylinder {-12.73500 19.35700 -44.82800} {-13.75690 19.24307 -46.16192} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.75690 19.24307 -46.16192} {-14.15431 19.19876 -46.68066} radius 0.26000 resolution 10
graphics $m cylinder {-13.49500 22.88100 -43.41500} {-14.55007 22.76337 -44.79221} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.55007 22.76337 -44.79221} {-14.96038 22.71762 -45.32780} radius 0.26000 resolution 10
graphics $m cylinder {-16.61400 23.48000 -45.55600} {-17.65786 23.36362 -46.91857} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.65786 23.36362 -46.91857} {-18.06380 23.31836 -47.44846} radius 0.26000 resolution 10
graphics $m cylinder {-19.02300 26.37100 -44.74200} {-20.07678 26.25351 -46.11753} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.07678 26.25351 -46.11753} {-20.48659 26.20782 -46.65246} radius 0.26000 resolution 10
graphics $m cylinder {-21.83000 23.95300 -43.70400} {-22.86094 23.83806 -45.04972} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.86094 23.83806 -45.04972} {-23.26187 23.79336 -45.57305} radius 0.26000 resolution 10
graphics $m cylinder {-19.57000 21.62600 -41.65100} {-20.62979 21.50784 -43.03437} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.62979 21.50784 -43.03437} {-21.04193 21.46189 -43.57235} radius 0.26000 resolution 10
graphics $m cylinder {-20.60100 21.08600 -38.01000} {-21.66562 20.96730 -39.39967} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.66562 20.96730 -39.39967} {-22.07963 20.92114 -39.94010} radius 0.26000 resolution 10
graphics $m cylinder {-17.60100 21.22300 -35.65700} {-18.67652 21.10309 -37.06090} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.67652 21.10309 -37.06090} {-19.09478 21.05646 -37.60687} radius 0.26000 resolution 10
graphics $m cylinder {-18.87100 18.22300 -33.62800} {-19.92500 18.10549 -35.00382} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.92500 18.10549 -35.00382} {-20.33489 18.05979 -35.53886} radius 0.26000 resolution 10
graphics $m cylinder {-20.76400 16.15600 -36.25000} {-21.79098 16.04150 -37.59055} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.79098 16.04150 -37.59055} {-22.19036 15.99697 -38.11187} radius 0.26000 resolution 10
graphics $m cylinder {-18.58200 16.70300 -39.36700} {-19.62494 16.58672 -40.72838} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.62494 16.58672 -40.72838} {-20.03053 16.54150 -41.25781} radius 0.26000 resolution 10
graphics $m cylinder {-15.11800 17.78300 -38.06000} {-16.15680 17.66718 -39.41597} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.15680 17.66718 -39.41597} {-16.56077 17.62214 -39.94329} radius 0.26000 resolution 10
graphics $m cylinder {-15.02400 15.50900 -34.95600} {-16.02589 15.39730 -36.26380} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.02589 15.39730 -36.26380} {-16.41552 15.35386 -36.77239} radius 0.26000 resolution 10
graphics $m cylinder {-14.56300 18.38400 -32.46300} {-15.56721 18.27204 -33.77383} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.56721 18.27204 -33.77383} {-15.95774 18.22850 -34.28359} radius 0.26000 resolution 10
graphics $m cylinder {-15.47300 17.77900 -28.83100} {-16.47754 17.66700 -30.14226} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.47754 17.66700 -30.14226} {-16.86820 17.62345 -30.65219} radius 0.26000 resolution 10
graphics $m cylinder {-17.03800 20.46200 -26.57700} {-18.01921 20.35260 -27.85780} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.01921 20.35260 -27.85780} {-18.40079 20.31006 -28.35589} radius 0.26000 resolution 10
graphics $m cylinder {-13.52200 21.59100 -25.52000} {-14.52131 21.47958 -26.82443} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.52131 21.47958 -26.82443} {-14.90994 21.43626 -27.33171} radius 0.26000 resolution 10
graphics $m cylinder {-12.24700 21.89500 -29.12500} {-13.29109 21.77859 -30.48787} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.29109 21.77859 -30.48787} {-13.69712 21.73332 -31.01788} radius 0.26000 resolution 10
graphics $m cylinder {-15.32600 24.10100 -29.77200} {-16.37269 23.98430 -31.13828} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.37269 23.98430 -31.13828} {-16.77974 23.93892 -31.66960} radius 0.26000 resolution 10
graphics $m cylinder {-14.46600 26.34100 -26.75700} {-15.51266 26.22431 -28.12323} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.51266 26.22431 -28.12323} {-15.91970 26.17892 -28.65455} radius 0.26000 resolution 10
graphics $m cylinder {-10.75700 26.50600 -27.75000} {-11.81592 26.38794 -29.13223} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.81592 26.38794 -29.13223} {-12.22772 26.34203 -29.66976} radius 0.26000 resolution 10
graphics $m cylinder {-11.80800 27.37300 -31.33500} {-12.88763 27.25263 -32.74426} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.88763 27.25263 -32.74426} {-13.30748 27.20582 -33.29231} radius 0.26000 resolution 10
graphics $m cylinder {-14.05700 30.22100 -30.08200} {-15.13270 30.10107 -31.48614} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.13270 30.10107 -31.48614} {-15.55103 30.05443 -32.03219} radius 0.26000 resolution 10
graphics $m cylinder {-11.14900 31.44900 -27.88600} {-12.21542 31.33010 -29.27802} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.21542 31.33010 -29.27802} {-12.63014 31.28386 -29.81937} radius 0.26000 resolution 10
graphics $m cylinder {-8.74200 31.30000 -30.88800} {-9.82704 31.17903 -32.30434} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.82704 31.17903 -32.30434} {-10.24901 31.13198 -32.85514} radius 0.26000 resolution 10
graphics $m cylinder {-11.30500 33.27900 -32.96900} {-12.39670 33.15728 -34.39402} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.39670 33.15728 -34.39402} {-12.82125 33.10995 -34.94820} radius 0.26000 resolution 10
graphics $m cylinder {-11.50400 35.91900 -30.17000} {-12.57812 35.79924 -31.57208} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.57812 35.79924 -31.57208} {-12.99584 35.75267 -32.11734} radius 0.26000 resolution 10
graphics $m cylinder {-7.67400 36.19400 -30.11200} {-8.73304 36.07593 -31.49440} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.73304 36.07593 -31.49440} {-9.14489 36.03001 -32.03199} radius 0.26000 resolution 10
graphics $m cylinder {-7.18500 36.30100 -33.93900} {-8.25633 36.18155 -35.33743} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.25633 36.18155 -35.33743} {-8.67295 36.13510 -35.88126} radius 0.26000 resolution 10
graphics $m cylinder {-10.00100 38.85200 -34.47600} {-11.07273 38.73251 -35.87496} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.07273 38.73251 -35.87496} {-11.48952 38.68604 -36.41900} radius 0.26000 resolution 10
graphics $m cylinder {-9.45000 40.84200 -31.20900} {-10.47322 40.72792 -32.54463} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.47322 40.72792 -32.54463} {-10.87113 40.68355 -33.06404} radius 0.26000 resolution 10
graphics $m cylinder {-13.14100 40.42800 -30.20100} {-14.13209 40.31750 -31.49469} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.13209 40.31750 -31.49469} {-14.51751 40.27453 -31.99780} radius 0.26000 resolution 10
graphics $m cylinder {-15.06200 39.01400 -27.20600} {-16.06462 38.90222 -28.51475} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.06462 38.90222 -28.51475} {-16.45453 38.85874 -29.02371} radius 0.26000 resolution 10
graphics $m cylinder {-17.66800 36.34100 -28.05700} {-18.70717 36.22514 -29.41345} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.70717 36.22514 -29.41345} {-19.11129 36.18008 -29.94096} radius 0.26000 resolution 10
graphics $m cylinder {-20.37700 36.17300 -25.30200} {-21.39983 36.05896 -26.63712} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.39983 36.05896 -26.63712} {-21.79759 36.01462 -27.15634} radius 0.26000 resolution 10
graphics $m cylinder {-21.16600 32.60700 -24.05900} {-22.17304 32.49472 -25.37351} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.17304 32.49472 -25.37351} {-22.56467 32.45106 -25.88471} radius 0.26000 resolution 10
graphics $m cylinder {-24.79100 32.85100 -25.37800} {-25.79846 32.73868 -26.69306} radius 0.13000 resolution 8 filled yes
graphics $m cone {-25.79846 32.73868 -26.69306} {-26.19025 32.69500 -27.20448} radius 0.26000 resolution 10
graphics $m cylinder {-23.37700 33.55800 -28.88100} {-24.41733 33.44201 -30.23897} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.41733 33.44201 -30.23897} {-24.82190 33.39690 -30.76707} radius 0.26000 resolution 10
graphics $m cylinder {-20.46000 31.08000 -28.55900} {-21.50359 30.96365 -29.92122} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.50359 30.96365 -29.92122} {-21.90943 30.91840 -30.45098} radius 0.26000 resolution 10
graphics $m cylinder {-23.03300 28.26800 -27.89200} {-24.07105 28.15227 -29.24699} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.07105 28.15227 -29.24699} {-24.47473 28.10726 -29.77393} radius 0.26000 resolution 10
graphics $m cylinder {-24.60500 29.10800 -31.33300} {-25.65426 28.99102 -32.70263} radius 0.13000 resolution 8 filled yes
graphics $m cone {-25.65426 28.99102 -32.70263} {-26.06231 28.94552 -33.23526} radius 0.26000 resolution 10
graphics $m cylinder {-21.21400 28.86000 -33.14900} {-22.28455 28.74064 -34.54641} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.28455 28.74064 -34.54641} {-22.70087 28.69423 -35.08985} radius 0.26000 resolution 10
graphics $m cylinder {-21.67100 25.14100 -33.98700} {-22.73532 25.02234 -35.37629} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.73532 25.02234 -35.37629} {-23.14923 24.97619 -35.91657} radius 0.26000 resolution 10
graphics $m cylinder {-20.77300 25.34300 -37.72700} {-21.85076 25.22284 -39.13382} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.85076 25.22284 -39.13382} {-22.26988 25.17611 -39.68092} radius 0.26000 resolution 10
graphics $m cylinder {-18.03200 26.94500 -39.87200} {-19.12479 26.82316 -41.29845} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.12479 26.82316 -41.29845} {-19.54976 26.77578 -41.85318} radius 0.26000 resolution 10
graphics $m cylinder {-20.65000 29.30200 -41.39600} {-21.73159 29.18141 -42.80783} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.73159 29.18141 -42.80783} {-22.15221 29.13452 -43.35688} radius 0.26000 resolution 10
graphics $m cylinder {-21.91100 30.39400 -37.94000} {-22.99758 30.27285 -39.35835} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.99758 30.27285 -39.35835} {-23.42015 30.22574 -39.90993} radius 0.26000 resolution 10
graphics $m cylinder {-18.31500 31.32900 -36.96200} {-19.41344 31.20653 -38.39582} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.41344 31.20653 -38.39582} {-19.84061 31.15891 -38.95341} radius 0.26000 resolution 10
graphics $m cylinder {-17.80200 33.25700 -40.25400} {-18.89905 33.13469 -41.68601} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.89905 33.13469 -41.68601} {-19.32568 33.08712 -42.24290} radius 0.26000 resolution 10
graphics $m cylinder {-21.17300 35.06100 -39.87100} {-22.25613 34.94024 -41.28484} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.25613 34.94024 -41.28484} {-22.67735 34.89328 -41.83466} radius 0.26000 resolution 10
graphics $m cylinder {-20.42500 36.01700 -36.23300} {-21.51490 35.89548 -37.65568} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.51490 35.89548 -37.65568} {-21.93876 35.84823 -38.20895} radius 0.26000 resolution 10
graphics $m cylinder {-16.94300 37.42700 -37.03600} {-18.03531 37.30521 -38.46182} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.03531 37.30521 -38.46182} {-18.46010 37.25785 -39.01631} radius 0.26000 resolution 10
graphics $m cylinder {-18.27600 39.31400 -40.09900} {-19.33851 39.19554 -41.48592} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.33851 39.19554 -41.48592} {-19.75171 39.14947 -42.02528} radius 0.26000 resolution 10
graphics $m cylinder {-21.12000 40.78000 -37.95700} {-22.12143 40.66835 -39.26419} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.12143 40.66835 -39.26419} {-22.51088 40.62493 -39.77255} radius 0.26000 resolution 10
graphics $m cylinder {-18.86000 41.90000 -35.06100} {-19.76075 41.79958 -36.23677} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.76075 41.79958 -36.23677} {-20.11104 41.76052 -36.69402} radius 0.26000 resolution 10
graphics $m color gray
