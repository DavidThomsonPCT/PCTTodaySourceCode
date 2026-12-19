unit ufrmCreateWO;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, DB, JvExControls,
  JvComponent, JvDBLookup, Mask, JvExMask, JvToolEdit, JvMaskEdit,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, DBCtrls, ExtCtrls,
  JvDBLookupComboEdit, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  ADODB, cxButtonEdit, uPCTSecureForm, cxCheckBox, dxSkinsCore, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, Datasnap.Provider,
  Datasnap.DBClient, dxScrollbarAnnotations, cxCurrencyEdit, dxUIAClasses;

type
  TfrmCreateWO = class(TForm)
    pnlTop: TPanel;
    pnlMiddle: TPanel;
    pnlBottom: TPanel;
    Label1: TLabel;
    edtJobNum: TEdit;
    grdJobs: TcxGrid;
    tvJobs: TcxGridDBTableView;
    tvJobsJobNum: TcxGridDBColumn;
    tvJobsPart: TcxGridDBColumn;
    tvJobsContractor: TcxGridDBColumn;
    tvJobsJob_Name: TcxGridDBColumn;
    tvJobsBuyer: TcxGridDBColumn;
    tvJobsOwner: TcxGridDBColumn;
    tvJobsJob_Location: TcxGridDBColumn;
    tvJobsctJobID: TcxGridDBColumn;
    tvJobsCSRegion: TcxGridDBColumn;
    tvJobsSales_Initial: TcxGridDBColumn;
    lvJobs: TcxGridLevel;
    Bevel1: TBevel;
    lblWOnum: TLabel;
    edWONum: TcxTextEdit;
    btnCreateWO: TButton;
    tvJobsJobNumFull: TcxGridDBColumn;
    qryJobs: TADODataSet;
    dsJobs: TDataSource;
    tvJobsWOCount: TcxGridDBColumn;
    function edWOnumExit(Sender: TObject): boolean;
    procedure btnCreateWOClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCustomerRequestClick(Sender: TObject);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvJobsCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvJobsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvJobsDblClick(Sender: TObject);
  private
    { Private declarations }
    sLastWorkorderNum: String;
    procedure ShowDataInputForm;
  public
    { Public declarations }
    sWoNum, sNextWoNum, sAction, sJobID, sWOID: String;
  end;

var
  frmCreateWO: TfrmCreateWO;

implementation

uses
  ufrmWorkOrder, ugasBinder, ufrmWODataEntry, udmWorkOrder, ufrmWOList;

{$R *.dfm}

procedure TfrmCreateWO.FormShow(Sender: TObject);
begin
  with dmWorkOrder do
  begin
    qrySearch3.sql.Clear;
    qrySearch3.sql.Add('Select * from NextWONumber where UserID = ''WO'' ');
    qrySearch3.Open;
    if qrySearch3.RecordCount > 0 then
    begin
      sNextWoNum := qrySearch3.FieldByName('NextWONum').AsString;
    end;
  end;

  edWONum.Text := sNextWoNum;
  sLastWorkorderNum := '';
  grdJobs.SetFocus;
end;

procedure TfrmCreateWO.edtJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qryJobs.Close;
    qryJobs.Parameters.ParamByName('Text').Value := edtJobNum.Text;
    qryJobs.Open;
  end;
end;

