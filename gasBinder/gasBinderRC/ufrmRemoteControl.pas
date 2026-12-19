unit ufrmRemoteControl;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, JvXPBar, JvExControls, JvComponent, JvXPCore,
  JvXPContainer, ComCtrls, JvGradient, StdCtrls, ImgList, DBCtrls, Buttons,
  ExtCtrls, JvDragDrop, Mask, JvExMask, JvToolEdit, Menus,
  JvMenus, JvComponentBase, JvSystemPopup;

type
  TfrmRemoteControl = class(TPCTSecureForm)
    JvXPContainer1: TJvXPContainer;
    barUtils: TJvXPBar;
    barApps: TJvXPBar;
    barMessaging: TJvXPBar;
    pcMain: TPageControl;
    pgHome: TTabSheet;
    pgDialogMessage: TTabSheet;
    pgApplications: TTabSheet;
    pgUtilities: TTabSheet;
    ImageList1: TImageList;
    Label1: TLabel;
    Label2: TLabel;
    pgControlMessage: TTabSheet;
    btnSendMessage: TBitBtn;
    memNote: TMemo;
    cbxUserLookup: TDBLookupComboBox;
    lblSendTo: TLabel;
    rgSendTo: TRadioGroup;
    lblMessageText: TLabel;
    lblAttachments: TLabel;
    lbFileAttachments: TListBox;
    JvDropTarget1: TJvDropTarget;
    rgSendCtrlMsg: TRadioGroup;
    cbxUserLookup1: TDBLookupComboBox;
    lblFileAttachments: TLabel;
    lbAttachments: TListBox;
    btnSendCmd: TBitBtn;
    rgMjrCmd: TRadioGroup;
    rgAppCmds: TRadioGroup;
    rgOSCmds: TRadioGroup;
    lblSendTo1: TLabel;
    pgPreferences: TTabSheet;
    lblSelectUser: TLabel;
    DBLookupComboBox2: TDBLookupComboBox;
    JvFilenameEdit1: TJvFilenameEdit;
    lblSelectLogFile: TLabel;
    Bevel1: TBevel;
    lblLogFiles: TLabel;
    lblStatus: TLabel;
    Label3: TLabel;
    memCtrlMesg: TMemo;
    popMenuFileAttach: TPopupMenu;
    AddFile1: TMenuItem;
    DeleteFile1: TMenuItem;
    lblFrom: TLabel;
    lblMachineName: TLabel;
    lblDragAndDrop: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure barMessagingDialogClick(Sender: TObject);
    procedure barMessagingControlClick(Sender: TObject);
    procedure JvDropTarget1DragAccept(Sender: TJvDropTarget;
      var Accept: Boolean);
    procedure rgSendToClick(Sender: TObject);
    procedure rgMjrCmdClick(Sender: TObject);
    procedure rgAppCmdsClick(Sender: TObject);
    procedure barAppsItemsLogFileClick(Sender: TObject);
    procedure btnSendCmdClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure barAppsItemsStatusClick(Sender: TObject);
    procedure MailslotDataReceive(Sender: TObject; Recipient: String;
                        Buffer: Pointer; Size: Word; Protocol: Byte);
    procedure memNoteEnter(Sender: TObject);
    procedure btnSendMessageClick(Sender: TObject);
    procedure memCtrlMesgEnter(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRemoteControl: TfrmRemoteControl;

implementation

uses udmGASBinder, ugasBinder, uAppLog, uAppMesg, 
     pctUserClass, ufrmFileViewer, ufrmProgress, ufrmAbout;

{$R *.dfm}


procedure TfrmRemoteControl.FormCreate(Sender: TObject);
begin
  Self.FormRev := '0.2';
  inherited;
  pcMain.ActivePage := pgHome;
end;


procedure TfrmRemoteControl.FormShow(Sender: TObject);
begin
  inherited;
//  lblMachineName.Caption := gasBinder.MailSlot.GetMyComputerName;
end;


procedure TfrmRemoteControl.barMessagingDialogClick(Sender: TObject);
begin
  inherited;
  pcMain.ActivePage := pgDialogMessage;
  pctSecureStatusBar.Panels[1].Text := 'Send a dialog message...';
end;


procedure TfrmRemoteControl.barMessagingControlClick(Sender: TObject);
begin
  inherited;
  pcMain.ActivePage := pgControlMessage;
  pctSecureStatusBar.Panels[1].Text := 'Send a control message...';
end;


procedure TfrmRemoteControl.barAppsItemsLogFileClick(Sender: TObject);
begin
  inherited;
  // display log file page
  pcMain.ActivePage := pgApplications;
  pctSecureStatusBar.Panels[1].Text := 'View log files...';
end;


procedure TfrmRemoteControl.barAppsItemsStatusClick(Sender: TObject);
begin
  inherited;
  // display status  page
  pcMain.ActivePage := pgApplications;
  pctSecureStatusBar.Panels[1].Text := 'View Application status...';
end;


procedure TfrmRemoteControl.JvDropTarget1DragAccept(Sender: TJvDropTarget;
  var Accept: Boolean);
begin
  inherited;
  Accept := True;
end;


procedure TfrmRemoteControl.rgSendToClick(Sender: TObject);
begin
  inherited;
//  if (Sender as TRadioGroup).Name = 'rgSendto' then begin
    with (Sender as TRadioGroup) do begin
      if ItemIndex <> 0 then begin
        if Name = 'rgSendTo' then begin
          lblSendTo.Visible := True;
          cbxUserLookup.Visible := True;
        end
        else if Name = 'rgSendCtrlMsg' then begin
          lblSendTo1.Visible := True;
          cbxUserLookup1.Visible := True;
        end;
      end
      else if Name = 'rgSendTo' then begin
        lblSendTo.Visible := False;
        cbxUserLookup.visible := False;
      end
      else if Name = 'rgSendCtrlMsg' then begin
        lblSendTo1.Visible := False;
        cbxUserLookup1.Visible := False;
      end;
    end; // with
//  end;  // if
end;



procedure TfrmRemoteControl.rgMjrCmdClick(Sender: TObject);
begin
  inherited;
  if rgMjrCmd.ItemIndex = 0 then begin
    rgOSCmds.Enabled := False;
    rgAppCmds.BringToFront;
    rgAppCmds.Enabled := True
  end
  else if rgMjrCmd.ItemIndex = 1 then begin
    rgOSCmds.Enabled := True;
    rgOSCmds.BringToFront;
    rgAppCmds.Enabled := False;
  end;
end;



procedure TfrmRemoteControl.rgAppCmdsClick(Sender: TObject);
begin
  inherited;
  btnSendCmd.Enabled := True;
end;



//------------------------------------------------------------------------------
// Send a control message
// Message Format is:
//    Buffer[1] = Message Type (Command / Dialog)
//    Buffer[2] = Command
//    Buffer[3-18] = Initiated UserID (15 chars)
//    Buffer[19 - end] = text message
//------------------------------------------------------------------------------
procedure TfrmRemoteControl.btnSendCmdClick(Sender: TObject);
var msg: PChar;
    st: String;
    i: Integer;
    strTo, sWorkStnID, sToUserName: string;
begin
  inherited;
  AppLog.Msg := 'Enter frmMain.btnSendCmdClick';

  // process a dialog command
  msg := nil;
//  st := '';
  st := mtControl; // message type  'C'

  // application cmds
  if rgMjrCmd.ItemIndex = 0 then begin  
    st := st + mjrcmdApplication;    // msg command  'A'
    with rgAppCmds do begin
      if ItemIndex = 0 then st := st + cmdShutdownApp         // 'S' shutdown
      else if ItemIndex = 1 then st := st + cmdRefreshGrid    // 'R' grid refresh
      else if ItemIndex = 2 then st := st + cmdInstantMessage // 'I' instant message
      else if ItemIndex = 3 then st := st + cmdFileTransfer   // 'F' File Transfer
      else if ItemIndex = 4 then st := st + cmdClipBoardTxfr  // 'P' clipboard content transfer
      else if ItemIndex = 5 then st := st + cmdCloseDatabase  // 'C'close databases
      else if ItemIndex = 6 then st := st + cmdOpenDatabase   // 'O' open databases
      else if ItemIndex = 7 then st := st + cmdViewLog        // 'L' View users log file
      else if ItemIndex = 8 then st := st + cmdUnlockWkStn    // 'U' Unlock workstation
      else if ItemIndex = 9 then st := st + cmdReboot         // 'B' Reboot Workstation
    end
  end
  
  // o/s cmds
  else if rgMjrCmd.ItemIndex = 1 then begin 
    st := st + mjrcmdOS;
    if rgOSCmds.ItemIndex = 0 then
      with rgOSCmds do begin
        if ItemIndex = 0 then st := st + cmdShellCommand
        else if ItemIndex = 1 then st := st + cmdApplication;
      end;
      ;
  end;

  // define message
  try
//    gasBinder.Mailslot.Active := True;
//    GetMem(Msg, Length(st) + 1);
//    StrPCopy(Msg, st);

{ TODO -oDennis -cEnhancement : Extend send message to multi select from user list so we can send to more than one }

    // determine who to send this message to
    if rgSendCtrlMsg.ItemIndex = 0 then
      strTo := '*'   // send everyone
    else begin
      sToUserName := cbxUserLookup1.Text;      // remote user

      // lookup user and get workstationID to send to
      with dmGasBinder.qrySearch do begin
        sql.Clear;
        sql.Add('Select * from Users where UserID = ''' + sToUserName + '''');
        Open;
        if RecordCount > 0 then begin
          if FieldByName('UserOnLine').AsBoolean = True then begin
            sWorkStnID   := dmGasBinder.tblUsers.FieldByName('WorkstationID').AsString;
            sToUserName  := dmGasBinder.tblUsers.FieldByName('FirstName').AsString + ' ' + dmGasBinder.tblUsers.FieldByName('LastName').AsString;
          end
          else begin
            sWorkStnID := 'Sorry, ' + dmGasBinder.tblUsers.FieldByName('UserID').AsString + ' is not currently online.';
            MessageBox(0, pChar(strTo), 'gasBinder Information', MB_ICONINFORMATION or MB_OK);
            Close;
            Exit;
          end;
        end
        else begin
          MessageDlg('SendCmdMsg: User Lookup: User Not found !', mtError, [mbOK], 0);
        end;
        sql.Clear;
        Close;
      end; // with qrysearch do
    end; // else begin

    if Copy(sWorkStnID,1,5) <> 'Sorry' then begin
      st := st + gasBinder.UserID;   //from
      AppLog.Msg := '  Control Str, From: ' + st;

      // add the user's text note
      st := st + '*';     // delimiter
      for i := 0 to memCtrlMesg.Lines.Count - 1 do
          st := st + memCtrlMesg.Lines[i] + ' ';
   
      GetMem(Msg, Length(st) + 1);
      StrPCopy(Msg, st);   
//      gasBinder.MailSlot.WriteMailslot(sWorkStnID, 'Server', Msg, Length(St)+1, 0); // all the user applications are servers
      AppLog.Msg := '  Command Message Sent';
      MessageBox(0, 'Your command message has been sent !', 'gasBinder Security Notice', MB_ICONINFORMATION or MB_OK);
    end;

  except
    AppLog.Msg := '  Error sending command message';
    Application.MessageBox('Can''t send message.','gasBinder: mSlot Send Error', mb_Ok or mb_IconStop);

  end;

  FreeMem(Msg, Length(St) + 1);
end;


procedure TfrmRemoteControl.btnSendMessageClick(Sender: TObject);
var msg: PChar;
    st: String;
    i: Integer;
    strTo, sWorkStnID, sToUserName: string;
begin
  inherited;
  
  try
//    gasBinder.Mailslot.Active := True;

{ TODO -oDennis -cEnhancement : Extend send message to multi select from user list so we can send to more than one }

    // determine who to send this message to
    if rgSendTo.ItemIndex = 0 then  // send everyone
      strTo := '*'   
//    else if rgSendTo.ItemIndex = 1 then  // send to filelist of users
//      strTo := '*'    
    else begin
      sToUserName := cbxUserLookup.Text;   // single remote user

      // lookup user and get workstationID to send to
      with dmGasBinder.qrySearch do begin
        sql.Clear;
        sql.Add('Select * from Users where UserID = ''' + sToUserName + '''');
        Open;
        if RecordCount > 0 then begin
          if FieldByName('UserOnLine').AsBoolean = True then begin
            sWorkStnID   := dmGasBinder.tblUsers.FieldByName('WorkstationID').AsString;
            sToUserName  := dmGasBinder.tblUsers.FieldByName('FirstName').AsString + ' ' + dmGasBinder.tblUsers.FieldByName('LastName').AsString;
          end
          else begin
            sWorkStnID := 'Sorry, ' + dmGasBinder.tblUsers.FieldByName('UserID').AsString + ' is not currently online.';
            MessageBox(0, pChar(strTo), 'gasBinder Information', MB_ICONINFORMATION or MB_OK);
            Close;
            Exit;
          end;
        end
        else begin
          MessageDlg('SendCmdMsg: User Lookup: User Not found !', mtError, [mbOK], 0);
        end;
        sql.Clear;
        Close;
      end; // with qrysearch do
    end; // else begin

    st := mtDialog;
    if Copy(sWorkStnID,1,5) <> 'Sorry' then begin
      st := st + gasBinder.UserID;   //from
      AppLog.Msg := '  Control Str, From: ' + st;

      // add the user's text note
      st := st + '*';     // delimiter
      for i := 0 to memNote.Lines.Count - 1 do
          st := st + memNote.Lines[i] + ' ';
   
      GetMem(Msg, Length(st) + 1);
      StrPCopy(Msg, st);   
//      gasBinder.MailSlot.WriteMailslot(sWorkStnID, 'Server', Msg, Length(St)+1, 0); // all the user applications are servers
      AppLog.Msg := '  Dialog Message Sent';
      MessageBox(0, 'Your Dialog message has been sent !', 'gasBinder Security Notice', MB_ICONINFORMATION or MB_OK);
    end;

  except
    AppLog.Msg := '  Error sending command message';
    Application.MessageBox('Can''t send message.','gasBinder: mSlot Send Error', mb_Ok or mb_IconStop);

  end;

  FreeMem(Msg, Length(St) + 1);
  AppLog.Msg := 'cmdInstantMessage received'; // Send Message (Instant)

end;

//*****************************************************************************
// MailSlot: respond to an incoming event for Remote Control Purposes
//           This routine is almost identical to the MailslotDataExist routine
//           in gasBinder.  However, we do not want the Remote Control program
//           responding to ALL events it sends out.  So, we mask out those events
//           in this custom routine.  Note that the procedure is assigned in the
//           FormCreate procedure AFTER the inherit statement so that gasBinder
//           responds to THIS routine instead of the gasBinder one.
//
// PARAMETERS: Sender: Server of course (At this time);
//             Recipient: is this us?
//             Buffer: Data
//             Size: Buffer size
//             Protocol: protocol used.
// BY: Dennis Dean 1/12/06
// NOTES:  Receives inbound messages from gasBinder and
//         dispatches the proper function/procedure.
// Message Format is:
//    Buffer[1] = Message Type (Command / Dialog)
//    Buffer[2] = Command
//    Buffer[3-18] = Initiated UserID (15 chars)
//
//------------------------------------------------------------------------------
procedure TfrmRemoteControl.MailslotDataReceive(Sender: TObject;
  Recipient: String; Buffer: Pointer; Size: Word; Protocol: Byte);
var sMsg: String;
    cMjrCmd: Char;
    cMnrCmd: Char;
//    iParamCount: Integer;
//    sParamStr: String;
    sNote: String;
    sRemUserID, sMachineID: String;
begin
  // gets called twice for some reason... mask out the second time.
  if bSlotMsgReceived = True then begin
    bSlotMsgReceived := False;
    exit;
  end
  else
    bSlotMsgReceived := True;

  Application.ProcessMessages;

//  sMsg := StrPas(Buffer);
  AppLog.Msg := 'Mailslot msg received: ' + sMsg;

  // create the users status form.
  with frmProgress do begin
   frmProgress := TfrmProgress.Create(Application);
   Caption := 'gasBinder Maintenance Notice';
   lblStatement.AutoSize := True;
   lblStatement.WordWrap := True;
   btnCancel.Visible     := False;
  end;

  // if it's a control message
  if sMsg[1] = mtControl then begin
    // its an incoming command
    cMjrCmd := sMsg[2];
    cMnrCmd := sMsg[3];
//    iParamCount := StrToInt(Copy(sMsg,4,4));
    sMachineID := Copy(sMsg, 4, Pos('*',sMsg)-4);
    case cMjrCmd of
       mjrcmdApplication:
         begin
            case cMnrCmd of
              cmdShutdownApp:
                   begin  // Application Shutdown
                     MessageBox(0, 'Your broadcast message has been received by'+#13+#10+'                   your own machine.', 'gasBinder Remote Control', MB_ICONINFORMATION or MB_OK);
//                     // setup the automatic close timer for 5 seconds
                     AppLog.Msg := 'cmdShutDownApp received';
//                     gasBinder.CloseDatabases;
//                     sNote := '        ADMINISTRATIVE SHUTDOWN'+#13+#10+''+#13+#10+'       '+gasBinder.AppID+' is being shutdown.'+#13+#10+'You may restart the application after it terminates.'+#13+#10;
//                     sNote := sNote +#13#10 + 'Admin Note From: ' + sMachineID +#13#10 + #13#10 + Copy(sMsg, Pos('*',sMsg)+1, Length(sMsg));
//
//                     with frmProgress do begin
//                       lblStatement.Caption  := sNote;
//                       sdTimer.Enabled := True;
//                       ShowModal;
//                     end;
//                     gasBinder.SecurityShutdown;
                   end;
              cmdRefreshGrid:
                   begin // grid refresh
                     AppLog.Msg := 'cmdRefreshGrid received';
                     MessageBox(0, 'Your grid refresh message has been received by'+#13+#10+'                   your own machine.', 'gasBinder Remote Control', MB_ICONINFORMATION or MB_OK);
//                     sNote := 'From: ' + sMachineID+#13#10;
//                     sNote := sNote + 'A remote request has been recieved to refresh your grid.'+#13+#10+'       Would you like to proceed with the refresh?';
//                     if MessageBox(0, pChar(sNote), 'gasBinder Security Notice', MB_ICONINFORMATION or MB_YESNO or MB_SYSTEMMODAL) = mrYes then begin
//                       MessageDlg('Refreshing grid...', mtWarning, [mbOK], 0);
//                     end;
                   end;
              cmdInstantMessage:
                   begin
                     sRemUserID := Copy(sMsg, 4, Pos('*',sMsg)-4);
                     // its a text message so display
                     sMsg := 'Message From:' + sRemUserID + #13+#10 + Copy(sMsg, Pos('*', sMsg) + 1, Length(sMsg));
                     MessageBox(0, PChar(sMsg), PChar(sRemUserID), MB_ICONINFORMATION or MB_OK or MB_SYSTEMMODAL);
                     AppLog.Msg := 'cmdInstantMessage received'; // Send Message (Instant)
                   end;
              cmdFileTransfer:
                   begin
                     AppLog.Msg := 'cmdFileTransfer received'; // File transfer
                   end;
              cmdClipBoardTxfr:
                   begin
                     AppLog.Msg := 'cmdClipBoardTxfr Received'; // Clipboard contents transfer
                   end;
              cmdCloseDatabase: // close databases
                   begin
                     AppLog.Msg := 'cmdCloseDatabase received';
                     MessageBox(0, 'Your close database message has been received by'+#13+#10+'                   your own machine.', 'gasBinder Remote Control', MB_ICONINFORMATION or MB_OK);
//                     gasBinder.CloseDatabases;
//                     with frmProgress do begin
//                       frmProgress := TfrmProgress.Create(Application);
//                       frmProgress.Caption := 'gasBinder Maintenance Notice';
//                       frmProgress.lblStatement.AutoSize := True;
//                       frmProgress.lblStatement.WordWrap := True;
//                       frmProgress.btnCancel.Visible     := False;
//                       frmProgress.lblStatement.Caption  := '                ONE MOMENT PLEASE'+#13+#10+'Please wait while online maintenance is performed on the backend database.  Your connection will return momentarily and you may resume your work.';
//                       show;
//                     end;
                   end;
              cmdOpenDatabase:  // open databases
                   begin
                     AppLog.Msg := 'cmdOpenDatabase received';
                     MessageBox(0, 'Your open database message has been received by'+#13+#10+'                   your own machine.', 'gasBinder Remote Control', MB_ICONINFORMATION or MB_OK);
//                     gasBinder.OpenDatabases;
//                     if frmProgress <> nil then begin
//                       frmProgress.lblStatement.Caption  := 'Maintenance Complete!!! Thanks for your patience';
//                       frmProgress.btnCancel.Caption     := '&Close';
//                       frmProgress.btnCancel.Visible     := True;
//                       frmProgress.Invalidate;
//                     end;
                   end;
               cmdViewLog:
                   begin
                     AppLog.Msg := 'cmdViewLog received';
                   end;
               cmdUnlockWkStn:
                   begin
                     AppLog.Msg := 'cmdUnlockWorkstation received';
                   end;
               cmdReboot:
                   begin
                     AppLog.Msg := 'cmdReboot received';
                   end;
            end;
         end;
       mjrcmdOS:
         begin
           case cMnrCmd of
             'S':
                   AppLog.Msg := 'cmdShellCommand received'; // run shell program
             'A':
                   AppLog.Msg := 'cmdApplication received'; // run external application
           end;
         end;

    else
       // unknown major command
    end; // case cMjrCmd of
  end
  else if sMsg[1] = mtDialog then begin
    sRemUserID := Copy(sMsg, 4, Pos('*',sMsg)-4);
    // its a text message so display
    sMsg := 'Message From:' + sRemUserID + #13+#10 + Copy(sMsg, Pos('*', sMsg) + 1, Length(sMsg));

    MessageBox(0, PChar(sMsg), PChar(sRemUserID), MB_ICONINFORMATION or MB_OK or MB_SYSTEMMODAL);
  end;

end;



procedure TfrmRemoteControl.memNoteEnter(Sender: TObject);
begin
  inherited;
  btnSendMessage.Enabled := True;
end;

procedure TfrmRemoteControl.memCtrlMesgEnter(Sender: TObject);
begin
  inherited;
  btnSendMessage.Enabled := True;
end;

procedure TfrmRemoteControl.mitmAboutClick(Sender: TObject);
begin
  inherited;
  frmAbout := TfrmAbout.Create(Self);
//  frmAbout.lblApplicationName.Caption := 'gasBinder Remote Control';
  frmAbout.memAppDescription.Lines.Add('gasBinder Remote Control Program. Allows');
  frmAbout.memAppDescription.Lines.Add('IT Admins remote control of gasbinder applications,');
  frmAbout.memAppDescription.Lines.Add('user interactions, file transfers and messaging');
  frmAbout.memAppDescription.Lines.Add('capabilities.');
  frmAbout.ShowModal;
  FreeAndNil(frmAbout);
end;

end.
