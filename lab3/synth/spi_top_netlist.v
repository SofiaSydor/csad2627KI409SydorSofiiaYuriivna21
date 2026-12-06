module spi_master_rx
  (input  clk,
   input  rst,
   input  ss_n,
   input  sample,
   input  miso,
   output [7:0] rx_data,
   output rx_valid);
  reg [1:0] state;
  reg miso_meta;
  reg miso_sync;
  reg [7:0] shreg;
  reg [2:0] bit_cnt;
  wire n183_o;
  wire [1:0] n185_o;
  wire [2:0] n187_o;
  wire n189_o;
  wire [6:0] n190_o;
  wire [7:0] n191_o;
  wire [31:0] n192_o;
  wire n194_o;
  wire [31:0] n195_o;
  wire [31:0] n197_o;
  wire [2:0] n198_o;
  wire [1:0] n200_o;
  wire [2:0] n201_o;
  wire n202_o;
  wire [7:0] n203_o;
  wire [2:0] n204_o;
  wire n206_o;
  wire [7:0] n207_o;
  wire n210_o;
  wire [1:0] n212_o;
  wire n214_o;
  wire [2:0] n215_o;
  reg [7:0] n217_o;
  reg n220_o;
  reg [1:0] n222_o;
  reg [7:0] n224_o;
  reg [2:0] n226_o;
  wire [7:0] n228_o;
  wire n230_o;
  wire [1:0] n233_o;
  wire [7:0] n235_o;
  wire [2:0] n237_o;
  reg [1:0] n244_q;
  reg n245_q;
  reg n246_q;
  reg [7:0] n247_q;
  reg [2:0] n248_q;
  reg [7:0] n249_q;
  reg n250_q;
  assign rx_data = n249_q;
  assign rx_valid = n250_q;
  /* ../src/spi_master_rx.vhd:31:12  */
  always @*
    state = n244_q; // (isignal)
  initial
    state = 2'b00;
  /* ../src/spi_master_rx.vhd:33:12  */
  always @*
    miso_meta = n245_q; // (isignal)
  initial
    miso_meta = 1'b0;
  /* ../src/spi_master_rx.vhd:33:23  */
  always @*
    miso_sync = n246_q; // (isignal)
  initial
    miso_sync = 1'b0;
  /* ../src/spi_master_rx.vhd:34:12  */
  always @*
    shreg = n247_q; // (isignal)
  initial
    shreg = 8'b00000000;
  /* ../src/spi_master_rx.vhd:35:12  */
  always @*
    bit_cnt = n248_q; // (isignal)
  initial
    bit_cnt = 3'b000;
  /* ../src/spi_master_rx.vhd:61:33  */
  assign n183_o = ~ss_n;
  /* ../src/spi_master_rx.vhd:61:25  */
  assign n185_o = n183_o ? 2'b01 : state;
  /* ../src/spi_master_rx.vhd:61:25  */
  assign n187_o = n183_o ? 3'b000 : bit_cnt;
  /* ../src/spi_master_rx.vhd:60:21  */
  assign n189_o = state == 2'b00;
  /* ../src/spi_master_rx.vhd:69:43  */
  assign n190_o = shreg[6:0];
  /* ../src/spi_master_rx.vhd:69:56  */
  assign n191_o = {n190_o, miso_sync};
  /* ../src/spi_master_rx.vhd:70:40  */
  assign n192_o = {29'b0, bit_cnt};  //  uext
  /* ../src/spi_master_rx.vhd:70:40  */
  assign n194_o = n192_o == 32'b00000000000000000000000000000111;
  /* ../src/spi_master_rx.vhd:73:52  */
  assign n195_o = {29'b0, bit_cnt};  //  uext
  /* ../src/spi_master_rx.vhd:73:52  */
  assign n197_o = n195_o + 32'b00000000000000000000000000000001;
  /* ../src/spi_master_rx.vhd:73:44  */
  assign n198_o = n197_o[2:0];  // trunc
  /* ../src/spi_master_rx.vhd:68:25  */
  assign n200_o = n202_o ? 2'b10 : state;
  /* ../src/spi_master_rx.vhd:70:29  */
  assign n201_o = n194_o ? bit_cnt : n198_o;
  /* ../src/spi_master_rx.vhd:68:25  */
  assign n202_o = n194_o & sample;
  /* ../src/spi_master_rx.vhd:68:25  */
  assign n203_o = sample ? n191_o : shreg;
  /* ../src/spi_master_rx.vhd:68:25  */
  assign n204_o = sample ? n201_o : bit_cnt;
  /* ../src/spi_master_rx.vhd:67:21  */
  assign n206_o = state == 2'b01;
  /* ../src/spi_master_rx.vhd:79:25  */
  assign n207_o = ss_n ? shreg : n249_q;
  /* ../src/spi_master_rx.vhd:79:25  */
  assign n210_o = ss_n ? 1'b1 : 1'b0;
  /* ../src/spi_master_rx.vhd:79:25  */
  assign n212_o = ss_n ? 2'b00 : state;
  /* ../src/spi_master_rx.vhd:78:21  */
  assign n214_o = state == 2'b10;
  assign n215_o = {n214_o, n206_o, n189_o};
  /* ../src/spi_master_rx.vhd:57:17  */
  always @*
    case (n215_o)
      3'b100: n217_o = n207_o;
      3'b010: n217_o = n249_q;
      3'b001: n217_o = n249_q;
      default: n217_o = 8'bX;
    endcase
  /* ../src/spi_master_rx.vhd:57:17  */
  always @*
    case (n215_o)
      3'b100: n220_o = n210_o;
      3'b010: n220_o = 1'b0;
      3'b001: n220_o = 1'b0;
      default: n220_o = 1'bX;
    endcase
  /* ../src/spi_master_rx.vhd:57:17  */
  always @*
    case (n215_o)
      3'b100: n222_o = n212_o;
      3'b010: n222_o = n200_o;
      3'b001: n222_o = n185_o;
      default: n222_o = 2'bX;
    endcase
  /* ../src/spi_master_rx.vhd:57:17  */
  always @*
    case (n215_o)
      3'b100: n224_o = shreg;
      3'b010: n224_o = n203_o;
      3'b001: n224_o = shreg;
      default: n224_o = 8'bX;
    endcase
  /* ../src/spi_master_rx.vhd:57:17  */
  always @*
    case (n215_o)
      3'b100: n226_o = bit_cnt;
      3'b010: n226_o = n204_o;
      3'b001: n226_o = n187_o;
      default: n226_o = 3'bX;
    endcase
  /* ../src/spi_master_rx.vhd:51:13  */
  assign n228_o = rst ? 8'b00000000 : n217_o;
  /* ../src/spi_master_rx.vhd:51:13  */
  assign n230_o = rst ? 1'b0 : n220_o;
  /* ../src/spi_master_rx.vhd:51:13  */
  assign n233_o = rst ? 2'b00 : n222_o;
  /* ../src/spi_master_rx.vhd:51:13  */
  assign n235_o = rst ? 8'b00000000 : n224_o;
  /* ../src/spi_master_rx.vhd:51:13  */
  assign n237_o = rst ? 3'b000 : n226_o;
  /* ../src/spi_master_rx.vhd:48:9  */
  always @(posedge clk)
    n244_q <= n233_o;
  initial
    n244_q = 2'b00;
  /* ../src/spi_master_rx.vhd:40:9  */
  always @(posedge clk)
    n245_q <= miso;
  initial
    n245_q = 1'b0;
  /* ../src/spi_master_rx.vhd:40:9  */
  always @(posedge clk)
    n246_q <= miso_meta;
  initial
    n246_q = 1'b0;
  /* ../src/spi_master_rx.vhd:48:9  */
  always @(posedge clk)
    n247_q <= n235_o;
  initial
    n247_q = 8'b00000000;
  /* ../src/spi_master_rx.vhd:48:9  */
  always @(posedge clk)
    n248_q <= n237_o;
  initial
    n248_q = 3'b000;
  /* ../src/spi_master_rx.vhd:48:9  */
  always @(posedge clk)
    n249_q <= n228_o;
  /* ../src/spi_master_rx.vhd:48:9  */
  always @(posedge clk)
    n250_q <= n230_o;
endmodule

module spi_master_tx
  (input  clk,
   input  rst,
   input  half_tick,
   input  start,
   input  [7:0] tx_data,
   output sck,
   output mosi,
   output ss_n,
   output sample,
   output busy,
   output done);
  reg [1:0] state;
  reg [7:0] shreg;
  reg [3:0] edge_cnt;
  reg sck_r;
  reg mosi_r;
  reg ss_r;
  wire n55_o;
  wire n56_o;
  wire [1:0] n61_o;
  wire [7:0] n62_o;
  wire n65_o;
  wire n68_o;
  wire [1:0] n70_o;
  wire [3:0] n72_o;
  wire n74_o;
  wire n75_o;
  wire n76_o;
  wire [6:0] n77_o;
  wire [7:0] n79_o;
  wire n82_o;
  wire [7:0] n83_o;
  wire n84_o;
  wire [31:0] n85_o;
  wire n87_o;
  wire [31:0] n88_o;
  wire [31:0] n90_o;
  wire [3:0] n91_o;
  wire [1:0] n93_o;
  wire [3:0] n94_o;
  wire n96_o;
  wire n97_o;
  wire n98_o;
  wire [3:0] n99_o;
  wire n100_o;
  wire n101_o;
  wire n103_o;
  wire n106_o;
  wire [1:0] n108_o;
  wire n110_o;
  wire n112_o;
  wire n114_o;
  wire [3:0] n115_o;
  reg n118_o;
  reg n121_o;
  reg [1:0] n123_o;
  reg [7:0] n125_o;
  reg [3:0] n127_o;
  reg n130_o;
  reg n132_o;
  reg n134_o;
  wire n136_o;
  wire n139_o;
  wire [1:0] n142_o;
  wire [7:0] n143_o;
  wire [3:0] n145_o;
  wire n147_o;
  wire n149_o;
  wire n151_o;
  reg [1:0] n161_q;
  reg [7:0] n162_q;
  reg [3:0] n163_q;
  reg n164_q;
  reg n165_q;
  reg n166_q;
  reg n167_q;
  reg n168_q;
  assign sck = sck_r;
  assign mosi = mosi_r;
  assign ss_n = ss_r;
  assign sample = n167_q;
  assign busy = n56_o;
  assign done = n168_q;
  /* ../src/spi_master_tx.vhd:36:12  */
  always @*
    state = n161_q; // (isignal)
  initial
    state = 2'b00;
  /* ../src/spi_master_tx.vhd:38:12  */
  always @*
    shreg = n162_q; // (isignal)
  initial
    shreg = 8'b00000000;
  /* ../src/spi_master_tx.vhd:39:12  */
  always @*
    edge_cnt = n163_q; // (isignal)
  initial
    edge_cnt = 4'b0000;
  /* ../src/spi_master_tx.vhd:40:12  */
  always @*
    sck_r = n164_q; // (isignal)
  initial
    sck_r = 1'b1;
  /* ../src/spi_master_tx.vhd:41:12  */
  always @*
    mosi_r = n165_q; // (isignal)
  initial
    mosi_r = 1'b0;
  /* ../src/spi_master_tx.vhd:42:12  */
  always @*
    ss_r = n166_q; // (isignal)
  initial
    ss_r = 1'b1;
  /* ../src/spi_master_tx.vhd:48:28  */
  assign n55_o = state == 2'b00;
  /* ../src/spi_master_tx.vhd:48:17  */
  assign n56_o = n55_o ? 1'b0 : 1'b1;
  /* ../src/spi_master_tx.vhd:69:25  */
  assign n61_o = start ? 2'b01 : state;
  /* ../src/spi_master_tx.vhd:69:25  */
  assign n62_o = start ? tx_data : shreg;
  /* ../src/spi_master_tx.vhd:69:25  */
  assign n65_o = start ? 1'b0 : 1'b1;
  /* ../src/spi_master_tx.vhd:66:21  */
  assign n68_o = state == 2'b00;
  /* ../src/spi_master_tx.vhd:77:25  */
  assign n70_o = half_tick ? 2'b10 : state;
  /* ../src/spi_master_tx.vhd:77:25  */
  assign n72_o = half_tick ? 4'b0000 : edge_cnt;
  /* ../src/spi_master_tx.vhd:76:21  */
  assign n74_o = state == 2'b01;
  /* ../src/spi_master_tx.vhd:85:38  */
  assign n75_o = ~sck_r;
  /* ../src/spi_master_tx.vhd:87:48  */
  assign n76_o = shreg[7];
  /* ../src/spi_master_tx.vhd:88:48  */
  assign n77_o = shreg[6:0];
  /* ../src/spi_master_tx.vhd:88:61  */
  assign n79_o = {n77_o, 1'b0};
  /* ../src/spi_master_tx.vhd:86:29  */
  assign n82_o = sck_r ? 1'b0 : 1'b1;
  /* ../src/spi_master_tx.vhd:84:25  */
  assign n83_o = n98_o ? n79_o : shreg;
  /* ../src/spi_master_tx.vhd:84:25  */
  assign n84_o = n101_o ? n76_o : mosi_r;
  /* ../src/spi_master_tx.vhd:92:41  */
  assign n85_o = {28'b0, edge_cnt};  //  uext
  /* ../src/spi_master_tx.vhd:92:41  */
  assign n87_o = n85_o == 32'b00000000000000000000000000001111;
  /* ../src/spi_master_tx.vhd:95:54  */
  assign n88_o = {28'b0, edge_cnt};  //  uext
  /* ../src/spi_master_tx.vhd:95:54  */
  assign n90_o = n88_o + 32'b00000000000000000000000000000001;
  /* ../src/spi_master_tx.vhd:95:45  */
  assign n91_o = n90_o[3:0];  // trunc
  /* ../src/spi_master_tx.vhd:84:25  */
  assign n93_o = n97_o ? 2'b11 : state;
  /* ../src/spi_master_tx.vhd:92:29  */
  assign n94_o = n87_o ? edge_cnt : n91_o;
  /* ../src/spi_master_tx.vhd:84:25  */
  assign n96_o = half_tick ? n82_o : 1'b0;
  /* ../src/spi_master_tx.vhd:84:25  */
  assign n97_o = n87_o & half_tick;
  /* ../src/spi_master_tx.vhd:84:25  */
  assign n98_o = sck_r & half_tick;
  /* ../src/spi_master_tx.vhd:84:25  */
  assign n99_o = half_tick ? n94_o : edge_cnt;
  /* ../src/spi_master_tx.vhd:84:25  */
  assign n100_o = half_tick ? n75_o : sck_r;
  /* ../src/spi_master_tx.vhd:84:25  */
  assign n101_o = sck_r & half_tick;
  /* ../src/spi_master_tx.vhd:83:21  */
  assign n103_o = state == 2'b10;
  /* ../src/spi_master_tx.vhd:101:25  */
  assign n106_o = half_tick ? 1'b1 : 1'b0;
  /* ../src/spi_master_tx.vhd:101:25  */
  assign n108_o = half_tick ? 2'b00 : state;
  /* ../src/spi_master_tx.vhd:101:25  */
  assign n110_o = half_tick ? 1'b0 : mosi_r;
  /* ../src/spi_master_tx.vhd:101:25  */
  assign n112_o = half_tick ? 1'b1 : ss_r;
  /* ../src/spi_master_tx.vhd:100:21  */
  assign n114_o = state == 2'b11;
  assign n115_o = {n114_o, n103_o, n74_o, n68_o};
  /* ../src/spi_master_tx.vhd:63:17  */
  always @*
    case (n115_o)
      4'b1000: n118_o = 1'b0;
      4'b0100: n118_o = n96_o;
      4'b0010: n118_o = 1'b0;
      4'b0001: n118_o = 1'b0;
      default: n118_o = 1'bX;
    endcase
  /* ../src/spi_master_tx.vhd:63:17  */
  always @*
    case (n115_o)
      4'b1000: n121_o = n106_o;
      4'b0100: n121_o = 1'b0;
      4'b0010: n121_o = 1'b0;
      4'b0001: n121_o = 1'b0;
      default: n121_o = 1'bX;
    endcase
  /* ../src/spi_master_tx.vhd:63:17  */
  always @*
    case (n115_o)
      4'b1000: n123_o = n108_o;
      4'b0100: n123_o = n93_o;
      4'b0010: n123_o = n70_o;
      4'b0001: n123_o = n61_o;
      default: n123_o = 2'bX;
    endcase
  /* ../src/spi_master_tx.vhd:63:17  */
  always @*
    case (n115_o)
      4'b1000: n125_o = shreg;
      4'b0100: n125_o = n83_o;
      4'b0010: n125_o = shreg;
      4'b0001: n125_o = n62_o;
      default: n125_o = 8'bX;
    endcase
  /* ../src/spi_master_tx.vhd:63:17  */
  always @*
    case (n115_o)
      4'b1000: n127_o = edge_cnt;
      4'b0100: n127_o = n99_o;
      4'b0010: n127_o = n72_o;
      4'b0001: n127_o = edge_cnt;
      default: n127_o = 4'bX;
    endcase
  /* ../src/spi_master_tx.vhd:63:17  */
  always @*
    case (n115_o)
      4'b1000: n130_o = sck_r;
      4'b0100: n130_o = n100_o;
      4'b0010: n130_o = sck_r;
      4'b0001: n130_o = 1'b1;
      default: n130_o = 1'bX;
    endcase
  /* ../src/spi_master_tx.vhd:63:17  */
  always @*
    case (n115_o)
      4'b1000: n132_o = n110_o;
      4'b0100: n132_o = n84_o;
      4'b0010: n132_o = mosi_r;
      4'b0001: n132_o = mosi_r;
      default: n132_o = 1'bX;
    endcase
  /* ../src/spi_master_tx.vhd:63:17  */
  always @*
    case (n115_o)
      4'b1000: n134_o = n112_o;
      4'b0100: n134_o = ss_r;
      4'b0010: n134_o = ss_r;
      4'b0001: n134_o = n65_o;
      default: n134_o = 1'bX;
    endcase
  /* ../src/spi_master_tx.vhd:56:13  */
  assign n136_o = rst ? 1'b0 : n118_o;
  /* ../src/spi_master_tx.vhd:56:13  */
  assign n139_o = rst ? 1'b0 : n121_o;
  /* ../src/spi_master_tx.vhd:56:13  */
  assign n142_o = rst ? 2'b00 : n123_o;
  /* ../src/spi_master_tx.vhd:56:13  */
  assign n143_o = rst ? shreg : n125_o;
  /* ../src/spi_master_tx.vhd:56:13  */
  assign n145_o = rst ? 4'b0000 : n127_o;
  /* ../src/spi_master_tx.vhd:56:13  */
  assign n147_o = rst ? 1'b1 : n130_o;
  /* ../src/spi_master_tx.vhd:56:13  */
  assign n149_o = rst ? 1'b0 : n132_o;
  /* ../src/spi_master_tx.vhd:56:13  */
  assign n151_o = rst ? 1'b1 : n134_o;
  /* ../src/spi_master_tx.vhd:52:9  */
  always @(posedge clk)
    n161_q <= n142_o;
  initial
    n161_q = 2'b00;
  /* ../src/spi_master_tx.vhd:52:9  */
  always @(posedge clk)
    n162_q <= n143_o;
  initial
    n162_q = 8'b00000000;
  /* ../src/spi_master_tx.vhd:52:9  */
  always @(posedge clk)
    n163_q <= n145_o;
  initial
    n163_q = 4'b0000;
  /* ../src/spi_master_tx.vhd:52:9  */
  always @(posedge clk)
    n164_q <= n147_o;
  initial
    n164_q = 1'b1;
  /* ../src/spi_master_tx.vhd:52:9  */
  always @(posedge clk)
    n165_q <= n149_o;
  initial
    n165_q = 1'b0;
  /* ../src/spi_master_tx.vhd:52:9  */
  always @(posedge clk)
    n166_q <= n151_o;
  initial
    n166_q = 1'b1;
  /* ../src/spi_master_tx.vhd:52:9  */
  always @(posedge clk)
    n167_q <= n136_o;
  /* ../src/spi_master_tx.vhd:52:9  */
  always @(posedge clk)
    n168_q <= n139_o;
endmodule

module spi_clk_gen_32000000_800000
  (input  clk,
   input  rst,
   output half_tick);
  reg [4:0] cnt;
  wire [31:0] n20_o;
  wire n22_o;
  wire [31:0] n23_o;
  wire [31:0] n25_o;
  wire [4:0] n26_o;
  wire n29_o;
  wire [4:0] n31_o;
  wire n33_o;
  wire [4:0] n35_o;
  reg [4:0] n39_q;
  reg n40_q;
  assign half_tick = n40_q;
  /* ../src/spi_clk_gen.vhd:33:12  */
  always @*
    cnt = n39_q; // (isignal)
  initial
    cnt = 5'b00000;
  /* ../src/spi_clk_gen.vhd:42:23  */
  assign n20_o = {27'b0, cnt};  //  uext
  /* ../src/spi_clk_gen.vhd:42:23  */
  assign n22_o = n20_o == 32'b00000000000000000000000000010011;
  /* ../src/spi_clk_gen.vhd:46:34  */
  assign n23_o = {27'b0, cnt};  //  uext
  /* ../src/spi_clk_gen.vhd:46:34  */
  assign n25_o = n23_o + 32'b00000000000000000000000000000001;
  /* ../src/spi_clk_gen.vhd:46:30  */
  assign n26_o = n25_o[4:0];  // trunc
  /* ../src/spi_clk_gen.vhd:42:13  */
  assign n29_o = n22_o ? 1'b1 : 1'b0;
  /* ../src/spi_clk_gen.vhd:42:13  */
  assign n31_o = n22_o ? 5'b00000 : n26_o;
  /* ../src/spi_clk_gen.vhd:39:13  */
  assign n33_o = rst ? 1'b0 : n29_o;
  /* ../src/spi_clk_gen.vhd:39:13  */
  assign n35_o = rst ? 5'b00000 : n31_o;
  /* ../src/spi_clk_gen.vhd:38:9  */
  always @(posedge clk)
    n39_q <= n35_o;
  initial
    n39_q = 5'b00000;
  /* ../src/spi_clk_gen.vhd:38:9  */
  always @(posedge clk)
    n40_q <= n33_o;
endmodule

module spi_top
  (input  clk,
   input  rst,
   input  start,
   input  [7:0] tx_data,
   input  miso,
   output [7:0] rx_data,
   output rx_valid,
   output busy,
   output done,
   output sck,
   output mosi,
   output ss_n);
  wire half_tick;
  wire sample;
  wire ss_int;
  wire u_clk_half_tick;
  wire u_tx_sck;
  wire u_tx_mosi;
  wire u_tx_ss_n;
  wire u_tx_sample;
  wire u_tx_busy;
  wire u_tx_done;
  wire [7:0] u_rx_rx_data;
  wire u_rx_rx_valid;
  assign rx_data = u_rx_rx_data;
  assign rx_valid = u_rx_rx_valid;
  assign busy = u_tx_busy;
  assign done = u_tx_done;
  assign sck = u_tx_sck;
  assign mosi = u_tx_mosi;
  assign ss_n = ss_int;
  /* ../src/spi_top.vhd:36:12  */
  assign half_tick = u_clk_half_tick; // (signal)
  /* ../src/spi_top.vhd:37:12  */
  assign sample = u_tx_sample; // (signal)
  /* ../src/spi_top.vhd:38:12  */
  assign ss_int = u_tx_ss_n; // (signal)
  /* ../src/spi_top.vhd:42:5  */
  spi_clk_gen_32000000_800000 u_clk (
    .clk(clk),
    .rst(rst),
    .half_tick(u_clk_half_tick));
  /* ../src/spi_top.vhd:47:5  */
  spi_master_tx u_tx (
    .clk(clk),
    .rst(rst),
    .half_tick(half_tick),
    .start(start),
    .tx_data(tx_data),
    .sck(u_tx_sck),
    .mosi(u_tx_mosi),
    .ss_n(u_tx_ss_n),
    .sample(u_tx_sample),
    .busy(u_tx_busy),
    .done(u_tx_done));
  /* ../src/spi_top.vhd:54:5  */
  spi_master_rx u_rx (
    .clk(clk),
    .rst(rst),
    .ss_n(ss_int),
    .sample(sample),
    .miso(miso),
    .rx_data(u_rx_rx_data),
    .rx_valid(u_rx_rx_valid));
endmodule

