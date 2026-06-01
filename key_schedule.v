/* Copyright (C) 2017 Daniel Page <csdsp@bristol.ac.uk>
 *
 * Use of this source code is restricted per the CC BY-NC-ND license, a copy of 
 * which can be found via http://creativecommons.org (and should be included as 
 * LICENSE.txt within the associated archive or repository).
 */

module key_schedule( output wire [ 79 : 0 ] r,
                      input wire [ 79 : 0 ] x,
                      input wire [  4 : 0 ] i );

  // Stage 1: complete this module implementation

  wire [79:0] t0;     // Store the result of the rotation
  wire [3:0] xAfterRotatedSbox;   // Used to store the S-box results
  wire [79:0] t1; // Used to store the key after the S-box
  wire [79:0] t2; // the storage of key which is updated by xor
  wire [4:0] xorrr; // Store the result of XOR

// Left-turn operation
  assign t0 = (x << 61) | (x >> 19);

// S-box operation
  sbox sbox1 (xAfterRotatedSbox,t0[79:76]);

// Concatenate the result of the S-box with the remaining 76 bits
  assign t1 = {xAfterRotatedSbox,t0[75:0]};

//Xor operation
  assign xorrr = t1[19:15] ^ i;

//merge the final result
  assign t2 = {t1[79:20], xorrr, t1[14:0]};

//output the result
  assign r = t2;

endmodule
