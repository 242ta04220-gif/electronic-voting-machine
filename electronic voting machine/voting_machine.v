module voting_machine #(
    parameter WIDTH = 8
)(
    input  wire             clk,
    input  wire             reset,

    // Candidate selection
    input  wire [1:0]       candidate_select,

    // Vote button
    input  wire             vote,

    // Result button
    input  wire             result,

    // Vote counts
    output reg [WIDTH-1:0]  candidate1_votes,
    output reg [WIDTH-1:0]  candidate2_votes,
    output reg [WIDTH-1:0]  candidate3_votes,
    output reg [WIDTH-1:0]  candidate4_votes,

    // Result display
    output reg [WIDTH-1:0]  result_votes,

    // Status
    output reg              vote_valid
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            candidate1_votes <= 0;
            candidate2_votes <= 0;
            candidate3_votes <= 0;
            candidate4_votes <= 0;

            result_votes <= 0;
            vote_valid   <= 1'b0;
        end
        else begin
            vote_valid <= 1'b0;

            // Cast vote
            if (vote) begin
                case (candidate_select)

                    2'b00: begin
                        candidate1_votes <= candidate1_votes + 1'b1;
                        vote_valid       <= 1'b1;
                    end

                    2'b01: begin
                        candidate2_votes <= candidate2_votes + 1'b1;
                        vote_valid       <= 1'b1;
                    end

                    2'b10: begin
                        candidate3_votes <= candidate3_votes + 1'b1;
                        vote_valid       <= 1'b1;
                    end

                    2'b11: begin
                        candidate4_votes <= candidate4_votes + 1'b1;
                        vote_valid       <= 1'b1;
                    end

                endcase
            end

            // Display selected candidate result
            if (result) begin
                case (candidate_select)

                    2'b00:
                        result_votes <= candidate1_votes;

                    2'b01:
                        result_votes <= candidate2_votes;

                    2'b10:
                        result_votes <= candidate3_votes;

                    2'b11:
                        result_votes <= candidate4_votes;

                endcase
            end
        end
    end

endmodule
