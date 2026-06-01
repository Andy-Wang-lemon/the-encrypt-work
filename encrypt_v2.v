/* Copyright (C) 2017 Daniel Page <csdsp@bristol.ac.uk>
 *
 * Use of this source code is restricted per the CC BY-NC-ND license, a copy of 
 * which can be found via http://creativecommons.org (and should be included as 
 * LICENSE.txt within the associated archive or repository).
 */

`include "params.h"

module encrypt_v2(  input wire [ `N_K - 1 : 0 ]   k,
                    input wire [ `N_B - 1 : 0 ]   m,
                   output wire [ `N_B - 1 : 0 ]   c,

                    input wire                  clk,
                    input wire                  req,
                   output wire                  ack );

  // Stage 3: complete this module implementation

//Set four states: Request, input, Calculate, and complete
  typedef enum reg [2:0] {  waittt = 3'b000, inputtt = 3'b001,    
                            executeee = 3'b010, finishhh = 3'b011     
  }    theState;

//Variables that define the present state and the next state
  theState theStateNow;
  theState theNextState;

//Initializes the present state and the next state
  initial begin
      theStateNow = waittt;     //The present status is waittt
      theNextState = waittt;    //The next state is waittt
  end

//define the wire and reg we need use
  wire [`N_K - 1 : 0] theNextKey;       //Next key
  wire [`N_B - 1 : 0] outputOfRound;    //Each output of round
  reg [`N_B - 1 : 0] theResultOfRound;  //Present result
  wire [`N_B - 1 : 0] finalOutput;      //final output of system
  reg [`N_K - 1 : 0] keyNow;            //the input of key_schedule
  reg ackkk;                            //present ackkk reg
  reg [4:0] theNumOfRound;              //how many rounds were done
  reg [`N_B - 1 : 0] finalResult;       //reg of finalresult,equals to finalOutput

// define round \ key_schedule \ key_addtion modlues
  round round111 (outputOfRound, theResultOfRound, keyNow);
  key_schedule keySchedule111 (theNextKey, keyNow, theNumOfRound);
  key_addition keyAddtion111 (finalOutput, theResultOfRound, keyNow);

//the number of rounds we need to do
  parameter theNumOfrounddd = `N_R;

assign ack = ackkk;

//Initializes the state of the system at the beginning, the value already entered
  always @(posedge clk)begin

      if (req == 1 && theStateNow == waittt) begin

          keyNow <= k;   //key is k at begin
          theResultOfRound <= m;  //input is m at begin
          theStateNow <= inputtt;  //change the state
          theNumOfRound <= 5'b00001;  //firts round
          ackkk <= 1'b0; //ack is 0 now

      end

  end

  // do the computation and update the state as well
  always @(posedge clk)begin

      if (theStateNow == executeee) begin

          keyNow <= theNextKey;                 //update the key
          theResultOfRound <= outputOfRound;    //update the result
          theNumOfRound <= theNumOfRound + 1;   //update the round

      end 

      else if (theStateNow == finishhh) begin

          finalResult <= finalOutput;   //set the middle varible
          ackkk <= 1'b1;                //set the ack be 1

      end

  end

  // update the state
  always @(posedge clk)begin

      theStateNow <= theNextState;  //converse to a nother state

      if (theStateNow == waittt)begin

          ackkk <= 1'b0;            // set the ack be 0

      end

  end

//what should to
  always @(*) begin
      case (theStateNow)

          waittt:begin         //wait state
              if (req == 1) 
                  theNextState = inputtt;
              else 
                  theNextState = waittt;
          end

          inputtt: theNextState = executeee;

          executeee:begin      //execute state
              if (theNumOfRound < theNumOfrounddd)
                  theNextState = executeee;
              else 
                  theNextState = finishhh;
          end

          finishhh:begin       //finish state
              if (req == 0) 
                  theNextState = waittt;
              else 
                  theNextState = finishhh;
          end

      endcase
  end

  assign c = finalResult;   //ste the c equals to finalResult

endmodule
