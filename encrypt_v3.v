/* Copyright (C) 2017 Daniel Page <csdsp@bristol.ac.uk>
 *
 * Use of this source code is restricted per the CC BY-NC-ND license, a copy of 
 * which can be found via http://creativecommons.org (and should be included as 
 * LICENSE.txt within the associated archive or repository).
 */

`include "params.h"

module encrypt_v3(  input wire [ `N_K - 1 : 0 ]   k,
                    input wire [ `N_B - 1 : 0 ]   m,
                   output wire [ `N_B - 1 : 0 ]   c,

                    input wire                  clk );

  // Stage 4: complete this module implementation

  wire [63:0] theResultOfRound [0:`N_R-1]; //the result of round
  wire [79:0] theKeySchedule [0:`N_R-1]; //the key of keyschedule
  wire [63:0] finalKeyOutput; // the output of Key_addition

  reg [79:0] keySiganl [0:`N_R];  // the key bewteen the key_schedule
  reg [63:0] checkSiganl [0:`N_R];    // result of x

  reg [63:0] theResult;
  assign c = theResult; //assign the final result

  //install the modules of round and key_schedule
genvar i;

generate
  for (i = 0; i < `N_R; i = i + 1) begin : flow

    wire [63:0] theOutputOfRound; //the output of round
    wire [79:0] kOfRound;  //the k of round
    wire [79:0] xOfKeySchedule;  //the key bewteen keyschedule

    if (i == 0) begin

      assign kOfRound = k;           //first input is k
      assign theOutputOfRound = m;   //first input is m
      assign xOfKeySchedule = k;    // first input of key_schedule is k

    end
    
    else begin

      assign theOutputOfRound = checkSiganl[i]; //use the last result
      assign xOfKeySchedule = keySiganl[i]; // use the previous key
      assign kOfRound = keySiganl[i];   // same as

    end

    // install round
    round round111 (theResultOfRound[i],theOutputOfRound,kOfRound);

    wire [4:0] iii = i + 1;  // 显式声明为 5 位

    // install key_schedule 
    key_schedule key_schedule111 (theKeySchedule[i],xOfKeySchedule,iii);

  end

endgenerate

  //install key_addition 
  key_addition key_addition111 (finalKeyOutput,checkSiganl[`N_R],keySiganl[`N_R]);

  //do the compute when clk is positive
  always @(posedge clk) begin

    //first input is m and k
    checkSiganl[0] <= m;            
    keySiganl[0] <= k;          
end

 always @(posedge clk) begin
    // update the result of computation
    for (integer j = 0; j < `N_R; j = j + 1) begin

      keySiganl[j+1] <= theKeySchedule[j];  
      checkSiganl[j+1] <= theResultOfRound[j];

    end
  end

  // update the final output of sysytem when clk is negative
  always @(negedge clk) begin

    if (checkSiganl[`N_R] != `N_B  && keySiganl[`N_R] != `N_K) begin

      theResult <= finalKeyOutput; // the fianl reult is the output of key_schedule

    end 
    
    else begin

      theResult <= `N_B;             // output nothing

    end

  end

endmodule
