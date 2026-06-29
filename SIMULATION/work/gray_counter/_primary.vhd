library verilog;
use verilog.vl_types.all;
entity gray_counter is
    generic(
        WIDTH           : integer := 4
    );
    port(
        clk             : in     vl_logic;
        rst             : in     vl_logic;
        incr            : in     vl_logic;
        gray            : out    vl_logic_vector
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of WIDTH : constant is 1;
end gray_counter;
