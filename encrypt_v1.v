/* Copyright (C) 2017 Daniel Page <csdsp@bristol.ac.uk>
 *
 * Use of this source code is restricted per the CC BY-NC-ND license, a copy of 
 * which can be found via http://creativecommons.org (and should be included as 
 * LICENSE.txt within the associated archive or repository).
 */

`include "params.h"

module encrypt_v1(  input wire [ `N_K - 1 : 0 ]   k,
                    input wire [ `N_B - 1 : 0 ]   m,
                   output wire [ `N_B - 1 : 0 ]   c );

  // Stage 2: complete this module implementation

//Used to store the intermediate results of each round of encryption
  wire [`N_B - 1 : 0] round00;
  wire [`N_B - 1 : 0] round11;
  wire [`N_B - 1 : 0] round22;
  wire [`N_B - 1 : 0] round33;
  wire [`N_B - 1 : 0] round44;
  wire [`N_B - 1 : 0] round55;
  wire [`N_B - 1 : 0] round66;
  wire [`N_B - 1 : 0] round77;
  wire [`N_B - 1 : 0] round88;
  wire [`N_B - 1 : 0] round99;
  wire [`N_B - 1 : 0] round1010;
  wire [`N_B - 1 : 0] round1111;
  wire [`N_B - 1 : 0] round1212;
  wire [`N_B - 1 : 0] round1313;
  wire [`N_B - 1 : 0] round1414;
  wire [`N_B - 1 : 0] round1515;
  wire [`N_B - 1 : 0] round1616;
  wire [`N_B - 1 : 0] round1717;
  wire [`N_B - 1 : 0] round1818;
  wire [`N_B - 1 : 0] round1919;
  wire [`N_B - 1 : 0] round2020;
  wire [`N_B - 1 : 0] round2121;
  wire [`N_B - 1 : 0] round2222;
  wire [`N_B - 1 : 0] round2323;
  wire [`N_B - 1 : 0] round2424;
  wire [`N_B - 1 : 0] round2525;
  wire [`N_B - 1 : 0] round2626;
  wire [`N_B - 1 : 0] round2727;
  wire [`N_B - 1 : 0] round2828;
  wire [`N_B - 1 : 0] round2929;
  wire [`N_B - 1 : 0] round3030;

// Used to store the key for each update
  wire [`N_K - 1 : 0] key00;
  wire [`N_K - 1 : 0] key11;
  wire [`N_K - 1 : 0] key22;
  wire [`N_K - 1 : 0] key33;
  wire [`N_K - 1 : 0] key44;
  wire [`N_K - 1 : 0] key55;
  wire [`N_K - 1 : 0] key66;
  wire [`N_K - 1 : 0] key77;
  wire [`N_K - 1 : 0] key88;
  wire [`N_K - 1 : 0] key99;
  wire [`N_K - 1 : 0] key1010;
  wire [`N_K - 1 : 0] key1111;
  wire [`N_K - 1 : 0] key1212;
  wire [`N_K - 1 : 0] key1313;
  wire [`N_K - 1 : 0] key1414;
  wire [`N_K - 1 : 0] key1515;
  wire [`N_K - 1 : 0] key1616;
  wire [`N_K - 1 : 0] key1717;
  wire [`N_K - 1 : 0] key1818;
  wire [`N_K - 1 : 0] key1919;
  wire [`N_K - 1 : 0] key2020;
  wire [`N_K - 1 : 0] key2121;
  wire [`N_K - 1 : 0] key2222;
  wire [`N_K - 1 : 0] key2323;
  wire [`N_K - 1 : 0] key2424;
  wire [`N_K - 1 : 0] key2525;
  wire [`N_K - 1 : 0] key2626;
  wire [`N_K - 1 : 0] key2727;
  wire [`N_K - 1 : 0] key2828;
  wire [`N_K - 1 : 0] key2929;
  wire [`N_K - 1 : 0] key3030;

