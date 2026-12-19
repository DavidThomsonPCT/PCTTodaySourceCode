unit ufrmChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxControls, cxGridCustomView,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore, dxPScxCommon,
  ImgList, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  cxClasses, cxGridLevel, cxGrid, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, ComCtrls, PCTRefreshButton, ToolWin,
  JvExControls, JvGradient, cxCalendar, dxSkinsCore,
  dxSkinscxPCPainter, ExtCtrls, cxTextEdit, uPCTSecureForm, Vcl.AppEvnts;

type TChangeType = (ctFollowUp, ctSiteReady, ctWorkorder, ctTargetDeliveryDate,
        ctCommittedDeliveryDate, ctBidSch, ctPMFollowUp, ctPendingWO);

type
  TfrmChangeLog = class(TPCTSecureForm)
    PCTSecureGridDBTableViewChangeLog: TcxGridDBTableView;
    PCTSecureGridDBTableViewChangeLogdatelogged: TcxGridDBColumn;
    PCTSecureGridDBTableViewChangeLoguserlogged: TcxGridDBColumn;
    PCTSecureGridDBTableViewChangeLogchagefrom: TcxGridDBColumn;
    PCTSecureGridDBTableViewChangeLogContact: TcxGridDBColumn;
    PCTSecureGridDBTableViewChangeLogwhy: TcxGridDBColumn;
    PCTSecureGridDBTableViewChangeLogchangeto: TcxGridDBColumn;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton5: TToolButton;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    procedure PCTSecureGridDBTableViewChangeLogCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure PCTSecureGridDBTableViewChangeLogEditing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure PCTSecureGridDBTableViewChangeLogKeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure PCTSecureGridDBTableViewChangeLogCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure PCTSecureGridDBTableViewChangeLogColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure PCTSecureGridDBTableViewChangeLogEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure mitmAboutClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    FCanEdit,                       //if user can edit existing records, Default = False
    FCanAdd,                        //if user can add new records, Default = True
    FMustIncludeContact,            //if user must include contact, Default = False
    FMustIncludeComments: Boolean;  //if user must include comments, Default = True
    FChangeType: TChangeType;       //change log type, ie followup or site ready or committed delivery, etc.
    FJobNum,                        //job # string
    FPart,                          //Part string
    FJobID,                         //combined job # - part string (if no part then = job #)
    FWONum: String;                 //if change type = workorder or pending workorder, this is required.
    FUpdateField: TField;           //field to update ie: nextfollowup or Site_Ready
    bPostSuccessful: Boolean;       //used to determine if a post was successful
    function GetFieldA: String;     //returns the FieldA paramater for DB lookups
    function GetChangeToDesc: String; //returns a meaningful description of FieldA paramaters
  public
    { Public declarations }
    sOldDate: String;
    property CanEdit: Boolean read FCanEdit write FCanEdit Default False;
    property CanAdd: Boolean read FCanAdd write FCanAdd Default True;
    property ChangeType: TChangeType read FChangeType write FChangeType Default ctFollowUp;
    property JobNum: String read FJobNum write FJobNum;
    property Part: String read FPart write FPart;
    property WONum: String read FWONum write FWONum;
    property UpdateField: TField read FUpdateField write FUpdateField;
    property MustIncludeContact: Boolean read FMustIncludeContact write FMustIncludeContact Default False;
    property MustIncludeComments: Boolean read FMustIncludeComments write FMustIncludeComments Default True;
  end;

var
  frmChangeLog: TfrmChangeLog;

implementation

uses
  uGasBinder, ufrmAbout;

{$R *.dfm}


procedure TfrmChangeLog.FormCreate(Sender: TObject);
begin
  FormRev:= '1.1';
  inherited;
  FCanEdit:= False;
  FCanAdd:= True;  //default
  FChangeType:= ctFollowUp;
  FMustIncludeComments:= True;
  FMustIncludeContact:= False;
end;



