`timescale 1ns / 1ps

module data_mem (
    input         clk,
    input         rst,
    input         dwe,
    input  [ 2:0] i_funct3,
    input  [31:0] daddr,
    input  [31:0] dwdata,
    output [31:0] drdata
);
    //byte address
    // logic [7:0] dmem[0 : 31];
    //
    // always @(posedge clk) begin
    // if (dwe) begin
    // dmem[dwaddr+0] <= dwdata[7:0];
    // dmem[dwaddr+1] <= dwdata[15:8];
    // dmem[dwaddr+2] <= dwdata[23:16];
    // dmem[dwaddr+3] <= dwdata[31:24];            
    // end
    // end
    //
    // assign drdata = {
    // dmem[dwaddr],dmem[dwaddr+1],dmem[dwaddr+2],dmem[dwaddr+3]
    // };


    //word address
    logic [31:0] dmem[0:31];
    // always_ff @(posedge clk) begin
    //     if (dwe) begin
    //         if (i_funct3 == 3'b000) begin    //SB
    //             dmem[daddr[8:2]] <= dwdata;   
    //         end

    //         if (i_funct3 == 3'b001) begin   //SH
    //              dmem[daddr[16:2]] <= dwdata;  
    //         end

    //         if (i_funct3 == 3'b010) begin //sw
    //             dmem[daddr[31:2]] <= dwdata;  
    //         end
    //     end
    // end

    always_ff @(posedge clk) begin
        if (dwe) begin

            case (i_funct3)
                3'b010: begin  //sw
                    dmem[daddr[31:2]] <= dwdata;
                end

                3'b000: begin  // SB
                    case (daddr[1:0])
                        2'b00: dmem[daddr[31:2]][7:0] <= dwdata[7:0];
                        2'b01: dmem[daddr[31:2]][15:8] <= dwdata[7:0];
                        2'b10: dmem[daddr[31:2]][23:16] <= dwdata[7:0];
                        2'b11: dmem[daddr[31:2]][31:24] <= dwdata[7:0];
                    endcase
                end

                3'b001: begin  //SH
                    case (daddr[1])
                        1'b0: dmem[daddr[31:2]][15:0] <= dwdata[15:0];
                        1'b1: dmem[daddr[31:2]][31:16] <= dwdata[15:0];
                    endcase
                end
            endcase
        end
    end

    assign drdata = dmem[daddr[31:2]];

endmodule
