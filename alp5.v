module dss;
wire [8:0] X;
wire [40:0] A;
wire [11:0] B;
wire [7:0] Z;
wire [16:0] C;
wire [15:0] fg;
wire [15:0] ex;
wire [15:0] c;
wire [15:0] gf;
wire [2:1] mgg;
wire [7:0] al;
wire [7:0] bl;
wire [4:0] bf;
wire [7:0] d;
wire [7:0] s;

wire [5:0] mode1;
wire [5:0] mode;
wire [7:0] ct;
wire [7:0] ct1;
wire [7:5] ct2;
wire [0:0] Z1;
wire [7:0] cm;
wire [7:0] cm1;
wire [3:0] st;
reg [0:0] if1;

reg [7:0] cl;
wire [7:0] cl1;
wire [8:0] itx;
reg [0:0] clk;

wire [8:0] W;
reg [8:0] D1;
reg [8:0] D2;
wire [8:0] nuttela1;
wire [8:0] nuttela2;
wire [8:0] cv;
wire [8:0] cv1;
wire [8:0] cf1;
wire [8:0] cf2;

reg [8:0] r1;
reg [8:0] r2;
reg [8:0] r3;
reg [8:0] r4;
reg [8:0] r5;

wire [7:0] ctA1 ,ctA2 ,ctA3 ,ctA4 ,ctA5 ,ctA6 ,ctA7 ,ctA8;
wire [7:0] ct1A1 ,ct1A2 ,ct1A3 ,ct1A4 ,ct1A5 ,ct1A6 ,ct1A7 ,ct1A8;
wire [3:0] stA1 ,stA2 ,stA3 ,stA4 ,stA5 ,stA6 ,stA7 ,stA8;
wire [5:0] modeA1 ,modeA2 ,modeA3 ,modeA4 ,modeA5 ,modeA6 ,modeA7 ,modeA8;
wire [0:0] modeifA1 ,modeifA2 ,modeifA3 ,modeifA4 ,modeifA5 ,modeifA6 ,modeifA7 ,modeifA8;


 
 
//code
assign ctA1 = 0; assign ct1A1 = 0; assign stA1 = 0; assign modeA1 = 0; assign modeifA1 = 0; //line 1

assign ctA2 = 0; assign ct1A2 = 0; assign stA2 = 0; assign modeA2 = 0;assign modeifA1 = 0;  //line 2

assign ctA3 = 0; assign ct1A3 = 0; assign stA3 = 0; assign modeA3 = 0; assign modeifA1 = 0; //line 3

assign ctA4 = 0; assign ct1A4 = 0; assign stA4 = 0; assign modeA4 = 0; assign modeifA1 = 0; //line 4

assign ctA5 = 0; assign ct1A5 = 0; assign stA5 = 0; assign modeA5 = 0;assign modeifA1 = 0;  //line 5

assign ctA6 = 0; assign ct1A6 = 0; assign stA6 = 0; assign modeA6 = 0; assign modeifA1 = 0; //line 6

assign ctA8 = 0; assign ct1A7 = 0; assign stA7 = 0; assign modeA7 = 0; assign modeifA1 = 0;//line 7

assign ctA8 = 0; assign ct1A8 = 0; assign stA8 = 0; assign modeA8 = 0; assign modeifA1 = 0; //line 8

assign cl1[7:0] = ~cl[7:0];
assign ln1 = cl1[0] & cl[1] & cl[2] & cl[3] & cl[4] & cl[5] & cl[6] & cl[7];
assign ln2 = cl[0] & cl1[1] & cl[2] & cl[3] & cl[4] & cl[5] & cl[6] & cl[7];
assign ln3 = cl1[0] & cl1[1] & cl[2] & cl[3] & cl[4] & cl[5] & cl[6] & cl[7];
assign ln4 = cl[0] & cl[1] & cl1[2] & cl[3] & cl[4] & cl[5] & cl[6] & cl[7];
assign ln5 = cl1[0] & cl[1] & cl1[2] & cl[3] & cl[4] & cl[5] & cl[6] & cl[7];
assign ln6 = cl[0] & cl1[1] & cl1[2] & cl[3] & cl[4] & cl[5] & cl[6] & cl[7];
assign ln7 = cl1[0] & cl1[1] & cl1[2] & cl[3] & cl[4] & cl[5] & cl[6] & cl[7];
assign ln8 = cl[0] & cl[1] & cl[2] & cl1[3] & cl[4] & cl[5] & cl[6] & cl[7];
 
