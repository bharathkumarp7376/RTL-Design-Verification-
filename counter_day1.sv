
module counter #(
    parameter MAX = 99,
    parameter DATA_WIDTH = 16
) (
    input logic clk,
    input logic reset,
    start,
    stop,
    output logic [DATA_WIDTH-1:0] count
);
  // your code here
//-----------------------------------------------------------------------------------------------//
  logic running;

  always_ff @(posedge clk) begin
        // 1. Priority logic to set the running state
        if (reset) begin
            running <= 1'b0;
            count   <= '0;
        end else begin
            if (stop)
                running <= 1'b0;
            else if (start)
                running <= 1'b1;

            // 2. Increment logic if actively running or starting on this cycle
            if ((start && !stop) || (running && !stop)) begin
                if (count == MAX)
                    count <= '0;
                else
                    count <= count + 1'b1;
            end
        end
    end
//----------------------------------------------------------------------------------------------------//
endmodule
