%% Simulation Parameters
clear all
close all
clc

% Loading Channel indices in increasing order of reliability
Q=[0 1 2 4 8 16 32 3 5 64 9 6 17 10 18 128 12 33 65 20 256 34 24 36 7 129 66 512 11 40 68 130 ...
    19 13 48 14 72 257 21 132 35 258 26 513 80 37 25 22 136 260 264 38 514 96 67 41 144 28 69 42 ...
    516 49 74 272 160 520 288 528 192 544 70 44 131 81 50 73 15 320 133 52 23 134 384 76 137 82 56 27 ...
    97 39 259 84 138 145 261 29 43 98 515 88 140 30 146 71 262 265 161 576 45 100 640 51 148 46 75 266 273 517 104 162 ...
    53 193 152 77 164 768 268 274 518 54 83 57 521 112 135 78 289 194 85 276 522 58 168 139 99 86 60 280 89 290 529 524 ...
    196 141 101 147 176 142 530 321 31 200 90 545 292 322 532 263 149 102 105 304 296 163 92 47 267 385 546 324 208 386 150 153 ...
    165 106 55 328 536 577 548 113 154 79 269 108 578 224 166 519 552 195 270 641 523 275 580 291 59 169 560 114 277 156 87 197 ...
    116 170 61 531 525 642 281 278 526 177 293 388 91 584 769 198 172 120 201 336 62 282 143 103 178 294 93 644 202 592 323 392 ...
    297 770 107 180 151 209 284 648 94 204 298 400 608 352 325 533 155 210 305 547 300 109 184 534 537 115 167 225 326 306 772 157 ...
    656 329 110 117 212 171 776 330 226 549 538 387 308 216 416 271 279 158 337 550 672 118 332 579 540 389 173 121 553 199 784 179 ...
    228 338 312 704 390 174 554 581 393 283 122 448 353 561 203 63 340 394 527 582 556 181 295 285 232 124 205 182 643 562 286 585 ...
    299 354 211 401 185 396 344 586 645 593 535 240 206 95 327 564 800 402 356 307 301 417 213 568 832 588 186 646 404 227 896 594 ...
    418 302 649 771 360 539 111 331 214 309 188 449 217 408 609 596 551 650 229 159 420 310 541 773 610 657 333 119 600 339 218 368 ...
    652 230 391 313 450 542 334 233 555 774 175 123 658 612 341 777 220 314 424 395 673 583 355 287 183 234 125 557 660 616 342 316 ...
    241 778 563 345 452 397 403 207 674 558 785 432 357 187 236 664 624 587 780 705 126 242 565 398 346 456 358 405 303 569 244 595 ...
    189 566 676 361 706 589 215 786 647 348 419 406 464 680 801 362 590 409 570 788 597 572 219 311 708 598 601 651 421 792 802 611 ...
    602 410 231 688 653 248 369 190 364 654 659 335 480 315 221 370 613 422 425 451 614 543 235 412 343 372 775 317 222 426 453 237 ...
    559 833 804 712 834 661 808 779 617 604 433 720 816 836 347 897 243 662 454 318 675 618 898 781 376 428 665 736 567 840 625 238 ...
    359 457 399 787 591 678 434 677 349 245 458 666 620 363 127 191 782 407 436 626 571 465 681 246 707 350 599 668 790 460 249 682 ...
    573 411 803 789 709 365 440 628 689 374 423 466 793 250 371 481 574 413 603 366 468 655 900 805 615 684 710 429 794 252 373 605 ...
    848 690 713 632 482 806 427 904 414 223 663 692 835 619 472 455 796 809 714 721 837 716 864 810 606 912 722 696 377 435 817 319 ...
    621 812 484 430 838 667 488 239 378 459 622 627 437 380 818 461 496 669 679 724 841 629 351 467 438 737 251 462 442 441 469 247 ...
    683 842 738 899 670 783 849 820 728 928 791 367 901 630 685 844 633 711 253 691 824 902 686 740 850 375 444 470 483 415 485 905 ...
    795 473 634 744 852 960 865 693 797 906 715 807 474 636 694 254 717 575 913 798 811 379 697 431 607 489 866 723 486 908 718 813 ...
    476 856 839 725 698 914 752 868 819 814 439 929 490 623 671 739 916 463 843 381 497 930 821 726 961 872 492 631 729 700 443 741 ...
    845 920 382 822 851 730 498 880 742 445 471 635 932 687 903 825 500 846 745 826 732 446 962 936 475 853 867 637 907 487 695 746 ...
    828 753 854 857 504 799 255 964 909 719 477 915 638 748 944 869 491 699 754 858 478 968 383 910 815 976 870 917 727 493 873 701 ...
    931 756 860 499 731 823 922 874 918 502 933 743 760 881 494 702 921 501 876 847 992 447 733 827 934 882 937 963 747 505 855 924 ...
    734 829 965 938 884 506 749 945 966 755 859 940 830 911 871 639 888 479 946 750 969 508 861 757 970 919 875 862 758 948 977 923 ...
    972 761 877 952 495 703 935 978 883 762 503 925 878 735 993 885 939 994 980 926 764 941 967 886 831 947 507 889 984 751 942 996 ...
    971 890 509 949 973 1000 892 950 863 759 1008 510 979 953 763 974 954 879 981 982 927 995 765 956 887 985 997 986 943 891 998 766 ...
    511 988 1001 951 1002 893 975 894 1009 955 1004 1010 957 983 958 987 1012 999 1016 767 989 1003 990 1005 959 1011 1013 895 1006 1014 1017 1018 ...
    991 1020 1007 1015 1019 1021 1022 1023]+1;

