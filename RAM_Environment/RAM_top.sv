import uvm_pkg::*;
`include "uvm_macros.svh"
import RAM_test_pkg::*;
module RAM_top ();

    bit clk;
    initial begin
        forever #1 clk = ~clk;
    end    

    RAM_interface ram_if(clk);
    RAM dut (
        .clk(ram_if.clk),
        .rst_n(ram_if.rst_n),
        .din(ram_if.din),
        .rx_valid(ram_if.rx_valid),
        .dout(ram_if.dout),
        .tx_valid(ram_if.tx_valid)
    );
    RAM_golden_model golden_model (
        .clk(ram_if.clk),
        .rst_n(ram_if.rst_n),
        .din(ram_if.din),
        .rx_valid(ram_if.rx_valid),
        .dout(ram_if.dout_rf),
        .tx_valid(ram_if.tx_valid_rf)
    );
    bind RAM RAM_sva inst(
        .clk(ram_if.clk),
        .rst_n(ram_if.rst_n),
        .din(ram_if.din),
        .rx_valid(ram_if.rx_valid),
        .dout(ram_if.dout),
        .tx_valid(ram_if.tx_valid)
    );

    initial begin
        uvm_config_db#(virtual RAM_interface)::set(null, "uvm_test_top", "RAM_IF", ram_if);
        run_test("RAM_test");
    end
endmodule : RAM_top

