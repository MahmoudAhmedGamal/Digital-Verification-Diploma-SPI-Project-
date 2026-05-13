package RAM_sequence_item_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    parameter WRITE_ADDR = 2'b00;
    parameter WRITE_DATA = 2'b01;
    parameter READ_ADDR = 2'b10;
    parameter READ_DATA = 2'b11;
            bit [1:0] post_din; // to hold the value of din after randomization

    class RAM_sequence_item extends uvm_sequence_item;
        `uvm_object_utils(RAM_sequence_item)
        rand bit rst_n;
        rand logic [9:0] din;
        rand logic rx_valid;
        logic [7:0] dout,dout_rf;
        logic tx_valid, tx_valid_rf;
        function new(string name = "RAM_sequence_item");
            super.new(name);
        endfunction
        //constraints
        constraint reset_c    {rst_n    dist {0:=2, 1:=98};}
        constraint rx_valid_c {rx_valid dist {0:=2, 1:=98};}
        constraint write_only_c {
            if(post_din == WRITE_ADDR) {
                 din[9:8] inside {WRITE_ADDR, WRITE_DATA};
            }
            else {
                    din[9:8] inside {WRITE_ADDR};
            }
        }
        constraint read_only_c {
            if(post_din == READ_ADDR) {
                 din[9:8] inside {READ_DATA};
            }
            else if(post_din == READ_DATA) {
                 din[9:8] inside {READ_ADDR};
            }
            else {
                din[9:8] inside {READ_ADDR};
            }
        }
        constraint randomized_read_write_c {
            if(post_din == WRITE_ADDR) {
                 din[9:8] inside {WRITE_ADDR, WRITE_DATA};
            }
            else if(post_din == WRITE_DATA) {
                 din[9:8] dist {WRITE_ADDR:=40, READ_ADDR:=60};
            }
            else if(post_din == READ_ADDR) {
                    din[9:8] inside {READ_DATA};
                }
            else if(post_din == READ_DATA) {
                din[9:8] dist {READ_ADDR:=40, WRITE_ADDR:=60};
            }
            else {
                din[9:8] inside {WRITE_ADDR};
            }
        }
        function void post_randomize();
            post_din = din[9:8]; // store the value of din after randomization
            //$display("Post Randomize: din = %0h, post_din = %0b", din, post_din);
        endfunction

        function string convert2string();
            return $sformatf("rst_n=%0b, din=%0h, rx_valid=%0b, dout=%0h, tx_valid=%0b, dout_rf=%0h, tx_valid_rf=%0b", rst_n, din, rx_valid, dout, tx_valid, dout_rf, tx_valid_rf);
        endfunction
        function string convert2string_full();
            return $sformatf("%s rst_n=%0b, din=%0h, rx_valid=%0b, dout=%0h, tx_valid=%0b, dout_rf=%0h, tx_valid_rf=%0b", super.convert2string(), rst_n, din, rx_valid, dout, tx_valid, dout_rf, tx_valid_rf);
        endfunction
    endclass: RAM_sequence_item
endpackage: RAM_sequence_item_pkg