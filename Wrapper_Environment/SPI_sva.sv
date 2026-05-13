module SPI_sva(input logic MOSI,
               input logic MISO,
               input logic SS_n,
               input logic clk,
               input logic rst_n,
               input logic [9:0] rx_data,
               input logic rx_valid,
               input logic [7:0] tx_data,
               input logic tx_valid
               );  

    sequence write_add_seq;
        (SS_n == 1) ##1 (SS_n == 0) ##1 (MOSI == 0) ##1 (MOSI == 0) ##1 (MOSI == 0);
    endsequence
    sequence read_add_seq;
        (SS_n == 1) ##1 (SS_n == 0) ##1 (MOSI == 1) ##1 (MOSI == 1) ##1 (MOSI == 0);
    endsequence
    sequence read_data_seq;
        (SS_n == 1) ##1 (SS_n == 0) ##1 (MOSI == 1) ##1 (MOSI == 1) ##1 (MOSI == 1);
    endsequence
    sequence write_data_seq;
        (SS_n == 1) ##1 (SS_n == 0) ##1 (MOSI == 0) ##1 (MOSI == 0) ##1 (MOSI == 1);
    endsequence

    //Property/////////////////////////////////////////////////////////////////////////////////////////////////
    //SPI_1
    property reset_check;
        @(posedge clk) !rst_n |-> ##1 (!rx_valid && !rx_data && !MISO);
    endproperty : reset_check
    //SPI_2,SPI_3,SPI_4,SPI_5
    property rx_valid_after_10_cycles;
        @(posedge clk) disable iff (!rst_n)
            (write_add_seq or read_add_seq or read_data_seq or write_data_seq) |-> ##10 $rose(rx_valid);
    endproperty
    //SPI_6,SPI_7,SPI_8,SPI_9
    property SS_n_eventually_after_10_cycles;
        @(posedge clk) disable iff (!rst_n)
            (write_add_seq or read_add_seq or read_data_seq or write_data_seq) |-> ##11 $rose(SS_n)[->1];
    endproperty

    //Assertion
    assert property (reset_check) else $error("SVA-ERROR: Reset check failed");
    assert property (rx_valid_after_10_cycles) else $error("SVA-ERROR: rx_valid not asserted within 10 cycles after SS_n goes low with valid command on MOSI");
    assert property (SS_n_eventually_after_10_cycles) else $error("SVA-ERROR: SS_n not deasserted within 10 cycles after valid command on MOSI");

    //Coverage
    cover property (reset_check);
    cover property (rx_valid_after_10_cycles);
    cover property (SS_n_eventually_after_10_cycles);
endmodule : SPI_sva