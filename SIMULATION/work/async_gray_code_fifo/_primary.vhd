library verilog;
use verilog.vl_types.all;
entity async_gray_code_fifo is
    generic(
        DATA_WIDTH      : integer := 8;
        ADDR_WIDTH      : integer := 4;
        DEPTH           : integer := 16
    );
    port(
        wclk            : in     vl_logic;
        rclk            : in     vl_logic;
        rst             : in     vl_logic;
        wr_en           : in     vl_logic;
        rd_en           : in     vl_logic;
        din             : in     vl_logic_vector;
        dout            : out    vl_logic_vector;
        full            : out    vl_logic;
        empty           : out    vl_logic;
        write_threshold : out    vl_logic;
        read_threshold  : out    vl_logic
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of DATA_WIDTH : constant is 1;
    attribute mti_svvh_generic_type of ADDR_WIDTH : constant is 1;
    attribute mti_svvh_generic_type of DEPTH : constant is 1;
end async_gray_code_fifo;