% Length of codeword
N = 512;
n = log2(N);
F = [1,0;1,1]; % F: Matrix representation of the operations of the kernel encoder of Polar codes
[Perm,Gen] = Permuted_Matrix(F,n);
% Extracting channel indices from Q for snaller N
Q = Q(Q<=N);

% Rate of code
% Length of message vector
K =256;

R = 1/3;


%% BP parameters
max_iter = 60;
A = true(1,N);
A(Q(1:N-K)) = 0;
Free = Q(N-K+1:end);
A = bitrevorder(A);

%% Channel Formation 
 % Formation of sparse parity check matrix    
       [H] = polar2bipartite(N,A,1);
      %prune all useless nodes
        H = pruneGraph(H,N);  
        % BP decoding
        [ParRI, ParCI] = find(H == 1);
         ParI = [ParRI, ParCI];
%[Perm,G] = Permuted_Matrix(F,n);

decoder = comm.LDPCDecoder('ParityCheckMatrix',ParI,'OutputValue','Whole codeword','DecisionMethod','Soft decision','MaximumIterationCount',max_iter,'NumIterationsOutputPort',1,'IterationTerminationCondition', 'Parity check satisfied');
%%
        Lch_ext1 = zeros(size(H,2),1);
        Lch_ext2 = zeros(size(H,2),1);
%%
EbN0dB = 0:10;
BER = zeros(1,length(EbN0dB));
BLER = zeros(1,length(EbN0dB));
%%
for nENDB = 1:length(EbN0dB)   % SNR LOOP
   
var_N = (10.^(-EbN0dB(nENDB)/10))/(2 * R);  
sig = sqrt(var_N);

var_RD = (10.^(-(EbN0dB(nENDB)+0)/10))/(2 * R);  
sig_RD = sqrt(var_RD);

Nbiterrs = 0;
Nblkerrs = 0;
Nblocks = 1e6;
%% SIMULATION ......

for nframe = 1:Nblocks      

% message generation     
msg = randi([0,1],K,1);
 %% Encoder ....
% Systematic Encoder # 1 
Cwd1 = systematic_polar_encoder(msg,A);
s = Cwd1(A);  % Information bits#
p1= Cwd1(~A); % parity bits

% Interleaver ...
[temp,il] = sort(rand(1,K));
msg_inter = msg(il);  % interleaving the msg bits 

