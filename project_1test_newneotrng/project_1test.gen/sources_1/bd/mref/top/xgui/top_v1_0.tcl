# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "NUM_CELLS" -parent ${Page_0}
  ipgui::add_param $IPINST -name "NUM_INV_START" -parent ${Page_0}
  ipgui::add_param $IPINST -name "NUM_RAW_BITS" -parent ${Page_0}
  ipgui::add_param $IPINST -name "SIM_MODE" -parent ${Page_0}


}

proc update_PARAM_VALUE.NUM_CELLS { PARAM_VALUE.NUM_CELLS } {
	# Procedure called to update NUM_CELLS when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.NUM_CELLS { PARAM_VALUE.NUM_CELLS } {
	# Procedure called to validate NUM_CELLS
	return true
}

proc update_PARAM_VALUE.NUM_INV_START { PARAM_VALUE.NUM_INV_START } {
	# Procedure called to update NUM_INV_START when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.NUM_INV_START { PARAM_VALUE.NUM_INV_START } {
	# Procedure called to validate NUM_INV_START
	return true
}

proc update_PARAM_VALUE.NUM_RAW_BITS { PARAM_VALUE.NUM_RAW_BITS } {
	# Procedure called to update NUM_RAW_BITS when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.NUM_RAW_BITS { PARAM_VALUE.NUM_RAW_BITS } {
	# Procedure called to validate NUM_RAW_BITS
	return true
}

proc update_PARAM_VALUE.SIM_MODE { PARAM_VALUE.SIM_MODE } {
	# Procedure called to update SIM_MODE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.SIM_MODE { PARAM_VALUE.SIM_MODE } {
	# Procedure called to validate SIM_MODE
	return true
}


proc update_MODELPARAM_VALUE.NUM_CELLS { MODELPARAM_VALUE.NUM_CELLS PARAM_VALUE.NUM_CELLS } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.NUM_CELLS}] ${MODELPARAM_VALUE.NUM_CELLS}
}

proc update_MODELPARAM_VALUE.NUM_INV_START { MODELPARAM_VALUE.NUM_INV_START PARAM_VALUE.NUM_INV_START } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.NUM_INV_START}] ${MODELPARAM_VALUE.NUM_INV_START}
}

proc update_MODELPARAM_VALUE.SIM_MODE { MODELPARAM_VALUE.SIM_MODE PARAM_VALUE.SIM_MODE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.SIM_MODE}] ${MODELPARAM_VALUE.SIM_MODE}
}

proc update_MODELPARAM_VALUE.NUM_RAW_BITS { MODELPARAM_VALUE.NUM_RAW_BITS PARAM_VALUE.NUM_RAW_BITS } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.NUM_RAW_BITS}] ${MODELPARAM_VALUE.NUM_RAW_BITS}
}

