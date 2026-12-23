covergroup counter_cg with function sample(
    input bit load,
    input bit en,
    input bit [3:0] q
);

    option.per_instance = 1;

    cp_load: coverpoint load {

        bins load_active   = {1};
        bins load_inactive = {0};

    }

    cp_en: coverpoint en {

        bins enabled  = {1};
        bins disabled = {0};

    }

    cp_q: coverpoint q {

        bins zero      = {0};
        bins nonzero   = {[1:14]};
        bins max_value = {15};

    }

    load_en_cross: cross cp_load, cp_en;

endgroup
