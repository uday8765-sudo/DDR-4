class ddr4_write_read_test extends ddr4_base_test;

`uvm_component_utils(ddr4_write_read_test)
int num_cmds;

ddr4_write_sequence#(ADDR_WIDTH, DATA_WIDTH) ddr4_wr_seq;
ddr4_read_sequence#(ADDR_WIDTH, DATA_WIDTH) ddr4_rd_seq;

function new(string name ="", uvm_component parent);
super.new(name, parent);
endfunction

task run_phase(uvm_phase phase);
ddr4_wr_seq=ddr4_write_sequence#(ADDR_WIDTH, DATA_WIDTH)::type_id::create("ddr4_wr_seq");
ddr4_rd_seq=ddr4_read_sequence#(ADDR_WIDTH, DATA_WIDTH)::type_id::create("ddr4_rd_seq");  

void'(std::randomize(num_cmds) with { num_cmds inside {[5:10]}; });

//void'(ddr4_wr_seq.randomize());

void'(ddr4_wr_seq.randomize() with {
  burst_type == 1;
  burst_len  == 1;
  latency    == 6;
}     );


phase.raise_objection(this);
	
`uvm_info("Test ",$sformatf("No Command= %0d",num_cmds),UVM_NONE)

repeat(num_cmds)
begin

	ddr4_wr_seq.start(ddr4_env.ddr4_wr_act_agt.ddr4_sqr);
	`uvm_info("TEST_wr", "WRITE_SEQUENCE IS STARTING",UVM_LOW)

	uvm_config_db#(ddr4_write_sequence#(ADDR_WIDTH,DATA_WIDTH))::set(null,"*","ddr4_write_sequence",ddr4_wr_seq);
	
	ddr4_rd_seq.start(ddr4_env.ddr4_rd_act_agt.ddr4_sqr);
	`uvm_info("TEST_rd", "READ_SEQUENCE IS STARTING",UVM_LOW)

	`uvm_info(get_name(),"----------TEST RUN PHASE---------",UVM_NONE)

end
phase.drop_objection(this);

endtask

endclass