procedure TfrmChangeLog.FormShow(Sender: TObject);
begin
  inherited;
  if (FChangeType = ctWorkorder) or (FChangeType = ctPendingWO) then begin
    if FWONum = '' then begin
      MessageDlg('No workorder number specified.', mtError, [mbOK], 0);
      Close;
      exit;
    end;
  end else if FJobNum = '' then begin
    MessageDlg('No job number specified.', mtError, [mbOK], 0);
    Close;
    exit;
  end;

  if FUpdateField = nil then begin
    FCanEdit:= False;
    FCanAdd:= False;
  end;

  if not FCanAdd then
    PCTSecureGridDBTableViewChangeLog.NewItemRow.Visible:= False;

  PCTSecureGridDBTableViewChangeLogchangeto.Caption:= GetChangeToDesc;

  FJobID:= FJobNum;
  if FPart <> '' then
    FJobID:= FJobID + '-' + FPart;

  if (FChangeType = ctWorkorder) or (FChangeType = ctPendingWO) then
    Caption:= Caption + '  ' + FWONum
  else
    Caption:= Caption + '  ' + FJobID;

  with dmADOMPCS.qryChangeLog do begin
    Close;
    SQL.Clear;
    if (FChangeType = ctWorkorder) or (FChangeType = ctPendingWO) then begin
      SQL.Add('SELECT * FROM ChangeLog WHERE FieldA = ''' + GetFieldA + ''' AND ' +
              'wonum = ''' + FWONum + '''');
    end else begin
      SQL.Add('SELECT * FROM ChangeLog WHERE FieldA = ''' + GetFieldA + ''' AND ' +
              'JobID = ''' + FJobID + '''');
    end;
    Open;
  end;

  // handle visible columns
  pctSecureGridDBTableViewChangeLogDateLogged.Visible := True;
  pctSecureGridDBTableViewChangeLogUserLogged.Visible := True;
  pctSecureGridDBTableViewChangeLogChageFrom.Visible  := False;
  pctSecureGridDBTableViewChangeLogChangeTo.Visible   := True;
  pctSecureGridDBTableViewChangeLogContact.Visible    := True;  
  pctSecureGridDBTableViewChangeLogWhy.Visible        := True;


end;



procedure TfrmChangeLog.btnCancelClick(Sender: TObject);
begin
  inherited;
  PCTSecureGridDBTableViewChangeLog.DataController.DataSet.Cancel;
  btnPost.Enabled:= False;
end;



procedure TfrmChangeLog.btnPostClick(Sender: TObject);
begin
  inherited;
  bPostSuccessful:= False;
  tlbrButtons.SetFocus;  //move out of current cell.
  with PCTSecureGridDBTableViewChangeLog.DataController.DataSet do begin
    if FMustIncludeContact then
      if FieldByName('Contact').AsString = '' then begin
        MessageDlg('Please enter a contact.', mtError, [mbOK], 0);
        exit;
      end;

    if FMustIncludeComments then
      if FieldByName('why').AsString = '' then begin
        MessageDlg('Please enter a comment.', mtError, [mbOK], 0);
        exit;
      end;

    if FieldByName('ChangeTo').AsString = '' then begin
      MessageDlg('Please enter a date for the ' + GetChangeToDesc + ' field.', mtError, [mbOK], 0);
      exit;
    end;
    Post;
  end;
  with UpdateField.DataSet do begin
    if (State <> dsInsert) and (State <> dsEdit) then
      Edit;
    UpdateField.Value:= PCTSecureGridDBTableViewChangeLog.DataController.DataSet.FieldByName('ChangeTo').Value;
    Post;
  end;
  btnPost.Enabled:= False;
  bPostSuccessful:= True;
end;



procedure TfrmChangeLog.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if btnPost.Enabled then begin
    if (MessageBox(0, 'You have data that has not yet been posted.  '+#13+#10+'        Do you want to post this data now?', 'Post Data?', MB_ICONQUESTION or MB_YESNO) = idYes) then begin
      btnPost.Click;
      if not bPostSuccessful then
        Action:= caNone;   //give user a chance to fix errors.
    end else
      btnCancel.Click;
  end;
end;



function TfrmChangeLog.GetChangeToDesc: String;
begin
  Result:= '';
  case FChangeType of
    ctFollowUp: Result:= 'Next Follow Up';
    ctSiteReady: Result:= 'Site Ready Date';
    ctWorkorder: Result:= 'Next Follow Up';
    ctTargetDeliveryDate: Result:= 'Target Delivery Date';
    ctCommittedDeliveryDate: Result:= 'Committed Delivery Date';
    ctBidSch: Result:= 'Bid Scheduled';
    ctPMFollowUp: Result:= 'PM Follow Up';
    ctPendingWO: Result:= 'Next Follow Up';
  end;
end;



function TfrmChangeLog.GetFieldA: String;
begin
  Result:= '';
  case FChangeType of
    ctFollowUp: Result:= 'Followup';
    ctSiteReady: Result:= 'Ready';
    ctWorkorder: Result:= 'WORKORDER';
    ctTargetDeliveryDate: Result:= 'Target';
    ctCommittedDeliveryDate: Result:= 'Commit';
    ctBidSch: Result:= 'BidSch';
    ctPMFollowUp: Result:= 'PMFollowup';
    ctPendingWO: Result:= 'PENDINGWO';
  end;
end;



procedure TfrmChangeLog.mitmAboutClick(Sender: TObject);
begin
  inherited;
  with frmAbout do begin
    memAppDescription.Lines.Clear;
    memAppDescription.Lines.Add('PCT Change Log');
    try
      ShowModal;
    finally
      FreeAndNil(frmAbout);
    end;
  end;
end;



procedure TfrmChangeLog.PCTSecureGridDBTableViewChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;



procedure TfrmChangeLog.PCTSecureGridDBTableViewChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;



procedure TfrmChangeLog.PCTSecureGridDBTableViewChangeLogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;



procedure TfrmChangeLog.PCTSecureGridDBTableViewChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;

  if (not FCanAdd) or (TcxGridDBTableView(Sender).Controller.SelectedRowCount <> 0) then
    AAllow:= False;

  if FCanEdit then
    AAllow:= True;

  if (TcxGridDBTableView(Sender).DataController.DataSet.State <> dsInsert) and
     (TcxGridDBTableView(Sender).DataController.DataSet.State <> dsEdit) and
     (TcxGridDBTableView(Sender).Controller.SelectedRowCount = 0) and
     AAllow then begin
    with TcxGridDBTableView(Sender).DataController.DataSet do begin
      Insert;
      FieldValues['FieldA']     := GetFieldA;
      FieldValues['userlogged'] := GASBinder.UserID;
      FieldValues['datelogged'] := now;
      FieldValues['JobID']      := FJobID;
      FieldValues['changefrom'] := sOldDate;
      if (FChangeType = ctWorkorder) or (FChangeType = ctPendingWO) then
        FieldValues['wonum']:= FWONum;
    end;    // with
  end;
  if AAllow then
    btnPost.Enabled:= True;
end;



procedure TfrmChangeLog.PCTSecureGridDBTableViewChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;



procedure TfrmChangeLog.PCTSecureGridDBTableViewChangeLogKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if PCTSecureGridDBTableViewChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;



end.
