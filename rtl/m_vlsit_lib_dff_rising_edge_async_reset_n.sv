// Project     : VLSIT_OPEN_IP_CORE
// Author      : VLSI Technology (VLSIT)
// Module      : m_vlsit_lib_dff_rising_edge_async_reset_n
// Description : A rising-edge D flip-flop with active-low asynchronous reset.

module m_vlsit_lib_dff_rising_edge_async_reset_n (
    input  logic i_clk,
    input  logic i_d,
    input  logic i_reset_n,
    output logic o_q
);
`ifdef VLSIT_SIGNOFF
    SC7P5T_DFFRQX4_CSC20L u_dont_touch_dff_rising_edge_async_reset_n  (
        .CLK (i_clk), .D (i_d), .RESET (i_reset_n), .Q (o_q)
    );
`else
    always_ff @(posedge i_clk or negedge i_reset_n)
        if (!i_reset_n) o_q <= 1'b0;
        else            o_q <= i_d;
`endif
endmodule