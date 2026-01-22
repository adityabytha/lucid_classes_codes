library verilog;
use verilog.vl_types.all;
entity mux3 is
    port(
        Y               : out    vl_logic_vector(2 downto 0);
        s               : in     vl_logic;
        I1              : in     vl_logic_vector(2 downto 0);
        I0              : in     vl_logic_vector(2 downto 0)
    );
end mux3;
