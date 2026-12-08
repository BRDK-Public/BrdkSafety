
FUNCTION_BLOCK BrdkSafety

	IF Enable AND NOT Active THEN
		// Initializing
		Active := TRUE;
		internal.lastState := Status.State;
		Status.State := BRDKSAFETY_IDLE;

	ELSIF Enable AND Active THEN
		// Cyclic
		Setup.MonitorStatusTimeout := UDINT_TO_TIME(MAX(TIME_TO_UDINT(BRDKSAFETY_MIN_MONITOR_TIME), TIME_TO_UDINT(Setup.MonitorStatusTimeout)));
		internal.SpSessionData_0.Username := Setup.Username;

		CASE Status.State OF
			BRDKSAFETY_DIRECTACTIVATE:
				Status.Description := 'Transfer in progress ...';
				Busy := TRUE;
				brsmemset(ADR(Command), 0, SIZEOF(Command));

				internal.SpServerDirectActivate_0.SpDomain := ADR(SpDomain);
				internal.SpServerDirectActivate_0.SessionData := ADR(internal.SpSessionData_0);
				internal.SpServerDirectActivate_0.DeviceName := Setup.FileDeviceName;
				// FileName and FileInformation are always set together (FILE_INFO or status read), FilesTable can be re-browsed since
				internal.SpServerDirectActivate_0.FileName := Status.FileName;
				internal.SpServerDirectActivate_0.IdentCRC := Status.FileInformation.IdentCRC;
			
				internal.SpServerDirectActivate_0.DirectActivatePar.AllowUnconfirmedSdc := Setup.AllowUnconfirmedSdc;
				internal.SpServerDirectActivate_0.Execute := TRUE;

				Status.Progress := internal.SpServerDirectActivate_0.Progress;

				IF internal.SpServerDirectActivate_0.Done THEN
					internal.SpServerDirectActivate_0.Execute := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_SD_STATUS;
				ELSIF internal.SpServerDirectActivate_0.Error OR internal.SpServerDirectActivate_0.FileName = '' THEN
					Error := TRUE;
					Status.LastError := internal.SpServerDirectActivate_0.StatusID;
					internal.SpServerDirectActivate_0.Execute := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ERROR;
				END_IF
			
			
			BRDKSAFETY_DEACTIVATE:
				Status.Description := 'Deactivating Safety+ domain';
				Busy := TRUE;
				internal.SpServerDeactivate_0.SpDomain := ADR(SpDomain);
				internal.SpServerDeactivate_0.SessionData := ADR(internal.SpSessionData_0);
				internal.SpServerDeactivate_0.Execute := TRUE;
				IF internal.SpServerDeactivate_0.Done THEN
					internal.SpServerDeactivate_0.Execute := FALSE;
					Done := TRUE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_SD_STATUS;
				ELSIF internal.SpServerDeactivate_0.Error THEN
					Error := TRUE;
					Status.LastError := internal.SpServerDeactivate_0.StatusID;
					internal.SpServerDeactivate_0.Execute := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ERROR;
				END_IF
			
			BRDKSAFETY_ENABLE_SETUP:
				Status.Description := 'Enabling Safety+ setup mode';
				Busy := TRUE;
				internal.SpServerEnableSetupMode_0.SpDomain := ADR(SpDomain);
				internal.SpServerEnableSetupMode_0.SessionData := ADR(internal.SpSessionData_0);
				internal.SpServerEnableSetupMode_0.Execute := TRUE;
				IF internal.SpServerEnableSetupMode_0.Done THEN
					internal.SpServerEnableSetupMode_0.Execute := FALSE;
					Done := TRUE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_SD_STATUS;
				ELSIF internal.SpServerEnableSetupMode_0.Error THEN
					Error := TRUE;
					Status.LastError := internal.SpServerEnableSetupMode_0.StatusID;
					internal.SpServerEnableSetupMode_0.Execute := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ERROR;
				END_IF
			
			BRDKSAFETY_DISABLE_SETUP:
				Status.Description := 'Disabling Safety+ setup mode';
				Busy := TRUE;
				internal.SpServerDisableSetupMode_0.SpDomain := ADR(SpDomain);
				internal.SpServerDisableSetupMode_0.SessionData := ADR(internal.SpSessionData_0);
				internal.SpServerDisableSetupMode_0.Execute := TRUE;
				IF internal.SpServerDisableSetupMode_0.Done THEN
					internal.SpServerDisableSetupMode_0.Execute := FALSE;
					Done := TRUE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_SD_STATUS;
				ELSIF internal.SpServerDisableSetupMode_0.Error THEN
					Error := TRUE;
					Status.LastError := internal.SpServerDisableSetupMode_0.StatusID;
					internal.SpServerDisableSetupMode_0.Execute := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ERROR;
				END_IF
			
			BRDKSAFETY_ENABLE_SAFEOP:
				Status.Description := 'Enabling Safety+ safe operational state';
				Busy := TRUE;
				internal.SpServerEnableSafeOpState_0.SpDomain := ADR(SpDomain);
				internal.SpServerEnableSafeOpState_0.SessionData := ADR(internal.SpSessionData_0);
				internal.SpServerEnableSafeOpState_0.Execute := TRUE;
				IF internal.SpServerEnableSafeOpState_0.Done THEN
					internal.SpServerEnableSafeOpState_0.Execute := FALSE;
					Done := TRUE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_SD_STATUS;
				ELSIF internal.SpServerEnableSafeOpState_0.Error THEN
					Error := TRUE;
					Status.LastError := internal.SpServerEnableSafeOpState_0.StatusID;
					internal.SpServerEnableSafeOpState_0.Execute := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ERROR;
				END_IF
			
			BRDKSAFETY_DISABLE_SAFEOP:
				Status.Description := 'Disabling Safety+ safe operational state';
				Busy := TRUE;
				internal.SpServerDisableSafeOpState_0.SpDomain := ADR(SpDomain);
				internal.SpServerDisableSafeOpState_0.SessionData := ADR(internal.SpSessionData_0);
				internal.SpServerDisableSafeOpState_0.Execute := TRUE;
				IF internal.SpServerDisableSafeOpState_0.Done THEN
					internal.SpServerDisableSafeOpState_0.Execute := FALSE;
					Done := TRUE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_SD_STATUS;
				ELSIF internal.SpServerDisableSafeOpState_0.Error THEN
					Error := TRUE;
					Status.LastError := internal.SpServerDisableSafeOpState_0.StatusID;
					internal.SpServerDisableSafeOpState_0.Execute := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ERROR;
				END_IF
			
			BRDKSAFETY_SD_STATUS:
				Status.Description := 'Reading Safety+ domain status';
				Busy := TRUE;
				internal.SpServerGetSdStatus_0.SpDomain := ADR(SpDomain);
				internal.SpServerGetSdStatus_0.SessionData := ADR(internal.SpSessionData_0);
				internal.SpServerGetSdStatus_0.Enable := TRUE;
				internal.TON_readStatusTimeout.IN := TRUE;
			
				// After boot or a transfer the domain passes STOPPED/INCOMPLETE while SafeNodes start (measured ~21 s);
				// Wait until all are up or a confirm/error needs the user.
				// A domain that stays e.g. INACTIVE/INCOMPLETE ends the read on timeout; only an unsettled transfer is an error
				IF internal.lastState = BRDKSAFETY_DIRECTACTIVATE THEN
					Status.Description := 'Transfer complete, waiting for SafeDomain and SafeNodes to initialize ...';
				ELSE
					Status.Description := 'Reading Safety+ domain status, waiting for SafeDomain and SafeNodes to initialize ...';
				END_IF
				internal.TON_readStatusTimeout.PT := BRDKSAFETY_STATUS_SETTLE_TIME;
				internal.statusSettled := ((internal.SpServerGetSdStatus_0.SdStatus.SdState = spSRV_SD_OPERATIONAL
						OR internal.SpServerGetSdStatus_0.SdStatus.SdState = spSRV_SD_SAFE_OPERATIONAL
						OR internal.SpServerGetSdStatus_0.SdStatus.SdState = spSRV_SD_DEBUG_OPERATIONAL)
					AND internal.SpServerGetSdStatus_0.SdStatus.SdStatusSnOverview.NrOfSNsInInit = 0
					AND internal.SpServerGetSdStatus_0.SdStatus.SdStatusSnOverview.NrOfSNsInWait = 0)
					OR internal.SpServerGetSdStatus_0.SdStatus.SdcExchangeStatus.ConfirmID <> 0
					OR internal.SpServerGetSdStatus_0.SdStatus.SdStatusSnOverview.NrOfSNsInInitWaitForConfirm > 0
					OR internal.SpServerGetSdStatus_0.SdStatus.SdStatusSnOverview.NrOfSNsInErrorFail > 0;
			
				IF (internal.SpServerGetSdStatus_0.Active AND internal.statusSettled) OR internal.TON_readStatusTimeout.Q THEN
					internal.SpServerGetSdStatus_0.Enable := FALSE;
					internal.TON_readStatusTimeout.IN := FALSE;
					Status.Info.SdStatus := internal.SpServerGetSdStatus_0.SdStatus;
					brsmemcpy(ADR(Status.Info.SdStateInt),ADR(internal.SpServerGetSdStatus_0.SdStatus.SdState),1);
					IF internal.lastState = BRDKSAFETY_DIRECTACTIVATE AND NOT internal.statusSettled THEN
						Error := TRUE;
						Status.LastError := BRDKSAFETY_ERR_STATUS_TIMEOUT;
						internal.lastState := Status.State;
						Status.State := BRDKSAFETY_ERROR;
					ELSIF Status.Info.SdStatus.SdState <> spSRV_SD_INACTIVE THEN
						internal.lastState := Status.State;
						Status.State := BRDKSAFETY_SN_STATUS;
					ELSE
						Status.PendingConfirmID := 0;
						Status.PendingConfirm := '';
						Status.ErrorFailSnID := 0;
						Status.ErrorFail := '';
						// Search the SDC files also when inactive, so an SDC on the PLC that is not active gives Status.SdcMismatch
						internal.lastState := Status.State;
						IF internal.activeSdcIdentCRC <> 0 OR internal.sdcSearchFailed OR NOT internal.monitorRead THEN
							internal.substate := 0;
							Status.State := BRDKSAFETY_ACTIVE_SDC_INFO;
						ELSE
							Done := TRUE;
							Status.State := BRDKSAFETY_IDLE;
						END_IF
					END_IF
				ELSIF internal.SpServerGetSdStatus_0.Error THEN
					Error := TRUE;
					Status.LastError := internal.SpServerGetSdStatus_0.StatusID;
					internal.SpServerGetSdStatus_0.Enable := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ERROR;
				END_IF
			
			BRDKSAFETY_SN_STATUS:
				Status.Description := 'Reading Safety+ SafeNode status';
				Busy := TRUE;
				internal.SpServerGetSnStatus_0.SpDomain := ADR(SpDomain);
				internal.SpServerGetSnStatus_0.SessionData := ADR(internal.SpSessionData_0);
				internal.SpServerGetSnStatus_0.ListOffset := Setup.ListOffset;
				internal.SpServerGetSnStatus_0.Enable := TRUE;
				IF internal.SpServerGetSnStatus_0.Active THEN
					internal.SpServerGetSnStatus_0.Enable := FALSE;
					Status.SafeNodeCount := internal.SpServerGetSnStatus_0.NrOfSns;
					Status.SafeNodeStatus := internal.SpServerGetSnStatus_0.SnStatus;

					// List holds all SafeNodes (not only pending ones), so scan for the first pending ConfirmID
					Status.PendingConfirmID := 0;
					Status.PendingConfirm := 'Nothing to confirm';
					FOR internal.index := 0 TO BRDKSAFETY_LIST_MAX_IDX DO
						IF (internal.index + Setup.ListOffset) >= Status.SafeNodeCount THEN
							EXIT;
						END_IF
						sn ACCESS ADR(Status.SafeNodeStatus.SpServerSnStatus[internal.index]);
						IF sn.SnExchangeStatus.ConfirmID <> 0 OR sn.FwExchangeStatus.ConfirmID <> 0 OR sn.SnFailStatus.ConfirmID <> 0 THEN
							brsitoa(UINT_TO_DINT(sn.SnID), ADR(internal.numberText));
							Status.PendingConfirm := 'SN ';
							brsstrcat(ADR(Status.PendingConfirm), ADR(internal.numberText));
							brsstrcat(ADR(Status.PendingConfirm), ADR(' ('));
							brsstrcat(ADR(Status.PendingConfirm), ADR(sn.SnType));
							brsstrcat(ADR(Status.PendingConfirm), ADR('): '));
							IF sn.SnExchangeStatus.ConfirmID <> 0 THEN
								Status.PendingConfirmID := sn.SnExchangeStatus.ConfirmID;
								brsstrcat(ADR(Status.PendingConfirm), ADR('SafeNode exchange'));
							ELSIF sn.FwExchangeStatus.ConfirmID <> 0 THEN
								Status.PendingConfirmID := sn.FwExchangeStatus.ConfirmID;
								brsstrcat(ADR(Status.PendingConfirm), ADR('firmware '));
								brsstrcat(ADR(Status.PendingConfirm), ADR(sn.FwExchangeStatus.OldSafeFwVersion));
								brsstrcat(ADR(Status.PendingConfirm), ADR(' -> '));
								brsstrcat(ADR(Status.PendingConfirm), ADR(sn.FwExchangeStatus.NewSafeFwVersion));
							ELSE
								Status.PendingConfirmID := sn.SnFailStatus.ConfirmID;
								brsstrcat(ADR(Status.PendingConfirm), ADR('failure '));
								brsstrcat(ADR(Status.PendingConfirm), ADR(sn.SnFailStatus.ErrorGroup));
								brsstrcat(ADR(Status.PendingConfirm), ADR('/'));
								brsstrcat(ADR(Status.PendingConfirm), ADR(sn.SnFailStatus.ErrorCode));
							END_IF
							EXIT;
						END_IF
					END_FOR
					IF Status.PendingConfirmID = 0 AND Status.Info.SdStatus.SdcExchangeStatus.ConfirmID <> 0 THEN
						Status.PendingConfirmID := Status.Info.SdStatus.SdcExchangeStatus.ConfirmID;
						Status.PendingConfirm := 'SDC exchange, new IdentCRC ';
						brsstrcat(ADR(Status.PendingConfirm), ADR(Status.Info.SdStatus.SdcExchangeStatus.NewIdentCrc));
					END_IF

					// Command.ConfirmErrorFail confirms the first SafeNode in SN:ErrorFail
					Status.ErrorFailSnID := 0;
					Status.ErrorFail := 'No SafeNode in ErrorFail';
					FOR internal.index := 0 TO BRDKSAFETY_LIST_MAX_IDX DO
						IF (internal.index + Setup.ListOffset) >= Status.SafeNodeCount THEN
							EXIT;
						END_IF
						sn ACCESS ADR(Status.SafeNodeStatus.SpServerSnStatus[internal.index]);
						IF sn.SnState = spSRV_SN_ERRORFAIL THEN
							Status.ErrorFailSnID := sn.SnID;
							brsitoa(UINT_TO_DINT(sn.SnID), ADR(internal.numberText));
							Status.ErrorFail := 'SN ';
							brsstrcat(ADR(Status.ErrorFail), ADR(internal.numberText));
							brsstrcat(ADR(Status.ErrorFail), ADR(' ('));
							brsstrcat(ADR(Status.ErrorFail), ADR(sn.SnType));
							brsstrcat(ADR(Status.ErrorFail), ADR('): ErrorFail'));
							IF sn.SnFailStatus.ErrorGroup <> '' OR sn.SnFailStatus.ErrorCode <> '' THEN
								brsstrcat(ADR(Status.ErrorFail), ADR(' '));
								brsstrcat(ADR(Status.ErrorFail), ADR(sn.SnFailStatus.ErrorGroup));
								brsstrcat(ADR(Status.ErrorFail), ADR('/'));
								brsstrcat(ADR(Status.ErrorFail), ADR(sn.SnFailStatus.ErrorCode));
							END_IF
							EXIT;
						END_IF
					END_FOR

					// Monitoring reads only search the SDC files when the active SDC changed; all other reads search them to detect a new SDC on the PLC
					internal.lastState := Status.State;
					IF Status.Info.SdStatus.IdentCRC <> internal.activeSdcIdentCRC OR internal.sdcSearchFailed OR NOT internal.monitorRead THEN
						internal.substate := 0;
						Status.State := BRDKSAFETY_ACTIVE_SDC_INFO;
					ELSE
						Done := TRUE;
						Status.State := BRDKSAFETY_IDLE;
					END_IF
				ELSIF internal.SpServerGetSnStatus_0.Error THEN
					Error := TRUE;
					Status.LastError := internal.SpServerGetSnStatus_0.StatusID;
					internal.SpServerGetSnStatus_0.Enable := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ERROR;
				END_IF
			
			BRDKSAFETY_ACTIVE_SDC_INFO:
				// SdStatus has no user/timestamp; SdcName is not the file name, so find the file by IdentCRC.
				// SdcMismatch if SDC files are on the PLC but none of them is the active SDC
				Status.Description := 'Reading Safety+ SDC file information';
				Busy := TRUE;
				CASE internal.substate OF
					0:
						brsmemset(ADR(Status.ActiveSdcInfo), 0, SIZEOF(Status.ActiveSdcInfo));
						IF Status.Info.SdStatus.SdState = spSRV_SD_INACTIVE THEN
							internal.activeSdcIdentCRC := 0;
						ELSE
							internal.activeSdcIdentCRC := Status.Info.SdStatus.IdentCRC;
						END_IF
						internal.sdcSearchFailed := FALSE;
						internal.plcSdcFound := FALSE;
						internal.plcSdcFileName := '';
						brsmemset(ADR(internal.plcSdcInfo), 0, SIZEOF(internal.plcSdcInfo));
						internal.sdcFileOffset := 0;
						internal.substate := 10;

					10:
						internal.SpServerBrowseFiles_0.SpDomain := ADR(SpDomain);
						internal.SpServerBrowseFiles_0.SessionData := ADR(internal.SpSessionData_0);
						internal.SpServerBrowseFiles_0.DeviceName := Setup.FileDeviceName;
						internal.SpServerBrowseFiles_0.Filter := Setup.FileFilter;
						internal.SpServerBrowseFiles_0.ListOffset := internal.sdcFileOffset;
						internal.SpServerBrowseFiles_0.Execute := TRUE;
						IF internal.SpServerBrowseFiles_0.Done THEN
							internal.SpServerBrowseFiles_0.Execute := FALSE;
							internal.sdcFileCount := internal.SpServerBrowseFiles_0.NrOfFiles;
							internal.sdcFiles := internal.SpServerBrowseFiles_0.ListOfFiles;
							internal.sdcFileIndex := 0;
							internal.substate := 11;
						ELSIF internal.SpServerBrowseFiles_0.Error THEN
							internal.SpServerBrowseFiles_0.Execute := FALSE;
							// files unknown, keep the previous SdcMismatch and retry on the next status read
							internal.sdcSearchFailed := TRUE;
							internal.substate := 30;
						END_IF

					11:
						IF internal.sdcFileIndex > BRDKSAFETY_LIST_MAX_IDX OR (internal.sdcFileOffset + internal.sdcFileIndex) >= internal.sdcFileCount THEN
							IF internal.sdcFileIndex > BRDKSAFETY_LIST_MAX_IDX AND (internal.sdcFileOffset + BRDKSAFETY_LIST_MAX_IDX + 1) < internal.sdcFileCount THEN
								internal.sdcFileOffset := internal.sdcFileOffset + BRDKSAFETY_LIST_MAX_IDX + 1;
								internal.substate := 10;
							ELSE
								internal.substate := 20;
							END_IF
						ELSE
							internal.SpServerGetFileInfo_0.SpDomain := ADR(SpDomain);
							internal.SpServerGetFileInfo_0.SessionData := ADR(internal.SpSessionData_0);
							internal.SpServerGetFileInfo_0.DeviceName := Setup.FileDeviceName;
							internal.SpServerGetFileInfo_0.FileName := internal.sdcFiles.File[internal.sdcFileIndex].Name;
							internal.SpServerGetFileInfo_0.Execute := TRUE;
							IF internal.SpServerGetFileInfo_0.Done THEN
								internal.SpServerGetFileInfo_0.Execute := FALSE;
								internal.sdcFileIndex := internal.sdcFileIndex + 1;
								IF Status.Info.SdStatus.SdState <> spSRV_SD_INACTIVE AND internal.SpServerGetFileInfo_0.FileInfo.IdentCRC = Status.Info.SdStatus.IdentCRC THEN
									// active SDC is on the PLC, no mismatch
									Status.ActiveSdcInfo := internal.SpServerGetFileInfo_0.FileInfo;
									internal.plcSdcFound := TRUE;
									internal.plcSdcFileName := internal.SpServerGetFileInfo_0.FileName;
									internal.plcSdcInfo := internal.SpServerGetFileInfo_0.FileInfo;
									internal.substate := 20;
								ELSIF NOT internal.plcSdcFound THEN
									// first file not matching the active SDC, reported if no file matches
									internal.plcSdcFound := TRUE;
									internal.plcSdcFileName := internal.SpServerGetFileInfo_0.FileName;
									internal.plcSdcInfo := internal.SpServerGetFileInfo_0.FileInfo;
								END_IF
							ELSIF internal.SpServerGetFileInfo_0.Error THEN
								internal.SpServerGetFileInfo_0.Execute := FALSE;
								internal.sdcFileIndex := internal.sdcFileIndex + 1;
							END_IF
						END_IF

					20:
						Status.PlcSdcFileName := internal.plcSdcFileName;
						Status.PlcSdcInfo := internal.plcSdcInfo;
						Status.SdcMismatch := internal.plcSdcFound
							AND (Status.Info.SdStatus.SdState = spSRV_SD_INACTIVE OR internal.plcSdcInfo.IdentCRC <> Status.Info.SdStatus.IdentCRC);
						IF Status.SdcMismatch THEN
							internal.textName := internal.plcSdcFileName;
							IF Status.Info.SdStatus.SdState = spSRV_SD_INACTIVE THEN
								Status.SdcMismatchText := 'SafeDomain inactive, SDC ';
							ELSE
								Status.SdcMismatchText := 'SDC ';
							END_IF
							brsstrcat(ADR(Status.SdcMismatchText), ADR(internal.textName));
							brsstrcat(ADR(Status.SdcMismatchText), ADR(' (IdentCRC '));
							internal.numberText := UDINT_TO_STRING(internal.plcSdcInfo.IdentCRC);
							brsstrcat(ADR(Status.SdcMismatchText), ADR(internal.numberText));
							IF Status.Info.SdStatus.SdState = spSRV_SD_INACTIVE THEN
								brsstrcat(ADR(Status.SdcMismatchText), ADR(') on PLC is not transferred'));
							ELSE
								brsstrcat(ADR(Status.SdcMismatchText), ADR(') on PLC differs from active IdentCRC '));
								internal.numberText := UDINT_TO_STRING(Status.Info.SdStatus.IdentCRC);
								brsstrcat(ADR(Status.SdcMismatchText), ADR(internal.numberText));
							END_IF
						ELSE
							Status.SdcMismatchText := '';
						END_IF

						// Fill the transfer tab with the SDC on the PLC when no file is selected yet (Status.FileName holds max 50 characters)
						IF Status.FileName = '' AND internal.plcSdcFound AND brsstrlen(ADR(internal.plcSdcFileName)) <= 50 THEN
							Status.FileName := internal.plcSdcFileName;
							Status.FileInformation := internal.plcSdcInfo;
						END_IF
						internal.substate := 30;

					30:
						Done := TRUE;
						internal.lastState := Status.State;
						Status.State := BRDKSAFETY_IDLE;
				END_CASE
			
			BRDKSAFETY_CONFIRM:
				Status.Description := 'Confirming Safety+ pending action';
				Busy := TRUE;
				IF Status.PendingConfirmID = 0 THEN
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_SD_STATUS;
				ELSE
					internal.SpServerConfirm_0.SpDomain := ADR(SpDomain);
					internal.SpServerConfirm_0.SessionData := ADR(internal.SpSessionData_0);
					internal.SpServerConfirm_0.ConfirmID := Status.PendingConfirmID;
					internal.SpServerConfirm_0.Execute := TRUE;
					IF internal.SpServerConfirm_0.Done THEN
						internal.SpServerConfirm_0.Execute := FALSE;
						internal.lastState := Status.State;
						Status.State := BRDKSAFETY_SD_STATUS;
					ELSIF internal.SpServerConfirm_0.Error THEN
						Error := TRUE;
						Status.LastError := internal.SpServerConfirm_0.StatusID;
						internal.SpServerConfirm_0.Execute := FALSE;
						internal.lastState := Status.State;
						Status.State := BRDKSAFETY_ERROR;
					END_IF
				END_IF
			
			BRDKSAFETY_CONFIRMERRORFAIL:
				Busy := TRUE;
				CASE internal.substate OF
					0:
						Status.Description := 'Confirming Safety+ SafeNode ErrorFail';
						IF Status.ErrorFailSnID = 0 THEN
							internal.lastState := Status.State;
							Status.State := BRDKSAFETY_SD_STATUS;
						ELSE
							internal.SpServerConfirmErrorFail_0.SpDomain := ADR(SpDomain);
							internal.SpServerConfirmErrorFail_0.SessionData := ADR(internal.SpSessionData_0);
							internal.SpServerConfirmErrorFail_0.SnID := Status.ErrorFailSnID;
							internal.SpServerConfirmErrorFail_0.Execute := TRUE;
							IF internal.SpServerConfirmErrorFail_0.Done THEN
								internal.SpServerConfirmErrorFail_0.Execute := FALSE;
								internal.errorFailLeft := FALSE;
								brsitoa(UINT_TO_DINT(Status.ErrorFailSnID), ADR(internal.numberText));
								Status.Description := 'Waiting for SN ';
								brsstrcat(ADR(Status.Description), ADR(internal.numberText));
								brsstrcat(ADR(Status.Description), ADR(' to restart configuration ...'));
								internal.substate := 10;
							ELSIF internal.SpServerConfirmErrorFail_0.Error THEN
								Error := TRUE;
								Status.LastError := internal.SpServerConfirmErrorFail_0.StatusID;
								internal.SpServerConfirmErrorFail_0.Execute := FALSE;
								internal.lastState := Status.State;
								Status.State := BRDKSAFETY_ERROR;
							END_IF
						END_IF

					10:
						// The confirm only queues the restart, so the SafeNode may still report ErrorFail at first. Settled when it has
						// left ErrorFail and finished INIT/WAIT, or is still in ErrorFail after 10 s (failed again), max 60 s
						internal.SpServerGetSingleSnStatus_0.SpDomain := ADR(SpDomain);
						internal.SpServerGetSingleSnStatus_0.SessionData := ADR(internal.SpSessionData_0);
						internal.SpServerGetSingleSnStatus_0.SnID := Status.ErrorFailSnID;
						internal.SpServerGetSingleSnStatus_0.Enable := TRUE;
						internal.TON_readStatusTimeout.PT := BRDKSAFETY_STATUS_SETTLE_TIME;
						internal.TON_readStatusTimeout.IN := TRUE;
						internal.statusSettled := FALSE;
						IF internal.SpServerGetSingleSnStatus_0.Active THEN
							IF internal.SpServerGetSingleSnStatus_0.SnStatus.SnState <> spSRV_SN_ERRORFAIL THEN
								internal.errorFailLeft := TRUE;
							END_IF
							internal.statusSettled := (internal.errorFailLeft
									AND internal.SpServerGetSingleSnStatus_0.SnStatus.SnState <> spSRV_SN_INIT
									AND internal.SpServerGetSingleSnStatus_0.SnStatus.SnState <> spSRV_SN_WAIT)
								OR (NOT internal.errorFailLeft AND internal.TON_readStatusTimeout.ET >= BRDKSAFETY_ERRORFAIL_SETTLE_TIME);
						END_IF

						IF internal.statusSettled OR internal.TON_readStatusTimeout.Q THEN
							internal.SpServerGetSingleSnStatus_0.Enable := FALSE;
							internal.TON_readStatusTimeout.IN := FALSE;
							internal.substate := 0;
							internal.lastState := Status.State;
							Status.State := BRDKSAFETY_SD_STATUS;
						ELSIF internal.SpServerGetSingleSnStatus_0.Error THEN
							Error := TRUE;
							Status.LastError := internal.SpServerGetSingleSnStatus_0.StatusID;
							internal.SpServerGetSingleSnStatus_0.Enable := FALSE;
							internal.TON_readStatusTimeout.IN := FALSE;
							internal.lastState := Status.State;
							Status.State := BRDKSAFETY_ERROR;
						END_IF
				END_CASE
			
			BRDKSAFETY_ENABLE_DEBUG:
				Status.Description := 'Enabling Safety+ debug mode';
				Busy := TRUE;
				internal.SpServerEnableDebugMode_0.SpDomain := ADR(SpDomain);
				internal.SpServerEnableDebugMode_0.SessionData := ADR(internal.SpSessionData_0);
				internal.SpServerEnableDebugMode_0.Execute := TRUE;
				IF internal.SpServerEnableDebugMode_0.Done THEN
					internal.SpServerEnableDebugMode_0.Execute := FALSE;
					Done := TRUE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_SD_STATUS;
				ELSIF internal.SpServerEnableDebugMode_0.Error THEN
					Error := TRUE;
					Status.LastError := internal.SpServerEnableDebugMode_0.StatusID;
					internal.SpServerEnableDebugMode_0.Execute := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ERROR;
				END_IF
			
			BRDKSAFETY_DISABLE_DEBUG:
				Status.Description := 'Disabling Safety+ debug mode';
				Busy := TRUE;
				internal.SpServerDisableDebugMode_0.SpDomain := ADR(SpDomain);
				internal.SpServerDisableDebugMode_0.SessionData := ADR(internal.SpSessionData_0);
				internal.SpServerDisableDebugMode_0.Execute := TRUE;
				IF internal.SpServerDisableDebugMode_0.Done THEN
					internal.SpServerDisableDebugMode_0.Execute := FALSE;
					Done := TRUE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_SD_STATUS;
				ELSIF internal.SpServerDisableDebugMode_0.Error THEN
					Error := TRUE;
					Status.LastError := internal.SpServerDisableDebugMode_0.StatusID;
					internal.SpServerDisableDebugMode_0.Execute := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ERROR;
				END_IF
			
			BRDKSAFETY_SINGLESN_STATUS:
				Status.Description := 'Reading Safety+ SafeNode status';
				Busy := TRUE;
				internal.SpServerGetSingleSnStatus_0.SpDomain := ADR(SpDomain);
				internal.SpServerGetSingleSnStatus_0.SessionData := ADR(internal.SpSessionData_0);
				internal.SpServerGetSingleSnStatus_0.SnID := Setup.SafeNodeID;
				internal.SpServerGetSingleSnStatus_0.Enable := TRUE;
				IF internal.SpServerGetSingleSnStatus_0.Active THEN
					internal.SpServerGetSingleSnStatus_0.Enable := FALSE;
					Status.SingleSafeNodeStatus := internal.SpServerGetSingleSnStatus_0.SnStatus;
					Done := TRUE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_IDLE;
				ELSIF internal.SpServerGetSingleSnStatus_0.Error THEN
					Error := TRUE;
					Status.LastError := internal.SpServerGetSingleSnStatus_0.StatusID;
					internal.SpServerGetSingleSnStatus_0.Enable := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ERROR;
				END_IF
			
			BRDKSAFETY_BROWSE_FILES:
				Status.Description := 'Browsing Safety+ files';
				Busy := TRUE;
					
				internal.SpServerBrowseFiles_0.SpDomain := ADR(SpDomain);
				internal.SpServerBrowseFiles_0.SessionData := ADR(internal.SpSessionData_0);
				internal.SpServerBrowseFiles_0.DeviceName := Setup.FileDeviceName;
				internal.SpServerBrowseFiles_0.Filter := Setup.FileFilter;
				internal.SpServerBrowseFiles_0.ListOffset := Setup.ListOffset;
				internal.SpServerBrowseFiles_0.Execute := TRUE;
				IF internal.SpServerBrowseFiles_0.Done THEN
					internal.SpServerBrowseFiles_0.Execute := FALSE;
					Status.FileCount := internal.SpServerBrowseFiles_0.NrOfFiles;
					Status.Files := internal.SpServerBrowseFiles_0.ListOfFiles;
					Status.FilesTable[0] := internal.SpServerBrowseFiles_0.ListOfFiles.File[0].Name;
					Status.FilesTable[1] := internal.SpServerBrowseFiles_0.ListOfFiles.File[1].Name;
					Status.FilesTable[2] := internal.SpServerBrowseFiles_0.ListOfFiles.File[2].Name;
					Done := TRUE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_IDLE;
				ELSIF internal.SpServerBrowseFiles_0.Error THEN
					Error := TRUE;
					Status.LastError := internal.SpServerBrowseFiles_0.StatusID;
					internal.SpServerBrowseFiles_0.Execute := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ERROR;
				END_IF
			
			BRDKSAFETY_FILE_INFO:
				Status.Description := 'Reading Safety+ file information';
				Busy := TRUE;
				internal.SpServerGetFileInfo_0.SpDomain := ADR(SpDomain);
				internal.SpServerGetFileInfo_0.SessionData := ADR(internal.SpSessionData_0);
				internal.SpServerGetFileInfo_0.DeviceName := Setup.FileDeviceName;
				internal.SpServerGetFileInfo_0.FileName := Status.FilesTable[LIMIT(0,Setup.SelectedFileIndex,2)];
			
			
				internal.SpServerGetFileInfo_0.Execute := TRUE;
				IF internal.SpServerGetFileInfo_0.Done THEN
					internal.SpServerGetFileInfo_0.Execute := FALSE;
					Status.FileName := internal.SpServerGetFileInfo_0.FileName;
					Status.FileInformation := internal.SpServerGetFileInfo_0.FileInfo;
					Done := TRUE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_IDLE;
				ELSIF internal.SpServerGetFileInfo_0.Error THEN
					Error := TRUE;
					Status.LastError := internal.SpServerGetFileInfo_0.StatusID;
					internal.SpServerGetFileInfo_0.Execute := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ERROR;
				END_IF
			
			BRDKSAFETY_SN_OVERVIEW:
				Status.Description := 'Reading Safety+ SafeNode overview';
				Busy := TRUE;
				internal.SpServerGetSnOverview_0.SpDomain := ADR(SpDomain);
				internal.SpServerGetSnOverview_0.SessionData := ADR(internal.SpSessionData_0);
				internal.SpServerGetSnOverview_0.ListOffset := Setup.ListOffset;
				internal.SpServerGetSnOverview_0.Execute := TRUE;
				IF internal.SpServerGetSnOverview_0.Done THEN
					internal.SpServerGetSnOverview_0.Execute := FALSE;
					Status.SafeNodeList := internal.SpServerGetSnOverview_0.SnList;
					Status.SafeNodeOverview := internal.SpServerGetSnOverview_0.Overview;
					Done := TRUE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_IDLE;
				ELSIF internal.SpServerGetSnOverview_0.Error THEN
					Error := TRUE;
					Status.LastError := internal.SpServerGetSnOverview_0.StatusID;
					internal.SpServerGetSnOverview_0.Execute := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ERROR;
				END_IF
			
			BRDKSAFETY_IDLE:
				Status.Description := 'Waiting for new cmd';
				Error := Busy  := FALSE;
				Status.LastError := internal.substate := 0;
				internal.SpServerGetSdStatus_0.Enable := FALSE;
				internal.TON_readStatusTimeout.IN := FALSE;	
				internal.monitorRead := FALSE;
			
				IF Command.DirectActivate THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_DIRECTACTIVATE;
				ELSIF Command.Deactivate THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_DEACTIVATE;
				ELSIF Command.EnableSetup THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ENABLE_SETUP;
				ELSIF Command.DisableSetup THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_DISABLE_SETUP;
				ELSIF Command.EnableSafeOp THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ENABLE_SAFEOP;
				ELSIF Command.DisableSafeOp THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_DISABLE_SAFEOP;
				ELSIF Command.SdStatus THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_SD_STATUS;
				ELSIF Command.SnStatus THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_SN_STATUS;
				ELSIF Command.Confirm THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_CONFIRM;
				ELSIF Command.ConfirmErrorFail THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_CONFIRMERRORFAIL;
				ELSIF Command.EnableDebug THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_ENABLE_DEBUG;
				ELSIF Command.DisableDebug THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_DISABLE_DEBUG;
				ELSIF Command.SingleSnStatus THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_SINGLESN_STATUS;
				ELSIF Command.BrowseFiles THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_BROWSE_FILES;
				ELSIF Command.FileInfo THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_FILE_INFO;
				ELSIF Command.SnOverview THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Done := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_SN_OVERVIEW;
				END_IF
			
				internal.TON_monitorStatus.IN := Setup.SdStatusMonitor;
				internal.TON_monitorStatus.PT := Setup.MonitorStatusTimeout;
				IF internal.TON_monitorStatus.Q THEN
					internal.TON_monitorStatus.IN := FALSE;
					Done := FALSE;
					internal.monitorRead := TRUE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_SD_STATUS;
				END_IF

			BRDKSAFETY_ERROR:
				Error := TRUE;
				Busy := FALSE;
				internal.substate := Status.Progress := 0;

				CASE Status.LastError OF
					BRDKSAFETY_ERR_STATUS_TIMEOUT: Status.Description := '[Err]: Timeout waiting for Safety+ status after transfer';
					BRDKSAFETY_ERR_NO_USERNAME: Status.Description := '[Err]: No username with command';
					BRDKSAFETY_ERR_SETUP_ENABLED: Status.Description := '[Err]: SafeRun not possible while SetupMode is active. Disable SetupMode first';
					ELSE
						Status.Description := '[Err]: ';
						brsitoa(Status.LastError, ADR(Status.Description) + brsstrlen(ADR(Status.Description)));
				END_CASE

				IF Command.ErrorReset THEN
					brsmemset(ADR(Command), 0, SIZEOF(Command));
					Error := Done := FALSE;
					Status.LastError := 0;
					internal.monitorRead := FALSE;
					internal.lastState := Status.State;
					Status.State := BRDKSAFETY_SD_STATUS;
				END_IF

		END_CASE

	ELSIF NOT Enable THEN
		// Disabled: reset commands, outputs and status every cycle
		Status.Description := 'Function block is disabled';
		brsmemset(ADR(Command), 0, SIZEOF(Command));
		Error := Busy := Done := FALSE;
		Status.LastError := Status.Progress := 0;
		brsmemset(ADR(Status.Info), 0, SIZEOF(Status.Info));
		brsmemset(ADR(Status.ActiveSdcInfo), 0, SIZEOF(Status.ActiveSdcInfo));
		internal.activeSdcIdentCRC := 0;
		internal.sdcSearchFailed := FALSE;
		internal.monitorRead := FALSE;
		Status.PlcSdcFileName := '';
		brsmemset(ADR(Status.PlcSdcInfo), 0, SIZEOF(Status.PlcSdcInfo));
		Status.SdcMismatch := FALSE;
		Status.SdcMismatchText := '';
		Status.PendingConfirmID := 0;
		Status.PendingConfirm := '';
		Status.ErrorFailSnID := 0;
		Status.ErrorFail := '';
		internal.SpServerDeactivate_0.Execute := FALSE;
		internal.SpServerGetSdStatus_0.Enable := FALSE;
		internal.SpServerDirectActivate_0.Execute := FALSE;
		internal.SpServerConfirm_0.Execute := FALSE;
		internal.SpServerConfirmErrorFail_0.Execute := FALSE;
		internal.SpServerEnableSetupMode_0.Execute := FALSE;
		internal.SpServerDisableSetupMode_0.Execute := FALSE;
		internal.SpServerEnableSafeOpState_0.Execute := FALSE;
		internal.SpServerDisableSafeOpState_0.Execute := FALSE;
		internal.SpServerGetSnStatus_0.Enable := FALSE;
		internal.SpServerEnableDebugMode_0.Execute := FALSE;
		internal.SpServerDisableDebugMode_0.Execute := FALSE;
		internal.SpServerGetSingleSnStatus_0.Enable := FALSE;
		internal.SpServerBrowseFiles_0.Execute := FALSE;
		internal.SpServerGetFileInfo_0.Execute := FALSE;
		internal.SpServerGetSnOverview_0.Execute := FALSE;
		internal.substate := 0;
		internal.TON_monitorStatus.IN := FALSE;
		internal.TON_readStatusTimeout.IN := FALSE;
		IF Active THEN
			// Exiting
			Active := FALSE;
			internal.lastState := Status.State;
		END_IF
		Status.State := BRDKSAFETY_DISABLED;

	END_IF

	// Set outputs
	// SpServerEnableSafeOpState fails with ERR_SETUP_ENABLED while SetupMode is on
	Status.SafeRunAllowed := Status.Info.SdStatus.SdState = spSRV_SD_OPERATIONAL AND NOT Status.Info.SdStatus.SetupMode;
	Status.ConfirmAllowed := Status.PendingConfirmID <> 0;
	Status.ConfirmErrorFailAllowed := Status.ErrorFailSnID <> 0;
	Status.TransferAllowed := Status.FileName <> '';

	// Function block calls
	internal.SpServerDeactivate_0();
	internal.SpServerGetSdStatus_0();
	internal.SpServerDirectActivate_0();
	internal.SpServerConfirm_0();
	internal.SpServerConfirmErrorFail_0();
	internal.SpServerEnableSetupMode_0();
	internal.SpServerDisableSetupMode_0();
	internal.SpServerEnableSafeOpState_0();
	internal.SpServerDisableSafeOpState_0();
	internal.SpServerGetSnStatus_0();
	internal.SpServerEnableDebugMode_0();
	internal.SpServerDisableDebugMode_0();
	internal.SpServerGetSingleSnStatus_0();
	internal.SpServerBrowseFiles_0();
	internal.SpServerGetFileInfo_0();
	internal.SpServerGetSnOverview_0();
	internal.TON_monitorStatus();
	internal.TON_readStatusTimeout();

END_FUNCTION_BLOCK
