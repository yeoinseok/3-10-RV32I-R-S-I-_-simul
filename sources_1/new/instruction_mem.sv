`timescale 1ns / 1ps

module instruction_mem (
    input  [31:0] instr_addr,
    output [31:0] instr_data
);

    logic [31:0] rom[0:31];

    initial begin

        // 1. 초기화: 0번지 워드 전체를 0으로 밀어버리거나 특정 값으로 채우기
        rom[0] = 32'h00812023;  // sw x8, 0(x2)  -> 주소 0 (daddr[1:0]=00)
                                // 결과: dmem[0] = 12345678

        // 2. SB 검증: 1번 바이트 위치만 78로 덮어쓰기 (xxxx78xx)
        rom[1] = 32'h008100a3;  // sb x8, 1(x2)  -> 주소 1 (daddr[1:0]=01)
                                // 결과: dmem[0] = 12347878 (두 번째 바이트가 바뀌어야 함)

        // 3. SB 검증: 2번 바이트 위치만 78로 덮어쓰기 (xx78xxxx)
        rom[2] = 32'h00810123;  // sb x8, 2(x2)  -> 주소 2 (daddr[1:0]=10)
                                // 결과: dmem[0] = 12787878 (세 번째 바이트가 바뀌어야 함)

        // 4. SH 검증: 상위 16비트를 5678로 덮어쓰기 (5678xxxx)
        rom[3] = 32'h00811123;  // sh x8, 2(x2)  -> 주소 2 (daddr[1]=1)
                                // 결과: dmem[0] = 56787878 (상위 절반이 바뀌어야 함)




        

        //rom[0] = 32'h004182b3;  //ADD X5, X3, X4 0000_0000_0100_0001_1000_0010_1011_0011
        //rom[1] = 32'h00812123;  //sw x2 2(x8), sw rs1 = 2, rs2 = 8 , imm[4:0] = 2
        //rom[2] = 32'h00810123;  //sb rs1 = 2, rs2 = 8 , imm[4:0] = 2
        //rom[3] = 32'h00811123;  //sh rs1 = 2, rs2 = 8 , imm[4:0] = 2
        //rom[2] = 32'h00212383;  //Lw x7, x2, 2, 
        //rom[3] = 32'h00438413;  //ADDI x8,x7,4
        //rom[1] = 32'h005201b3;


        //  rom[2]  = 32'h404182b3;  // SUB  x5, x3, x4 (순서 변경됨)
        // rom[3]  = 32'h004192b3;  // SLL  x5, x3, x4
        // rom[4]  = 32'h0041a2b3;  // SLT  x5, x3, x4
        // rom[5]  = 32'h0041b2b3;  // SLTU x5, x3, x4
        // rom[6]  = 32'h0041c2b3;  // XOR  x5, x3, x4
        // rom[7]  = 32'h0041d2b3;  // SRL  x5, x3, x4
        // rom[8]  = 32'h4041d2b3;  // SRA  x5, x3, x4
        // rom[9]  = 32'h0041e2b3;  // OR   x5, x3, x4
        // rom[10]  = 32'h0041f2b3;  // AND  x5, x3, x4
    end

    assign instr_data = rom[instr_addr[31:2]];

endmodule
