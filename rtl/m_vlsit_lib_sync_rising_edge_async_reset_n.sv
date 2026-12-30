// Project     : VLSIT_OPEN_IP_CORE
// Author      : VLSI Technology (VLSIT)
// Module      : m_vlsit_lib_sync_rising_edge_async_reset_n
// Description : A 2-stage rising-edge data synchronizer with active-low asynchronous reset.

module m_vlsit_lib_sync_rising_edge_async_reset_n (
    input  logic i_clk,
    input  logic i_async_reset_n,
    input  logic i_async,
    output logic o_sync
);
    logic sync_q;

    m_vlsit_lib_dff_rising_edge_async_reset_n u_sync_0 (
        .i_clk     (i_clk),
        .i_d       (i_async),
        .i_reset_n (i_async_reset_n),
        .o_q       (sync_q)
    );

    m_vlsit_lib_dff_rising_edge_async_reset_n u_sync_1 (
        .i_clk     (i_clk),
        .i_d       (sync_q),
        .i_reset_n (i_async_reset_n),
        .o_q       (o_sync)
    );
endmodule
