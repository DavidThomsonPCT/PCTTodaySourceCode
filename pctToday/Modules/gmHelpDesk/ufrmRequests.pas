unit ufrmRequests;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, Data.DB, cxDBData,
  cxTextEdit, cxHyperLinkEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Vcl.ExtCtrls, Vcl.Menus, cxContainer, cxMaskEdit, cxDropDownEdit,
  cxCalendar, cxDBEdit, cxMemo, Vcl.StdCtrls, Datasnap.DBClient,
  Datasnap.Provider, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, cxPC, Vcl.AppEvnts,
  System.ImageList, Vcl.ImgList, JvDialogs, Vcl.Buttons, System.IOUtils,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxBlobEdit, System.UITypes,
  dxUIAClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef,
  FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmRequests = class(TForm)
    dsRequested: TDataSource;
    pmAssign: TPopupMenu;
    Assign1: TMenuItem;
    dsAssigned: TDataSource;
    dsAssignedTo: TDataSource;
    alAssign: TActionList;
    acSaveAssign: TAction;
    acCancelAssign: TAction;
    cxPageControl1: TcxPageControl;
    tsRequests: TcxTabSheet;
    tsAssignTo: TcxTabSheet;
    pnlAssigned: TPanel;
    Request: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtTicketNumber: TcxDBTextEdit;
    edtRequestedBy: TcxDBTextEdit;
    edtRequestedDate: TcxDBTextEdit;
    mComments: TcxDBMemo;
    GroupBox2: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    edtAssignedBy: TcxDBTextEdit;
    edtAssignedDate: TcxDBDateEdit;
    edtAssignedTo: TcxDBLookupComboBox;
    pnlRequested: TPanel;
    grdRequests: TcxGrid;
    tvRequests: TcxGridDBTableView;
    tvRequestsTicketNumber: TcxGridDBColumn;
    tvRequestsRequestedBy: TcxGridDBColumn;
    tvRequestsRequestedDate: TcxGridDBColumn;
    tvRequestsRequestComment: TcxGridDBColumn;
    tvRequestsLevel: TcxGridDBColumn;
    tvRequestsLinkToFiles: TcxGridDBColumn;
    lvRequests: TcxGridLevel;
    pnlToolBarAssign: TPanel;
    tbAssign: TToolBar;
    btnSaveAssign: TToolButton;
    btnCancelAssign: TToolButton;
    ToolButton1: TToolButton;
    ApplicationEvents1: TApplicationEvents;
    TrayIcon1: TTrayIcon;
    imgList: TImageList;
    tsRequest: TcxTabSheet;
    dsRequest: TDataSource;
    pnlToolBarRequest: TPanel;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    edtRequestID: TcxDBTextEdit;
    edtLoggedInBy: TcxDBTextEdit;
    edtRequestDate: TcxDBTextEdit;
    mDescription: TcxDBMemo;
    Label12: TLabel;
    edtRequestBy: TcxDBLookupComboBox;
    dsRequestBy: TDataSource;
    Label13: TLabel;
    btnRFAadd: TBitBtn;
    btnRFAremove: TBitBtn;
    lbFileList: TListBox;
    JvOpenDialog1: TJvOpenDialog;
    CreateRequest1: TMenuItem;
    tRefresh: TTimer;
    StatusBar1: TStatusBar;
    dsRating: TDataSource;
    ToolButton6: TToolButton;
    Label14: TLabel;
    edtRating: TcxDBLookupComboBox;
    alRequest: TActionList;
    acSaveRequest: TAction;
    acCancelRequest: TAction;
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    N1: TMenuItem;
    N2: TMenuItem;
    Helpdesk1: TMenuItem;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tsToday: TcxTabSheet;
    tvToday: TcxGridDBTableView;
    lvToday: TcxGridLevel;
    grdToday: TcxGrid;
    dsToday: TDataSource;
    tvTodayID: TcxGridDBColumn;
    tvTodayRequestedBy: TcxGridDBColumn;
    tvTodayRequestedDate: TcxGridDBColumn;
    tvTodayDescription: TcxGridDBColumn;
    tvTodayRating: TcxGridDBColumn;
    tvTodayAssignedTo: TcxGridDBColumn;
    tvTodayAssignedBy: TcxGridDBColumn;
    tvTodayClosedBy: TcxGridDBColumn;
    N3: TMenuItem;
    Today1: TMenuItem;
    N4: TMenuItem;
    Requests1: TMenuItem;
    N5: TMenuItem;
    Checklists1: TMenuItem;
    tvRequestsPreAssigned: TcxGridDBColumn;
    tvRequestsIssueType: TcxGridDBColumn;
    conITAssets: TFDConnection;
    qryRequested: TFDQuery;
    datAssigned: TFDQuery;
    qryAssignedTo: TFDQuery;
    qryToBeAcknowledged: TFDQuery;
    qryRequestBy: TFDQuery;
    datRequest: TFDQuery;
    qryTodays: TFDQuery;
    qryRating: TFDQuery;
    procedure tvRequestsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure Assign1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure alAssignUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveAssignExecute(Sender: TObject);
    procedure acCancelAssignExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ApplicationEvents1Minimize(Sender: TObject);
    procedure TrayIcon1Click(Sender: TObject);
    procedure btnRFAaddClick(Sender: TObject);
    procedure btnRFAremoveClick(Sender: TObject);
    procedure CreateRequest1Click(Sender: TObject);
    procedure tRefreshTimer(Sender: TObject);
    procedure datRequestNewRecord(DataSet: TDataSet);
    procedure alRequestUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveRequestExecute(Sender: TObject);
    procedure acCancelRequestExecute(Sender: TObject);
    procedure Helpdesk1Click(Sender: TObject);
    procedure Today1Click(Sender: TObject);
    procedure cxPageControl1Change(Sender: TObject);
    procedure Requests1Click(Sender: TObject);
    procedure Checklists1Click(Sender: TObject);
    procedure tvRequestsDblClick(Sender: TObject);
    procedure tvRequestsRequestCommentPropertiesInitPopup(Sender: TObject);
    procedure tvRequestsRequestCommentPropertiesCloseUp(Sender: TObject);
  private
    FUserID: String;
    iRecordCount: Integer;
    procedure CopyToFolder(aFolder: String; Files: TListBox);
    procedure OpenDataSets;
    procedure RefreshData;
    procedure SetUserID(const Value: String);
    procedure ShowSuccessBalloon(const Mess: string);
    function ToBeAcknowledged(): boolean;
    procedure UpdateLinkToFiles(const aID: integer);
    function GetUserName(const aUserID: String): string;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmRequests: TfrmRequests;