assign ct[7:0] = ((ctA1[7:0] & {8{ln1}}) | (ctA2[7:0] & {8{ln2}}) | (ctA3[7:0] & {8{ln3}}) | (ctA4[7:0] & {8{ln4}}) | (ctA5[7:0] & {8{ln5}}) | (ctA6[7:0] & {8{ln6}}) | (ctA7[7:0] & {8{ln7}}) | (ctA8[7:0] & {8{ln8}}));
assign ct1[7:0] = ((ct1A1[7:0] & {8{ln1}}) | (ct1A2[7:0] & {8{ln2}}) | (ct1A3[7:0] & {8{ln3}}) | (ct1A4[7:0] & {8{ln4}}) | (ct1A5[7:0] & {8{ln5}}) | (ct1A6[7:0] & {8{ln6}}) | (ct1A7[7:0] & {8{ln7}}) | (ct1A8[7:0] & {8{ln8}}));
assign st[3:0] = ((stA1[3:0] & {4{ln1}}) | (stA2[3:0] & {4{ln2}}) | (stA3[3:0] & {4{ln3}}) | (stA4[3:0] & {4{ln4}}) | (stA5[3:0] & {4{ln5}}) | (stA6[3:0] & {4{ln6}}) | (stA7[3:0] & {4{ln7}}) | (stA8[3:0] & {4{ln8}}));
assign mode[5:0] = ((modeA1[5:0] & {6{ln1}}) | (modeA2[5:0] & {6{ln2}}) | (modeA3[5:0] & {6{ln3}}) | (modeA4[5:0] & {6{ln4}}) | (mode[5:0] & {6{ln5}}) | (modeA6[5:0] & {6{ln6}}) | (modeA7[5:0] & {6{ln7}}) | (modeA8[5:0] & {6{ln8}}));
assign modeif = ((modeA1[0] & ln1) | (modeA2[0] & ln2) | (modeA3[0] & ln3) | (modeA4[0] & ln4) | (mode[0] & ln5) | (modeA6[0] & ln6) | (modeA7[0] & ln7) | (modeA8[0] & ln8));

 
 

 
 //input
always @(posedge out) begin
   if (|(nuttela1[7:0])) begin
      D1 = 0;
      D1 = nuttela1;
   end
end

always @(posedge out) begin
   if (|(nuttela2[7:0])) begin
      D2 = 0;
      D2 = nuttela2;
   end
end

always @(posedge st[0]) begin
   D1 = 0;
end 

always @(posedge st[1]) begin
   D2 = 0;
end 

assign ct = 3; //left number
assign ct1 = 4; //right number
assign st = 3;
assign mode = 3;
assign modeif = 0;
assign Z1 = 1;

assign m1 = 0; // set 1 if minus left number
assign m2 = 0; //set 1 if minus right number


 
initial begin
    clk = 1;
    cl = 0;
    r1 = 0;
    r2 = 0;
    r3 = 0;
    r4 = 0;
    r5 = 0;
    D1 = 0;
    D2 = 0;
    if1 = 0;
end


 
//program counter
always begin
   clk[0] = 0; //clock
   #5;
   clk[0] = 1;
   #5;
end
 
//jump
always @(posedge clk) begin
   if (bf[3] & clk[0]) begin //0 cl
      cl = 0;
      #1;
      cl = ct;
   end
end


 
 //counter
 always @(clk) begin
    if (clk[0] & ~cl[0])
       cl[0] = 1;
    else
    if (clk[0] & clk[1])
       cl[0] = 0;
end
assign itx[1] = (clk[0] & cl[0]);


 always @(clk) begin
    if (itx[1] & ~cl[1])
       cl[1] = 1;
    else
    if (itx[1] & itx[2])
       cl[1] = 0;
end
assign itx[2] = (itx[1] & cl[1]);


 always @(clk) begin
    if (itx[2] & ~cl[2])
       cl[2] = 1;
    else
    if (itx[2] & itx[3])
       cl[2] = 0;
end
assign itx[3] = (itx[2] & cl[2]);


 always @(clk) begin
    if (itx[3] & ~cl[3])
       cl[3] = 1;
    else
    if (itx[3] & itx[4])
       cl[3] = 0;
end
assign itx[4] = (itx[3] & cl[3]);


 always @(clk) begin
    if (itx[4] & ~cl[4])
       cl[4] = 1;
    else
    if (itx[4] & itx[5])
       cl[4] = 0;