// Use the key_schedule to update the key for each round
  key_schedule key_sched0 (key00, k, 5'b00001);
  key_schedule key_sched1 (key11, key00, 5'b00010);
  key_schedule key_sched2 (key22, key11, 5'b00011);
  key_schedule key_sched3 (key33, key22, 5'b00100);
  key_schedule key_sched4 (key44, key33, 5'b00101);
  key_schedule key_sched5 (key55, key44, 5'b00110);
  key_schedule key_sched6 (key66, key55, 5'b00111);
  key_schedule key_sched7 (key77, key66, 5'b01000);
  key_schedule key_sched8 (key88, key77, 5'b01001);
  key_schedule key_sched9 (key99, key88, 5'b01010);
  key_schedule key_sched10 (key1010, key99, 5'b01011);
  key_schedule key_sched11 (key1111, key1010, 5'b01100);
  key_schedule key_sched12 (key1212, key1111, 5'b01101);
  key_schedule key_sched13 (key1313, key1212, 5'b01110);
  key_schedule key_sched14 (key1414, key1313, 5'b01111);
  key_schedule key_sched15 (key1515, key1414, 5'b10000);
  key_schedule key_sched16 (key1616, key1515, 5'b10001);
  key_schedule key_sched17 (key1717, key1616, 5'b10010);
  key_schedule key_sched18 (key1818, key1717, 5'b10011);
  key_schedule key_sched19 (key1919, key1818, 5'b10100);
  key_schedule key_sched20 (key2020, key1919, 5'b10101);
  key_schedule key_sched21 (key2121, key2020, 5'b10110);
  key_schedule key_sched22 (key2222, key2121, 5'b10111);
  key_schedule key_sched23 (key2323, key2222, 5'b11000);
  key_schedule key_sched24 (key2424, key2323, 5'b11001);
  key_schedule key_sched25 (key2525, key2424, 5'b11010);
  key_schedule key_sched26 (key2626, key2525, 5'b11011);
  key_schedule key_sched27 (key2727, key2626, 5'b11100);
  key_schedule key_sched28 (key2828, key2727, 5'b11101);
  key_schedule key_sched29 (key2929, key2828, 5'b11110);
  key_schedule key_sched30 (key3030, key2929, 5'b11111);

//Use the updated key to encrypt the round module
  round round_0 (round00, m, k);
  round round_1 (round11, round00, key00);
  round round_2 (round22, round11, key11);
  round round_3 (round33, round22, key22);
  round round_4 (round44, round33, key33);
  round round_5 (round55, round44, key44);
  round round_6 (round66, round55, key55);
  round round_7 (round77, round66, key66);
  round round_8 (round88, round77, key77);
  round round_9 (round99, round88, key88);
  round round_10 (round1010, round99, key99);
  round round_11 (round1111, round1010, key1010);
  round round_12 (round1212, round1111, key1111);
  round round_13 (round1313, round1212, key1212);
  round round_14 (round1414, round1313, key1313);
  round round_15 (round1515, round1414, key1414);
  round round_16 (round1616, round1515, key1515);
  round round_17 (round1717, round1616, key1616);
  round round_18 (round1818, round1717, key1717);
  round round_19 (round1919, round1818, key1818);
  round round_20 (round2020, round1919, key1919);
  round round_21 (round2121, round2020, key2020);
  round round_22 (round2222, round2121, key2121);
  round round_23 (round2323, round2222, key2222);
  round round_24 (round2424, round2323, key2323);
  round round_25 (round2525, round2424, key2424);
  round round_26 (round2626, round2525, key2525);
  round round_27 (round2727, round2626, key2626);
  round round_28 (round2828, round2727, key2727);
  round round_29 (round2929, round2828, key2828);
  round round_30 (round3030, round2929, key2929);

//The last module to encrypt,use key_addtion
  key_addition keyyyy(c, round3030, key3030);

endmodule
