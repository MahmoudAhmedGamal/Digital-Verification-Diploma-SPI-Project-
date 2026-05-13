module RAM_sva( input bit clk,
                input bit rst_n,
                input logic [9:0] din,
                input logic rx_valid,
                input logic [7:0] dout,
                input logic tx_valid
                );
    parameter WRITE_ADDR = 2'b00;
    parameter WRITE_DATA = 2'b01;
    parameter READ_ADDR = 2'b10;
    parameter READ_DATA = 2'b11;

    // ---------------------- Properties ---------------------- //
    //RAM_1
    property reset;
        @(posedge clk) !rst_n |-> ##1 (dout == 0) && (tx_valid == 0);
    endproperty
    //RAM_2, RAM_3, RAM_4, RAM_5
    property address_or_data_input;
        @(posedge clk) disable iff (!rst_n)
            (rx_valid && (din[9:8] inside {WRITE_ADDR, WRITE_DATA, READ_ADDR})) |-> ##1 (tx_valid == 0);
    endproperty

    property read_data_input;
        @(posedge clk) disable iff (!rst_n)
            (rx_valid && (din[9:8] == READ_DATA)) |-> ##1 (tx_valid == 1) ##[1:$] $fell(tx_valid);
    endproperty

    property write_addr_followed_by_write_data;
        @(posedge clk) disable iff (!rst_n)
            (rx_valid && (din[9:8] == WRITE_ADDR)) |-> (rx_valid && (din[9:8] == WRITE_DATA))[->1];
    endproperty

    property read_addr_followed_by_read_data;
        @(posedge clk) disable iff (!rst_n)
            (rx_valid && (din[9:8] == READ_ADDR)) |-> (rx_valid && (din[9:8] == READ_DATA))[->1];
    endproperty

    // ---------------------- Asserts ------------------------- //
    //RAM_1
    a_reset:assert property (reset) else $error("Reset property failed: dout or tx_valid not reset to 0, tx_valid=%0b, dout=%0h", tx_valid, dout);
    //RAM_2 
    a_address_or_data_input:assert property (address_or_data_input) else $error("Address or Data Input property failed: tx_valid should be 0 when address or data is input, tx_valid=%0b, din=%0h", tx_valid, din);
    //RAM_3
    a_read_data_input:assert property (read_data_input) else $error("Read Data Input property failed: tx_valid should be asserted after READ_DATA is input, tx_valid=%0b, din=%0h", tx_valid, din);
    //RAM_4
    a_write_addr_followed_by_write_data:assert property (write_addr_followed_by_write_data);
    //RAM_5
    a_read_addr_followed_by_read_data:assert property (read_addr_followed_by_read_data);

    // ---------------------- Covers -------------------------- //
    cover property (reset);
    cover property (address_or_data_input);
    cover property (read_data_input);
    cover property (write_addr_followed_by_write_data);
    cover property (read_addr_followed_by_read_data);
endmodule : RAM_sva