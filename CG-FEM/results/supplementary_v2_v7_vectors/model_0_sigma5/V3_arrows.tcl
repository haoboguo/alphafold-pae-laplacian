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
graphics $m cylinder {-32.62500 -49.76800 5.82400} {-33.09814 -50.15527 4.79292} radius 0.13000 resolution 8 filled yes
graphics $m cone {-33.09814 -50.15527 4.79292} {-33.28214 -50.30587 4.39194} radius 0.26000 resolution 10
graphics $m cylinder {-33.49200 -46.04300 5.92200} {-34.16328 -46.59245 4.45913} radius 0.13000 resolution 8 filled yes
graphics $m cone {-34.16328 -46.59245 4.45913} {-34.42433 -46.80612 3.89023} radius 0.26000 resolution 10
graphics $m cylinder {-31.67400 -46.05400 9.30500} {-32.35162 -46.60864 7.82829} radius 0.13000 resolution 8 filled yes
graphics $m cone {-32.35162 -46.60864 7.82829} {-32.61514 -46.82434 7.25402} radius 0.26000 resolution 10
graphics $m cylinder {-28.50000 -47.56200 7.72600} {-29.18259 -48.12071 6.23847} radius 0.13000 resolution 8 filled yes
graphics $m cone {-29.18259 -48.12071 6.23847} {-29.44804 -48.33798 5.65999} radius 0.26000 resolution 10
graphics $m cylinder {-28.59400 -45.06900 4.79100} {-29.29194 -45.64027 3.27002} radius 0.13000 resolution 8 filled yes
graphics $m cone {-29.29194 -45.64027 3.27002} {-29.56336 -45.86243 2.67852} radius 0.26000 resolution 10
graphics $m cylinder {-29.16800 -42.06400 7.11900} {-29.87538 -42.64300 5.57745} radius 0.13000 resolution 8 filled yes
graphics $m cone {-29.87538 -42.64300 5.57745} {-30.15047 -42.86816 4.97796} radius 0.26000 resolution 10
graphics $m cylinder {-26.35700 -43.18300 9.48800} {-27.05888 -43.75749 7.95844} radius 0.13000 resolution 8 filled yes
graphics $m cone {-27.05888 -43.75749 7.95844} {-27.33183 -43.98091 7.36362} radius 0.26000 resolution 10
graphics $m cylinder {-24.02500 -43.68500 6.49900} {-24.72004 -44.25390 4.98435} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.72004 -44.25390 4.98435} {-24.99033 -44.47513 4.39532} radius 0.26000 resolution 10
graphics $m cylinder {-24.70000 -40.12900 5.20600} {-25.39954 -40.70158 3.68155} radius 0.13000 resolution 8 filled yes
graphics $m cone {-25.39954 -40.70158 3.68155} {-25.67158 -40.92425 3.08870} radius 0.26000 resolution 10
graphics $m cylinder {-24.23400 -38.69700 8.74900} {-24.93547 -39.27116 7.22033} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.93547 -39.27116 7.22033} {-25.20826 -39.49444 6.62585} radius 0.26000 resolution 10
graphics $m cylinder {-20.86900 -40.50700 9.13200} {-21.56042 -41.07294 7.62522} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.56042 -41.07294 7.62522} {-21.82931 -41.29302 7.03925} radius 0.26000 resolution 10
graphics $m cylinder {-19.67200 -39.40500 5.65700} {-20.35153 -39.96120 4.17615} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.35153 -39.96120 4.17615} {-20.61579 -40.17750 3.60026} radius 0.26000 resolution 10
graphics $m cylinder {-20.79300 -35.73000 6.03300} {-21.47020 -36.28430 4.55721} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.47020 -36.28430 4.55721} {-21.73356 -36.49986 3.98329} radius 0.26000 resolution 10
graphics $m cylinder {-19.49600 -35.25000 9.60700} {-20.17396 -35.80492 8.12956} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.17396 -35.80492 8.12956} {-20.43761 -36.02072 7.55500} radius 0.26000 resolution 10
graphics $m cylinder {-16.37700 -37.45700 8.95900} {-17.03424 -37.99495 7.52673} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.03424 -37.99495 7.52673} {-17.28983 -38.20416 6.96973} radius 0.26000 resolution 10
graphics $m cylinder {-17.13100 -39.49200 12.10800} {-17.78655 -40.02857 10.67941} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.78655 -40.02857 10.67941} {-18.04148 -40.23724 10.12385} radius 0.26000 resolution 10
graphics $m cylinder {-16.91600 -43.28900 12.40500} {-17.55989 -43.81603 11.00182} radius 0.13000 resolution 8 filled yes
graphics $m cone {-17.55989 -43.81603 11.00182} {-17.81029 -44.02098 10.45614} radius 0.26000 resolution 10
graphics $m cylinder {-20.13500 -45.27800 11.88400} {-20.78346 -45.80877 10.47085} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.78346 -45.80877 10.47085} {-21.03564 -46.01518 9.92129} radius 0.26000 resolution 10
graphics $m cylinder {-19.74900 -46.60600 15.47700} {-20.37446 -47.11794 14.11398} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.37446 -47.11794 14.11398} {-20.61769 -47.31703 13.58392} radius 0.26000 resolution 10
graphics $m cylinder {-20.11300 -42.98700 16.79300} {-20.76473 -43.52044 15.37273} radius 0.13000 resolution 8 filled yes
graphics $m cone {-20.76473 -43.52044 15.37273} {-21.01818 -43.72790 14.82040} radius 0.26000 resolution 10
graphics $m cylinder {-23.36600 -42.42700 14.77100} {-24.03960 -42.97835 13.30306} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.03960 -42.97835 13.30306} {-24.30156 -43.19276 12.73219} radius 0.26000 resolution 10
graphics $m cylinder {-25.72400 -43.68500 17.51500} {-26.39106 -44.23100 16.06132} radius 0.13000 resolution 8 filled yes
graphics $m cone {-26.39106 -44.23100 16.06132} {-26.65047 -44.44333 15.49600} radius 0.26000 resolution 10
graphics $m cylinder {-29.51600 -43.04600 17.28000} {-30.19061 -43.59818 15.80986} radius 0.13000 resolution 8 filled yes
graphics $m cone {-30.19061 -43.59818 15.80986} {-30.45296 -43.81291 15.23814} radius 0.26000 resolution 10
graphics $m cylinder {-29.45900 -40.63700 20.27600} {-30.11762 -41.17609 18.84071} radius 0.13000 resolution 8 filled yes
graphics $m cone {-30.11762 -41.17609 18.84071} {-30.37375 -41.38573 18.28255} radius 0.26000 resolution 10
graphics $m cylinder {-26.30200 -38.75500 19.17900} {-26.98007 -39.31001 17.70132} radius 0.13000 resolution 8 filled yes
graphics $m cone {-26.98007 -39.31001 17.70132} {-27.24376 -39.52584 17.12667} radius 0.26000 resolution 10
graphics $m cylinder {-26.66700 -34.97300 18.81200} {-27.34882 -35.53108 17.32614} radius 0.13000 resolution 8 filled yes
graphics $m cone {-27.34882 -35.53108 17.32614} {-27.61398 -35.74811 16.74831} radius 0.26000 resolution 10
graphics $m cylinder {-24.95400 -33.68500 15.65200} {-25.64255 -34.24859 14.15149} radius 0.13000 resolution 8 filled yes
graphics $m cone {-25.64255 -34.24859 14.15149} {-25.91032 -34.46776 13.56796} radius 0.26000 resolution 10
graphics $m cylinder {-23.52200 -30.64600 17.49500} {-24.19668 -31.19823 16.02471} radius 0.13000 resolution 8 filled yes
graphics $m cone {-24.19668 -31.19823 16.02471} {-24.45906 -31.41299 15.45293} radius 0.26000 resolution 10
graphics $m cylinder {-23.02700 -31.96200 21.06800} {-23.68231 -32.49838 19.63992} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.68231 -32.49838 19.63992} {-23.93715 -32.70697 19.08456} radius 0.26000 resolution 10
graphics $m cylinder {-21.95600 -35.59200 20.40400} {-22.62293 -36.13789 18.95059} radius 0.13000 resolution 8 filled yes
graphics $m cone {-22.62293 -36.13789 18.95059} {-22.88230 -36.35018 18.38537} radius 0.26000 resolution 10
graphics $m cylinder {-20.64000 -35.65500 16.78200} {-21.30277 -36.19749 15.33766} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.30277 -36.19749 15.33766} {-21.56052 -36.40845 14.77597} radius 0.26000 resolution 10
graphics $m cylinder {-18.94500 -32.20100 16.81200} {-19.58239 -32.72271 15.42296} radius 0.13000 resolution 8 filled yes
graphics $m cone {-19.58239 -32.72271 15.42296} {-19.83027 -32.92560 14.88278} radius 0.26000 resolution 10
graphics $m cylinder {-20.96200 -30.83300 13.85200} {-21.59941 -31.35473 12.46294} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.59941 -31.35473 12.46294} {-21.84729 -31.55762 11.92274} radius 0.26000 resolution 10
graphics $m cylinder {-21.23100 -27.07800 13.45400} {-21.87263 -27.60318 12.05573} radius 0.13000 resolution 8 filled yes
graphics $m cone {-21.87263 -27.60318 12.05573} {-22.12216 -27.80742 11.51195} radius 0.26000 resolution 10
graphics $m cylinder {-24.38300 -25.31900 12.15800} {-25.00309 -25.82655 10.80668} radius 0.13000 resolution 8 filled yes
graphics $m cone {-25.00309 -25.82655 10.80668} {-25.24423 -26.02393 10.28117} radius 0.26000 resolution 10
graphics $m cylinder {-23.04800 -25.63800 8.56600} {-23.68943 -26.16302 7.16816} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.68943 -26.16302 7.16816} {-23.93888 -26.36720 6.62456} radius 0.26000 resolution 10
graphics $m cylinder {-22.33200 -29.39100 8.87800} {-23.00040 -29.93809 7.42139} radius 0.13000 resolution 8 filled yes
graphics $m cone {-23.00040 -29.93809 7.42139} {-23.26034 -30.15085 6.85493} radius 0.26000 resolution 10
graphics $m cylinder {-25.97000 -29.72800 10.07200} {-26.63934 -30.27586 8.61335} radius 0.13000 resolution 8 filled yes
graphics $m cone {-26.63934 -30.27586 8.61335} {-26.89964 -30.48892 8.04610} radius 0.26000 resolution 10
graphics $m cylinder {-27.26200 -27.80800 6.99400} {-27.93293 -28.35716 5.53188} radius 0.13000 resolution 8 filled yes
graphics $m cone {-27.93293 -28.35716 5.53188} {-28.19385 -28.57073 4.96328} radius 0.26000 resolution 10
graphics $m cylinder {-24.98300 -29.79600 4.61600} {-25.66308 -30.35265 3.13395} radius 0.13000 resolution 8 filled yes
graphics $m cone {-25.66308 -30.35265 3.13395} {-25.92755 -30.56912 2.55760} radius 0.26000 resolution 10
graphics $m cylinder {-26.20000 -33.03600 6.26700} {-26.89315 -33.60335 4.75645} radius 0.13000 resolution 8 filled yes
graphics $m cone {-26.89315 -33.60335 4.75645} {-27.16271 -33.82399 4.16902} radius 0.26000 resolution 10
graphics $m cylinder {-29.87300 -32.03200 5.76500} {-30.56370 -32.59735 4.25979} radius 0.13000 resolution 8 filled yes
graphics $m cone {-30.56370 -32.59735 4.25979} {-30.83231 -32.81721 3.67443} radius 0.26000 resolution 10
graphics $m cylinder {-29.05000 -31.16600 2.10800} {-29.73557 -31.72715 0.61397} radius 0.13000 resolution 8 filled yes
graphics $m cone {-29.73557 -31.72715 0.61397} {-30.00218 -31.94537 0.03296} radius 0.26000 resolution 10
graphics $m cylinder {-27.30200 -34.56700 1.64300} {-27.99889 -35.13741 0.12431} radius 0.13000 resolution 8 filled yes
graphics $m cone {-27.99889 -35.13741 0.12431} {-28.26990 -35.35924 -0.46629} radius 0.26000 resolution 10
graphics $m cylinder {-30.38300 -36.30000 3.16900} {-31.08401 -36.87378 1.64133} radius 0.13000 resolution 8 filled yes
graphics $m cone {-31.08401 -36.87378 1.64133} {-31.35662 -37.09692 1.04724} radius 0.26000 resolution 10
graphics $m cylinder {-32.64600 -34.41000 0.69800} {-33.33530 -34.97420 -0.80415} radius 0.13000 resolution 8 filled yes
graphics $m cone {-33.33530 -34.97420 -0.80415} {-33.60336 -35.19361 -1.38832} radius 0.26000 resolution 10
graphics $m cylinder {-30.44300 -35.51100 -2.23300} {-31.12219 -36.06692 -3.71311} radius 0.13000 resolution 8 filled yes
graphics $m cone {-31.12219 -36.06692 -3.71311} {-31.38632 -36.28312 -4.28871} radius 0.26000 resolution 10
graphics $m cylinder {-30.07400 -39.18800 -1.14500} {-30.76124 -39.75052 -2.64267} radius 0.13000 resolution 8 filled yes
graphics $m cone {-30.76124 -39.75052 -2.64267} {-31.02850 -39.96927 -3.22509} radius 0.26000 resolution 10
graphics $m cylinder {-33.81100 -39.59400 -0.35800} {-34.49817 -40.15646 -1.85551} radius 0.13000 resolution 8 filled yes
graphics $m cone {-34.49817 -40.15646 -1.85551} {-34.76540 -40.37519 -2.43787} radius 0.26000 resolution 10
graphics $m cylinder {-35.11300 -37.30200 -3.18200} {-35.76824 -37.83832 -4.60993} radius 0.13000 resolution 8 filled yes
graphics $m cone {-35.76824 -37.83832 -4.60993} {-36.02306 -38.04689 -5.16524} radius 0.26000 resolution 10
graphics $m cylinder {-37.18000 -35.22300 -0.69200} {-37.81154 -35.73992 -2.06828} radius 0.13000 resolution 8 filled yes
graphics $m cone {-37.81154 -35.73992 -2.06828} {-38.05714 -35.94095 -2.60350} radius 0.26000 resolution 10
graphics $m cylinder {-37.41500 -31.54800 0.31900} {-38.05494 -32.07180 -1.07559} radius 0.13000 resolution 8 filled yes
graphics $m cone {-38.05494 -32.07180 -1.07559} {-38.30381 -32.27550 -1.61793} radius 0.26000 resolution 10
graphics $m cylinder {-36.97000 -30.84500 4.05500} {-37.63287 -31.38757 2.61044} radius 0.13000 resolution 8 filled yes
graphics $m cone {-37.63287 -31.38757 2.61044} {-37.89066 -31.59857 2.04867} radius 0.26000 resolution 10
graphics $m cylinder {-38.66700 -27.50600 5.00100} {-39.31933 -28.03994 3.57941} radius 0.13000 resolution 8 filled yes
graphics $m cone {-39.31933 -28.03994 3.57941} {-39.57302 -28.24759 3.02657} radius 0.26000 resolution 10
graphics $m cylinder {-36.44300 -25.14600 7.09200} {-37.08584 -25.67217 5.69109} radius 0.13000 resolution 8 filled yes
graphics $m cone {-37.08584 -25.67217 5.69109} {-37.33584 -25.87680 5.14630} radius 0.26000 resolution 10
graphics $m cylinder {-38.87200 -25.38300 10.09200} {-39.51379 -25.90831 8.69339} radius 0.13000 resolution 8 filled yes
graphics $m cone {-39.51379 -25.90831 8.69339} {-39.76337 -26.11260 8.14948} radius 0.26000 resolution 10
graphics $m cylinder {-38.39600 -29.19800 10.07100} {-39.06072 -29.74208 8.62241} radius 0.13000 resolution 8 filled yes
graphics $m cone {-39.06072 -29.74208 8.62241} {-39.31923 -29.95367 8.05906} radius 0.26000 resolution 10
graphics $m cylinder {-34.64200 -29.04900 9.25000} {-35.30954 -29.59539 7.79528} radius 0.13000 resolution 8 filled yes
graphics $m cone {-35.30954 -29.59539 7.79528} {-35.56913 -29.80787 7.22955} radius 0.26000 resolution 10
graphics $m cylinder {-34.11800 -26.92400 12.44700} {-34.78234 -27.46777 10.99925} radius 0.13000 resolution 8 filled yes
graphics $m cone {-34.78234 -27.46777 10.99925} {-35.04069 -27.67923 10.43623} radius 0.26000 resolution 10
graphics $m cylinder {-35.62700 -29.87900 14.46200} {-36.29808 -30.42829 12.99955} radius 0.13000 resolution 8 filled yes
graphics $m cone {-36.29808 -30.42829 12.99955} {-36.55906 -30.64190 12.43082} radius 0.26000 resolution 10
graphics $m cylinder {-33.22700 -32.44400 12.87900} {-33.91255 -33.00513 11.38503} radius 0.13000 resolution 8 filled yes
graphics $m cone {-33.91255 -33.00513 11.38503} {-34.17915 -33.22334 10.80404} radius 0.26000 resolution 10
graphics $m cylinder {-30.61200 -32.07300 15.66500} {-31.29439 -32.63155 14.17790} radius 0.13000 resolution 8 filled yes
graphics $m cone {-31.29439 -32.63155 14.17790} {-31.55977 -32.84876 13.59959} radius 0.26000 resolution 10
graphics $m cylinder {-30.07000 -35.81900 16.37300} {-30.76109 -36.38466 14.86695} radius 0.13000 resolution 8 filled yes
graphics $m cone {-30.76109 -36.38466 14.86695} {-31.02985 -36.60465 14.28126} radius 0.26000 resolution 10
graphics $m cylinder {-29.49800 -39.01500 14.33500} {-30.19937 -39.58908 12.80654} radius 0.13000 resolution 8 filled yes
graphics $m cone {-30.19937 -39.58908 12.80654} {-30.47213 -39.81233 12.21214} radius 0.26000 resolution 10
graphics $m cylinder {-32.92900 -40.31300 15.47200} {-33.62275 -40.88084 13.96014} radius 0.13000 resolution 8 filled yes
graphics $m cone {-33.62275 -40.88084 13.96014} {-33.89255 -41.10167 13.37220} radius 0.26000 resolution 10
graphics $m cylinder {-34.68800 -37.07700 14.40300} {-35.38529 -37.64774 12.88343} radius 0.13000 resolution 8 filled yes
graphics $m cone {-35.38529 -37.64774 12.88343} {-35.65646 -37.86970 12.29249} radius 0.26000 resolution 10
graphics $m cylinder {-33.16500 -37.45800 10.89300} {-33.87040 -38.03537 9.35577} radius 0.13000 resolution 8 filled yes
graphics $m cone {-33.87040 -38.03537 9.35577} {-34.14472 -38.25991 8.75796} radius 0.26000 resolution 10
graphics $m cylinder {-34.22000 -41.15600 10.71500} {-34.92468 -41.73278 9.17934} radius 0.13000 resolution 8 filled yes
graphics $m cone {-34.92468 -41.73278 9.17934} {-35.19872 -41.95709 8.58214} radius 0.26000 resolution 10
graphics $m cylinder {-37.75900 -40.34400 11.96400} {-38.45329 -40.91229 10.45097} radius 0.13000 resolution 8 filled yes
graphics $m cone {-38.45329 -40.91229 10.45097} {-38.72330 -41.13329 9.86257} radius 0.26000 resolution 10
graphics $m cylinder {-38.15300 -37.48000 9.45200} {-38.85267 -38.05268 7.92726} radius 0.13000 resolution 8 filled yes
graphics $m cone {-38.85267 -38.05268 7.92726} {-39.12476 -38.27540 7.33430} radius 0.26000 resolution 10
graphics $m cylinder {-37.01900 -39.58800 6.45200} {-37.72008 -40.16185 4.92417} radius 0.13000 resolution 8 filled yes
graphics $m cone {-37.72008 -40.16185 4.92417} {-37.99273 -40.38501 4.33001} radius 0.26000 resolution 10
graphics $m cylinder {-39.21100 -42.55000 7.54600} {-39.89069 -43.10633 6.06479} radius 0.13000 resolution 8 filled yes
graphics $m cone {-39.89069 -43.10633 6.06479} {-40.15502 -43.32269 5.48876} radius 0.26000 resolution 10
graphics $m cylinder {-42.22600 -40.17900 7.92400} {-42.86229 -40.69981 6.53738} radius 0.13000 resolution 8 filled yes
graphics $m cone {-42.86229 -40.69981 6.53738} {-43.10973 -40.90234 5.99815} radius 0.26000 resolution 10
graphics $m cylinder {-41.77700 -38.48800 4.50800} {-42.34376 -38.95189 3.27290} radius 0.13000 resolution 8 filled yes
graphics $m cone {-42.34376 -38.95189 3.27290} {-42.56416 -39.13230 2.79259} radius 0.26000 resolution 10
graphics $m cylinder {6.88800 37.35300 -50.24100} {6.22566 36.81087 -51.68440} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.22566 36.81087 -51.68440} {5.96808 36.60004 -52.24573} radius 0.26000 resolution 10
graphics $m cylinder {8.13300 36.79300 -46.69100} {7.18259 36.01508 -48.76218} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.18259 36.01508 -48.76218} {6.81298 35.71255 -49.56764} radius 0.26000 resolution 10
graphics $m cylinder {11.91800 36.32900 -46.79100} {10.38781 35.07652 -50.12565} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.38781 35.07652 -50.12565} {9.79274 34.58945 -51.42245} radius 0.26000 resolution 10
graphics $m cylinder {13.45600 33.09800 -45.43800} {11.34812 31.37268 -50.03158} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.34812 31.37268 -50.03158} {10.52839 30.70172 -51.81797} radius 0.26000 resolution 10
graphics $m cylinder {14.71300 35.30800 -42.55800} {12.58435 33.56568 -47.19683} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.58435 33.56568 -47.19683} {11.75655 32.88811 -49.00082} radius 0.26000 resolution 10
graphics $m cylinder {11.14500 36.56400 -41.80700} {9.00308 34.81082 -46.47476} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.00308 34.81082 -46.47476} {8.17011 34.12902 -48.28999} radius 0.26000 resolution 10
graphics $m cylinder {9.70500 32.99800 -41.94900} {7.51722 31.20728 -46.71670} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.51722 31.20728 -46.71670} {6.66642 30.51089 -48.57080} radius 0.26000 resolution 10
graphics $m cylinder {12.48900 31.57200 -39.71200} {10.27400 29.75900 -44.53902} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.27400 29.75900 -44.53902} {9.41261 29.05394 -46.41620} radius 0.26000 resolution 10
graphics $m cylinder {12.09500 34.43300 -37.17100} {9.89626 32.63331 -41.96259} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.89626 32.63331 -41.96259} {9.04119 31.93343 -43.82598} radius 0.26000 resolution 10
graphics $m cylinder {8.30500 33.91500 -37.16100} {6.12627 32.13169 -41.90897} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.12627 32.13169 -41.90897} {5.27899 31.43818 -43.75541} radius 0.26000 resolution 10
graphics $m cylinder {8.69000 30.16500 -36.39700} {6.49785 28.37070 -41.17422} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.49785 28.37070 -41.17422} {5.64535 27.67292 -43.03202} radius 0.26000 resolution 10
graphics $m cylinder {11.29200 30.93600 -33.66400} {9.09285 29.13597 -38.45648} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.09285 29.13597 -38.45648} {8.23762 28.43596 -40.32022} radius 0.26000 resolution 10
graphics $m cylinder {8.94100 33.48800 -32.02300} {6.77411 31.71438 -36.74516} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.77411 31.71438 -36.74516} {5.93144 31.02464 -38.58156} radius 0.26000 resolution 10
graphics $m cylinder {5.92700 31.11000 -32.20900} {3.79607 29.36581 -36.85281} radius 0.13000 resolution 8 filled yes
graphics $m cone {3.79607 29.36581 -36.85281} {2.96738 28.68752 -38.65873} radius 0.26000 resolution 10
graphics $m cylinder {7.83400 28.00300 -30.93000} {5.70866 26.26339 -35.56163} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.70866 26.26339 -35.56163} {4.88214 25.58687 -37.36282} radius 0.26000 resolution 10
graphics $m cylinder {9.68600 29.78600 -28.08400} {7.55795 28.04417 -32.72154} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.55795 28.04417 -32.72154} {6.73037 27.36679 -34.52503} radius 0.26000 resolution 10
graphics $m cylinder {6.64900 32.06900 -27.30400} {4.58478 30.37941 -31.80244} radius 0.13000 resolution 8 filled yes
graphics $m cone {4.58478 30.37941 -31.80244} {3.78202 29.72235 -33.55184} radius 0.26000 resolution 10
graphics $m cylinder {8.91200 35.14900 -27.42400} {6.85450 33.46491 -31.90778} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.85450 33.46491 -31.90778} {6.05436 32.80999 -33.65148} radius 0.26000 resolution 10
graphics $m cylinder {8.04400 38.46100 -29.09600} {6.01945 36.80388 -33.50798} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.01945 36.80388 -33.50798} {5.23213 36.15945 -35.22375} radius 0.26000 resolution 10
graphics $m cylinder {9.27200 39.00300 -32.67200} {7.23402 37.33489 -37.11324} radius 0.13000 resolution 8 filled yes
graphics $m cone {7.23402 37.33489 -37.11324} {6.44148 36.68619 -38.84039} radius 0.26000 resolution 10
graphics $m cylinder {11.27500 42.03000 -31.39200} {9.30253 40.41551 -35.69048} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.30253 40.41551 -35.69048} {8.53546 39.78766 -37.36211} radius 0.26000 resolution 10
graphics $m cylinder {13.35800 39.63300 -29.17300} {11.31036 37.95698 -33.63531} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.31036 37.95698 -33.63531} {10.51405 37.30520 -35.37065} radius 0.26000 resolution 10
graphics $m cylinder {14.14300 37.30500 -32.16900} {12.02991 35.57541 -36.77393} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.02991 35.57541 -36.77393} {11.20815 34.90280 -38.56474} radius 0.26000 resolution 10
graphics $m cylinder {17.34000 39.12100 -33.23100} {15.24582 37.40689 -37.79472} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.24582 37.40689 -37.79472} {14.43141 36.74029 -39.56951} radius 0.26000 resolution 10
graphics $m cylinder {19.78300 37.49600 -35.72500} {17.66779 35.76468 -40.33455} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.66779 35.76468 -40.33455} {16.84521 35.09139 -42.12715} radius 0.26000 resolution 10
graphics $m cylinder {22.50400 37.08900 -33.04300} {20.43516 35.39564 -37.55149} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.43516 35.39564 -37.55149} {19.63062 34.73711 -39.30479} radius 0.26000 resolution 10
graphics $m cylinder {20.13300 35.80900 -30.31400} {18.00511 34.06730 -34.95119} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.00511 34.06730 -34.95119} {17.17760 33.38997 -36.75454} radius 0.26000 resolution 10
graphics $m cylinder {21.03800 32.43000 -28.78400} {18.90130 30.68109 -33.44039} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.90130 30.68109 -33.44039} {18.07036 30.00095 -35.25121} radius 0.26000 resolution 10
graphics $m cylinder {17.96500 30.20400 -28.36300} {15.80671 28.43741 -33.06644} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.80671 28.43741 -33.06644} {14.96737 27.75041 -34.89556} radius 0.26000 resolution 10
graphics $m cylinder {19.11700 29.04000 -24.89600} {16.99900 27.30640 -29.51163} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.99900 27.30640 -29.51163} {16.17533 26.63222 -31.30660} radius 0.26000 resolution 10
graphics $m cylinder {21.04100 32.08200 -23.56400} {18.98151 30.39629 -28.05212} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.98151 30.39629 -28.05212} {18.18060 29.74073 -29.79750} radius 0.26000 resolution 10
graphics $m cylinder {18.97400 34.98500 -25.00200} {16.87997 33.27101 -29.56540} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.87997 33.27101 -29.56540} {16.06563 32.60446 -31.34005} radius 0.26000 resolution 10
graphics $m cylinder {15.49800 33.51800 -25.78600} {13.41967 31.81686 -30.31519} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.41967 31.81686 -30.31519} {12.61143 31.15531 -32.07654} radius 0.26000 resolution 10
graphics $m cylinder {15.26500 31.15900 -22.75600} {13.26259 29.52001 -27.11973} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.26259 29.52001 -27.11973} {12.48388 28.88262 -28.81673} radius 0.26000 resolution 10
graphics $m cylinder {14.78700 27.98900 -24.85600} {12.78205 26.34793 -29.22528} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.78205 26.34793 -29.22528} {12.00234 25.70973 -30.92444} radius 0.26000 resolution 10
graphics $m cylinder {15.60300 24.65100 -23.26000} {13.58639 23.00038 -27.65468} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.58639 23.00038 -27.65468} {12.80215 22.35848 -29.36372} radius 0.26000 resolution 10
graphics $m cylinder {17.14000 21.70700 -25.18700} {15.18237 20.10466 -29.45316} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.18237 20.10466 -29.45316} {14.42106 19.48152 -31.11222} radius 0.26000 resolution 10
graphics $m cylinder {13.61000 20.46600 -26.06400} {11.58656 18.80979 -30.47357} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.58656 18.80979 -30.47357} {10.79966 18.16571 -32.18840} radius 0.26000 resolution 10
graphics $m cylinder {12.44800 23.88200 -27.37500} {10.34940 22.16427 -31.94836} radius 0.13000 resolution 8 filled yes
graphics $m cone {10.34940 22.16427 -31.94836} {9.53327 21.49626 -33.72689} radius 0.26000 resolution 10
graphics $m cylinder {15.57700 23.82100 -29.60400} {13.47242 22.09838 -34.19038} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.47242 22.09838 -34.19038} {12.65398 21.42847 -35.97397} radius 0.26000 resolution 10
graphics $m cylinder {14.66400 20.32700 -30.94400} {12.55359 18.59960 -35.54310} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.55359 18.59960 -35.54310} {11.73287 17.92784 -37.33164} radius 0.26000 resolution 10
graphics $m cylinder {10.98900 21.33100 -31.47000} {8.85330 19.58290 -36.12421} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.85330 19.58290 -36.12421} {8.02274 18.90309 -37.93419} radius 0.26000 resolution 10
graphics $m cylinder {12.16900 24.51400 -33.26400} {9.99421 22.73391 -38.00339} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.99421 22.73391 -38.00339} {9.14846 22.04165 -39.84649} radius 0.26000 resolution 10
graphics $m cylinder {14.43300 22.47400 -35.60300} {12.26521 20.69964 -40.32715} radius 0.13000 resolution 8 filled yes
graphics $m cone {12.26521 20.69964 -40.32715} {11.42217 20.00961 -42.16431} radius 0.26000 resolution 10
graphics $m cylinder {11.47400 20.10500 -36.26500} {9.32283 18.34424 -40.95292} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.32283 18.34424 -40.95292} {8.48626 17.65950 -42.77600} radius 0.26000 resolution 10
graphics $m cylinder {9.17400 23.10400 -37.01000} {6.99014 21.31649 -41.76915} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.99014 21.31649 -41.76915} {6.14086 20.62134 -43.61994} radius 0.26000 resolution 10
graphics $m cylinder {11.84700 24.49800 -39.40600} {9.64947 22.69930 -44.19495} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.64947 22.69930 -44.19495} {8.79487 21.99980 -46.05732} radius 0.26000 resolution 10
graphics $m cylinder {12.00700 21.08500 -41.18200} {9.84473 19.31516 -45.89411} radius 0.13000 resolution 8 filled yes
graphics $m cone {9.84473 19.31516 -45.89411} {9.00384 18.62688 -47.72660} radius 0.26000 resolution 10
graphics $m cylinder {8.18400 21.06100 -41.55500} {6.05351 19.31717 -46.19785} radius 0.13000 resolution 8 filled yes
graphics $m cone {6.05351 19.31717 -46.19785} {5.22499 18.63902 -48.00340} radius 0.26000 resolution 10
graphics $m cylinder {7.83400 24.73000 -42.70900} {5.67770 22.96505 -47.40809} radius 0.13000 resolution 8 filled yes
graphics $m cone {5.67770 22.96505 -47.40809} {4.83914 22.27867 -49.23552} radius 0.26000 resolution 10
graphics $m cylinder {10.72200 24.48400 -45.22500} {8.56640 22.71962 -49.92258} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.56640 22.71962 -49.92258} {7.72811 22.03347 -51.74941} radius 0.26000 resolution 10
graphics $m cylinder {10.09800 20.81300 -46.26900} {8.03956 19.12814 -50.75484} radius 0.13000 resolution 8 filled yes
graphics $m cone {8.03956 19.12814 -50.75484} {7.23905 18.47292 -52.49933} radius 0.26000 resolution 10
graphics $m cylinder {13.74200 19.85100 -45.48900} {11.75716 18.22639 -49.81444} radius 0.13000 resolution 8 filled yes
graphics $m cone {11.75716 18.22639 -49.81444} {10.98528 17.59459 -51.49656} radius 0.26000 resolution 10
graphics $m cylinder {15.51900 17.29900 -43.25900} {13.50702 15.65217 -47.64359} radius 0.13000 resolution 8 filled yes
graphics $m cone {13.50702 15.65217 -47.64359} {12.72458 15.01174 -49.34871} radius 0.26000 resolution 10
graphics $m cylinder {18.09600 18.77900 -40.83200} {16.01445 17.07523 -45.36819} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.01445 17.07523 -45.36819} {15.20496 16.41265 -47.13227} radius 0.26000 resolution 10
graphics $m cylinder {20.69800 16.09500 -39.84100} {18.64986 14.41857 -44.30440} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.64986 14.41857 -44.30440} {17.85336 13.76663 -46.04016} radius 0.26000 resolution 10
graphics $m cylinder {21.36100 15.84800 -36.04400} {19.34483 14.19774 -40.43772} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.34483 14.19774 -40.43772} {18.56076 13.55598 -42.14639} radius 0.26000 resolution 10
graphics $m cylinder {25.03400 16.95800 -36.53100} {23.01761 15.30756 -40.92520} radius 0.13000 resolution 8 filled yes
graphics $m cone {23.01761 15.30756 -40.92520} {22.23346 14.66573 -42.63405} radius 0.26000 resolution 10
graphics $m cylinder {23.75600 20.16900 -38.21300} {21.66955 18.46122 -42.75988} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.66955 18.46122 -42.75988} {20.85815 17.79708 -44.52811} radius 0.26000 resolution 10
graphics $m cylinder {20.76900 20.61700 -35.83100} {18.67498 18.90303 -40.39437} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.67498 18.90303 -40.39437} {17.86064 18.23648 -42.16901} radius 0.26000 resolution 10
graphics $m cylinder {23.25400 20.68600 -32.86300} {21.17223 18.98205 -37.39967} radius 0.13000 resolution 8 filled yes
graphics $m cone {21.17223 18.98205 -37.39967} {20.36266 18.31941 -39.16393} radius 0.26000 resolution 10
graphics $m cylinder {24.95700 23.72600 -34.56500} {22.85269 22.00360 -39.15080} radius 0.13000 resolution 8 filled yes
graphics $m cone {22.85269 22.00360 -39.15080} {22.03434 21.33377 -40.93417} radius 0.26000 resolution 10
graphics $m cylinder {21.62300 25.62000 -34.92500} {19.47379 23.86085 -39.60864} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.47379 23.86085 -39.60864} {18.63799 23.17674 -41.43006} radius 0.26000 resolution 10
graphics $m cylinder {22.03300 27.43000 -31.56300} {19.89468 25.67976 -36.22291} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.89468 25.67976 -36.22291} {19.06312 24.99912 -38.03509} radius 0.26000 resolution 10
graphics $m cylinder {21.26900 30.99700 -32.79900} {19.10235 29.22357 -37.52066} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.10235 29.22357 -37.52066} {18.25976 28.53390 -39.35686} radius 0.26000 resolution 10
graphics $m cylinder {18.63700 32.70200 -34.99800} {16.43824 30.90229 -39.78963} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.43824 30.90229 -39.78963} {15.58316 30.20240 -41.65304} radius 0.26000 resolution 10
graphics $m cylinder {21.36300 33.45300 -37.59800} {19.18749 31.67232 -42.33896} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.18749 31.67232 -42.33896} {18.34146 30.97983 -44.18267} radius 0.26000 resolution 10
graphics $m cylinder {22.53100 29.80100 -37.67000} {20.34443 28.01127 -42.43506} radius 0.13000 resolution 8 filled yes
graphics $m cone {20.34443 28.01127 -42.43506} {19.49410 27.31527 -44.28814} radius 0.26000 resolution 10
graphics $m cylinder {18.92200 28.69900 -38.41300} {16.71183 26.88995 -43.22948} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.71183 26.88995 -43.22948} {15.85232 26.18644 -45.10256} radius 0.26000 resolution 10
graphics $m cylinder {18.56100 31.35900 -41.17700} {16.35396 29.55251 -45.98667} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.35396 29.55251 -45.98667} {15.49567 28.84999 -47.85709} radius 0.26000 resolution 10
graphics $m cylinder {21.96300 30.41800 -42.70300} {19.78618 28.63625 -47.44681} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.78618 28.63625 -47.44681} {18.93964 27.94335 -49.29162} radius 0.26000 resolution 10
graphics $m cylinder {21.11900 26.67400 -42.66700} {18.92681 24.87967 -47.44430} radius 0.13000 resolution 8 filled yes
graphics $m cone {18.92681 24.87967 -47.44430} {18.07429 24.18188 -49.30215} radius 0.26000 resolution 10
graphics $m cylinder {17.70300 27.14900 -44.35300} {15.50637 25.35104 -49.13998} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.50637 25.35104 -49.13998} {14.65213 24.65183 -51.00158} radius 0.26000 resolution 10
graphics $m cylinder {19.18300 29.55700 -46.95100} {17.05124 27.81213 -51.59662} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.05124 27.81213 -51.59662} {16.22222 27.13357 -53.40325} radius 0.26000 resolution 10
graphics $m cylinder {21.99300 27.02200 -47.69500} {19.98968 25.38226 -52.06071} radius 0.13000 resolution 8 filled yes
graphics $m cone {19.98968 25.38226 -52.06071} {19.21061 24.74459 -53.75849} radius 0.26000 resolution 10
graphics $m cylinder {19.65200 23.99900 -48.08300} {17.85103 22.52489 -52.00774} radius 0.13000 resolution 8 filled yes
graphics $m cone {17.85103 22.52489 -52.00774} {17.15066 21.95163 -53.53403} radius 0.26000 resolution 10
graphics $m cylinder {16.47700 25.45500 -49.66400} {15.46224 24.62441 -51.87541} radius 0.13000 resolution 8 filled yes
graphics $m cone {15.46224 24.62441 -51.87541} {15.06761 24.30140 -52.73540} radius 0.26000 resolution 10
graphics $m cylinder {16.90600 24.92600 -53.38600} {16.32237 24.44830 -54.65786} radius 0.13000 resolution 8 filled yes
graphics $m cone {16.32237 24.44830 -54.65786} {16.09541 24.26252 -55.15248} radius 0.26000 resolution 10
graphics $m color gray
