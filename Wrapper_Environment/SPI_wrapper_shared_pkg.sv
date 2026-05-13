package SPI_wrapper_shared_pkg;
    int cycle_count_read = 0;
    int cycle_count_all = 0;
    typedef enum bit [0:2] {WR_ADDR=3'b000, WR_DATA=3'b001, RD_ADDR=3'b110, RD_DATA=3'b111} operation_e;
    operation_e operation_post;
endpackage: SPI_wrapper_shared_pkg