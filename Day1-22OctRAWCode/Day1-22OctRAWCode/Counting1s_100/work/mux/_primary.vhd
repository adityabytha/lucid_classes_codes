library verilog;
use verilog.vl_types.all;
entity mux is
    port(
        y               : out    vl_logic;
        s               : in     vl_logic;
        i1              : in     vl_logic;
        i0              : in     vl_logic
    );
end mux;