end
assign itx[5] = (itx[4] & cl[4]);


 always @(clk) begin
    if (itx[5] & ~cl[5])
       cl[5] = 1;
    else
    if (itx[5] & itx[6])
       cl[5] = 0;
end
assign itx[6] = (itx[5] & cl[5]);


 always @(clk) begin
    if (itx[6] & ~cl[6])
       cl[6] = 1;
    else
    if (itx[6] & itx[7])
       cl[6] = 0;
end
assign itx[7] = (itx[6] & cl[6]);

 always @(clk) begin
    if (itx[7] & ~cl[7])
       cl[7] = 1;
    else
    if (itx[7] & itx[8])
       cl[7] = 0;
end
assign itx[8] = (itx[7] & cl[7]);


 
//instruc 
assign mode1[5:0] = ~mode[5:0];
assign bf[0] = mode[0] & mode1[1] & mode1[2] & if1; //instruc
assign bf1 = mode1[0] & mode[1] & mode1[2];      //if
assign bf[2] = mode[0] & mode[1] & mode1[2] & if1; //buffer input
assign bf[3] = mode1[0] & mode1[1] & mode[2] & if1; //jump
assign bf[4] = mode[0] & mode[1] & mode[2] & if1; //change prog

assign d[7:0] = D2[7:0] | (ct[7:0] & {8{bf[2]}});
assign s[7:0] = D1[7:0] | (ct1[7:0] & {8{bf[2]}}); //buffer
assign mgg = D1[8] | (m1 & bf[2]);  
assign mgg1 = D2[8] | (m2 & bf[2]);

assign cm[7:0] = ct[7:0] & {8{bf[0]}};
assign cm1[7:0] = ct1[7:0] & {8{bf[0]}};   //instruc

assign if2 = |({8{Z1}} ^ (ct[7:0] & {8{bf1}}));   //if


 
//save if
always @(cl) begin
    if (modeif & ~if2)
       if1 = 0;
    else
       if1 = 1;
end


 
//for minus
assign M = mgg ^ mgg1;



 
//what bigger module
assign c[14] = d[7] & gf[15];
assign c[15] = s[7] & gf[15];
assign fg[14] = gf[14] & gf[15];
assign fg[15] = c[14] & c[15];
assign gf[14] = ~(d[7] | s[7]);
assign gf[15] = 1;
assign ex[14] = fg[15] ^ c[14];
assign ex[15] = fg[15] ^ c[15];

assign c[12] = d[6] & gf[13];
assign c[13] = s[6] & gf[13];
assign fg[12] = gf[12] & gf[13];
assign fg[13] = c[12] & c[13];
assign gf[12] = ~(d[6] | s[6]);
assign gf[13] = fg[14] | fg[15];
assign ex[12] = fg[13] ^ c[12];
assign ex[13] = fg[13] ^ c[13];

assign c[10] = d[5] & gf[11];
assign c[11] = s[5] & gf[11];
assign fg[10] = gf[10] & gf[11];
assign fg[11] = c[10] & c[11];
assign gf[10] = ~(d[5] | s[5]);
assign gf[11] = fg[12] | fg[13];
assign ex[10] = fg[11] ^ c[10];
assign ex[11] = fg[11] ^ c[11];

assign c[8] = d[4]  & gf[9];
assign c[9] = s[4]  & gf[9];
assign fg[8] = gf[8] & gf[9];
assign fg[9] = c[8] & c[9];
assign gf[8] = ~(d[4] | s[4]);
assign gf[9] = fg[10] | fg[11];
assign ex[8] = fg[9] ^ c[8];
assign ex[9] = fg[9] ^ c[9];

assign c[6] = d[3] & gf[7];
assign c[7] = s[3] & gf[7];
assign fg[6] = gf[6] & gf[7];
assign fg[7] = c[6] & c[7];
assign gf[6] = ~(d[3] | s[3]);
assign gf[7] = fg[8] | fg[9];
assign ex[6] = fg[7] ^ c[6];
assign ex[7] = fg[7] ^ c[7];

assign c[4] = d[2] & gf[5];
assign c[5] = s[2] & gf[5];
assign fg[4] = gf[4] & gf[5];
assign fg[5] = c[4] & c[5];
assign gf[4] = ~(d[2] | s[2]);
assign gf[5] = fg[6] | fg[7];
assign ex[4] = fg[5] ^ c[4];
assign ex[5] = fg[5] ^ c[5];

