interface RAM_interface(clk);
    input bit clk;
    bit rst_n;
    logic [9:0] din;
    logic rx_valid;
    logic [7:0] dout,dout_rf;
    logic tx_valid, tx_valid_rf;

    modport DUT (input clk, rst_n, din, rx_valid, output dout, tx_valid);
    modport golden_model (input clk, rst_n, din, rx_valid, output dout_rf, tx_valid_rf);
endinterface : RAM_interface
