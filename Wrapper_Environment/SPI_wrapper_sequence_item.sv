package SPI_wrapper_sequence_item_pkg;
    import uvm_pkg::*;
    import SPI_wrapper_shared_pkg::*;
    `include "uvm_macros.svh"


    class SPI_wrapper_sequence_item extends uvm_sequence_item;
       `uvm_object_utils(SPI_wrapper_sequence_item)
        rand logic rst_n;
        rand logic SS_n;
        rand logic MOSI;
        logic MISO,MISO_rf;
        logic SS_n_post = 1'b1;
        rand bit[0:10] mosi_bits;
        int bit_index = 0; 

        function new(string name = "SPI_wrapper_sequence_item");
            super.new(name);
        endfunction

        constraint rst_n_c {
            rst_n dist {0 := 2, 1 := 98};
        }
        constraint SS_n_c {
            if ((operation_post inside {WR_ADDR, WR_DATA, RD_ADDR} && cycle_count_all % 14 != 0)     
             || (operation_post inside {RD_DATA} && cycle_count_read % 24 != 0))                  
                SS_n==0;
            else 
                SS_n==1;
        }

        constraint write_only_c {
            mosi_bits[0:2] inside {WR_ADDR, WR_DATA};
        }

        constraint read_only_c { 
            if(operation_post == RD_ADDR)
                mosi_bits[0:2] == RD_DATA;
            else if (operation_post == RD_DATA)
                mosi_bits[0:2] == RD_ADDR;
            else
                mosi_bits[0:2] inside {RD_ADDR, RD_DATA};
        }


        constraint read_write_c{
            if(operation_post == WR_ADDR)
                mosi_bits[0:2] inside {WR_ADDR, WR_DATA};
            else if (operation_post == WR_DATA)
                mosi_bits[0:2] dist {RD_ADDR:= 60, WR_ADDR:= 40};
            else if (operation_post == RD_ADDR)
                mosi_bits[0:2] == RD_DATA; 
            else
                mosi_bits[0:2] dist {WR_ADDR:= 60, RD_ADDR:= 40};
        }
        function void post_randomize;
            if (SS_n_post && !SS_n)
                bit_index = -1; 

                if (bit_index < 11)begin
                     MOSI = mosi_bits[bit_index];
                    bit_index++;
                end
                else begin
                    MOSI = 1'bx;
                    bit_index = 0; 
                end
            operation_post = operation_e'(mosi_bits[0:2]);
            SS_n_post = SS_n;
            if (mosi_bits[0:2] inside {WR_ADDR, WR_DATA, RD_ADDR})
                cycle_count_all++;
            if (cycle_count_all == 14)
                cycle_count_all = 0;

            if (mosi_bits[0:2] inside {RD_DATA})
                cycle_count_read++;
            if (cycle_count_read == 24)
                cycle_count_read = 0;
            if(rst_n == 0) begin
                cycle_count_all = 0;
                cycle_count_read = 0;
            end
        endfunction


        //////////////////////////////////////////////////////////////////////////////////////
        function string convert2string();
            return $sformatf("rst_n=%0b, SS_n=%0b, MOSI=%0b", super.convert2string(), rst_n, SS_n, MOSI);
        endfunction
        function string convert2string_Full();
            return $sformatf("%S rst_n=%0b, SS_n=%0b, MOSI=%0b", super.convert2string(), rst_n, SS_n, MOSI);
        endfunction
    endclass : SPI_wrapper_sequence_item
endpackage : SPI_wrapper_sequence_item_pkg