assign c[2] = d[1] & gf[3];
assign c[3] = s[1] & gf[3];
assign fg[2] = gf[2] & gf[3];
assign fg[3] = c[2] & c[3];
assign gf[2] = ~(d[1] | s[1]);
assign gf[3] = fg[4] | fg[5];
assign ex[2] = fg[3] ^ c[2];
assign ex[3] = fg[3] ^ c[3];

assign c[0] = d[0] & gf[1];
assign c[1] = s[0] & gf[1];
assign fg[0] = gf[0] & gf[1];
assign fg[1] = c[0] & c[1];
assign gf[0] = ~(d[0] | s[0]);
assign gf[1] = fg[2] | fg[3];
assign ex[0] = fg[1] ^ c[0];
assign ex[1] = fg[1] ^ c[1];


assign exx1 = ex[0] ^ ex[3] ^ ex[5] ^ ex[7] ^ ex[9] ^ ex[11] ^ ex[13] ^ ex[15]; //left bigger
assign exx2 = ex[1] ^ ex[2] ^ ex[4] ^ ex[6] ^ ex[8] ^ ex[10] ^ ex[12] ^ ex[14]; //right bigger


 
//for minus
assign vs = exx2 & mgg1;

assign k1 = ~(vs);
assign k2 = ~(k1); 

assign al = (d & {8{k1}}) | (s & {8{k2}});
assign bl = (s & {8{k1}}) | (d & {8{k2}});


 
//ALP
assign B[0] = M;
assign A[2] = bl[0] ^ M;
assign A[0] = al[0];
assign X[1] = A[3] | A[4] | A[5];
assign A[3] = A[0] & A[2];
assign A[4] = A[0] & B[0];
assign A[5] = A[2] & B[0];
assign Z[0] = B[0] ^ A[2] ^ A[0]; //exit

assign B[1] = X[1];
assign A[7] = bl[1] ^ M;
assign A[6] = al[1];
assign X[2] = A[8] | A[9] | A[10];
assign A[8] = A[7] & A[6];
assign A[9] = A[6] & B[1];
assign A[10] = A[7] & B[1];
assign Z[1] = B[1] ^ A[7] ^ A[6]; //exit

assign B[2] = X[2];
assign A[12] = bl[2] ^ M;
assign A[11] = al[2];
assign X[3] = A[13] | A[14] | A[15];
assign A[13] = A[11] & A[12];
assign A[14] = A[11] & B[2];
assign A[15] = A[12] & B[2];
assign Z[2] = B[2] ^ A[12] ^ A[11]; //exit

assign B[3] = X[3];
assign A[17] = bl[3] ^ M;
assign A[16] = al[3];
assign X[4] = A[18] | A[19] | A[20];
assign A[18] = A[16] & A[17];
assign A[19] = A[16] & B[3];
assign A[20] = A[17] & B[3];
assign Z[3] = B[3] ^ A[17] ^ A[16]; //exit

assign B[4] = X[4];
assign A[22] = bl[4] ^ M;
assign A[21] = al[4];
assign X[5] = A[23] | A[24] | A[25];
assign A[23] = A[21] & A[22];
assign A[24] = A[21] & B[4];
assign A[25] = A[22] & B[4];
assign Z[4] = B[4] ^ A[22] ^ A[21]; //exit
 
assign B[5] = X[5];
assign A[27] = bl[5] ^ M;
assign A[26] = al[5];
assign X[6] = A[28] | A[29] | A[30];
assign A[28] = A[26] & A[27];
assign A[29] = A[26] & B[5];
assign A[30] = A[27] & B[5];
assign Z[5] = B[5] ^ A[27] ^ A[26]; //exit

assign B[6] = X[6];
assign A[32] = bl[6] ^ M;
assign A[31] = al[6];
assign X[7] = A[33] | A[34] | A[35];
assign A[33] = A[31] & A[32];
assign A[34] = A[31] & B[6];
assign A[35] = A[32] & B[6];
assign Z[6] = B[6] ^ A[32] ^ A[31]; //exit

assign B[7] = X[7];
assign A[37] = bl[7] ^ M;
assign A[36] = al[7];
assign X[8] = A[38] | A[39] | A[40];
assign A[38] = A[36] & A[37];
assign A[39] = A[36] & B[7];
assign A[40] = A[37] & B[7];
assign Z[7] = B[7] ^ A[37] ^ A[36]; //exit

assign fff = M ^ (exx2 & mgg1) ^ (exx1 & mgg);
assign W[7:0] = Z[7:0];
assign W[8] = fff;



 
//REG SYSTEM
assign ct[7:5] = ~ct2[7:5];
assign cv[5:0] = ~ct[5:0];
assign cv1[5:0] = ~ct1[5:0];

