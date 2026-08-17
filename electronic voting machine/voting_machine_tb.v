`timescale 1ns/1ps

module voting_machine_tb;

    reg clk;
    reg reset;

    reg [1:0] candidate_select;
    reg vote;
    reg result;

    wire [7:0] candidate1_votes;
    wire [7:0] candidate2_votes;
    wire [7:0] candidate3_votes;
    wire [7:0] candidate4_votes;

    wire [7:0] result_votes;
    wire vote_valid;

    voting_machine uut (
        .clk(clk),
        .reset(reset),
        .candidate_select(candidate_select),
        .vote(vote),
        .result(result),

        .candidate1_votes(candidate1_votes),
        .candidate2_votes(candidate2_votes),
        .candidate3_votes(candidate3_votes),
        .candidate4_votes(candidate4_votes),

        .result_votes(result_votes),
        .vote_valid(vote_valid)
    );

    // 10 ns clock
    always #5 clk = ~clk;

    // Task for casting a vote
    task cast_vote;
        input [1:0] candidate;
        begin
            candidate_select = candidate;
            vote = 1'b1;

            #10;

            vote = 1'b0;

            #10;
        end
    endtask

    initial begin

        clk = 1'b0;
        reset = 1'b1;

        candidate_select = 2'b00;
        vote = 1'b0;
        result = 1'b0;

        // Reset
        #20;
        reset = 1'b0;

        // Candidate 1 gets 3 votes
        cast_vote(2'b00);
        cast_vote(2'b00);
        cast_vote(2'b00);

        // Candidate 2 gets 2 votes
        cast_vote(2'b01);
        cast_vote(2'b01);

        // Candidate 3 gets 4 votes
        cast_vote(2'b10);
        cast_vote(2'b10);
        cast_vote(2'b10);
        cast_vote(2'b10);

        // Candidate 4 gets 1 vote
        cast_vote(2'b11);

        // Display Candidate 1 result
        candidate_select = 2'b00;
        result = 1'b1;
        #10;
        result = 1'b0;

        // Display Candidate 3 result
        candidate_select = 2'b10;
        result = 1'b1;
        #10;
        result = 1'b0;

        #20;

        $finish;
    end

    // Generate waveform
    initial begin
        $dumpfile("voting_machine.vcd");
        $dumpvars(0, voting_machine_tb);
    end

    // Display simulation values
    initial begin
        $monitor(
            "Time=%0t | Candidate=%d | Vote=%b | C1=%d C2=%d C3=%d C4=%d | Result=%d | Valid=%b",
            $time,
            candidate_select + 1,
            vote,
            candidate1_votes,
            candidate2_votes,
            candidate3_votes,
            candidate4_votes,
            result_votes,
            vote_valid
        );
    end

endmodule
