
module fft_scale_pairer (
    input wire aclk,
    input wire aresetn,

    // Input from 64-to-32 AXIS width converter
    input wire [31:0] s_axis_tdata,
    input wire s_axis_tvalid,
    output wire s_axis_tready,
    input wire s_axis_tlast,

    // Floating Point Multiplier - Operand A
    output reg [31:0] m_axis_a_tdata,
    output reg m_axis_a_tvalid,
    input wire m_axis_a_tready,
    output reg m_axis_a_tlast,

    // Floating Point Multiplier - Operand B
    output reg [31:0] m_axis_b_tdata,
    output reg m_axis_b_tvalid,
    input wire m_axis_b_tready
);

    // 0 = Real, 1 = Imaginary
    reg imag_sel;

    // Accept another input only when BOTH previous
    // multiplier operands have been accepted.
    assign s_axis_tready =
             (~m_axis_a_tvalid) &&
             (~m_axis_b_tvalid);

    always @(posedge aclk) begin

        if (!aresetn) begin

            imag_sel       <= 1'b0;

            m_axis_a_tdata <= 32'd0;
            m_axis_a_tvalid <= 1'b0;
            m_axis_a_tlast <= 1'b0;

            m_axis_b_tdata <= 32'd0;
            m_axis_b_tvalid <= 1'b0;

        end

        else begin

            // A and B have independent handshakes.
            if (m_axis_a_tvalid && m_axis_a_tready)
                m_axis_a_tvalid <= 1'b0;

            if (m_axis_b_tvalid && m_axis_b_tready)
                m_axis_b_tvalid <= 1'b0;

            // Capture a new input only when both
            // previous operands have been accepted.
            if (s_axis_tvalid && s_axis_tready) begin

                // Forward incoming real/imaginary data
                m_axis_a_tdata <= s_axis_tdata;
                m_axis_a_tvalid <= 1'b1;
                m_axis_a_tlast <= s_axis_tlast;

                // Select multiplication coefficient
                if (imag_sel == 1'b0)
                    m_axis_b_tdata <= 32'h41200000; // 10.0
                else
                    m_axis_b_tdata <= 32'h3F000000; // 0.5

                m_axis_b_tvalid <= 1'b1;

                // Alternate component selection
                if (s_axis_tlast)
                    imag_sel <= 1'b0;
                else
                    imag_sel <= ~imag_sel;

            end
        end
    end

endmodule

