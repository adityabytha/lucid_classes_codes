library verilog;
use verilog.vl_types.all;
entity comp1 is
    port(
        gt              : out    vl_logic;
        eq              : out    vl_logic;
        lt              : out    vl_logic;
        a               : in     vl_logic;
        b               : in     vl_logic
    );
end comp1;
