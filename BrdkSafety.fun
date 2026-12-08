
FUNCTION_BLOCK BrdkSafety (*Function block for Safety+ (SpServer) SafeDomain actions such as transfer, confirmation and reading status*) (*$GROUP=User,$CAT=User,$GROUPICON=User.png,$CATICON=User.png*)
	VAR_INPUT
		Enable : BOOL; (*Enable the function block*)
		SpDomain : REFERENCE TO SpDomainType; (*Reference to the Safety+ SafeDomain object*)
		Command : BrdkSafetyCommandType; (*Commands. Set TRUE to execute; the function block resets all commands when the command is accepted*)
		Setup : BrdkSafetySetupType; (*Setup parameters*)
	END_VAR
	VAR_OUTPUT
		Active : BOOL; (*Active when the function block is enabled*)
		Done : BOOL; (*Last command is done*)
		Busy : BOOL; (*A command is executing and the function block must continue to be called*)
		Error : BOOL; (*An error is active and must be reset with Command.ErrorReset*)
		Status : BrdkSafetyStatusType; (*Status information*)
	END_VAR
	VAR
		internal : BrdkSafetyInternalType; (*Internal variables*)
		sn : REFERENCE TO SpServerSnStatusType; (*SafeNode status entry being checked for pending confirmation or SN:ErrorFail*)
	END_VAR
END_FUNCTION_BLOCK
