`include "counter_environment.sv"

program test(counter_if intf);

    counter_environment env;

    initial begin

        env = new(intf);

        env.run();

    end

endprogram
