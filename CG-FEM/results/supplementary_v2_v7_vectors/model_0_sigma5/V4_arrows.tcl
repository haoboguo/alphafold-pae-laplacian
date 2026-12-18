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
graphics $m cylinder {11.89400 27.95300 51.50000} {12.31098 29.06820 52.30516} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.31098 29.06820 52.30516} {12.47313 29.50190 52.61827} radius 0.26000 resolution 10
graphics $m cylinder {12.72700 30.72300 48.96800} {13.14665 31.84536 49.77832} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.14665 31.84536 49.77832} {13.30985 32.28183 50.09345} radius 0.26000 resolution 10
graphics $m cylinder {16.11900 29.09500 48.13100} {16.54066 30.22274 48.94520} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.54066 30.22274 48.94520} {16.70464 30.66130 49.26184} radius 0.26000 resolution 10
graphics $m cylinder {14.52600 25.60100 47.78700} {14.95569 26.75021 48.61671} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.95569 26.75021 48.61671} {15.12280 27.19713 48.93937} radius 0.26000 resolution 10
graphics $m cylinder {11.65700 26.91500 45.58900} {12.09197 28.07834 46.42891} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.09197 28.07834 46.42891} {12.26113 28.53075 46.75554} radius 0.26000 resolution 10
graphics $m cylinder {14.09300 28.89500 43.36400} {14.52479 30.04983 44.19776} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.52479 30.04983 44.19776} {14.69271 30.49893 44.52200} radius 0.26000 resolution 10
graphics $m cylinder {16.33400 25.80600 43.05600} {16.76222 26.95127 43.88286} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.76222 26.95127 43.88286} {16.92875 27.39666 44.20442} radius 0.26000 resolution 10
graphics $m cylinder {13.38400 23.61500 41.90400} {13.81472 24.76695 42.73568} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.81472 24.76695 42.73568} {13.98222 25.21493 43.05912} radius 0.26000 resolution 10
graphics $m cylinder {12.24200 26.35200 39.44500} {12.67379 27.50682 40.27876} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.67379 27.50682 40.27876} {12.84171 27.95592 40.60300} radius 0.26000 resolution 10
graphics $m cylinder {15.77100 26.59800 37.94300} {16.19695 27.73720 38.76548} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.19695 27.73720 38.76548} {16.36259 28.18022 39.08533} radius 0.26000 resolution 10
graphics $m cylinder {16.13200 22.78400 37.67400} {16.55170 23.90650 38.48442} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.55170 23.90650 38.48442} {16.71492 24.34302 38.79958} radius 0.26000 resolution 10
graphics $m cylinder {12.61400 22.19100 36.18500} {13.03208 23.30914 36.99228} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.03208 23.30914 36.99228} {13.19466 23.74397 37.30622} radius 0.26000 resolution 10
graphics $m cylinder {12.71900 25.08500 33.67300} {13.13778 26.20502 34.48163} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.13778 26.20502 34.48163} {13.30064 26.64058 34.79610} radius 0.26000 resolution 10
graphics $m cylinder {16.49500 24.56500 32.94900} {16.90234 25.65443 33.73555} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.90234 25.65443 33.73555} {17.06075 26.07809 34.04142} radius 0.26000 resolution 10
graphics $m cylinder {17.15600 28.27600 33.56100} {17.56314 29.36490 34.34716} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.56314 29.36490 34.34716} {17.72147 29.78836 34.65289} radius 0.26000 resolution 10
graphics $m cylinder {20.08800 29.70900 35.53300} {20.48741 30.77723 36.30424} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.48741 30.77723 36.30424} {20.64274 31.19265 36.60417} radius 0.26000 resolution 10
graphics $m cylinder {19.50500 30.52700 39.21900} {19.90754 31.60359 39.99628} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.90754 31.60359 39.99628} {20.06408 32.02226 40.29855} radius 0.26000 resolution 10
graphics $m cylinder {20.35300 34.19500 38.42100} {20.74269 35.23723 39.17347} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.74269 35.23723 39.17347} {20.89424 35.64254 39.46609} radius 0.26000 resolution 10
graphics $m cylinder {17.26700 34.33200 36.08500} {17.67172 35.41443 36.86649} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.67172 35.41443 36.86649} {17.82911 35.83537 37.17040} radius 0.26000 resolution 10
graphics $m cylinder {14.93300 32.95000 38.85200} {15.34978 34.06468 39.65678} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.34978 34.06468 39.65678} {15.51186 34.49817 39.96975} radius 0.26000 resolution 10
graphics $m cylinder {14.00100 36.36400 40.31400} {14.41404 37.46869 41.11156} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.41404 37.46869 41.11156} {14.57467 37.89829 41.42172} radius 0.26000 resolution 10
graphics $m cylinder {11.05200 36.71100 42.76600} {11.46873 37.82555 43.57068} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.46873 37.82555 43.57068} {11.63080 38.25899 43.88362} radius 0.26000 resolution 10
graphics $m cylinder {8.97000 38.71000 40.23100} {9.37816 39.80162 41.01913} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.37816 39.80162 41.01913} {9.53689 40.22615 41.32563} radius 0.26000 resolution 10
graphics $m cylinder {9.77200 36.46100 37.22700} {10.19114 37.58199 38.03633} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.19114 37.58199 38.03633} {10.35414 38.01792 38.35107} radius 0.26000 resolution 10
graphics $m cylinder {6.75900 34.99600 35.39400} {7.17989 36.12167 36.20672} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.17989 36.12167 36.20672} {7.34357 36.55944 36.52277} radius 0.26000 resolution 10
graphics $m cylinder {7.27700 31.30900 34.53400} {7.70171 32.44489 35.35409} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.70171 32.44489 35.35409} {7.86688 32.88662 35.67301} radius 0.26000 resolution 10
graphics $m cylinder {5.75400 31.76300 31.03800} {6.17065 32.87733 31.84252} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.17065 32.87733 31.84252} {6.33268 33.31068 32.15539} radius 0.26000 resolution 10
graphics $m cylinder {6.67600 35.39300 30.17500} {7.08249 36.48016 30.95991} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.08249 36.48016 30.95991} {7.24057 36.90294 31.26515} radius 0.26000 resolution 10
graphics $m cylinder {10.15800 35.70200 31.77100} {10.57028 36.80463 32.56708} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.57028 36.80463 32.56708} {10.73061 37.23344 32.87667} radius 0.26000 resolution 10
graphics $m cylinder {11.46800 32.09700 32.16300} {11.87890 33.19595 32.95641} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.87890 33.19595 32.95641} {12.03869 33.62331 33.26497} radius 0.26000 resolution 10
graphics $m cylinder {10.01400 30.67800 28.89600} {10.41086 31.73939 29.66230} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.41086 31.73939 29.66230} {10.56519 32.15215 29.96031} radius 0.26000 resolution 10
graphics $m cylinder {7.98700 27.91200 30.61000} {8.38457 28.97530 31.37768} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.38457 28.97530 31.37768} {8.53918 29.38881 31.67623} radius 0.26000 resolution 10
graphics $m cylinder {5.07300 26.38000 28.72600} {5.47139 27.44548 29.49526} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.47139 27.44548 29.49526} {5.62631 27.85984 29.79441} radius 0.26000 resolution 10
graphics $m cylinder {1.82100 25.22800 30.41500} {2.21167 26.27285 31.16936} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.21167 26.27285 31.16936} {2.36360 26.67918 31.46272} radius 0.26000 resolution 10
graphics $m cylinder {3.34200 21.73600 30.94800} {3.74074 22.80243 31.71794} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.74074 22.80243 31.71794} {3.89580 23.21715 32.01736} radius 0.26000 resolution 10
graphics $m cylinder {6.56100 23.09900 32.53200} {6.97470 24.20544 33.33083} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.97470 24.20544 33.33083} {7.13558 24.63572 33.64149} radius 0.26000 resolution 10
graphics $m cylinder {4.27500 25.05500 34.92200} {4.68901 26.16226 35.72142} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.68901 26.16226 35.72142} {4.85001 26.59286 36.03230} radius 0.26000 resolution 10
graphics $m cylinder {2.33300 21.85900 35.84000} {2.74777 22.96831 36.64090} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.74777 22.96831 36.64090} {2.90907 23.39970 36.95236} radius 0.26000 resolution 10
graphics $m cylinder {5.57700 19.82700 36.23800} {5.99639 20.94866 37.04781} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.99639 20.94866 37.04781} {6.15949 21.38486 37.36274} radius 0.26000 resolution 10
graphics $m cylinder {7.00100 22.64500 38.42400} {7.42763 23.78604 39.24780} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.42763 23.78604 39.24780} {7.59355 24.22977 39.56817} radius 0.26000 resolution 10
graphics $m cylinder {3.88100 22.61600 40.66600} {4.30642 23.75378 41.48745} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.30642 23.75378 41.48745} {4.47186 24.19624 41.80691} radius 0.26000 resolution 10
graphics $m cylinder {4.17600 18.78800 40.89100} {4.59837 19.91764 41.70658} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.59837 19.91764 41.70658} {4.76263 20.35695 42.02375} radius 0.26000 resolution 10
graphics $m cylinder {7.90600 19.07600 41.79800} {8.33482 20.22288 42.62602} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.33482 20.22288 42.62602} {8.50158 20.66889 42.94803} radius 0.26000 resolution 10
graphics $m cylinder {6.99600 21.67200 44.49300} {7.42716 22.82514 45.32554} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.42716 22.82514 45.32554} {7.59483 23.27358 45.64931} radius 0.26000 resolution 10
graphics $m cylinder {4.35300 19.24700 45.90200} {4.77767 20.38278 46.72201} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.77767 20.38278 46.72201} {4.94282 20.82448 47.04091} radius 0.26000 resolution 10
graphics $m cylinder {6.95100 16.42500 46.02500} {7.37031 17.54645 46.83466} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.37031 17.54645 46.83466} {7.53338 17.98256 47.14953} radius 0.26000 resolution 10
graphics $m cylinder {9.81300 18.52500 47.53100} {10.23672 19.65824 48.34917} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.23672 19.65824 48.34917} {10.40150 20.09894 48.66735} radius 0.26000 resolution 10
graphics $m cylinder {7.56000 20.14800 50.18700} {7.98369 21.28115 51.00511} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.98369 21.28115 51.00511} {8.14845 21.72182 51.32327} radius 0.26000 resolution 10
graphics $m cylinder {5.28900 17.07400 50.78900} {5.69510 18.16010 51.57315} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.69510 18.16010 51.57315} {5.85302 18.58247 51.87809} radius 0.26000 resolution 10
graphics $m cylinder {2.11000 19.13900 50.14400} {2.50358 20.19163 50.90398} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.50358 20.19163 50.90398} {2.65664 20.60099 51.19953} radius 0.26000 resolution 10
graphics $m cylinder {-0.88800 18.96000 47.77300} {-0.48951 20.02576 48.54246} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.48951 20.02576 48.54246} {-0.33454 20.44023 48.84169} radius 0.26000 resolution 10
graphics $m cylinder {-1.51100 22.11200 45.69500} {-1.10030 23.21041 46.48803} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.10030 23.21041 46.48803} {-0.94059 23.63757 46.79643} radius 0.26000 resolution 10
graphics $m cylinder {-5.21100 22.28100 44.58000} {-4.80605 23.36404 45.36194} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.80605 23.36404 45.36194} {-4.64857 23.78522 45.66602} radius 0.26000 resolution 10
graphics $m cylinder {-5.72400 23.05100 40.84000} {-5.32433 24.11992 41.61174} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.32433 24.11992 41.61174} {-5.16890 24.53561 41.91186} radius 0.26000 resolution 10
graphics $m cylinder {-7.47500 26.39600 41.68300} {-7.07544 27.46464 42.45453} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.07544 27.46464 42.45453} {-6.92005 27.88022 42.75457} radius 0.26000 resolution 10
graphics $m cylinder {-4.32400 27.46500 43.60700} {-3.91211 28.56660 44.40233} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.91211 28.56660 44.40233} {-3.75193 28.99501 44.71163} radius 0.26000 resolution 10
graphics $m cylinder {-1.86000 25.90500 41.10000} {-1.44678 27.01014 41.89789} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.44678 27.01014 41.89789} {-1.28609 27.43992 42.20818} radius 0.26000 resolution 10
graphics $m cylinder {-3.43500 28.10000 38.32900} {-3.02374 29.19991 39.12311} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.02374 29.19991 39.12311} {-2.86381 29.62765 39.43193} radius 0.26000 resolution 10
graphics $m cylinder {-2.46600 31.19600 40.45200} {-2.05095 32.30604 41.25343} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.05095 32.30604 41.25343} {-1.88955 32.73772 41.56509} radius 0.26000 resolution 10
graphics $m cylinder {1.19500 30.04500 40.79200} {1.61833 31.17721 41.60943} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.61833 31.17721 41.60943} {1.78296 31.61751 41.92732} radius 0.26000 resolution 10
graphics $m cylinder {2.34200 31.98300 37.68300} {2.76294 33.10880 38.49581} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.76294 33.10880 38.49581} {2.92664 33.54662 38.81190} radius 0.26000 resolution 10
graphics $m cylinder {5.41100 33.70800 39.25000} {5.83696 34.84723 40.07250} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.83696 34.84723 40.07250} {6.00261 35.29026 40.39236} radius 0.26000 resolution 10
graphics $m cylinder {8.38300 32.70300 41.44800} {8.81461 33.85735 42.28142} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.81461 33.85735 42.28142} {8.98246 34.30626 42.60552} radius 0.26000 resolution 10
graphics $m cylinder {6.96900 34.86400 44.28600} {7.39654 36.00746 45.11155} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.39654 36.00746 45.11155} {7.56281 36.45214 45.43260} radius 0.26000 resolution 10
graphics $m cylinder {3.50900 33.21700 44.03900} {3.93864 34.36607 44.86861} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.93864 34.36607 44.86861} {4.10572 34.81293 45.19123} radius 0.26000 resolution 10
graphics $m cylinder {5.17100 29.77000 44.42200} {5.60466 30.92982 45.25937} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.60466 30.92982 45.25937} {5.77331 31.38087 45.58501} radius 0.26000 resolution 10
graphics $m cylinder {7.24700 30.98400 47.43000} {7.68037 32.14306 48.26682} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.68037 32.14306 48.26682} {7.84891 32.59380 48.59224} radius 0.26000 resolution 10
graphics $m cylinder {4.17400 32.60800 49.06400} {4.60191 33.75245 49.89027} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.60191 33.75245 49.89027} {4.76832 34.19751 50.21159} radius 0.26000 resolution 10
graphics $m cylinder {2.04600 29.45200 48.56200} {2.47644 30.60322 49.39316} radius 0.13000 resolution 8 filled yes
graphics $m cone {2.47644 30.60322 49.39316} {2.64384 31.05091 49.71638} radius 0.26000 resolution 10
graphics $m cylinder {4.68800 27.10400 50.06200} {5.11927 28.25744 50.89476} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.11927 28.25744 50.89476} {5.28699 28.70600 51.21862} radius 0.26000 resolution 10
graphics $m cylinder {5.31700 29.48700 53.00300} {5.73700 30.61029 53.81399} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.73700 30.61029 53.81399} {5.90033 31.04712 54.12937} radius 0.26000 resolution 10
graphics $m cylinder {1.52100 29.69400 53.64400} {1.91841 30.75687 54.41137} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.91841 30.75687 54.41137} {2.07296 31.17020 54.70979} radius 0.26000 resolution 10
graphics $m cylinder {0.91500 25.89900 53.50800} {1.27548 26.86310 54.20406} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.27548 26.86310 54.20406} {1.41566 27.23802 54.47475} radius 0.26000 resolution 10
graphics $m cylinder {-10.85300 37.17300 -46.32100} {-10.50570 38.10184 -45.65039} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.50570 38.10184 -45.65039} {-10.37064 38.46306 -45.38960} radius 0.26000 resolution 10
graphics $m cylinder {-12.51800 36.77100 -42.90100} {-12.04956 38.02385 -41.99647} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.04956 38.02385 -41.99647} {-11.86739 38.51107 -41.64471} radius 0.26000 resolution 10
graphics $m cylinder {-13.80400 33.43000 -44.29900} {-13.33186 34.69274 -43.38733} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.33186 34.69274 -43.38733} {-13.14825 35.18380 -43.03279} radius 0.26000 resolution 10
graphics $m cylinder {-10.23000 32.29400 -45.19200} {-9.75591 33.56194 -44.27657} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.75591 33.56194 -44.27657} {-9.57155 34.05503 -43.92057} radius 0.26000 resolution 10
graphics $m cylinder {-8.86800 33.37100 -41.75000} {-8.38472 34.66352 -40.81682} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.38472 34.66352 -40.81682} {-8.19678 35.16617 -40.45392} radius 0.26000 resolution 10
graphics $m cylinder {-11.75400 31.65400 -39.86600} {-11.26487 32.96217 -38.92153} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.26487 32.96217 -38.92153} {-11.07466 33.47090 -38.55423} radius 0.26000 resolution 10
graphics $m cylinder {-11.36700 28.43100 -41.92600} {-10.88180 29.72867 -40.98911} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.88180 29.72867 -40.98911} {-10.69311 30.23331 -40.62476} radius 0.26000 resolution 10
graphics $m cylinder {-7.58600 28.48300 -41.30300} {-7.10462 29.77046 -40.37348} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.10462 29.77046 -40.37348} {-6.91741 30.27114 -40.01200} radius 0.26000 resolution 10
graphics $m cylinder {-8.09100 28.76500 -37.49500} {-7.60711 30.05915 -36.56065} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.60711 30.05915 -36.56065} {-7.41894 30.56243 -36.19729} radius 0.26000 resolution 10
graphics $m cylinder {-10.75300 25.98000 -37.58200} {-10.26769 27.27796 -36.64490} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.26769 27.27796 -36.64490} {-10.07896 27.78273 -36.28047} radius 0.26000 resolution 10
graphics $m cylinder {-8.37900 23.65700 -39.51600} {-7.89999 24.93811 -38.59106} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.89999 24.93811 -38.59106} {-7.71371 25.43632 -38.23136} radius 0.26000 resolution 10
graphics $m cylinder {-5.42500 24.42200 -37.18000} {-4.95357 25.68284 -36.26970} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.95357 25.68284 -36.26970} {-4.77024 26.17316 -35.91570} radius 0.26000 resolution 10
graphics $m cylinder {-7.44900 24.06600 -33.91300} {-6.97860 25.32407 -33.00470} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.97860 25.32407 -33.00470} {-6.79567 25.81332 -32.65147} radius 0.26000 resolution 10
graphics $m cylinder {-9.33500 20.88700 -34.92300} {-8.86404 22.14659 -34.01360} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.86404 22.14659 -34.01360} {-8.68088 22.63643 -33.65995} radius 0.26000 resolution 10
graphics $m cylinder {-6.26600 19.45400 -36.80800} {-5.80740 20.68053 -35.92247} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.80740 20.68053 -35.92247} {-5.62905 21.15752 -35.57809} radius 0.26000 resolution 10
graphics $m cylinder {-8.43700 18.78400 -39.88800} {-7.97903 20.00885 -39.00368} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.97903 20.00885 -39.00368} {-7.80092 20.48519 -38.65978} radius 0.26000 resolution 10
graphics $m cylinder {-7.44800 19.48900 -43.50500} {-6.99763 20.69352 -42.63536} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.99763 20.69352 -42.63536} {-6.82248 21.16195 -42.29716} radius 0.26000 resolution 10
graphics $m cylinder {-8.56100 22.80900 -45.02400} {-8.10798 24.02059 -44.14925} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.10798 24.02059 -44.14925} {-7.93181 24.49177 -43.80907} radius 0.26000 resolution 10
graphics $m cylinder {-10.53400 20.81500 -47.66200} {-10.09483 21.98957 -46.81398} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.09483 21.98957 -46.81398} {-9.92404 22.44635 -46.48420} radius 0.26000 resolution 10
graphics $m cylinder {-12.73500 19.35700 -44.82800} {-12.27935 20.57563 -43.94817} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.27935 20.57563 -43.94817} {-12.10216 21.04954 -43.60602} radius 0.26000 resolution 10
graphics $m cylinder {-13.49500 22.88100 -43.41500} {-13.02544 24.13685 -42.50830} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.02544 24.13685 -42.50830} {-12.84283 24.62524 -42.15570} radius 0.26000 resolution 10
graphics $m cylinder {-16.61400 23.48000 -45.55600} {-16.14914 24.72327 -44.65838} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.14914 24.72327 -44.65838} {-15.96836 25.20677 -44.30931} radius 0.26000 resolution 10
graphics $m cylinder {-19.02300 26.37100 -44.74200} {-18.55398 27.62539 -43.83635} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.55398 27.62539 -43.83635} {-18.37158 28.11321 -43.48416} radius 0.26000 resolution 10
graphics $m cylinder {-21.83000 23.95300 -43.70400} {-21.37056 25.18176 -42.81685} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.37056 25.18176 -42.81685} {-21.19189 25.65962 -42.47185} radius 0.26000 resolution 10
graphics $m cylinder {-19.57000 21.62600 -41.65100} {-19.09846 22.88714 -40.74048} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.09846 22.88714 -40.74048} {-18.91508 23.37759 -40.38639} radius 0.26000 resolution 10
graphics $m cylinder {-20.60100 21.08600 -38.01000} {-20.12742 22.35258 -37.09555} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.12742 22.35258 -37.09555} {-19.94325 22.84514 -36.73993} radius 0.26000 resolution 10
graphics $m cylinder {-17.60100 21.22300 -35.65700} {-17.12282 22.50189 -34.73367} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.12282 22.50189 -34.73367} {-16.93686 22.99924 -34.37459} radius 0.26000 resolution 10
graphics $m cylinder {-18.87100 18.22300 -33.62800} {-18.40185 19.47773 -32.72211} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.40185 19.47773 -32.72211} {-18.21941 19.96568 -32.36982} radius 0.26000 resolution 10
graphics $m cylinder {-20.76400 16.15600 -36.25000} {-20.30623 17.38032 -35.36607} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.30623 17.38032 -35.36607} {-20.12820 17.85644 -35.02232} radius 0.26000 resolution 10
graphics $m cylinder {-18.58200 16.70300 -39.36700} {-18.11752 17.94524 -38.47012} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.11752 17.94524 -38.47012} {-17.93689 18.42834 -38.12134} radius 0.26000 resolution 10
graphics $m cylinder {-15.11800 17.78300 -38.06000} {-14.65523 19.02068 -37.16642} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.65523 19.02068 -37.16642} {-14.47527 19.50200 -36.81892} radius 0.26000 resolution 10
graphics $m cylinder {-15.02400 15.50900 -34.95600} {-14.57671 16.70527 -34.09232} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.57671 16.70527 -34.09232} {-14.40277 17.17049 -33.75644} radius 0.26000 resolution 10
graphics $m cylinder {-14.56300 18.38400 -32.46300} {-14.11470 19.58299 -31.59736} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.11470 19.58299 -31.59736} {-13.94036 20.04926 -31.26072} radius 0.26000 resolution 10
graphics $m cylinder {-15.47300 17.77900 -28.83100} {-15.02456 18.97836 -27.96508} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.02456 18.97836 -27.96508} {-14.85016 19.44478 -27.62834} radius 0.26000 resolution 10
graphics $m cylinder {-17.03800 20.46200 -26.57700} {-16.59934 21.63519 -25.72998} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.59934 21.63519 -25.72998} {-16.42875 22.09143 -25.40058} radius 0.26000 resolution 10
graphics $m cylinder {-13.52200 21.59100 -25.52000} {-13.07559 22.78493 -24.65801} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.07559 22.78493 -24.65801} {-12.90198 23.24924 -24.32279} radius 0.26000 resolution 10
graphics $m cylinder {-12.24700 21.89500 -29.12500} {-11.78190 23.13890 -28.22693} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.78190 23.13890 -28.22693} {-11.60103 23.62264 -27.87768} radius 0.26000 resolution 10
graphics $m cylinder {-15.32600 24.10100 -29.77200} {-14.85984 25.34775 -28.87187} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.85984 25.34775 -28.87187} {-14.67855 25.83259 -28.52182} radius 0.26000 resolution 10
graphics $m cylinder {-14.46600 26.34100 -26.75700} {-13.99978 27.58792 -25.85675} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.99978 27.58792 -25.85675} {-13.81847 28.07283 -25.50665} radius 0.26000 resolution 10
graphics $m cylinder {-10.75700 26.50600 -27.75000} {-10.28570 27.76650 -26.83994} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.28570 27.76650 -26.83994} {-10.10241 28.25670 -26.48603} radius 0.26000 resolution 10
graphics $m cylinder {-11.80800 27.37300 -31.33500} {-11.32799 28.65679 -30.40813} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.32799 28.65679 -30.40813} {-11.14132 29.15604 -30.04768} radius 0.26000 resolution 10
graphics $m cylinder {-14.05700 30.22100 -30.08200} {-13.57866 31.50032 -29.15836} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.57866 31.50032 -29.15836} {-13.39264 31.99784 -28.79916} radius 0.26000 resolution 10
graphics $m cylinder {-11.14900 31.44900 -27.88600} {-10.67457 32.71788 -26.96990} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.67457 32.71788 -26.96990} {-10.49006 33.21133 -26.61363} radius 0.26000 resolution 10
graphics $m cylinder {-8.74200 31.30000 -30.88800} {-8.25981 32.58960 -29.95693} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.25981 32.58960 -29.95693} {-8.07230 33.09112 -29.59485} radius 0.26000 resolution 10
graphics $m cylinder {-11.30500 33.27900 -32.96900} {-10.82001 34.57610 -32.03252} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.82001 34.57610 -32.03252} {-10.63141 35.08052 -31.66834} radius 0.26000 resolution 10
graphics $m cylinder {-11.50400 35.91900 -30.17000} {-11.02638 37.19638 -29.24775} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.02638 37.19638 -29.24775} {-10.84064 37.69314 -28.88910} radius 0.26000 resolution 10
graphics $m cylinder {-7.67400 36.19400 -30.11200} {-7.20275 37.45436 -29.20204} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.20275 37.45436 -29.20204} {-7.01948 37.94450 -28.84817} radius 0.26000 resolution 10
graphics $m cylinder {-7.18500 36.30100 -33.93900} {-6.70862 37.57508 -33.01914} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.70862 37.57508 -33.01914} {-6.52336 38.07055 -32.66142} radius 0.26000 resolution 10
graphics $m cylinder {-10.00100 38.85200 -34.47600} {-9.52446 40.12650 -33.55584} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.52446 40.12650 -33.55584} {-9.33914 40.62214 -33.19799} radius 0.26000 resolution 10
graphics $m cylinder {-9.45000 40.84200 -31.20900} {-8.99381 42.06209 -30.32812} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.99381 42.06209 -30.32812} {-8.81640 42.53657 -29.98555} radius 0.26000 resolution 10
graphics $m cylinder {-13.14100 40.42800 -30.20100} {-12.69825 41.61212 -29.34609} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.69825 41.61212 -29.34609} {-12.52608 42.07262 -29.01362} radius 0.26000 resolution 10
graphics $m cylinder {-15.06200 39.01400 -27.20600} {-14.61442 40.21104 -26.34176} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.61442 40.21104 -26.34176} {-14.44037 40.67656 -26.00567} radius 0.26000 resolution 10
graphics $m cylinder {-17.66800 36.34100 -28.05700} {-17.20505 37.57916 -27.16307} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.20505 37.57916 -27.16307} {-17.02501 38.06066 -26.81544} radius 0.26000 resolution 10
graphics $m cylinder {-20.37700 36.17300 -25.30200} {-19.92093 37.39277 -24.42135} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.92093 37.39277 -24.42135} {-19.74357 37.86712 -24.07888} radius 0.26000 resolution 10
graphics $m cylinder {-21.16600 32.60700 -24.05900} {-20.71653 33.80911 -23.19110} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.71653 33.80911 -23.19110} {-20.54174 34.27659 -22.85359} radius 0.26000 resolution 10
graphics $m cylinder {-24.79100 32.85100 -25.37800} {-24.34140 34.05346 -24.50985} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.34140 34.05346 -24.50985} {-24.16656 34.52108 -24.17224} radius 0.26000 resolution 10
graphics $m cylinder {-23.37700 33.55800 -28.88100} {-22.91360 34.79736 -27.98621} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.91360 34.79736 -27.98621} {-22.73339 35.27933 -27.63823} radius 0.26000 resolution 10
graphics $m cylinder {-20.46000 31.08000 -28.55900} {-19.99517 32.32318 -27.66145} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.99517 32.32318 -27.66145} {-19.81441 32.80664 -27.31240} radius 0.26000 resolution 10
graphics $m cylinder {-23.03300 28.26800 -27.89200} {-22.57055 29.50482 -26.99904} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.57055 29.50482 -26.99904} {-22.39071 29.98581 -26.65177} radius 0.26000 resolution 10
graphics $m cylinder {-24.60500 29.10800 -31.33300} {-24.13787 30.35733 -30.43101} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.13787 30.35733 -30.43101} {-23.95621 30.84318 -30.08023} radius 0.26000 resolution 10
graphics $m cylinder {-21.21400 28.86000 -33.14900} {-20.73792 30.13329 -32.22971} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.73792 30.13329 -32.22971} {-20.55277 30.62845 -31.87221} radius 0.26000 resolution 10
graphics $m cylinder {-21.67100 25.14100 -33.98700} {-21.19753 26.40728 -33.07277} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.19753 26.40728 -33.07277} {-21.01341 26.89972 -32.71724} radius 0.26000 resolution 10
graphics $m cylinder {-20.77300 25.34300 -37.72700} {-20.29391 26.62432 -36.80191} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.29391 26.62432 -36.80191} {-20.10760 27.12261 -36.44216} radius 0.26000 resolution 10
graphics $m cylinder {-18.03200 26.94500 -39.87200} {-17.54660 28.24320 -38.93473} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.54660 28.24320 -38.93473} {-17.35783 28.74805 -38.57023} radius 0.26000 resolution 10
graphics $m cylinder {-20.65000 29.30200 -41.39600} {-20.16932 30.58757 -40.46784} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.16932 30.58757 -40.46784} {-19.98239 31.08752 -40.10689} radius 0.26000 resolution 10
graphics $m cylinder {-21.91100 30.39400 -37.94000} {-21.42821 31.68522 -37.00776} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.42821 31.68522 -37.00776} {-21.24046 32.18736 -36.64523} radius 0.26000 resolution 10
graphics $m cylinder {-18.31500 31.32900 -36.96200} {-17.82721 32.63359 -36.02012} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.82721 32.63359 -36.02012} {-17.63752 33.14093 -35.65383} radius 0.26000 resolution 10
graphics $m cylinder {-17.80200 33.25700 -40.25400} {-17.31483 34.55993 -39.31331} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.31483 34.55993 -39.31331} {-17.12538 35.06663 -38.94749} radius 0.26000 resolution 10
graphics $m cylinder {-21.17300 35.06100 -39.87100} {-20.69168 36.34829 -38.94160} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.69168 36.34829 -38.94160} {-20.50450 36.84890 -38.58017} radius 0.26000 resolution 10
graphics $m cylinder {-20.42500 36.01700 -36.23300} {-19.94083 37.31191 -35.29810} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.94083 37.31191 -35.29810} {-19.75254 37.81549 -34.93453} radius 0.26000 resolution 10
graphics $m cylinder {-16.94300 37.42700 -37.03600} {-16.45783 38.72459 -36.09916} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.45783 38.72459 -36.09916} {-16.26915 39.22921 -35.73484} radius 0.26000 resolution 10
graphics $m cylinder {-18.27600 39.31400 -40.09900} {-17.80334 40.57813 -39.18632} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.80334 40.57813 -39.18632} {-17.61952 41.06974 -38.83139} radius 0.26000 resolution 10
graphics $m cylinder {-21.12000 40.78000 -37.95700} {-20.67294 41.97567 -37.09375} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.67294 41.97567 -37.09375} {-20.49908 42.44065 -36.75804} radius 0.26000 resolution 10
graphics $m cylinder {-18.86000 41.90000 -35.06100} {-18.45516 42.98274 -34.27929} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.45516 42.98274 -34.27929} {-18.29773 43.40381 -33.97528} radius 0.26000 resolution 10
graphics $m cylinder {-20.03300 -58.40000 -4.48600} {-20.53975 -59.75530 -5.46450} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.53975 -59.75530 -5.46450} {-20.73682 -60.28237 -5.84503} radius 0.26000 resolution 10
graphics $m cylinder {-18.88200 -55.37100 -6.46500} {-19.60936 -57.31632 -7.86948} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.60936 -57.31632 -7.86948} {-19.89222 -58.07283 -8.41567} radius 0.26000 resolution 10
graphics $m cylinder {-16.00700 -56.42700 -8.73100} {-17.16216 -59.51648 -10.96154} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.16216 -59.51648 -10.96154} {-17.61139 -60.71794 -11.82898} radius 0.26000 resolution 10
graphics $m cylinder {-12.62900 -54.64500 -8.44400} {-14.21156 -58.87755 -11.49981} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.21156 -58.87755 -11.49981} {-14.82699 -60.52354 -12.68819} radius 0.26000 resolution 10
graphics $m cylinder {-13.55700 -53.09500 -11.82900} {-15.15324 -57.36413 -14.91123} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.15324 -57.36413 -14.91123} {-15.77399 -59.02435 -16.10987} radius 0.26000 resolution 10
graphics $m cylinder {-16.90100 -51.77500 -10.44000} {-18.50372 -56.06148 -13.53475} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.50372 -56.06148 -13.53475} {-19.12700 -57.72844 -14.73827} radius 0.26000 resolution 10
graphics $m cylinder {-15.20000 -50.38000 -7.27200} {-16.83514 -54.75318 -10.42935} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.83514 -54.75318 -10.42935} {-17.47103 -56.45386 -11.65721} radius 0.26000 resolution 10
graphics $m cylinder {-12.38300 -48.71600 -9.29100} {-14.03876 -53.14432 -12.48816} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.03876 -53.14432 -12.48816} {-14.68266 -54.86644 -13.73150} radius 0.26000 resolution 10
graphics $m cylinder {-14.88900 -47.19700 -11.78100} {-16.53188 -51.59087 -14.95329} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.53188 -51.59087 -14.95329} {-17.17077 -53.29960 -16.18696} radius 0.26000 resolution 10
graphics $m cylinder {-17.03200 -45.93600 -8.86900} {-18.66090 -50.29250 -12.01431} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.66090 -50.29250 -12.01431} {-19.29437 -51.98670 -13.23748} radius 0.26000 resolution 10
graphics $m cylinder {-14.01500 -44.18800 -7.24400} {-15.65283 -48.56836 -10.40654} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.65283 -48.56836 -10.40654} {-16.28976 -50.27184 -11.63641} radius 0.26000 resolution 10
graphics $m cylinder {-12.97900 -42.69900 -10.63900} {-14.62181 -47.09269 -13.81115} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.62181 -47.09269 -13.81115} {-15.26067 -48.80134 -15.04477} radius 0.26000 resolution 10
graphics $m cylinder {-16.51900 -41.32900 -11.21900} {-18.13945 -45.66289 -14.34798} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.13945 -45.66289 -14.34798} {-18.76962 -47.34829 -15.56481} radius 0.26000 resolution 10
graphics $m cylinder {-16.74300 -39.89100 -7.65900} {-18.33707 -44.15433 -10.73704} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.33707 -44.15433 -10.73704} {-18.95698 -45.81229 -11.93405} radius 0.26000 resolution 10
graphics $m cylinder {-13.21800 -38.31600 -7.68000} {-14.80772 -42.56770 -10.74964} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.80772 -42.56770 -10.74964} {-15.42594 -44.22114 -11.94339} radius 0.26000 resolution 10
graphics $m cylinder {-13.43900 -36.82700 -11.20100} {-15.03038 -41.08315 -14.27386} radius 0.13000 resolution 8 filled yes
graphics $m cone {-15.03038 -41.08315 -14.27386} {-15.64925 -42.73833 -15.46886} radius 0.26000 resolution 10
graphics $m cylinder {-17.19800 -35.95800 -10.78500} {-18.74583 -40.09768 -13.77377} radius 0.13000 resolution 8 filled yes
graphics $m cone {-18.74583 -40.09768 -13.77377} {-19.34777 -41.70756 -14.93606} radius 0.26000 resolution 10
graphics $m cylinder {-17.98800 -37.68000 -14.10800} {-19.53338 -41.81311 -17.09202} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.53338 -41.81311 -17.09202} {-20.13436 -43.42043 -18.25247} radius 0.26000 resolution 10
graphics $m cylinder {-20.95500 -39.98300 -14.76000} {-22.47468 -44.04739 -17.69441} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.47468 -44.04739 -17.69441} {-23.06567 -45.62799 -18.83557} radius 0.26000 resolution 10
graphics $m cylinder {-20.37800 -43.74500 -14.42300} {-21.90642 -47.83275 -17.37427} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.90642 -47.83275 -17.37427} {-22.50080 -49.42243 -18.52199} radius 0.26000 resolution 10
graphics $m cylinder {-21.35000 -44.11200 -18.12800} {-22.82950 -48.06893 -20.98483} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.82950 -48.06893 -20.98483} {-23.40487 -49.60774 -22.09582} radius 0.26000 resolution 10
graphics $m cylinder {-18.28700 -41.94500 -19.08600} {-19.82329 -46.05380 -22.05247} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.82329 -46.05380 -22.05247} {-20.42074 -47.65167 -23.20610} radius 0.26000 resolution 10
graphics $m cylinder {-15.88600 -44.15400 -17.00000} {-17.47158 -48.39463 -20.06165} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.47158 -48.39463 -20.06165} {-18.08819 -50.04376 -21.25229} radius 0.26000 resolution 10
graphics $m cylinder {-15.06100 -46.60400 -19.82600} {-16.62942 -50.79873 -22.85451} radius 0.13000 resolution 8 filled yes
graphics $m cone {-16.62942 -50.79873 -22.85451} {-17.23936 -52.43001 -24.03226} radius 0.26000 resolution 10
graphics $m cylinder {-12.10900 -49.05400 -19.50000} {-13.69398 -53.29304 -22.56050} radius 0.13000 resolution 8 filled yes
graphics $m cone {-13.69398 -53.29304 -22.56050} {-14.31037 -54.94155 -23.75070} radius 0.26000 resolution 10
graphics $m cylinder {-10.10700 -47.26800 -22.25100} {-11.65800 -51.41616 -25.24589} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.65800 -51.41616 -25.24589} {-12.26117 -53.02933 -26.41057} radius 0.26000 resolution 10
graphics $m cylinder {-10.85800 -43.71900 -21.01100} {-12.45115 -47.97988 -24.08727} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.45115 -47.97988 -24.08727} {-13.07071 -49.63689 -25.28360} radius 0.26000 resolution 10
graphics $m cylinder {-7.81000 -41.53100 -20.28800} {-9.41077 -45.81225 -23.37898} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.41077 -45.81225 -23.37898} {-10.03329 -47.47719 -24.58103} radius 0.26000 resolution 10
graphics $m cylinder {-8.21400 -39.57800 -17.03800} {-9.83060 -43.90160 -20.15955} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.83060 -43.90160 -20.15955} {-10.45928 -45.58299 -21.37349} radius 0.26000 resolution 10
graphics $m cylinder {-6.73600 -36.40100 -18.59900} {-8.32112 -40.64040 -21.65976} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.32112 -40.64040 -21.65976} {-8.93755 -42.28905 -22.85006} radius 0.26000 resolution 10
graphics $m cylinder {-7.78900 -36.69400 -22.27700} {-9.33408 -40.82631 -25.26044} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.33408 -40.82631 -25.26044} {-9.93494 -42.43332 -26.42067} radius 0.26000 resolution 10
graphics $m cylinder {-11.26600 -38.29900 -21.95900} {-12.83445 -42.49381 -24.98757} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.83445 -42.49381 -24.98757} {-13.44440 -44.12513 -26.16535} radius 0.26000 resolution 10
graphics $m cylinder {-12.44900 -37.55200 -18.37000} {-14.01044 -41.72806 -21.38503} radius 0.13000 resolution 8 filled yes
graphics $m cone {-14.01044 -41.72806 -21.38503} {-14.61766 -43.35208 -22.55754} radius 0.26000 resolution 10
graphics $m cylinder {-10.98300 -34.01000 -18.09300} {-12.48916 -38.03822 -21.00130} radius 0.13000 resolution 8 filled yes
graphics $m cone {-12.48916 -38.03822 -21.00130} {-13.07489 -39.60475 -22.13230} radius 0.26000 resolution 10
graphics $m cylinder {-8.83800 -34.79100 -15.01700} {-10.34853 -38.83091 -17.93373} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.34853 -38.83091 -17.93373} {-10.93596 -40.40199 -19.06802} radius 0.26000 resolution 10
graphics $m cylinder {-5.88200 -32.53900 -14.28300} {-7.39618 -36.58867 -17.20678} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.39618 -36.58867 -17.20678} {-7.98503 -38.16354 -18.34381} radius 0.26000 resolution 10
graphics $m cylinder {-2.57500 -33.81100 -12.80000} {-4.05251 -37.76261 -15.65299} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.05251 -37.76261 -15.65299} {-4.62710 -39.29935 -16.76248} radius 0.26000 resolution 10
graphics $m cylinder {-3.96300 -33.21800 -9.26400} {-5.47065 -37.25022 -12.17518} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.47065 -37.25022 -12.17518} {-6.05696 -38.81830 -13.30731} radius 0.26000 resolution 10
graphics $m cylinder {-7.22300 -35.13300 -9.92800} {-8.79358 -39.33352 -12.96069} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.79358 -39.33352 -12.96069} {-9.40436 -40.96706 -14.14007} radius 0.26000 resolution 10
graphics $m cylinder {-4.99500 -38.02700 -11.11800} {-6.56997 -42.23926 -14.15917} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.56997 -42.23926 -14.15917} {-7.18246 -43.87737 -15.34185} radius 0.26000 resolution 10
graphics $m cylinder {-2.94200 -37.90700 -7.86300} {-4.51649 -42.11799 -10.90325} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.51649 -42.11799 -10.90325} {-5.12880 -43.75559 -12.08557} radius 0.26000 resolution 10
graphics $m cylinder {-6.11400 -37.64100 -5.70200} {-7.70760 -41.90309 -8.77915} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.70760 -41.90309 -8.77915} {-8.32734 -43.56058 -9.97582} radius 0.26000 resolution 10
graphics $m cylinder {-7.61800 -40.59000 -7.64000} {-9.24171 -44.93262 -10.77528} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.24171 -44.93262 -10.77528} {-9.87316 -46.62141 -11.99456} radius 0.26000 resolution 10
graphics $m cylinder {-4.49200 -42.72200 -7.01300} {-6.10938 -47.04767 -10.13605} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.10938 -47.04767 -10.13605} {-6.73836 -48.72988 -11.35057} radius 0.26000 resolution 10
graphics $m cylinder {-4.66500 -41.73900 -3.30000} {-6.26948 -46.03019 -6.39815} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.26948 -46.03019 -6.39815} {-6.89345 -47.69898 -7.60299} radius 0.26000 resolution 10
graphics $m cylinder {-8.39800 -42.67900 -3.16700} {-10.02945 -47.04231 -6.31722} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.02945 -47.04231 -6.31722} {-10.66390 -48.73915 -7.54231} radius 0.26000 resolution 10
graphics $m cylinder {-7.55500 -46.05200 -4.81600} {-9.19622 -50.44144 -7.98509} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.19622 -50.44144 -7.98509} {-9.83447 -52.14845 -9.21752} radius 0.26000 resolution 10
graphics $m cylinder {-4.82800 -46.64400 -2.16700} {-6.44327 -50.96403 -5.28598} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.44327 -50.96403 -5.28598} {-7.07143 -52.64405 -6.49891} radius 0.26000 resolution 10
graphics $m cylinder {-7.32800 -45.87100 0.63500} {-8.92096 -50.13137 -2.44090} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.92096 -50.13137 -2.44090} {-9.54044 -51.78818 -3.63709} radius 0.26000 resolution 10
graphics $m cylinder {-10.24900 -47.94500 -0.78900} {-11.86004 -52.25372 -3.89981} radius 0.13000 resolution 8 filled yes
graphics $m cone {-11.86004 -52.25372 -3.89981} {-12.48655 -53.92934 -5.10957} radius 0.26000 resolution 10
graphics $m cylinder {-8.03500 -50.97700 -1.57700} {-9.64585 -55.28521 -4.68744} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.64585 -55.28521 -4.68744} {-10.27229 -56.96063 -5.89706} radius 0.26000 resolution 10
graphics $m cylinder {-5.66600 -50.61000 1.45600} {-7.20660 -54.73033 -1.51880} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.20660 -54.73033 -1.51880} {-7.80572 -56.33269 -2.67566} radius 0.26000 resolution 10
graphics $m cylinder {-2.56900 -50.66000 -0.82100} {-4.06092 -54.65013 -3.70179} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.06092 -54.65013 -3.70179} {-4.64110 -56.20184 -4.82210} radius 0.26000 resolution 10
graphics $m cylinder {0.41600 -48.36500 -1.48800} {-1.09394 -52.40334 -4.40360} radius 0.13000 resolution 8 filled yes
graphics $m cone {-1.09394 -52.40334 -4.40360} {-1.68114 -53.97381 -5.53744} radius 0.26000 resolution 10
graphics $m cylinder {0.92500 -47.36800 -5.14700} {-0.63742 -51.54670 -8.16394} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.63742 -51.54670 -8.16394} {-1.24503 -53.17176 -9.33719} radius 0.26000 resolution 10
graphics $m cylinder {4.61400 -46.39500 -5.77400} {3.07528 -50.51031 -8.74517} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.07528 -50.51031 -8.74517} {2.47688 -52.11071 -9.90063} radius 0.26000 resolution 10
graphics $m cylinder {5.08900 -43.08000 -7.68500} {3.57432 -47.13101 -10.60975} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.57432 -47.13101 -10.60975} {2.98528 -48.70640 -11.74715} radius 0.26000 resolution 10
graphics $m cylinder {6.73100 -44.92400 -10.65600} {5.21499 -48.97857 -13.58332} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.21499 -48.97857 -13.58332} {4.62543 -50.55535 -14.72172} radius 0.26000 resolution 10
graphics $m cylinder {3.55400 -47.06900 -10.97000} {1.98997 -51.25199 -13.99003} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.98997 -51.25199 -13.99003} {1.38174 -52.87871 -15.16449} radius 0.26000 resolution 10
graphics $m cylinder {1.13600 -44.18700 -10.18400} {-0.43197 -48.38054 -13.21165} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.43197 -48.38054 -13.21165} {-1.04174 -50.01136 -14.38907} radius 0.26000 resolution 10
graphics $m cylinder {2.62000 -42.23400 -13.17500} {1.05871 -46.40967 -16.18975} radius 0.13000 resolution 8 filled yes
graphics $m cone {1.05871 -46.40967 -16.18975} {0.45154 -48.03354 -17.36215} radius 0.26000 resolution 10
graphics $m cylinder {1.55900 -45.21000 -15.42500} {-0.01990 -49.43276 -18.47375} radius 0.13000 resolution 8 filled yes
graphics $m cone {-0.01990 -49.43276 -18.47375} {-0.63391 -51.07495 -19.65938} radius 0.26000 resolution 10
graphics $m cylinder {-2.05800 -45.15700 -14.10200} {-3.66740 -49.46133 -17.20964} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.66740 -49.46133 -17.20964} {-4.29327 -51.13524 -18.41817} radius 0.26000 resolution 10
graphics $m cylinder {-3.28000 -42.79300 -16.86400} {-4.88000 -47.07220 -19.95350} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.88000 -47.07220 -19.95350} {-5.50222 -48.73633 -21.15497} radius 0.26000 resolution 10
graphics $m cylinder {-6.39400 -44.79700 -17.91700} {-8.01436 -49.13066 -21.04581} radius 0.13000 resolution 8 filled yes
graphics $m cone {-8.01436 -49.13066 -21.04581} {-8.64450 -50.81597 -22.26258} radius 0.26000 resolution 10
graphics $m cylinder {-9.32000 -46.56700 -16.18200} {-10.96339 -50.96224 -19.35528} radius 0.13000 resolution 8 filled yes
graphics $m cone {-10.96339 -50.96224 -19.35528} {-11.60248 -52.67150 -20.58933} radius 0.26000 resolution 10
graphics $m cylinder {-7.95800 -49.93900 -17.40800} {-9.58491 -54.29018 -20.54946} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.58491 -54.29018 -20.54946} {-10.21760 -55.98230 -21.77115} radius 0.26000 resolution 10
graphics $m cylinder {-4.45300 -49.20900 -16.02400} {-6.08746 -53.58036 -19.18004} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.08746 -53.58036 -19.18004} {-6.72308 -55.28034 -20.40739} radius 0.26000 resolution 10
graphics $m cylinder {-6.00400 -48.50400 -12.57700} {-7.65555 -52.92106 -15.76603} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.65555 -52.92106 -15.76603} {-8.29782 -54.63881 -17.00621} radius 0.26000 resolution 10
graphics $m cylinder {-8.10500 -51.72700 -12.73600} {-9.75441 -56.13834 -15.92090} radius 0.13000 resolution 8 filled yes
graphics $m cone {-9.75441 -56.13834 -15.92090} {-10.39584 -57.85386 -17.15947} radius 0.26000 resolution 10
graphics $m cylinder {-5.07500 -53.79600 -13.87000} {-6.70367 -58.15187 -17.01485} radius 0.13000 resolution 8 filled yes
graphics $m cone {-6.70367 -58.15187 -17.01485} {-7.33704 -59.84583 -18.23785} radius 0.26000 resolution 10
graphics $m cylinder {-2.85300 -52.35600 -11.09300} {-4.49116 -56.73726 -14.25619} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.49116 -56.73726 -14.25619} {-5.12823 -58.44109 -15.48631} radius 0.26000 resolution 10
graphics $m cylinder {-5.41800 -53.04600 -8.31700} {-7.05955 -57.43634 -11.48674} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.05955 -57.43634 -11.48674} {-7.69794 -59.14369 -12.71941} radius 0.26000 resolution 10
graphics $m cylinder {-6.11700 -56.57900 -9.65800} {-7.71449 -60.85148 -12.74264} radius 0.13000 resolution 8 filled yes
graphics $m cone {-7.71449 -60.85148 -12.74264} {-8.33573 -62.51300 -13.94223} radius 0.26000 resolution 10
graphics $m cylinder {-2.32900 -57.27500 -9.77800} {-3.83347 -61.29871 -12.68304} radius 0.13000 resolution 8 filled yes
graphics $m cone {-3.83347 -61.29871 -12.68304} {-4.41854 -62.86349 -13.81278} radius 0.26000 resolution 10
graphics $m cylinder {-1.62200 -56.00400 -6.22100} {-2.97897 -59.63322 -8.84123} radius 0.13000 resolution 8 filled yes
graphics $m cone {-2.97897 -59.63322 -8.84123} {-3.50668 -61.04459 -9.86020} radius 0.26000 resolution 10
graphics $m cylinder {-4.76000 -56.94600 -4.22200} {-5.53935 -59.03037 -5.72687} radius 0.13000 resolution 8 filled yes
graphics $m cone {-5.53935 -59.03037 -5.72687} {-5.84243 -59.84096 -6.31210} radius 0.26000 resolution 10
graphics $m cylinder {-3.94800 -60.29100 -2.66400} {-4.40671 -61.51782 -3.54974} radius 0.13000 resolution 8 filled yes
graphics $m cone {-4.40671 -61.51782 -3.54974} {-4.58510 -61.99492 -3.89419} radius 0.26000 resolution 10
graphics $m color gray
