library verilog;
use verilog.vl_types.all;
entity comp4 is
    port(
        gt              : out    vl_logic;
        eq              : out    vl_logic;
        lt              : out    vl_logic;
        A               : in     vl_logic_vector(3 downto 0);
        B               : in     vl_logic_vector(3 downto 0)
    );
end comp4;
