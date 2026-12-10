# computer-8bit-verilog
5,1v work if do 1line
i just wont know how do many actions even though I have the needed modules 
D1 AND D2 inputs alp
nuttela1 and nuttela2 output form file system
alp alp
fff- say number  - or +
9bit bus between memory and cpu (8bit number 1bit -)
ct ct1 number input  modd mode  modeif keep if on

My computer can do  if jump instructions(159-164)

Take data  save and delete(ct[7:5]) (359-361)

He alow line code expansion up to 255(8bit program counter)(you can easy expand)

"Cl" is number of current line of code 
Clk-is clock

also alp supports any absolute range 255 to -255 withoit any bugs(my smart two-component code architecture)

Also system of comparing which number is bigger (190-264)(output exx1(left) exx2(right)

129-145 is input system from Registers
D1 is left number to cpu
D2 is right number to cpu

Nutela1 output left Register system to D1
Nutela2 output left Register system to D2

the memory system can execute 2 instructions of 1 kind 
For example delete 1 and 2 reg

Then limit of program counter come 11111111 we get to(1 )00000000 due to overflow 
also if checks the value output from the alp 
For exaple
Will 2 + 3 be 5 at the output of the ALP? 
If yea The processor executes all the instructions on which the suborder is turned on sequentially in modeif 

also ct and ct1 are inputs to the processor (mode) selects a specific type of instruction  

Although I didn't make flags because I don't see any point in them, they can be easily added by type.  
Assign overflow = X[8];
Assign minus = fff;

Also Z is ouput of alp

And l make D1 and D2 ,nuttela1 and nuttela2 [8:0] because l take minus also from file system

M1(minust left number) and M2( minus right number)

I didn't add a minus because I forgot, but I will make later. 


5.v never gets on 
not work bug somewhere in counter
as l understand in counter because 5tiks always mayby it come in circle

ALSO IF WONT TEST   TAP  CTRL+C   CODE WITH BUG NOT ENDS
