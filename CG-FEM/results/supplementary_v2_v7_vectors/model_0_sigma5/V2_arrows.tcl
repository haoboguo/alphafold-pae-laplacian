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
graphics $m cylinder {-31.60500 -53.54400 1.05300} {-32.63863 -54.91016 1.33591} radius 0.13000 resolution 8 filled yes
graphics $m cone {-32.63863 -54.91016 1.33591} {-33.04059 -55.44145 1.44594} radius 0.26000 resolution 10
graphics $m cylinder {-29.99300 -51.01200 3.36800} {-31.44789 -52.93495 3.76622} radius 0.13000 resolution 8 filled yes
graphics $m cone {-31.44789 -52.93495 3.76622} {-32.01368 -53.68276 3.92108} radius 0.26000 resolution 10
graphics $m cylinder {-32.62500 -49.76800 5.82400} {-34.96077 -52.85522 6.46332} radius 0.13000 resolution 8 filled yes
graphics $m cone {-34.96077 -52.85522 6.46332} {-35.86912 -54.05580 6.71194} radius 0.26000 resolution 10
graphics $m cylinder {-33.49200 -46.04300 5.92200} {-36.71492 -50.30278 6.80414} radius 0.13000 resolution 8 filled yes
graphics $m cone {-36.71492 -50.30278 6.80414} {-37.96828 -51.95937 7.14720} radius 0.26000 resolution 10
graphics $m cylinder {-31.67400 -46.05400 9.30500} {-34.92540 -50.35143 10.19494} radius 0.13000 resolution 8 filled yes
graphics $m cone {-34.92540 -50.35143 10.19494} {-36.18984 -52.02265 10.54103} radius 0.26000 resolution 10
graphics $m cylinder {-28.50000 -47.56200 7.72600} {-31.77361 -51.88878 8.62202} radius 0.13000 resolution 8 filled yes
graphics $m cone {-31.77361 -51.88878 8.62202} {-33.04668 -53.57142 8.97047} radius 0.26000 resolution 10
graphics $m cylinder {-28.59400 -45.06900 4.79100} {-31.93641 -49.48672 5.70585} radius 0.13000 resolution 8 filled yes
graphics $m cone {-31.93641 -49.48672 5.70585} {-33.23624 -51.20472 6.06162} radius 0.26000 resolution 10
graphics $m cylinder {-29.16800 -42.06400 7.11900} {-32.55286 -46.53782 8.04547} radius 0.13000 resolution 8 filled yes
graphics $m cone {-32.55286 -46.53782 8.04547} {-33.86920 -48.27764 8.40576} radius 0.26000 resolution 10
graphics $m cylinder {-26.35700 -43.18300 9.48800} {-29.71709 -47.62408 10.40769} radius 0.13000 resolution 8 filled yes
graphics $m cone {-29.71709 -47.62408 10.40769} {-31.02379 -49.35116 10.76534} radius 0.26000 resolution 10
graphics $m cylinder {-24.02500 -43.68500 6.49900} {-27.35448 -48.08563 7.41031} radius 0.13000 resolution 8 filled yes
graphics $m cone {-27.35448 -48.08563 7.41031} {-28.64928 -49.79698 7.76471} radius 0.26000 resolution 10
graphics $m cylinder {-24.70000 -40.12900 5.20600} {-28.04978 -44.55646 6.12286} radius 0.13000 resolution 8 filled yes
graphics $m cone {-28.04978 -44.55646 6.12286} {-29.35248 -46.27824 6.47942} radius 0.26000 resolution 10
graphics $m cylinder {-24.23400 -38.69700 8.74900} {-27.59251 -43.13599 9.66825} radius 0.13000 resolution 8 filled yes
graphics $m cone {-27.59251 -43.13599 9.66825} {-28.89860 -44.86227 10.02574} radius 0.26000 resolution 10
graphics $m cylinder {-20.86900 -40.50700 9.13200} {-24.18254 -44.88656 10.03895} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.18254 -44.88656 10.03895} {-25.47114 -46.58972 10.39165} radius 0.26000 resolution 10
graphics $m cylinder {-19.67200 -39.40500 5.65700} {-22.93218 -43.71402 6.54934} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.93218 -43.71402 6.54934} {-24.20003 -45.38975 6.89636} radius 0.26000 resolution 10
graphics $m cylinder {-20.79300 -35.73000 6.03300} {-24.04304 -40.02562 6.92256} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.04304 -40.02562 6.92256} {-25.30694 -41.69614 7.26851} radius 0.26000 resolution 10
graphics $m cylinder {-19.49600 -35.25000 9.60700} {-22.74941 -39.55008 10.49749} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.74941 -39.55008 10.49749} {-24.01462 -41.22233 10.84379} radius 0.26000 resolution 10
graphics $m cylinder {-16.37700 -37.45700 8.95900} {-19.53735 -41.63407 9.82401} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.53735 -41.63407 9.82401} {-20.76637 -43.25849 10.16041} radius 0.26000 resolution 10
graphics $m cylinder {-17.13100 -39.49200 12.10800} {-20.28377 -43.65907 12.97094} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.28377 -43.65907 12.97094} {-21.50985 -45.27959 13.30653} radius 0.26000 resolution 10
graphics $m cylinder {-16.91600 -43.28900 12.40500} {-20.01632 -47.38674 13.25358} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.01632 -47.38674 13.25358} {-21.22200 -48.98030 13.58359} radius 0.26000 resolution 10
graphics $m cylinder {-20.13500 -45.27800 11.88400} {-23.25582 -49.40284 12.73820} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.25582 -49.40284 12.73820} {-24.46948 -51.00694 13.07039} radius 0.26000 resolution 10
graphics $m cylinder {-19.74900 -46.60600 15.47700} {-22.76681 -50.59468 16.30300} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.76681 -50.59468 16.30300} {-23.94040 -52.14583 16.62422} radius 0.26000 resolution 10
graphics $m cylinder {-20.11300 -42.98700 16.79300} {-23.24847 -47.13119 17.65120} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.24847 -47.13119 17.65120} {-24.46782 -48.74282 17.98495} radius 0.26000 resolution 10
graphics $m cylinder {-23.36600 -42.42700 14.77100} {-26.59950 -46.70076 15.65604} radius 0.13000 resolution 8 filled yes
graphics $m cone {-26.59950 -46.70076 15.65604} {-27.85697 -48.36278 16.00022} radius 0.26000 resolution 10
graphics $m cylinder {-25.72400 -43.68500 17.51500} {-28.92819 -47.92003 18.39202} radius 0.13000 resolution 8 filled yes
graphics $m cone {-28.92819 -47.92003 18.39202} {-30.17427 -49.56698 18.73308} radius 0.26000 resolution 10
graphics $m cylinder {-29.51600 -43.04600 17.28000} {-32.75397 -47.32568 18.16626} radius 0.13000 resolution 8 filled yes
graphics $m cone {-32.75397 -47.32568 18.16626} {-34.01319 -48.99000 18.51092} radius 0.26000 resolution 10
graphics $m cylinder {-29.45900 -40.63700 20.27600} {-32.62534 -44.82200 21.14265} radius 0.13000 resolution 8 filled yes
graphics $m cone {-32.62534 -44.82200 21.14265} {-33.85669 -46.44950 21.47969} radius 0.26000 resolution 10
graphics $m cylinder {-26.30200 -38.75500 19.17900} {-29.55549 -43.05518 20.06951} radius 0.13000 resolution 8 filled yes
graphics $m cone {-29.55549 -43.05518 20.06951} {-30.82073 -44.72747 20.41582} radius 0.26000 resolution 10
graphics $m cylinder {-26.66700 -34.97300 18.81200} {-29.93736 -39.29548 19.70713} radius 0.13000 resolution 8 filled yes
graphics $m cone {-29.93736 -39.29548 19.70713} {-31.20916 -40.97644 20.05523} radius 0.26000 resolution 10
graphics $m cylinder {-24.95400 -33.68500 15.65200} {-28.25469 -38.04757 16.55543} radius 0.13000 resolution 8 filled yes
graphics $m cone {-28.25469 -38.04757 16.55543} {-29.53829 -39.74412 16.90676} radius 0.26000 resolution 10
graphics $m cylinder {-23.52200 -30.64600 17.49500} {-26.76050 -34.92638 18.38141} radius 0.13000 resolution 8 filled yes
graphics $m cone {-26.76050 -34.92638 18.38141} {-28.01992 -36.59097 18.72612} radius 0.26000 resolution 10
graphics $m cylinder {-23.02700 -31.96200 21.06800} {-26.17852 -36.12741 21.93060} radius 0.13000 resolution 8 filled yes
graphics $m cone {-26.17852 -36.12741 21.93060} {-27.40411 -37.74729 22.26605} radius 0.26000 resolution 10
graphics $m cylinder {-21.95600 -35.59200 20.40400} {-25.15962 -39.82627 21.28086} radius 0.13000 resolution 8 filled yes
graphics $m cone {-25.15962 -39.82627 21.28086} {-26.40547 -41.47293 21.62186} radius 0.26000 resolution 10
graphics $m cylinder {-20.64000 -35.65500 16.78200} {-23.82516 -39.86487 17.65381} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.82516 -39.86487 17.65381} {-25.06384 -41.50205 17.99284} radius 0.26000 resolution 10
graphics $m cylinder {-18.94500 -32.20100 16.81200} {-22.01648 -36.26061 17.65269} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.01648 -36.26061 17.65269} {-23.21094 -37.83935 17.97963} radius 0.26000 resolution 10
graphics $m cylinder {-20.96200 -30.83300 13.85200} {-24.03384 -34.89309 14.69279} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.03384 -34.89309 14.69279} {-25.22844 -36.47201 15.01976} radius 0.26000 resolution 10
graphics $m cylinder {-21.23100 -27.07800 13.45400} {-24.32166 -31.16297 14.29994} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.32166 -31.16297 14.29994} {-25.52358 -32.75157 14.62892} radius 0.26000 resolution 10
graphics $m cylinder {-24.38300 -25.31900 12.15800} {-27.37722 -29.27651 12.97755} radius 0.13000 resolution 8 filled yes
graphics $m cone {-27.37722 -29.27651 12.97755} {-28.54164 -30.81554 13.29626} radius 0.26000 resolution 10
graphics $m cylinder {-23.04800 -25.63800 8.56600} {-26.13860 -29.72288 9.41192} radius 0.13000 resolution 8 filled yes
graphics $m cone {-26.13860 -29.72288 9.41192} {-27.34049 -31.31145 9.74089} radius 0.26000 resolution 10
graphics $m cylinder {-22.33200 -29.39100 8.87800} {-25.54302 -33.63505 9.75688} radius 0.13000 resolution 8 filled yes
graphics $m cone {-25.54302 -33.63505 9.75688} {-26.79174 -35.28551 10.09867} radius 0.26000 resolution 10
graphics $m cylinder {-25.97000 -29.72800 10.07200} {-29.18504 -33.97737 10.95198} radius 0.13000 resolution 8 filled yes
graphics $m cone {-29.18504 -33.97737 10.95198} {-30.43533 -35.62990 11.29420} radius 0.26000 resolution 10
graphics $m cylinder {-27.26200 -27.80800 6.99400} {-30.48452 -32.06726 7.87603} radius 0.13000 resolution 8 filled yes
graphics $m cone {-30.48452 -32.06726 7.87603} {-31.73773 -33.72363 8.21905} radius 0.26000 resolution 10
graphics $m cylinder {-24.98300 -29.79600 4.61600} {-28.24620 -34.10902 5.50917} radius 0.13000 resolution 8 filled yes
graphics $m cone {-28.24620 -34.10902 5.50917} {-29.51522 -35.78630 5.85651} radius 0.26000 resolution 10
graphics $m cylinder {-26.20000 -33.03600 6.26700} {-29.52193 -37.42664 7.17624} radius 0.13000 resolution 8 filled yes
graphics $m cone {-29.52193 -37.42664 7.17624} {-30.81380 -39.13412 7.52984} radius 0.26000 resolution 10
graphics $m cylinder {-29.87300 -32.03200 5.76500} {-33.18381 -36.40795 6.67120} radius 0.13000 resolution 8 filled yes
graphics $m cone {-33.18381 -36.40795 6.67120} {-34.47135 -38.10970 7.02361} radius 0.26000 resolution 10
graphics $m cylinder {-29.05000 -31.16600 2.10800} {-32.33777 -35.51150 3.00789} radius 0.13000 resolution 8 filled yes
graphics $m cone {-32.33777 -35.51150 3.00789} {-33.61635 -37.20141 3.35785} radius 0.26000 resolution 10
graphics $m cylinder {-27.30200 -34.56700 1.64300} {-30.64006 -38.97897 2.55666} radius 0.13000 resolution 8 filled yes
graphics $m cone {-30.64006 -38.97897 2.55666} {-31.93820 -40.69473 2.91197} radius 0.26000 resolution 10
graphics $m cylinder {-30.38300 -36.30000 3.16900} {-33.73960 -40.73646 4.08773} radius 0.13000 resolution 8 filled yes
graphics $m cone {-33.73960 -40.73646 4.08773} {-35.04494 -42.46176 4.44502} radius 0.26000 resolution 10
graphics $m cylinder {-32.64600 -34.41000 0.69800} {-35.95016 -38.77716 1.60238} radius 0.13000 resolution 8 filled yes
graphics $m cone {-35.95016 -38.77716 1.60238} {-37.23511 -40.47550 1.95408} radius 0.26000 resolution 10
graphics $m cylinder {-30.44300 -35.51100 -2.23300} {-33.70161 -39.81796 -1.34109} radius 0.13000 resolution 8 filled yes
graphics $m cone {-33.70161 -39.81796 -1.34109} {-34.96885 -41.49288 -0.99423} radius 0.26000 resolution 10
graphics $m cylinder {-30.07400 -39.18800 -1.14500} {-33.36855 -43.54245 -0.24325} radius 0.13000 resolution 8 filled yes
graphics $m cone {-33.36855 -43.54245 -0.24325} {-34.64976 -45.23585 0.10743} radius 0.26000 resolution 10
graphics $m cylinder {-33.81100 -39.59400 -0.35800} {-37.10516 -43.94794 0.54364} radius 0.13000 resolution 8 filled yes
graphics $m cone {-37.10516 -43.94794 0.54364} {-38.38622 -45.64114 0.89428} radius 0.26000 resolution 10
graphics $m cylinder {-35.11300 -37.30200 -3.18200} {-38.26420 -41.46699 -2.31949} radius 0.13000 resolution 8 filled yes
graphics $m cone {-38.26420 -41.46699 -2.31949} {-39.48967 -43.08671 -1.98407} radius 0.26000 resolution 10
graphics $m cylinder {-37.18000 -35.22300 -0.69200} {-40.22526 -39.24796 0.14152} radius 0.13000 resolution 8 filled yes
graphics $m cone {-40.22526 -39.24796 0.14152} {-41.40953 -40.81323 0.46566} radius 0.26000 resolution 10
graphics $m cylinder {-37.41500 -31.54800 0.31900} {-40.49784 -35.62263 1.16280} radius 0.13000 resolution 8 filled yes
graphics $m cone {-40.49784 -35.62263 1.16280} {-41.69672 -37.20721 1.49094} radius 0.26000 resolution 10
graphics $m cylinder {-36.97000 -30.84500 4.05500} {-40.15589 -35.05584 4.92701} radius 0.13000 resolution 8 filled yes
graphics $m cone {-40.15589 -35.05584 4.92701} {-41.39485 -36.69339 5.26612} radius 0.26000 resolution 10
graphics $m cylinder {-38.66700 -27.50600 5.00100} {-41.80551 -31.65421 5.86004} radius 0.13000 resolution 8 filled yes
graphics $m cone {-41.80551 -31.65421 5.86004} {-43.02604 -33.26741 6.19411} radius 0.26000 resolution 10
graphics $m cylinder {-36.44300 -25.14600 7.09200} {-39.53910 -29.23816 7.93943} radius 0.13000 resolution 8 filled yes
graphics $m cone {-39.53910 -29.23816 7.93943} {-40.74314 -30.82955 8.26899} radius 0.26000 resolution 10
graphics $m cylinder {-38.87200 -25.38300 10.09200} {-41.96307 -29.46850 10.93805} radius 0.13000 resolution 8 filled yes
graphics $m cone {-41.96307 -29.46850 10.93805} {-43.16515 -31.05731 11.26707} radius 0.26000 resolution 10
graphics $m cylinder {-38.39600 -29.19800 10.07100} {-41.58986 -33.41936 10.94519} radius 0.13000 resolution 8 filled yes
graphics $m cone {-41.58986 -33.41936 10.94519} {-42.83191 -35.06101 11.28515} radius 0.26000 resolution 10
graphics $m cylinder {-34.64200 -29.04900 9.25000} {-37.84879 -33.28746 10.12773} radius 0.13000 resolution 8 filled yes
graphics $m cone {-37.84879 -33.28746 10.12773} {-39.09587 -34.93575 10.46906} radius 0.26000 resolution 10
graphics $m cylinder {-34.11800 -26.92400 12.44700} {-37.31018 -31.14314 13.32073} radius 0.13000 resolution 8 filled yes
graphics $m cone {-37.31018 -31.14314 13.32073} {-38.55158 -32.78392 13.66051} radius 0.26000 resolution 10
graphics $m cylinder {-35.62700 -29.87900 14.46200} {-38.84921 -34.13784 15.34395} radius 0.13000 resolution 8 filled yes
graphics $m cone {-38.84921 -34.13784 15.34395} {-40.10229 -35.79406 15.68693} radius 0.26000 resolution 10
graphics $m cylinder {-33.22700 -32.44400 12.87900} {-36.51417 -36.78870 13.77873} radius 0.13000 resolution 8 filled yes
graphics $m cone {-36.51417 -36.78870 13.77873} {-37.79252 -38.47831 14.12862} radius 0.26000 resolution 10
graphics $m cylinder {-30.61200 -32.07300 15.66500} {-33.88501 -36.39899 16.56085} radius 0.13000 resolution 8 filled yes
graphics $m cone {-33.88501 -36.39899 16.56085} {-35.15785 -38.08131 16.90924} radius 0.26000 resolution 10
graphics $m cylinder {-30.07000 -35.81900 16.37300} {-33.38188 -40.19636 17.27949} radius 0.13000 resolution 8 filled yes
graphics $m cone {-33.38188 -40.19636 17.27949} {-34.66983 -41.89866 17.63201} radius 0.26000 resolution 10
graphics $m cylinder {-29.49800 -39.01500 14.33500} {-32.85596 -43.45326 15.25410} radius 0.13000 resolution 8 filled yes
graphics $m cone {-32.85596 -43.45326 15.25410} {-34.16183 -45.17925 15.61153} radius 0.26000 resolution 10
graphics $m cylinder {-32.92900 -40.31300 15.47200} {-36.25268 -44.70595 16.38172} radius 0.13000 resolution 8 filled yes
graphics $m cone {-36.25268 -44.70595 16.38172} {-37.54522 -46.41433 16.73550} radius 0.26000 resolution 10
graphics $m cylinder {-34.68800 -37.07700 14.40300} {-38.02764 -41.49105 15.31709} radius 0.13000 resolution 8 filled yes
graphics $m cone {-38.02764 -41.49105 15.31709} {-39.32639 -43.20762 15.67257} radius 0.26000 resolution 10
graphics $m cylinder {-33.16500 -37.45800 10.89300} {-36.54111 -41.92025 11.81707} radius 0.13000 resolution 8 filled yes
graphics $m cone {-36.54111 -41.92025 11.81707} {-37.85404 -43.65557 12.17643} radius 0.26000 resolution 10
graphics $m cylinder {-34.22000 -41.15600 10.71500} {-37.59265 -45.61368 11.63812} radius 0.13000 resolution 8 filled yes
graphics $m cone {-37.59265 -45.61368 11.63812} {-38.90424 -47.34722 11.99712} radius 0.26000 resolution 10
graphics $m cylinder {-37.75900 -40.34400 11.96400} {-41.08508 -44.74012 12.87438} radius 0.13000 resolution 8 filled yes
graphics $m cone {-41.08508 -44.74012 12.87438} {-42.37855 -46.44973 13.22841} radius 0.26000 resolution 10
graphics $m cylinder {-38.15300 -37.48000 9.45200} {-41.50320 -41.90801 10.36898} radius 0.13000 resolution 8 filled yes
graphics $m cone {-41.50320 -41.90801 10.36898} {-42.80606 -43.63002 10.72558} radius 0.26000 resolution 10
graphics $m cylinder {-37.01900 -39.58800 6.45200} {-40.37549 -44.02432 7.37070} radius 0.13000 resolution 8 filled yes
graphics $m cone {-40.37549 -44.02432 7.37070} {-41.68079 -45.74955 7.72797} radius 0.26000 resolution 10
graphics $m cylinder {-39.21100 -42.55000 7.54600} {-42.47163 -46.85963 8.43846} radius 0.13000 resolution 8 filled yes
graphics $m cone {-42.47163 -46.85963 8.43846} {-43.73966 -48.53559 8.78553} radius 0.26000 resolution 10
graphics $m cylinder {-42.22600 -40.17900 7.92400} {-45.29236 -44.23185 8.76329} radius 0.13000 resolution 8 filled yes
graphics $m cone {-45.29236 -44.23185 8.76329} {-46.48483 -45.80796 9.08968} radius 0.26000 resolution 10
graphics $m cylinder {-41.77700 -38.48800 4.50800} {-44.53200 -42.12932 5.26207} radius 0.13000 resolution 8 filled yes
graphics $m cone {-44.53200 -42.12932 5.26207} {-45.60339 -43.54539 5.55532} radius 0.26000 resolution 10
graphics $m cylinder {-40.46000 -41.28000 2.23600} {-42.03053 -43.35579 2.66587} radius 0.13000 resolution 8 filled yes
graphics $m cone {-42.03053 -43.35579 2.66587} {-42.64129 -44.16304 2.83304} radius 0.26000 resolution 10
graphics $m cylinder {-43.53400 -42.70100 0.54800} {-44.45541 -43.91884 0.80020} radius 0.13000 resolution 8 filled yes
graphics $m cone {-44.45541 -43.91884 0.80020} {-44.81373 -44.39244 0.89827} radius 0.26000 resolution 10
graphics $m cylinder {11.91800 36.32900 -46.79100} {12.83521 37.54129 -47.04205} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.83521 37.54129 -47.04205} {13.19191 38.01274 -47.13968} radius 0.26000 resolution 10
graphics $m cylinder {13.45600 33.09800 -45.43800} {14.69078 34.73003 -45.77597} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.69078 34.73003 -45.77597} {15.17098 35.36471 -45.90740} radius 0.26000 resolution 10
graphics $m cylinder {14.71300 35.30800 -42.55800} {15.95922 36.95515 -42.89910} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.95922 36.95515 -42.89910} {16.44386 37.59571 -43.03175} radius 0.26000 resolution 10
graphics $m cylinder {11.14500 36.56400 -41.80700} {12.39851 38.22078 -42.15010} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.39851 38.22078 -42.15010} {12.88598 38.86508 -42.28352} radius 0.26000 resolution 10
graphics $m cylinder {9.70500 32.99800 -41.94900} {10.98373 34.68812 -42.29900} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.98373 34.68812 -42.29900} {11.48101 35.34538 -42.43511} radius 0.26000 resolution 10
graphics $m cylinder {12.48900 31.57200 -39.71200} {13.78277 33.28200 -40.06612} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.78277 33.28200 -40.06612} {14.28591 33.94700 -40.20383} radius 0.26000 resolution 10
graphics $m cylinder {12.09500 34.43300 -37.17100} {13.37978 36.13111 -37.52266} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.37978 36.13111 -37.52266} {13.87942 36.79149 -37.65941} radius 0.26000 resolution 10
graphics $m cylinder {8.30500 33.91500 -37.16100} {9.57879 35.59859 -37.50965} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.57879 35.59859 -37.50965} {10.07415 36.25332 -37.64523} radius 0.26000 resolution 10
graphics $m cylinder {8.69000 30.16500 -36.39700} {9.97123 31.85842 -36.74768} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.97123 31.85842 -36.74768} {10.46949 32.51697 -36.88406} radius 0.26000 resolution 10
graphics $m cylinder {11.29200 30.93600 -33.66400} {12.57709 32.63452 -34.01574} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.57709 32.63452 -34.01574} {13.07685 33.29506 -34.15253} radius 0.26000 resolution 10
graphics $m cylinder {8.94100 33.48800 -32.02300} {10.20836 35.16308 -32.36989} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.20836 35.16308 -32.36989} {10.70122 35.81450 -32.50479} radius 0.26000 resolution 10
graphics $m cylinder {5.92700 31.11000 -32.20900} {7.17456 32.75892 -32.55047} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.17456 32.75892 -32.55047} {7.65973 33.40017 -32.68326} radius 0.26000 resolution 10
graphics $m cylinder {7.83400 28.00300 -30.93000} {9.07857 29.64797 -31.27065} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.07857 29.64797 -31.27065} {9.56258 30.28768 -31.40313} radius 0.26000 resolution 10
graphics $m cylinder {9.68600 29.78600 -28.08400} {10.93207 31.43295 -28.42506} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.93207 31.43295 -28.42506} {11.41665 32.07343 -28.55769} radius 0.26000 resolution 10
graphics $m cylinder {6.64900 32.06900 -27.30400} {7.85988 33.66944 -27.63543} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.85988 33.66944 -27.63543} {8.33078 34.29184 -27.76432} radius 0.26000 resolution 10
graphics $m cylinder {8.91200 35.14900 -27.42400} {10.11919 36.74455 -27.75442} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.11919 36.74455 -27.75442} {10.58865 37.36505 -27.88291} radius 0.26000 resolution 10
graphics $m cylinder {8.04400 38.46100 -29.09600} {9.23299 40.03250 -29.42144} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.23299 40.03250 -29.42144} {9.69537 40.64364 -29.54800} radius 0.26000 resolution 10
graphics $m cylinder {9.27200 39.00300 -32.67200} {10.46838 40.58426 -32.99946} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.46838 40.58426 -32.99946} {10.93363 41.19920 -33.12680} radius 0.26000 resolution 10
graphics $m cylinder {11.27500 42.03000 -31.39200} {12.43536 43.56366 -31.70960} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.43536 43.56366 -31.70960} {12.88661 44.16008 -31.83311} radius 0.26000 resolution 10
graphics $m cylinder {13.35800 39.63300 -29.17300} {14.55969 41.22130 -29.50191} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.55969 41.22130 -29.50191} {15.02702 41.83897 -29.62983} radius 0.26000 resolution 10
graphics $m cylinder {14.14300 37.30500 -32.16900} {15.38071 38.94089 -32.50777} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.38071 38.94089 -32.50777} {15.86204 39.57708 -32.63951} radius 0.26000 resolution 10
graphics $m cylinder {17.34000 39.12100 -33.23100} {18.56731 40.74315 -33.56692} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.56731 40.74315 -33.56692} {19.04459 41.37398 -33.69756} radius 0.26000 resolution 10
graphics $m cylinder {19.78300 37.49600 -35.72500} {21.02186 39.13342 -36.06409} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.02186 39.13342 -36.06409} {21.50364 39.77019 -36.19595} radius 0.26000 resolution 10
graphics $m cylinder {22.50400 37.08900 -33.04300} {23.71736 38.69272 -33.37511} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.71736 38.69272 -33.37511} {24.18922 39.31638 -33.50426} radius 0.26000 resolution 10
graphics $m cylinder {20.13300 35.80900 -30.31400} {21.37883 37.45563 -30.65499} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.37883 37.45563 -30.65499} {21.86332 38.09599 -30.78760} radius 0.26000 resolution 10
graphics $m cylinder {21.03800 32.43000 -28.78400} {22.28871 34.08308 -29.12633} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.28871 34.08308 -29.12633} {22.77510 34.72595 -29.25946} radius 0.26000 resolution 10
graphics $m cylinder {17.96500 30.20400 -28.36300} {19.22764 31.87286 -28.70860} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.22764 31.87286 -28.70860} {19.71867 32.52185 -28.84300} radius 0.26000 resolution 10
graphics $m cylinder {19.11700 29.04000 -24.89600} {20.35747 30.67954 -25.23553} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.35747 30.67954 -25.23553} {20.83987 31.31714 -25.36756} radius 0.26000 resolution 10
graphics $m cylinder {21.04100 32.08200 -23.56400} {22.24921 33.67891 -23.89470} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.24921 33.67891 -23.89470} {22.71907 34.29993 -24.02330} radius 0.26000 resolution 10
graphics $m cylinder {18.97400 34.98500 -25.00200} {20.20122 36.60704 -25.33790} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.20122 36.60704 -25.33790} {20.67847 37.23783 -25.46853} radius 0.26000 resolution 10
graphics $m cylinder {15.49800 33.51800 -25.78600} {16.71666 35.12872 -26.11956} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.71666 35.12872 -26.11956} {17.19058 35.75511 -26.24927} radius 0.26000 resolution 10
graphics $m cylinder {15.26500 31.15900 -22.75600} {16.44189 32.71452 -23.07813} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.44189 32.71452 -23.07813} {16.89957 33.31944 -23.20340} radius 0.26000 resolution 10
graphics $m cylinder {14.78700 27.98900 -24.85600} {15.96539 29.54649 -25.17854} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.96539 29.54649 -25.17854} {16.42365 30.15219 -25.30397} radius 0.26000 resolution 10
graphics $m cylinder {15.60300 24.65100 -23.26000} {16.78778 26.21694 -23.58429} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.78778 26.21694 -23.58429} {17.24853 26.82592 -23.71040} radius 0.26000 resolution 10
graphics $m cylinder {17.14000 21.70700 -25.18700} {18.29236 23.23010 -25.50241} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.29236 23.23010 -25.50241} {18.74050 23.82241 -25.62507} radius 0.26000 resolution 10
graphics $m cylinder {13.61000 20.46600 -26.06400} {14.79879 22.03724 -26.38938} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.79879 22.03724 -26.38938} {15.26109 22.64827 -26.51592} radius 0.26000 resolution 10
graphics $m cylinder {12.44800 23.88200 -27.37500} {13.67803 25.50774 -27.71167} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.67803 25.50774 -27.71167} {14.15637 26.13998 -27.84260} radius 0.26000 resolution 10
graphics $m cylinder {15.57700 23.82100 -29.60400} {16.81025 25.45101 -29.94155} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.81025 25.45101 -29.94155} {17.28985 26.08490 -30.07282} radius 0.26000 resolution 10
graphics $m cylinder {14.66400 20.32700 -30.94400} {15.90057 21.96140 -31.28246} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.90057 21.96140 -31.28246} {16.38146 22.59699 -31.41408} radius 0.26000 resolution 10
graphics $m cylinder {10.98900 21.33100 -31.47000} {12.23937 22.98364 -31.81224} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.23937 22.98364 -31.81224} {12.72563 23.62633 -31.94533} radius 0.26000 resolution 10
graphics $m cylinder {12.16900 24.51400 -33.26400} {13.44092 26.19511 -33.61213} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.44092 26.19511 -33.61213} {13.93555 26.84887 -33.74752} radius 0.26000 resolution 10
graphics $m cylinder {14.43300 22.47400 -35.60300} {15.70105 24.15000 -35.95008} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.70105 24.15000 -35.95008} {16.19418 24.80178 -36.08505} radius 0.26000 resolution 10
graphics $m cylinder {11.47400 20.10500 -36.26500} {12.73287 21.76887 -36.60956} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.73287 21.76887 -36.60956} {13.22243 22.41593 -36.74356} radius 0.26000 resolution 10
graphics $m cylinder {9.17400 23.10400 -37.01000} {10.45070 24.79143 -37.35944} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.45070 24.79143 -37.35944} {10.94719 25.44765 -37.49534} radius 0.26000 resolution 10
graphics $m cylinder {11.84700 24.49800 -39.40600} {13.13124 26.19540 -39.75751} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.13124 26.19540 -39.75751} {13.63067 26.85550 -39.89420} radius 0.26000 resolution 10
graphics $m cylinder {12.00700 21.08500 -41.18200} {13.27187 22.75679 -41.52820} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.27187 22.75679 -41.52820} {13.76376 23.40693 -41.66284} radius 0.26000 resolution 10
graphics $m cylinder {8.18400 21.06100 -41.55500} {9.43131 22.70958 -41.89640} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.43131 22.70958 -41.89640} {9.91637 23.35070 -42.02917} radius 0.26000 resolution 10
graphics $m cylinder {7.83400 24.73000 -42.70900} {9.09545 26.39727 -43.05427} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.09545 26.39727 -43.05427} {9.58601 27.04565 -43.18854} radius 0.26000 resolution 10
graphics $m cylinder {10.72200 24.48400 -45.22500} {11.98304 26.15073 -45.57016} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.98304 26.15073 -45.57016} {12.47344 26.79890 -45.70438} radius 0.26000 resolution 10
graphics $m cylinder {10.09800 20.81300 -46.26900} {11.30563 22.40915 -46.59954} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.30563 22.40915 -46.59954} {11.77527 23.02987 -46.72808} radius 0.26000 resolution 10
graphics $m cylinder {13.74200 19.85100 -45.48900} {14.90924 21.39375 -45.80848} radius 0.13000 resolution 8 filled yes
graphics $m cone {14.90924 21.39375 -45.80848} {15.36316 21.99371 -45.93273} radius 0.26000 resolution 10
graphics $m cylinder {15.51900 17.29900 -43.25900} {16.70114 18.86145 -43.58256} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.70114 18.86145 -43.58256} {17.16086 19.46907 -43.70839} radius 0.26000 resolution 10
graphics $m cylinder {18.09600 18.77900 -40.83200} {19.31652 20.39217 -41.16607} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.31652 20.39217 -41.16607} {19.79116 21.01952 -41.29598} radius 0.26000 resolution 10
graphics $m cylinder {20.69800 16.09500 -39.84100} {21.90009 17.68382 -40.17002} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.90009 17.68382 -40.17002} {22.36757 18.30170 -40.29798} radius 0.26000 resolution 10
graphics $m cylinder {21.36100 15.84800 -36.04400} {22.54555 17.41364 -36.36822} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.54555 17.41364 -36.36822} {23.00621 18.02249 -36.49431} radius 0.26000 resolution 10
graphics $m cylinder {25.03400 16.95800 -36.53100} {26.21856 18.52365 -36.85522} radius 0.13000 resolution 8 filled yes
graphics $m cone {26.21856 18.52365 -36.85522} {26.67923 19.13252 -36.98131} radius 0.26000 resolution 10
graphics $m cylinder {23.75600 20.16900 -38.21300} {24.97910 21.78559 -38.54778} radius 0.13000 resolution 8 filled yes
graphics $m cone {24.97910 21.78559 -38.54778} {25.45476 22.41427 -38.67797} radius 0.26000 resolution 10
graphics $m cylinder {20.76900 20.61700 -35.83100} {21.99639 22.23926 -36.16695} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.99639 22.23926 -36.16695} {22.47370 22.87013 -36.29759} radius 0.26000 resolution 10
graphics $m cylinder {23.25400 20.68600 -32.86300} {24.47455 22.29922 -33.19707} radius 0.13000 resolution 8 filled yes
graphics $m cone {24.47455 22.29922 -33.19707} {24.94921 22.92658 -33.32699} radius 0.26000 resolution 10
graphics $m cylinder {24.95700 23.72600 -34.56500} {26.18988 25.35551 -34.90245} radius 0.13000 resolution 8 filled yes
graphics $m cone {26.18988 25.35551 -34.90245} {26.66933 25.98921 -35.03368} radius 0.26000 resolution 10
graphics $m cylinder {21.62300 25.62000 -34.92500} {22.88063 27.28223 -35.26922} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.88063 27.28223 -35.26922} {23.36971 27.92865 -35.40309} radius 0.26000 resolution 10
graphics $m cylinder {22.03300 27.43000 -31.56300} {23.28463 29.08430 -31.90558} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.28463 29.08430 -31.90558} {23.77137 29.72763 -32.03881} radius 0.26000 resolution 10
graphics $m cylinder {21.26900 30.99700 -32.79900} {22.53618 32.67185 -33.14584} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.53618 32.67185 -33.14584} {23.02897 33.32318 -33.28072} radius 0.26000 resolution 10
graphics $m cylinder {18.63700 32.70200 -34.99800} {19.92184 34.40019 -35.34967} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.92184 34.40019 -35.34967} {20.42150 35.06060 -35.48643} radius 0.26000 resolution 10
graphics $m cylinder {21.36300 33.45300 -37.59800} {22.63500 35.13422 -37.94616} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.63500 35.13422 -37.94616} {23.12967 35.78803 -38.08155} radius 0.26000 resolution 10
graphics $m cylinder {22.53100 29.80100 -37.67000} {23.80912 31.49031 -38.01983} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.80912 31.49031 -38.01983} {24.30616 32.14726 -38.15588} radius 0.26000 resolution 10
graphics $m cylinder {18.92200 28.69900 -38.41300} {20.21315 30.40554 -38.76640} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.21315 30.40554 -38.76640} {20.71527 31.06919 -38.90383} radius 0.26000 resolution 10
graphics $m cylinder {18.56100 31.35900 -41.17700} {19.85037 33.06317 -41.52991} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.85037 33.06317 -41.52991} {20.35178 33.72590 -41.66715} radius 0.26000 resolution 10
graphics $m cylinder {21.96300 30.41800 -42.70300} {23.23571 32.10016 -43.05135} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.23571 32.10016 -43.05135} {23.73066 32.75434 -43.18682} radius 0.26000 resolution 10
graphics $m cylinder {21.11900 26.67400 -42.66700} {22.40019 28.36737 -43.01767} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.40019 28.36737 -43.01767} {22.89843 29.02590 -43.15405} radius 0.26000 resolution 10
graphics $m cylinder {17.70300 27.14900 -44.35300} {18.98661 28.84556 -44.70434} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.98661 28.84556 -44.70434} {19.48579 29.50534 -44.84097} radius 0.26000 resolution 10
graphics $m cylinder {19.18300 29.55700 -46.95100} {20.43093 31.20640 -47.29257} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.43093 31.20640 -47.29257} {20.91623 31.84783 -47.42540} radius 0.26000 resolution 10
graphics $m cylinder {21.99300 27.02200 -47.69500} {23.17036 28.57813 -48.01725} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.17036 28.57813 -48.01725} {23.62822 29.18329 -48.14257} radius 0.26000 resolution 10
graphics $m cylinder {19.65200 23.99900 -48.08300} {20.71809 25.40807 -48.37480} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.71809 25.40807 -48.37480} {21.13269 25.95604 -48.48828} radius 0.26000 resolution 10
graphics $m color gray
