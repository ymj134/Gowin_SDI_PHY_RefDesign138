________________________________________________________________________
	  Example SDI Design Read Me
-------------------------------------------------------------------------
Object device:GW5AST-138B-FCPBGA676A
---------------------------------------------------------------------------
File List:
---------------------------------------------------------------------------
.
|-- doc
|   `-- Readme.txt                              -->  Read Me file (this file)
|-- tb 
|   `-- tb.v                                    -->  TestBench for example design
|   `-- prim_sim.v                              -->  Gowin Simulation lib
|   |-- monitor                                 -->  BMP picture monitor
|   |-- pic                                     -->  BMP picture for test
|-- project
|   `-- dk_video.gprj          	                -->  Gowin Project File for Example Design
|   `-- dk_video.gprj.user                      -->  Gowin Project File for Example Design
|   |-- impl
|   |   `-- project_process_config.json
|   |   |-- temp                             
|   |-- src                          
|       `-- video_top.v                         -->  File for Gowin Project
|       `-- dk_video.cst                        -->  File for Gowin Project
|       `-- dk_video.sdc                        -->  File for Gowin Project 
|       `-- adv7513_iic_init.v                  -->  File for Gowin Project
|       `-- htol_cal.v 							-->  File for Gowin Project
|       `-- interlaced_gen_1080.v 				-->  File for Gowin Project
|       `-- pll_init.v 							-->  File for Gowin Project
|       `-- key_debounceN.v                     -->  File for Gowin Project 
|       `-- testpattern.v                       -->  File for Gowin Project 
|       |-- gowin_pll        
|       |   `-- gowin_pll.v                     -->  File for Gowin Project
|       |   `-- gowin_pll.mod                   -->  File for Gowin Project
|       |   `-- gowin_pll.ipc                   -->  File for Gowin Project
|       |   `-- gowin_pll_tmp.v                 -->  File for Gowin Project
|       |-- i2c_master   
|       |   |-- temp        
|       |   `-- i2c_master.v                    -->  File for Gowin Project(Encrypted)
|       |   `-- i2c_master.vo                   -->  File for Simulation
|       |   `-- i2c_master.ipc                  -->  File for Gowin Project
|       |   `-- i2c_master_tmp.v                -->  File for Gowin Project
|       |-- rgb_to_yc        
|       |   `-- rgb_yc422.v                     -->  File for Gowin Project
|       |-- yc_to_rgb        
|       |   `-- yc422_rgb.v                     -->  File for Gowin Project
|       |-- sdi_decoder        
|       |   |-- temp        
|       |   `-- sdi_decoder.v                    -->  File for Gowin Project(Encrypted)
|       |   `-- sdi_decoder.vo                   -->  File for Simulation
|       |   `-- sdi_decoder.ipc                  -->  File for Gowin Project
|       |   `-- sdi_decoder_tmp.v                -->  File for Gowin Project
|       |-- sdi_encoder        
|       |   |-- temp        
|       |   `-- sdi_encoder.v                    -->  File for Gowin Project(Encrypted)
|       |   `-- sdi_encoder.vo                   -->  File for Simulation
|       |   `-- sdi_encoder.ipc                  -->  File for Gowin Project
|       |   `-- sdi_encoder_tmp.v                -->  File for Gowin Project
|       |-- serdes   
|           |-- sdi_phy 
|           |   |-- temp        
|           |   `-- sdi_phy.v                   -->  File for Gowin Project(Encrypted)
|           |   `-- sdi_phy.vo                  -->  File for Simulation 
|           |   `-- sdi_phy_tmp.v               -->  File for Gowin Project       
|           `-- serdes.v                        -->  File for Gowin Project
|           `-- serdes_tmp.v                    -->  File for Gowin Project
|           `-- serdes.csr                      -->  File for Gowin Project
|           `-- serdes.ipc                      -->  File for Gowin Project
|           `-- serdes.mod                      -->  File for Gowin Project
|-- simulation                                  -->  Simulation Environment
|   |-- modelsim_sim
|   |   `-- readme.txt                          -->  Read Me file for modelsim simulation
|   |   `-- tb.do                               -->  File for Simulation run command
|   |-- vcs_sim
|       `-- readme.txt                          -->  Read Me file for modelsim simulation
|       `-- makefile                            -->  File for Simulation run command

---------------------------------------------------------------------------------------------------------------
HOW TO OPEN A PROJECT IN Gowin:
---------------------------------------------------------------------------------------------------------------
1. Unzip the respective design files.
2. Launch Gowin and select "File -> Open -> Project"
3. In the Open Project dialog, enter the Project location -- "project",select the project"dk_video.gprj".
4. Click Finish. Now the project is successfully loaded. 

---------------------------------------------------------------------------------------------------------------
HOW TO RUN SYNTHESIZE, PLACE AND ROUTE, IP CORE GENERATION, AND TIMING ANALYSIS IN Gowin:
---------------------------------------------------------------------------------------------------------------

1. Click the Process tab in the process panel of the Gowin dashboard. 
   Double click on Synthsize. This will bring the design through synthesis.
2. Click the Process tab in the process panel of the Gowin dashboard. 
   Double click on Place & Route. This will bring the design through mapping, place and route.
3. Once Place & Route is done, user can double click on Timing Analysis Report to get 
   the timing analysis result.
4. Click on "Project -> Configuration -> Place & Route" to configurate the Post-Place File 
   and SDF File of the design.
----------------------------------------------------------------------------------------------------------------

HOW TO RUN SIMULATION
1. User can run functional simulation by software VCS. 
2. User can check waveform by software Verdi.
----------------------------------------------------------------------------------------------------------------

HOW TO  GENERATE IP CORE
1. Click the IP Core Generator tab in the Window panel of the Gowin dashboard.
   Double click on "Serdes". This will generate the IP Core for the design.
--------------------------------------------------------------------------------------------------------------

