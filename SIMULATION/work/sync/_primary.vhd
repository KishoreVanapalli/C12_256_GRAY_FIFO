library verilog;
use verilog.vl_types.all;
entity sync is
    generic(
        WIDTH           : integer := 5
    );
    port(
        clk             : in     vl_logic;
        rst             : in     vl_logic;
        async           : in     vl_logic_vector;
        sync            : out    vl_logic_vector
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of WIDTH : constant is 1;
end sync;