% Second Systematic Encoder
Cwd2 = systematic_polar_encoder(msg_inter,A);
s1 = Cwd2(A);  % Interleaved msg bits  No need at this state 
p2  = Cwd2(~A); % parity bits

      for i=1:length(s)   % output information of POLAR Turbo-like  encoder
       x(i*2-1)=s(i);  % Information bits
       x(i*2)=p1(i); % parity bits
     % x(i*3)=p2(i);   % parity bits (interleaved)
      end
      
              
 %% SD AWGN Channel

            x_BP2 = (1 - 2*x);
            noise = sig * [randn(size(x))+j*randn(size(x))];
	        
            %h_SD=ones(1,length(x_BP2))*1/sqrt(2)*[randn(1,1) + j*randn(1,length(1))]; % Slow Fading
            
            h_SD= 1/sqrt(2)*[randn(1,length(x_BP2)) + j*randn(1,length(x_BP2))]; % Fast Fading
            y_BP = h_SD.*x_BP2 + noise;
            
 %% RD AWGN Channel          
 
            x_BP_RD = (1 - 2*p2);
            noise_RD = sig_RD * [randn(size(p2))+j*randn(size(p2))];
	        
            %h_RD=ones(1,length(x_BP_RD))*1/sqrt(2)*[randn(1,1) + j*randn(1,length(1))]; % Slow Fading
            
            h_RD= 1/sqrt(2)*[randn(1,length(x_BP_RD)) + j*randn(1,length(x_BP_RD))]; % Fast Fading
            y_BP_RD = h_RD.*x_BP_RD + noise_RD;
            
            
  %% DECODING .... 
           %LLR_BP = 2*y_BP/(sig^2);
           LLR_BP = 2*y_BP.*conj(h_SD)/(sig^2);
           LLR_BP = real(LLR_BP);
        
           %LLR_BP_RD = 2*y_BP_RD/(sig_RD^2);
           LLR_BP_RD = 2*y_BP_RD.*conj(h_RD)/(sig_RD^2);
           LLR_BP_RD = real(LLR_BP_RD);
       
           for i=1:(length(LLR_BP)/2) % Isolating the information, parity and interleaved parity
           s_r(i)=LLR_BP(i*2-1);  %      Information bits
           p1_r(i)=LLR_BP(i*2); %       parity bits
           end
           
           p2_r=LLR_BP_RD;   %      parity bits (interleaved)
        
        msg_est = s_r<0;
        P1_est = p1_r<0;
        P2_est = p2_r<0; 
        
      
      
     %% formation of input for Polar  Decoder 1 
        X1 = zeros(1,N);
        X1(A) = s_r;
        X1(~A) = p1_r;
        Le2 = zeros(1,K);
        
        %XX = zeros(1,N);
        XX =  X1;
        
%% Turbo loop 
Niter = 6; % Turbo iteration 6 ;         
for turbo =  1 : Niter
      
            X1(A) = XX(A) + Le2;       
            % POLAR DECODER  1 
            Lch_ext1(end-N+1:end) = X1;
            Luk1 = step(decoder, Lch_ext1); bit1=(-sign( Luk1))/2+0.5;   
            Cwd_BP =  bit1(end-N+1:end);
            Cwd_LLR =  Luk1(end-N+1:end);
            msg_bits = Cwd_BP(A);
            msg_LLRs = Cwd_LLR(A);
            Cwd_bits = Cwd_LLR<0;
            %Error Checking
            error_msg = sum(msg_bits~=msg);
            error_cwd = sum(Cwd_bits~=Cwd1.');
            Le1 =  msg_LLRs' - s_r - Le2 ; % Extrinsic for Decoder 2 ...
            Le1 = Le1(il);
        
% formation of Inputs for Polar  Decoder 2
          
        X2     = zeros(1,N);
        X2(A)   =  s_r(il);
        X2(~A)  =  p2_r;
        X2(A) = X2(A) + Le1;     % taking extrinsics from decoder 1 
        
          % Polar Decoder 2
            Lch_ext2(end-N+1:end) = X2;
             Luk2 = step(decoder, Lch_ext2); bit2=(-sign( Luk2))/2+0.5; 

            Cwd_BP2 =   bit2(end-N+1:end);
            Cwd_LLR2 =  Luk2(end-N+1:end);
            msg_bits2 = Cwd_BP2(A);
            msg_LLRs2 = Cwd_LLR2(A);
            Cwd_bits2 = Cwd_LLR2<0;

            %error_msg2 =0;
            %Error Checking at end of polar decoder 2 
           error_msg2 = sum(msg_bits2~=msg_inter);
           error_cwd2 =  sum(Cwd_bits2~=Cwd2.');   
           % Formation of extrisnc for decoder 1
          Le2 = msg_LLRs2' - s_r(il) - Le1;    % Extrinsic for Decoder 1 ...
          Le2(il) = Le2; % De-interleave   

end
        
     
        
             %% Counting errors
        bit_error = sum(msg_bits2~=msg_inter);
        
        if bit_error > 0
            Nbiterrs = Nbiterrs + bit_error;
            Nblkerrs = Nblkerrs + 1;
        end
         
        
         if  Nblkerrs > 30
            Nblocks = nframe;
            break
        end
        disp([EbN0dB(nENDB) nframe Nblkerrs])  
        
end

BER(nENDB)  =   Nbiterrs/K/Nblocks
BLER(nENDB) =    Nblkerrs/Nblocks;


end

 semilogy(EbN0dB,BER,'bo--','LineWidth',1,'MarkerSize',7);
 
 hold on
 
semilogy(EbN0dB,BLER,'ro--','LineWidth',1,'MarkerSize',7);
title(sprintf('ITERATION- %d', Niter))
legend('BER', 'BLER')   
  