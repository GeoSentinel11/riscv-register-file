`timescale 1ns/1ps

module tb_register_file;
reg clk;
reg write_enable;
reg[4:0] write_address;
reg[31:0] write_data;

reg[4:0] read_address1;
reg[4:0] read_address2;
wire[31:0] read_data1;
wire[31:0] read_data2;
wire [31:0] debug_x0;
wire [31:0] debug_x1;
wire [31:0] debug_x2;

assign debug_x0 = uut.registers[0];
assign debug_x1 = uut.registers[1];
assign debug_x2 = uut.registers[2];

//DUT instantiation
register_file uut(
.clk(clk),.write_enable(write_enable),
.write_address(write_address),.write_data(write_data),
.read_address1(read_address1),
.read_address2(read_address2),.read_data1(read_data1),
.read_data2(read_data2)
);

//clock generation
always #5 clk=~clk;

initial begin
$dumpfile("waveforms/register_file.vcd");
$dumpvars(0, tb_register_file);
clk=0;
write_enable=0;
write_address=0;
write_data=0;
read_address1=0;
read_address2=0;

//test1 write 100 on x1

@(negedge clk);
write_enable=1;
write_address=1;
write_data=32'd100;

@(negedge clk);
write_enable=0;
//test2 read x1

read_address1=1;
#1;
if(read_data1==32'd100)
$display("Test 1 Pass: Read x1");
else
$display("Test 1 Fail: Read x1");

//test 3 write 200 on x2
@(negedge clk);
write_enable=1;
write_address=2;
write_data=32'd200;
@(negedge clk);
write_enable=0;

//test 4 simultaneous read from x1 and x2
read_address1=1;
read_address2=2;
#1;
if(read_data1==100 && read_data2==200)
$display("Test 2 Pass: Dual read");
else
$display("Test 2 Fail: Dual read");

// test 5 : attemp to write on x0

@(negedge clk);
write_enable=1;
write_address=0;
write_data=32'd500;
@(negedge clk);
write_enable=0;

read_address1=0;
#1;
if(read_data1==0)
$display("Test 3 Pass: x0 remains zero");
else
$display("Test 3 Fail: x0 changed");
//test 4 overwrite x1 with 300
@(negedge clk);
write_enable=1;
write_address=1;
write_data=32'd300;
@(negedge clk);
write_enable=0;

read_address1=1;
#1;
if(read_data1==32'd300)
$display("Test 4 PASS: Register overwritten");
else
$display("Test 4 Fail: Register overwritten");

//test 5 same register through both read ports
read_address1=1;
read_address2=1;
#1
if(read_data1==32'd300&& read_data2==32'd300)
$display("Test 5 Pass: Same register dual read");
else
$display("Test  5 Fail: Same register dual read");
// Test 6: Asynchronous read
read_address1 = 2;
#1;

if (read_data1 == 32'd200)
    $display("Test 6 PASS: Asynchronous read");
else
    $display("Test 6 FAIL: Asynchronous read");

$finish;
end
endmodule
