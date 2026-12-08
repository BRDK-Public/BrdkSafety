Full documentation is published at [https://brdk-public.github.io/BrdkSafety](https://brdk-public.github.io/BrdkSafety)

Repository and releases are located at [https://github.com/BRDK-Public/BrdkSafety](https://github.com/BRDK-Public/BrdkSafety)

BrdkSafety is an IEC 61131-3 library that wraps B&R's `SpServer` library for Safety+ SafeDomain handling.

## Overview

The library provides the `BrdkSafety` function block, which handles:

- **SDC transfer** - browses SDC files on `Setup.FileDeviceName`, reads file information and transfers/activates an SDC (`Command.BrowseFiles`, `Command.FileInfo`, `Command.DirectActivate`, `Command.Deactivate`).
- **Status** - reads SafeDomain and SafeNode status (`Command.SdStatus`, `Command.SnStatus`, `Command.SingleSnStatus`, `Command.SnOverview`), optionally continuously with `Setup.SdStatusMonitor`.
- **SDC mismatch** - detects when the SDC files on the PLC do not match the active SDC (`Status.SdcMismatch`, `Status.SdcMismatchText`).
- **Confirmations** - confirms pending exchange actions and SN:ErrorFail (`Command.Confirm`, `Command.ConfirmErrorFail`), with `Status.ConfirmAllowed` / `Status.ConfirmErrorFailAllowed` for the HMI.
- **Modes** - enables/disables setup mode, safe operational state and debug mode.
- **Error handling** - reports errors in `Error`, `Status.LastError` and `Status.Description`; recover with `Command.ErrorReset`.

## Usage

1. Create an instance of `BrdkSafety`.
2. Connect `SpDomain` to the SafeDomain variable.
3. Set `Setup.Username` (required by Safety+ for logged actions) and adjust the other `Setup` parameters if needed.
4. Set `Enable` to `TRUE` and call the function block cyclically. `Active` is set once initialized and `Status.State` goes to `BRDKSAFETY_IDLE`.
5. Set a command bit in `Command`. The function block clears all commands when a command is accepted, sets `Busy` while executing and `Done` when finished.

```iec-st
BrdkSafety_0.Enable := TRUE;
BrdkSafety_0.SpDomain := SpDomain;
BrdkSafety_0.Setup.Username := 'SafetyUser';
BrdkSafety_0.Command.SdStatus := readStatus;
BrdkSafety_0();
```

## Dependencies

- `SpServer`
- `standard`, `runtime`, `astime`, `AsIecCon`, `AsBrStr`, `AsIODiag`