assign out = ct2[5] & ct[6] & ct[7];
assign sve = ct[5] & ct2[6] & ct[7];
assign del = ct2[5] & ct2[6] & ct[7];

assign cf1[0] = ct[0] & cv[1] & cv[2] & cv[3] & cv[4];
assign cf1[1] = cv[0] & ct[1] & cv[2] & cv[3] & cv[4];
assign cf1[2] = ct[0] & ct[1] & cv[2] & cv[3] & cv[4];
assign cf1[3] = cv[0] & cv[1] & ct[2] & cv[3] & cv[4];
assign cf1[4] = ct[0] & cv[1] & ct[2] & cv[3] & cv[4];

assign cf2[0] = ct1[0] & cv1[1] & cv1[2] & cv1[3] & cv1[4];
assign cf2[1] = cv1[0] & ct1[1] & cv1[2] & cv1[3] & cv1[4];
assign cf2[2] = ct1[0] & ct1[1] & cv1[2] & cv1[3] & cv1[4];
assign cf2[3] = cv1[0] & cv1[1] & ct1[2] & cv1[3] & cv1[4];
assign cf2[4] = ct1[0] & cv1[1] & ct1[2] & cv1[3] & cv1[4];

always @(|(ct[7:5])) begin
   if (sve & (cf1[0] | cf2[0]))
      r1 = W;
   else
   if (del & (cf1[0] | cf2[0]))
      r1 = 0;
end

always @(|(ct[7:5])) begin
   if (sve & (cf1[1] | cf2[1]))
      r2 = W;
   else
   if (del & (cf1[1] | cf2[1]))
      r2 = 0;
end


always @(|(ct[7:5])) begin
   if (sve & (cf1[2] | cf2[2]))
      r3 = W;
   else
   if (del & (cf1[2] | cf2[2]))
      r3 = 0;
end


always @(|(ct[7:5])) begin
   if (sve & (cf1[3] | cf2[3]))
      r4 = W;
   else
   if (del & (cf1[3] | cf2[3]))
      r4 = 0;
end


always @(|(ct[7:5])) begin
   if (sve & (cf1[4] | cf2[4]))
      r5 = W;
   else
   if (del & (cf1[4] | cf2[4]))
      r5 = 0;
end

 
//output reg
assign nuttela1 = ({9{out}} & (({9{cf1[0]}} & r1[8:0]) | ({9{cf1[1]}} & r2[8:0]) | ({9{cf1[2]}} & r3[8:0]) | ({9{cf1[3]}} & r4[8:0]) | ({9{cf1[4]}} & r5[8:0])));
assign nuttela2 = ({9{out}} & (({9{cf2[0]}} & r1[8:0]) | ({9{cf2[1]}} & r2[8:0]) | ({9{cf2[2]}} & r3[8:0]) | ({9{cf2[3]}} & r4[8:0]) | ({9{cf2[4]}} & r5[8:0])));


 
initial begin
    #1;
$display("help info");
 $display("vs = %d", vs);
$display("fff = %d", fff);
$display("k1 = %d", k1);
$display("k2 = %d", k2);
$display( ex[0]);
$display( ex[3]);
$display( ex[5]);
$display( ex[7]);
$display( ex[9]);
$display( ex[11]);
$display( ex[13]);
$display( ex[15]);
$display("next");
$display( ex[1]);
$display( ex[2]);
$display( ex[4]);
$display( ex[6]);
$display( ex[7]);
$display( ex[10]);
$display( ex[12]);
$display( ex[13]);
$display("left = ", d);
$display("right = ", s);
$display("left bigger = %d", exx2);
$display("right bigger = %d", exx1);
$display("Minus = %d", M);
$display("cl = %d", cl);
$display("clk = %d", clk);
$display("D1 = %d", D1);
$display("D2 = %d", D2);
$display("clk = %d", clk);
$display("if1 = %d", if1);
$display("clk = %d", clk);
$display("r1 = %d", r1);
$display("r2 = %d", r2);
$display("r3 = %d", r3);
$display("r4 = %d", r4);
$display("r5 = %d", r5);
$display("lol");
$display("left alp input = %d", al);
$display("right alp input = %d", bl);
$display("mode number = %d", bf);
 if (fff == 1) begin
$display("output = -%d", Z);
end
 if (fff == 0) begin
$display("output = %d", Z);
end
#3000;
$finish;
end
endmodule
