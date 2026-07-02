/////////////////////////////////////////////////////////////
// Golden reference model for pipelined multiplier
//
// Authors         : Ken Stevens <kstevens@ece.utah.edu>
// Mod Date        : January 2023
// Revision        : 0.3
// Status          : 
// Bug Reports     : Ken Stevens <kstevens@ece.utah.edu>
//
// This program validates the design for a function unit that has been
// designed in a four-deep pipeline.  It is a simple debug pattern
// that runs a loop multiplying the inputs by 1 to 10 in all permuations.
// 
// Bugs:
//
// Improvements:
//
// Comments:
//
// Commands:
//   Compile with: "g++ -Wall -O -o goldenmodelsimple goldenmodelsimple.cpp"
//
///////////////////////////////////////////////////////////////

#include <stdio.h>

int main()
{
    int inA, inB;
    int result, stage0, stage1, stage2, stage3;

    // reset all pipeline stage latches.
    result = stage0 = stage1 = stage2 = stage3 = 0;

    // Loop 25 times doing permutations of a*b with small positive integers
    for (inA = 1; inA < 6; inA++) {
	for (inB = 0; inB < 5; inB++) {

	    // shift data through pipeline
	    stage3 = stage2;
	    stage2 = stage1;
	    stage1 = stage0;
	    stage0 = result;
	    result = (inA * inA) - (inA * inB);

	    // print out result of pipelined multipler
	    // can only observe last stage
	    printf("a = %d, b = %d, result = %d\n", inA, inB, stage3);
	}
    }

    return 0;
}
