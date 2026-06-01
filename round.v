/* Copyright (C) 2017 Daniel Page <csdsp@bristol.ac.uk>
 *
 * Use of this source code is restricted per the CC BY-NC-ND license, a copy of 
 * which can be found via http://creativecommons.org (and should be included as 
 * LICENSE.txt within the associated archive or repository).
 */

module round( output wire [ 63 : 0 ] r, 
               input wire [ 63 : 0 ] x, 
               input wire [ 79 : 0 ] k );

  // Stage 1: complete this module implementation

// Intermediate variable
  wire [63:0] keyyy;       
  wire [63:0] mergeee;       
  wire [63:0] permmm;

// Divided into 16 groups
  wire [3:0] spilttt0;
  wire [3:0] spilttt1;
  wire [3:0] spilttt2;
  wire [3:0] spilttt3;
  wire [3:0] spilttt4;
  wire [3:0] spilttt5;
  wire [3:0] spilttt6;
  wire [3:0] spilttt7;
  wire [3:0] spilttt8;
  wire [3:0] spilttt9;
  wire [3:0] spilttt10;
  wire [3:0] spilttt11;
  wire [3:0] spilttt12;
  wire [3:0] spilttt13;
  wire [3:0] spilttt14;
  wire [3:0] spilttt15;

//Each 4-bit block passes through the S-box
  wire [3:0] sboxxx0;
  wire [3:0] sboxxx1;
  wire [3:0] sboxxx2;
  wire [3:0] sboxxx3;
  wire [3:0] sboxxx4;
  wire [3:0] sboxxx5;
  wire [3:0] sboxxx6;
  wire [3:0] sboxxx7;
  wire [3:0] sboxxx8;
  wire [3:0] sboxxx9;
  wire [3:0] sboxxx10;
  wire [3:0] sboxxx11;
  wire [3:0] sboxxx12;
  wire [3:0] sboxxx13;
  wire [3:0] sboxxx14;
  wire [3:0] sboxxx15;

// xor operation
  key_addition key_addition1 (keyyy, x, k);

// Group the data
  split_0 spilt1 (
    spilttt0,
    spilttt1,
    spilttt2,
    spilttt3,
    spilttt4,
    spilttt5,
    spilttt6,
    spilttt7,
    spilttt8,
    spilttt9,
    spilttt10,
    spilttt11,
    spilttt12,
    spilttt13,
    spilttt14,
    spilttt15,
    keyyy);

// Each 4-bit block is input into the S-box
  sbox sbox0 (sboxxx0, spilttt0);
  sbox sbox1 (sboxxx1, spilttt1);
  sbox sbox2 (sboxxx2, spilttt2);
  sbox sbox3 (sboxxx3, spilttt3);
  sbox sbox4 (sboxxx4, spilttt4);
  sbox sbox5 (sboxxx5, spilttt5);
  sbox sbox6 (sboxxx6, spilttt6);
  sbox sbox7 (sboxxx7, spilttt7);
  sbox sbox8 (sboxxx8, spilttt8);
  sbox sbox9 (sboxxx9, spilttt9);
  sbox sbox10 (sboxxx10, spilttt10);
  sbox sbox11 (sboxxx11, spilttt11);
  sbox sbox12 (sboxxx12, spilttt12);
  sbox sbox13 (sboxxx13, spilttt13);
  sbox sbox14 (sboxxx14, spilttt14);
  sbox sbox15 (sboxxx15, spilttt15);

// merge together
  merge_0 merge111 (
    mergeee,
    sboxxx0,
    sboxxx1,
    sboxxx2,
    sboxxx3,
    sboxxx4,
    sboxxx5,
    sboxxx6,
    sboxxx7,
    sboxxx8,
    sboxxx9,
    sboxxx10,
    sboxxx11,
    sboxxx12,
    sboxxx13,
    sboxxx14,
    sboxxx15);

//through the perm module
  perm perm1 (r, mergeee);

endmodule