function TfrmCreateWO.edWOnumExit(Sender: TObject): Boolean;
begin
  Result := True;  // default pass validation
  if edWOnum.Text = '' then
  begin
    MessageDlg('You must enter a workorder number!', mtError, [mbOK], 0);
    edWoNum.SetFocus;
    Result := False;
    exit;
  end;

  with dmWorkOrder.qrySearch do
  begin
    close;
    SQL.Clear;
    SQL.Add('SELECT * FROM workorder WHERE wonum='''+ Trim(edwonum.Text)+'''');
    open;

    if RecordCount > 0 then
    begin
      MessageBox(0,
        'That workorder number already exists,'+#13+#10+
        '              try another one.', 'gasBinder Security Notice',
          MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
      edWONum.SetFocus;
      edWONum.SelectAll;
      Result := False;
      exit;
    end;
  end;
  sWoNum:= edWOnum.Text;
end;

procedure TfrmCreateWO.btnCreateWOClick(Sender: TObject);
var
  sJobnum, sCity, sID : String;
  sJob_Name, sWORegion, sSalesRep : String;
  sPart : Variant;
  RecIdx : Integer;
begin
  RecIdx  := tvJobs.Controller.SelectedRecords[0].RecordIndex;
  sJobNum   := VarToStr(tvJobs.DataController.GetValue(RecIdx,tvJobsJobNumFull.Index));
  if (MessageDlg('You selected Job#: '+sJobNum+'.'+#13+#10+'Is this Correct?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
  begin
    exit;
  end;

  with dmWorkOrder do
  begin
    qrySearch3.Edit;
    qrySearch3.FieldByName('NextWONum').AsInteger := StrToInt(sNextWonum) + 1;
    qrySearch3.Post;
  end;

  Screen.Cursor := crHourGlass;
  try
    RecIdx    := tvJobs.Controller.SelectedRecords[0].RecordIndex;
    sJobNum   := tvJobs.DataController.GetValue(RecIdx,tvJobsJobNum.Index);
    sPart     := tvJobs.DataController.GetValue(RecIdx,tvJobsPart.Index);
    sID       := VarToStr(tvJobs.DataController.GetValue(RecIdx,tvJobsctJobID.Index));
    sCity     := VarToStr(tvJobs.DataController.GetValue(RecIdx,tvJobsJob_Location.Index));
    sJob_Name := VarToStr(tvJobs.DataController.GetValue(RecIdx,tvJobsJob_Name.Index));
    sSalesRep := VarToStr(tvJobs.DataController.GetValue(RecIdx,tvJobsSales_Initial.Index));

    with dmWorkOrder.qrySearch do
    begin
      SQL.Clear;
      SQL.Add('Select ID FROM Cities WHERE City = ''' + sCity + '''');
      Open;
      sCity:= FieldByName('ID').AsString;
      Close;
    end;

    //find region info
    with dmWorkOrder.qrySearchGB do
    begin
      SQL.Clear;
      SQL.Add('Select woRegion FROM Users WHERE UserID = ''' + gasBinder.UserID + '''');
      Open;
      sWORegion:= VarToStr(FieldByName('woRegion').AsString);
      Close;
    end;

    // Job info data comes from the view portion... its added at the view level
    with dmWorkOrder.ADOCommand1 do
    begin
      try
        Close;
        dmWorkOrder.adocommand1.CommandText:=(
          'INSERT INTO workorder ( '+
          '  jobnum, '+
          '  part, '+
          '  wonum, '+
          '  wologgedin, '+
          '  woLastChangeBy, '+
          '  woshippedby, '+
          '  woLastChangeDate, '+
          '  woCity, '+
          '  woJobID, '+
          '  woRegion, '+
          '  woCreatedBy) ' +
          'VALUES(''' +
             sjobnum + ''', ''' +
             sPart + ''', ''' +
             edWONum.Text + ''', ''' +
             DateToStr(Date()) + ''', ''' +
             gasBinder.UserID +''', ''' +
             GASBinder.UserID + ''', ''' +
             DateToStr(Date) + ''', ''' +
             sCity + ''', ''' +
             sID + ''', ''' +
             sWORegion + ''', ''' +
             gasBinder.UserID + ''')');
        Execute;
      except
        Cancel;
        Screen.Cursor := crDefault;
      end;

      with dmWorkorder.qrySearch do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT * FROM workorder WHERE wonum = '''+edwonum.text+''' ');
        Open;
        sWOID := FieldValues['ID'];
      end;
    end;

    with frmWorkOrder do
    begin
      dmWorkOrder.qryWorkOrder.Close;
      dmWorkOrder.qryWorkOrder.Open;
      TcxGridDBTableView(lvJobs.GridView).DataController.LocateByKey(edwonum.Text);
    end;
  finally
     Screen.Cursor := crDefault;
     Hide;
     Self.Close;
     Application.ProcessMessages;
     ShowDataInputForm;
  end;
end;

procedure TfrmCreateWO.ShowDataInputForm;
begin
  if frmWoDataEntry = nil then Application.CreateForm(TfrmWoDataEntry, frmWoDataEntry);
  try
    with frmWoDataEntry do
    begin
      sWoNum    := edWONum.Text;
      sWOID     := self.sWOID;
      frmWoDataEntry.ShowModal;
    end;
  finally
    FreeAndNil(frmWoDataEntry);
  end;
end;

procedure TfrmCreateWO.btnCustomerRequestClick(Sender: TObject);
var
  sJobnum, sCity, sID : String;
  sWOID, sWORegion: String;
  sPart : Variant;
  RecIdx : Integer;
begin
  Screen.Cursor := crSQLWait;
  RecIdx  := tvJobs.Controller.SelectedRecords[0].RecordIndex;
  if RecIdx = 0 then
  begin
    MessageBox(0, 'You must select a job !', 'gasBinder Security Notice', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
    exit;
  end;

  try
    RecIdx    := tvJobs.Controller.SelectedRecords[0].RecordIndex;
    sJobNum   := tvJobs.DataController.GetValue(RecIdx,tvJobsJobNum.Index);
    sPart     := tvJobs.DataController.GetValue(RecIdx,tvJobsPart.Index);
    sID       := VarToStr(tvJobs.DataController.GetValue(RecIdx,tvJobsctJobID.Index));
    sCity     := VarToStr(tvJobs.DataController.GetValue(RecIdx,tvJobsJob_Location.Index));
    sWORegion := VarToStr(tvJobs.DataController.GetValue(RecIdx,tvJobsCSRegion.Index));
    if sPart = '' then sPart := '';

    with dmWorkOrder.qrySearch do
    begin
      SQL.Clear;
      SQL.Add('Select ID FROM Cities WHERE City = ''' + sCity + '''');
      Open;
      sCity:= FieldByName('ID').AsString;
      Close;
    end;

    with dmWorkOrder.qrySearchGB do
    begin
      SQL.Clear;
      SQL.Add('Select woRegion FROM Users WHERE UserID = ''' + gasBinder.UserID + '''');
      Open;
      sWORegion:= VarToStr(FieldByName('woRegion').AsString);
      Close;
    end;

    with dmWorkOrder.ADOCommand1 do begin
      try
        Close;
        dmWorkOrder.adocommand1.CommandText:=(
          'INSERT INTO workorder( '+
          '  jobnum, '+
          '  part, '+
          '  wologgedin, '+
          '  woLastChangeBy, '+
          '  woshippedby, '+
          '  woLastChangeDate, '+
          '  woCity, '+
          '  woJobID, '+
          '  woRegion, '+
          '  woCreatedBy) ' +
          'VALUES(''' +
             sjobnum + ''', ''' +
             sPart + ''', ''' +
             DateToStr(Date())  + ''', ''' +
             gasBinder.UserID  + ''', ''' +
             GASBinder.UserID + ''', ''' +
             DateToStr(Date) + ''', ''' +
             sCity + ''', ''' +
             sID + ''', ''' +
             sWORegion + ''', ''' +
             gasBinder.UserID + ''')');
        Execute;
      except
        Cancel;
      end;
    end;
  finally
    Hide;
    Self.Close;
  end;

  with dmWorkOrder.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT top 1(ID) from workorder order by ID DESC ');
    Open;
    sWOID := dmWorkOrder.qrySearch['ID'];
  end;

  if frmWODataEntry = nil then Application.CreateForm(TfrmWODataEntry, frmWODataEntry);
  try
    with frmWODataEntry do
    begin
      RecIdx := tvJobs.Controller.SelectedRecords[0].RecordIndex;
      sJobNum := tvJobs.DataController.GetValue(RecIdx,tvJobsJobNum.Index);
      sPart := tvJobs.DataController.GetValue(RecIdx,tvJobsPart.Index);
      frmWODataEntry.sJobID  := sID;
      frmWODataEntry.sCaller := 'Request';
      frmWODataEntry.sWOID   := dmWorkOrder.qrySearch['ID'];
      frmWODataEntry.ShowModal;
    end;
  finally
    FreeAndNil(frmWODataEntry);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmCreateWO.tvJobsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCreateWO.tvJobsDblClick(Sender: TObject);
var
  frmWOList : TfrmWOList;
  RecIdx : integer;
  sJobID : String;
begin
  Screen.Cursor := crSQLWait;
  RecIdx  := tvJobs.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvJobs.DataController.GetValue(RecIdx,tvJobsctJobID.Index);
  frmWOList := TfrmWOList.Create(Self);
  try
    frmWOList.JobID := StrToIntDef(sJobID,-1);
    frmWOList.ShowModal;
  finally
    frmWOList.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCreateWO.tvJobsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvJobsWOCount then AAllow := True;
end;

end.