implementation

{$R *.dfm}

uses ufrmHelpDesk, ufrmITCheckList, ufrmHelpDeskDEF;

procedure TfrmRequests.acCancelAssignExecute(Sender: TObject);
begin
  datAssigned.Cancel;
  datAssigned.Close;
  cxPageControl1.ActivePage := tsRequests;

  tRefresh.Enabled := true;
  if tRefresh.Enabled then
    StatusBar1.SimpleText := 'Timer Enabled'
  else
    StatusBar1.SimpleText := 'Timer Disabled';
end;

procedure TfrmRequests.acCancelRequestExecute(Sender: TObject);
begin
  datRequest.Cancel;
  datRequest.Close;
  cxPageControl1.ActivePage := tsRequests;

  tRefresh.Enabled := true;
  if tRefresh.Enabled then
    StatusBar1.SimpleText := 'Timer Enabled'
  else
    StatusBar1.SimpleText := 'Timer Disabled';
end;

procedure TfrmRequests.acSaveAssignExecute(Sender: TObject);
begin
  if datAssigned.State in [dsEdit, dsInsert] then datAssigned.Post;
  datAssigned.Close;

  tRefresh.Enabled := true;

  qryRequested.Close;
  qryRequested.Open;
  cxPageControl1.ActivePage := tsRequests;
end;

procedure TfrmRequests.acSaveRequestExecute(Sender: TObject);
begin
  if datRequest.State in [dsEdit, dsInsert] then datRequest.Post;
  datRequest.Close;

  tRefresh.Enabled := true;

  qryRequested.Close;
  qryRequested.ParamByName('UserID').AsString := FUserID;
  qryRequested.Open;

  cxPageControl1.ActivePage := tsRequests;
