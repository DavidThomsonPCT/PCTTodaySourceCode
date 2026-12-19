(*****************************************************************************
  this unit provides global messaging types and commands for the
  mailslots inter-application message processing
  6/28/05: Copyright Dennis Dean 1998..2005
******************************************************************************)
unit uAppMesg;
interface

uses classes; //, MailSlot;

const
  // Message Types  Msg[1]
     mtControl = 'C';        // control message
     mtDialog  = 'D';        // dialog message

  // Major Command bit  Msg[2]
     mjrcmdApplication = 'A';  // application command
     mjrcmdOS = 'O';           // operating system command (capital letter O'Oh')

  // Minor Command bit Msg[3]
  // control commands for APPLICATION commands
     cmdShutdownApp    = 'S';   // shutdown application
     cmdRefreshGrid    = 'R';   // refresh application grids
     cmdInstantMessage = 'I';   // Instant Message w/another application
     cmdFileTransfer   = 'F';   // Transfer a File
     cmdClipBoardTxfr  = 'P';   // Transfer clipboard contents
     cmdCloseDatabase  = 'C';   // Close opened databases
     cmdOpenDatabase   = 'O';   // Open closed databases
     cmdViewLog        = 'L';   // ViewLogFile
     cmdUnlockWkStn    = 'U';   // Unlock workstation
     cmdReboot         = 'B';   // Reboot Workstation

  // control commands for OperatingSystem commands
     cmdShellCommand     = 'S';   // run a shell command
     cmdApplication      = 'A';   // run an external application

implementation

end.
