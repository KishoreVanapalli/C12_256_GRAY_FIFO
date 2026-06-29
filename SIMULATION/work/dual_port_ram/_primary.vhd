library verilog;
use verilog.vl_types.all;
entity dual_port_ram is
    generic(
        DATA_WIDTH      : integer := 8;
        ADDR_WIDTH      : integer := 4;
        DEPTH           : integer := 16
    );
    port(
        clk             : in     vl_logic;
        we              : in     vl_logic;
        waddr           : in     vl_logic_vector;
        raddr           : in     vl_logic_vector;
        din             : in     vl_logic_vector;
        dout            : out    vl_logic_vector
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of DATA_WIDTH : constant is 1;
    attribute mti_svvh_generic_type of ADDR_WIDTH : constant is 1;
    attribute mti_svvh_generic_type of DEPTH : constant is 1;
end dual_port_ram;
