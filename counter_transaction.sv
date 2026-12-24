localparam int NUM_TXN = 500;

class counter_transaction;

    rand bit [3:0] d;
    rand bit load;
    rand bit en;

    bit [3:0] q;

endclass
