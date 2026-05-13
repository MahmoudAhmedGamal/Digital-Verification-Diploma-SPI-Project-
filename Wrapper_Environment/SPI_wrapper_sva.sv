module SPI_wrapper_sva(
    input clk,
    input rst_n,
    input SS_n,
    input MOSI,
    input MISO
);
////sequence/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    sequence read_data_seq;
        (SS_n == 1) ##1 (SS_n == 0) ##1 (MOSI == 1) ##1 (MOSI == 1) ##1 (MOSI == 1);
    endsequence
/////property/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    //SPI_Wrapper_1
    property reset_check;
    @(posedge clk) !rst_n |-> ##1 (!MISO);
    endproperty : reset_check
    //SPI_Wrapper_2
    property stable_MISO;
        @(posedge clk) disable iff (!rst_n) $fell(SS_n) |=> (not read_data_seq ##1 ($stable(MISO) throughout (!SS_n)) );
    endproperty : stable_MISO

/////ASSERTION///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    //SPI_Wrapper_1
    a_reset_check:assert property (reset_check) else $error("SVA-ERROR: Reset check failed");
    //SPI_Wrapper_2
    a_stable_MISO:assert property (stable_MISO) else $error("SVA-ERROR: MISO is not stable during data read operation");
/////COVERAGE////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    cover property (reset_check);
    cover property (stable_MISO);
endmodule : SPI_wrapper_sva