end;

procedure TfrmRequests.alAssignUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  if datAssigned.Active then
  begin
    acCancelAssign.Enabled :=
      (datAssigned.State in [dsEdit, dsInsert]);

    acSaveAssign.Enabled :=
      (datAssigned.State in [dsEdit, dsInsert]);
  end;

  acSaveAssign.Enabled := not(datRequest.Active);
  acCancelAssign.Enabled := not(datRequest.Active);

  tRefresh.Enabled := not(acSaveAssign.Enabled or acCancelAssign.Enabled);
end;

procedure TfrmRequests.alRequestUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  if datRequest.Active then
  begin
    acCancelRequest.Enabled :=
      (datRequest.State in [dsEdit, dsInsert]);

    acSaveRequest.Enabled :=
      (datRequest.State in [dsEdit, dsInsert]);
  end
  else
  begin
    acSaveRequest.Enabled := False;
    acCancelRequest.Enabled := False;
  end;

  tRefresh.Enabled := not(acSaveRequest.Enabled or acCancelRequest.Enabled);
end;

procedure TfrmRequests.ApplicationEvents1Minimize(Sender: TObject);
begin
  ShowWindow(Application.Handle, SW_HIDE);
  TrayIcon1.Visible := True;
//  TrayIcon1.BalloonTitle := 'HelpDesk Monitor';
//  TrayIcon1.BalloonHint := 'Monitoring Helpdesk Tickets';
//  TrayIcon1.BalloonFlags := bfInfo;
//  TrayIcon1.ShowBalloonHint;
//  TrayIcon1.IconIndex := 17;
end;

procedure TfrmRequests.Assign1Click(Sender: TObject);
var
  iRecordID : Integer;
  sID : String;
begin
  cxPageControl1.ActivePage := tsAssignTo;
  iRecordID := tvRequests.Controller.SelectedRecords[0].RecordIndex;
  sID := tvRequests.DataController.GetValue(iRecordID, tvRequestsTicketNumber.Index);
  try
    datAssigned.Close;
    datAssigned.ParamByName('ID').Asinteger := StrToIntDef(sID,-1);
    datAssigned.Open;
    datAssigned.Edit;
    datAssigned.FieldByName('AssignedBy').AsString := GetUserName(FUserID);
    datAssigned.FieldByName('AssignedDate').AsDateTime := Now;
    edtAssignedTo.SetFocus;
  finally
  end;
end;

procedure TfrmRequests.btnRFAaddClick(Sender: TObject);
var
  i : Integer;
begin
  if JvOpenDialog1.Execute then
  begin
    for I := 0 to JvOpenDialog1.Files.Count - 1 do
    begin
      if TComponent(Sender).Name = 'btnRFAadd' then
        lbFileList.AddItem(JvOpenDialog1.Files[i], nil)
    end;
    JvOpenDialog1.Files.Clear;
  end;
end;

procedure TfrmRequests.btnRFAremoveClick(Sender: TObject);
begin
  if TComponent(Sender).Name = 'btnRFAremove' then
    lbFileList.DeleteSelected
end;

procedure TfrmRequests.Checklists1Click(Sender: TObject);
var
  frmITCheckList: TfrmITCheckList;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmITCheckList := TfrmITCheckList.Create(self);
  try
    frmITCheckList.ShowModal;
  finally
    frmITCheckList.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmRequests.CopyToFolder(aFolder: String; Files: TListBox);
var
  I: Integer;
begin
  Application.ProcessMessages;
  for I := 0 to Files.Count - 1 do
  begin
     TFile.Copy(Files.Items[i],aFolder+'\'+ExtractFileName(Files.Items[i]));
  end;
end;

procedure TfrmRequests.CreateRequest1Click(Sender: TObject);
begin
  cxPageControl1.ActivePage := tsRequest;
  datRequest.Open;
  datRequest.Insert;
  edtRequestBy.SetFocus;
end;

procedure TfrmRequests.cxPageControl1Change(Sender: TObject);
begin
  if cxPageControl1.ActivePage = tsRequests then
  begin
    Assign1.Enabled := True;
    CreateRequest1.Enabled := True;
    Helpdesk1.Enabled := True;
    Today1.Enabled := True;
    Requests1.Enabled := False;
  end;
  if cxPageControl1.ActivePage = tsToday then
  begin
    Assign1.Enabled := False;
    CreateRequest1.Enabled := True;
    Helpdesk1.Enabled := True;
    Today1.Enabled := False;
    Requests1.Enabled := True;
  end;
end;

procedure TfrmRequests.datRequestNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('RequestedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('Stage').AsString := '1 - Requests';
end;

procedure TfrmRequests.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datAssigned.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datAssigned.Post
    else
      datAssigned.Cancel;
  end;

  if datRequest.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datRequest.Post
    else
      datRequest.Cancel;
  end;
end;

procedure TfrmRequests.FormShow(Sender: TObject);
var
  sToday: string;
begin
  sToday := DateToStr(Date);
  cxPageControl1.ActivePageIndex := 0;
  cxPageControl1.HideTabs := True;

  OpenDataSets;

  qryRating.Close;
  qryRating.Open;

  tvToday.DataController.Filter.BeginUpdate;
  try
    tvToday.DataController.Filter.Root.Clear;
    tvToday.DataController.Filter.Root.AddItem
      (tvTodayRequestedDate, foEqual, sToday, sToday);
  finally
    tvToday.DataController.Filter.Active := True;
    tvToday.DataController.Filter.EndUpdate;
  end;

//  tvRequests.DataController.Filter.BeginUpdate;
//  try
//    tvRequests.DataController.Filter.Root.Clear;
//    tvRequests.DataController.Filter.Root.AddItem
//          (tvRequestsPreAssigned, foEqual,FUserID,FUserID);
//  finally
//    tvRequests.DataController.Filter.Active := True;
//    tvRequests.DataController.Filter.EndUpdate;
//  end;
end;

function TfrmRequests.GetUserName(const aUserID: String): string;
var
  dat: TFDQuery;
begin
  Result := '';
  dat := TFDQuery.Create(nil);
  try
    dat.Connection := conITAssets;
    dat.SQL.Add(
      'SELECT '+
      '  UserID '+
      '  ,UserName '+
      'FROM gasBinder.dbo.Users '+
      'WHERE UserID = '+ QuotedStr(aUserID));
    dat.Open;
    if dat.RecordCount = 1 then
    begin
      Result  := dat.FieldByName('UserName').AsString;
    end;
    dat.Close;
  finally
    dat.Free;
  end;
end;

procedure TfrmRequests.Helpdesk1Click(Sender: TObject);
var
  frmHelpDesk: TfrmHelpDesk;
begin
  frmHelpDesk := TfrmHelpDesk.Create(Self);
  try
    frmHelpDesk.ShowModal;
  finally
    frmHelpDesk.Release;
  end;
  OpenDataSets;
end;

procedure TfrmRequests.Today1Click(Sender: TObject);
begin
  if cxPageControl1.ActivePage = tsRequests then
  begin
    cxPageControl1.ActivePage := tsToday;
    Today1.Caption := 'Requests';
  end
  else
  begin
    cxPageControl1.ActivePage := tsRequests;
    Today1.Caption := 'Today';
  end;
end;

procedure TfrmRequests.OpenDataSets;
begin
  Screen.Cursor := crSQLWait;
  try
    qryAssignedTo.Close;
    qryAssignedTo.Open;

    qryRequestBy.Close;
    qryRequestBy.Open;

    qryRequested.Close;
    qryRequested.Open;

    qryTodays.Close;
    qryTodays.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmRequests.RefreshData;
begin
  Screen.Cursor := crHourGlass;
  qryRequested.Close;
  qryRequested.Open;

  try
    if (tvRequests.DataController.RecordCount > iRecordCount) and (iRecordCount <> 0) then
    begin
      FlashWindow(frmRequests.Handle, True);
      ShowSuccessBalloon('New Helpdesk Request');
    end;
    iRecordCount := (tvRequests.DataController.RecordCount);

    if ToBeAcknowledged then
    begin
      FlashWindow(frmRequests.Handle, True);
      ShowSuccessBalloon('Please Acknowledge Assigned');
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmRequests.Requests1Click(Sender: TObject);
begin
  cxPageControl1.ActivePage := tsRequests;
end;

procedure TfrmRequests.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmRequests.ShowSuccessBalloon(const Mess: string);
begin
  if TrayIcon1.Visible then
  begin
    if Mess = 'New Helpdesk Request' then
      TrayIcon1.IconIndex := 18
    else
      TrayIcon1.IconIndex := 17;

    TrayIcon1.BalloonFlags := bfInfo;
    TrayIcon1.BalloonTitle := Mess;
    TrayIcon1.BalloonHint := 'Click Icon to Open';
    TrayIcon1.ShowBalloonHint;
  end;
  TrayIcon1.Refresh;
end;

procedure TfrmRequests.tRefreshTimer(Sender: TObject);
begin
  RefreshData;
  StatusBar1.SimpleText := 'Last Grid Refresh at ' + FormatDateTime('H:MM AM/PM', Time) + ' ';
end;

function TfrmRequests.ToBeAcknowledged: boolean;
begin
  Result := False;
  qryToBeAcknowledged.Close;
  qryToBeAcknowledged.ParamByName('UserID').AsString := FUserID;
  qryToBeAcknowledged.Open;
  if (qryToBeAcknowledged.RecordCount = 1) and
    (qryToBeAcknowledged.FieldByName('ToBeAcknowledged').AsInteger > 0) then
  begin
    Result := True;
  end;
  qryToBeAcknowledged.Close;
end;

procedure TfrmRequests.TrayIcon1Click(Sender: TObject);
begin
  TrayIcon1.Visible := False;
  WindowState := wsNormal;
  SetWindowPos(Handle, HWND_TOPMOST,0,0,0,0,SWP_NOSIZE or SWP_NOMOVE);
  SetWindowPos(Handle, HWND_NOTOPMOST,0,0,0,0,SWP_NOSIZE or SWP_NOMOVE);
  ShowWindow(Application.Handle, SW_SHOWNORMAL);
end;

procedure TfrmRequests.tvRequestsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmHelpDeskDEF : TfrmHelpDeskDEF;
begin
  inherited;
  if tvRequests.Controller.SelectedRecordCount < 1 then exit;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvRequests.Controller.SelectedRecords[0].RecordIndex;
      sID := VarToStr(tvRequests.DataController.GetValue(iRecordID, tvRequestsTicketNumber.Index));
      frmHelpDeskDEF := TfrmHelpDeskDEF.Create(Self);
      try
        frmHelpDeskDEF.HelpdeskID := StrToIntDef(sID,0);
        frmHelpDeskDEF.UserID := FUserID;
        frmHelpDeskDEF.ShowModal;
      finally
        frmHelpDeskDEF.Release;
        qryRequested.Close;
        qryRequested.Open();
        tvRequests.DataController.Search.Locate(tvRequestsTicketNumber.Index, sID);
      end;
    end;
  end;
end;

procedure TfrmRequests.tvRequestsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvRequestsLinkToFiles) or (AItem = tvRequestsRequestComment) then AAllow := True;
end;

procedure TfrmRequests.tvRequestsRequestCommentPropertiesCloseUp(
  Sender: TObject);
begin
  tRefresh.Enabled := True;
end;

procedure TfrmRequests.tvRequestsRequestCommentPropertiesInitPopup(
  Sender: TObject);
begin
  tRefresh.Enabled := False;
end;

procedure TfrmRequests.UpdateLinkToFiles(const aID: integer);
var
  cmd : TFDCommand;
  sFolder: String;
begin
  if lbFileList.Count > 0 then
  begin
    cmd := TFDCommand.Create(self);
    sFolder := '\\PCT-FS1\HelpDesk-Attachments';
    sFolder := sFolder + '\' + IntToStr(aID);

    if not DirectoryExists(sFolder) then CreateDir(sFolder);
    CopyToFolder(sFolder, lbFileList);
    try
      cmd.Connection := conITAssets;
      cmd.CommandText.Add(
        'UPDATE HelpDesk SET LinkToFiles = '''+sFolder+''' WHERE ID = '+IntToStr(aID)+' ');
      cmd.Execute;
    finally
      cmd.Free;
    end;
  end;
end;

end.
