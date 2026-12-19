unit ufrmCloseBid;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxGraphics, dxSkinsCore,
  cxMemo, cxDBEdit, cxDropDownEdit, cxCalendar, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxLabel, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, ToolWin, DB,
  cxLookAndFeels, cxLookAndFeelPainters, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Vcl.AppEvnts;

type
  TfrmCloseBid = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlSalesEng: TJvCaptionPanel;
    lblBidResult: TLabel;
    cbBidResult: TcxDBComboBox;
    lblCloseDetail: TcxLabel;
    cbBidCloseDetail: TcxDBLookupComboBox;
    lblAwardedTo: TLabel;
    cbAwardedTo: TcxDBComboBox;
    lblResultDate: TLabel;
    edResultDate: TcxDBDateEdit;
    lblAwardReason: TLabel;
    memoAwardReason: TcxDBMemo;
    btnAdmin: TToolButton;
    dsClosed: TDataSource;
    datClosed: TADODataSet;
    qryJobInfo: TADODataSet;
    qryContractor: TADODataSet;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    procedure FormCreate(Sender: TObject);
    procedure cbBidResultClick(Sender: TObject);
    procedure cbBidResultPropertiesChange(Sender: TObject);
    procedure cbBidCloseDetailExit(Sender: TObject);
    procedure cbAwardedToEditing(Sender: TObject; var CanEdit: Boolean);
    procedure cbAwardedToPropertiesPopup(Sender: TObject);
    procedure cbBidResultPropertiesEditValueChanged(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datClosedBeforePost(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
  private
    FJobID: integer;
    procedure SetJobID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
  end;

var
  frmCloseBid: TfrmCloseBid;

implementation

uses udmSalesDEF, ufrmSalesDEF, uGasBinder, udmGasBinder;

{$R *.dfm}

procedure TfrmCloseBid.acCancelExecute(Sender: TObject);
begin
  inherited;
  datClosed.Cancel;
end;

procedure TfrmCloseBid.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datClosed.State in [dsInsert, dsEdit] then datClosed.Post;
end;

procedure TfrmCloseBid.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    (datClosed.Active) and ((datClosed.State = dsEdit) or (datClosed.State = dsInsert));
  acCancel.Enabled :=
    (datClosed.Active) and ((datClosed.State = dsEdit) or (datClosed.State = dsInsert));
end;

procedure TfrmCloseBid.btnAdminClick(Sender: TObject);
begin
  inherited;
  cbBidResult.Enabled := True;
  cbBidCloseDetail.Enabled := True;
  cbAwardedTo.Enabled := True;
  memoAwardReason.Enabled := True;
  edResultDate.Enabled := True;
end;

procedure TfrmCloseBid.cbAwardedToEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  if (cbBidResult.Text = '') then CanEdit:= False;
end;

procedure TfrmCloseBid.cbAwardedToPropertiesPopup(Sender: TObject);
begin
  inherited;
  if (cbBidResult.Text = '') then
    TcxComboBox(Sender).DroppedDown:= False
  else
  if TcxComboBox(Sender).Properties.ReadOnly then
    TcxComboBox(Sender).DroppedDown:= False;
end;

procedure TfrmCloseBid.cbBidCloseDetailExit(Sender: TObject);
var
  bLockDown: Boolean;
  iIndex: Integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  bLockDown := False;
  if cbBidResult.Text = '' then exit;

  if cbBidCloseDetail.Text = 'Lost to another contractor' then
  begin
    with cbAwardedTo.Properties do
    begin
      iIndex:= Items.IndexOf('NA');
      if iIndex <> -1 then Items.Delete(iIndex);
      ReadOnly:= False;
    end;
    if cbAwardedTo.DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
      cbAwardedTo.DataBinding.Field.Value:= NULL;

    cbAwardedTo.Properties.Items.Clear();
    cbAwardedTo.Properties.Items.Add('Unknown');
    cbAwardedTo.Properties.Items.Add('Add to Contractors List');
    with dmSalesDEF.qryContractors do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT Name FROM Contractor ORDER BY Name');
      Open;
      while not Eof do
      begin
        cbAwardedTo.Properties.Items.Add(Trim(FieldByName('Name').AsString));
        Next;
      end;
    end; //With
  end
  else
  if (cbBidCloseDetail.Text <> 'Lost to another contractor') and (cbBidResult.Text <> 'Lost') then
  begin
    //cbAwardedTo.Properties.Items.Clear();
  end;

  with cbBidResult do
  begin
    if (cbBidCloseDetail.Text <> 'Lost to another contractor') and
        (cbBidResult.Text <> 'Lost') and
          (cbBidCloseDetail.Text <> 'Transferred to another salesrep') then
      bLockDown:= True;
  end;

  if bLockDown then
  begin
    with cbAwardedTo.Properties do
    begin
      Items.Add('NA');
      ReadOnly:= True;
    end;
    if cbAwardedTo.DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
      cbAwardedTo.DataBinding.Field.AsString:= 'NA';
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmCloseBid.cbBidResultClick(Sender: TObject);
var bLockDown : boolean; iIndex: Integer;
begin
  inherited;

  bLockDown:= False;
  with cbBidResult do
  begin
    if (Text = 'Never Built') or (Text = 'Never Bid') or (Text = 'Infill Sales') or
      (Text = 'Cont. Not Awarded') or (Text = 'Production Sales') then
      bLockDown:= True;
  end;
  if bLockDown then
  begin
    with cbAwardedTo.Properties do
    begin
      Items.Add('NA');
      ReadOnly:= True;
    end;
    if cbAwardedTo.DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
      cbAwardedTo.DataBinding.Field.AsString:= 'NA';
  end
  else if (cbBidResult.Text = 'Transferred') then
  begin
    cbAwardedTo.Properties.Items.Clear();
    with dmSalesDEF.qrySearch do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT SalesRep, Name FROM SalesReps WHERE Active=1 ORDER BY Name');
      Open;
      while not Eof do begin
        cbAwardedTo.Properties.Items.Add(Trim(FieldByName('SalesRep').AsString));
        Next;
      end;
      Close;
    end; //With
  end
  else
  begin
    with cbAwardedTo.Properties do
    begin
      iIndex:= Items.IndexOf('NA');
      if iIndex <> -1 then
        Items.Delete(iIndex);
      ReadOnly:= False;
    end;
    if cbAwardedTo.DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
      cbAwardedTo.DataBinding.Field.Value:= NULL;
  end;

  //If we have something in the BidResult, make sure that we 
  //tie the Detail combo to the DataSource - CloseDetail list.
  if cbBidresult.Text <> '' then
  begin
    cbBidCloseDetail.Properties.ListSource := dmSalesDEF.dsCloseDetail;
  end
  else begin
    cbBidCloseDetail.Text := '';
  end;


  with dmSalesDEF.qryCloseDetail do begin
    close;
    sql.Clear;

    //Populate the BidCloseDetail based upon the BidResult.
    if cbBidResult.Text = 'Lost' then
      sql.Add('SELECT * FROM BidCloseDetail WHERE ReasonID =' + '''LOST''')
    else if cbBidResult.Text = 'Cont. Not Awarded' then
      sql.Add('SELECT * FROM BidCloseDetail WHERE ReasonID =' + '''CNA''')
    else if cbBidResult.Text = 'Never Built' then
      sql.Add('SELECT * FROM BidCloseDetail WHERE ReasonID =' + '''NBUILT''')
    else if cbBidResult.Text = 'Never Bid' then
      sql.Add('SELECT * FROM BidCloseDetail WHERE ReasonID =' + '''NBID''')
    else if cbBidResult.Text = 'Production Sales' then
      sql.Add('SELECT * FROM BidCloseDetail WHERE ReasonID =' + '''SPROD''')
    else if cbBidResult.Text = 'Transferred' then
      sql.Add('SELECT * FROM BidCloseDetail WHERE ReasonID =' + '''TRANS''')
    else if cbBidResult.Text = 'Infill Sales' then
      sql.Add('SELECT * FROM BidCloseDetail WHERE ReasonID =' + '''SINFILL''');

    if sql.Text <> '' then
      open;
  end;  //With

  //Make sure the 'Awarded to' list comes from Contractors.
  if cbBidCloseDetail.Text = 'Lost to another contractor' then
  begin
    cbAwardedTo.Properties.Items.Clear();
    cbAwardedTo.Properties.Items.Add('Unknown');
    cbAwardedTo.Properties.Items.Add('Add to Contractors List');
    with dmSalesDEF.qryContractors do begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT Name FROM Contractor ORDER BY Name');
        Open;
        while not Eof do
        begin
          cbAwardedTo.Properties.Items.Add(Trim(FieldByName('Name').AsString));
          Next;
        end;
    end; //With
  end 
  else
  if (cbBidCloseDetail.Text <> 'Lost to another contractor') and
      (cbBidResult.Text <> 'Lost')  and
        (cbBidResult.Text <> 'Transferred') then
  begin
    cbAwardedTo.Properties.Items.Clear();
  end;
end;

procedure TfrmCloseBid.cbBidResultPropertiesChange(Sender: TObject);
begin
  inherited;
//  if cbBidResult.Text = 'Lost' then
//  begin
//   cbAwardedTo.Properties.Items.Clear();
//   cbAwardedTo.Properties.Items.Add('Unknown');
//   cbAwardedTo.Properties.Items.Add('Add to Competitors List');
//   with dmSalesDEF.qryCompetitors do
//   begin
//      Close;
//      SQL.Clear;
//      SQL.Add('SELECT CompanyName FROM Competitors ORDER BY CompanyName');
//      Open;
//      while not Eof do
//      begin
//        cbAwardedTo.Properties.Items.Add(Trim(FieldByName('CompanyName').AsString));
//        Next;
//      end;
//      Close;
//    end;
//  end
//  else
//  if (cbBidResult.Text = 'Cont. Not Awarded') and (cbBidCloseDetail.Text = 'Lost to another contractor') then
//  begin
//    cbAwardedTo.Properties.Items.Clear();
//    cbAwardedTo.Properties.Items.Add('Unknown');
//    cbAwardedTo.Properties.Items.Add('Add to Contractors List');
//    with dmSalesDEF.qryContractors do
//    begin
//        Close;
//        SQL.Clear;
//        SQL.Add('SELECT Name FROM Contractor ORDER BY Name');
//        Open;
//        while not Eof do
//        begin
//          cbAwardedTo.Properties.Items.Add(Trim(FieldByName('Name').AsString));
//          Next;
//        end;
//        Close;
//    end; //With
//  end
//  else
//  if (cbBidResult.Text = 'Cont. Not Awarded') and (cbBidCloseDetail.Text <> 'Lost to another contractor') then
//  begin
//    cbAwardedTo.Properties.Items.Clear();
//  end
//
//  else
  if (cbBidResult.Text = '') then
  begin
    cbBidCloseDetail.Properties.Items.Clear;
    edResultDate.Clear;
    cbAwardedTo.Text := '';
    cbAwardedTo.Properties.Items.Clear;
    memoAwardReason.Lines.Clear;
    memoAwardReason.Text := '';
  end;
end;

procedure TfrmCloseBid.cbBidResultPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  if edResultDate.Text = '' then
    edResultDate.Text := DateTimeToStr(Now);
end;

procedure TfrmCloseBid.datClosedBeforePost(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldValues['Lost_Bid_Status'] := qryContractor.FieldValues['AcctStatus'];
  DataSet.FieldValues['Lost_Bid_Stage'] := qryContractor.FieldValues['AcctStage'];
  DataSet.FieldValues['StaticStatus'] := qryContractor.FieldValues['AcctStatus'];
  DataSet.FieldValues['StaticStatusDetail'] := qryContractor.FieldValues['StatusDetail'];
end;

procedure TfrmCloseBid.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  datClosed.Close;
  qryJobInfo.Close;
  qryContractor.Close;
  inherited;
end;

procedure TfrmCloseBid.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;
end;

procedure TfrmCloseBid.FormShow(Sender: TObject);
var bIsAdmin : Boolean;
begin
  inherited;

  datClosed.Close;
  datClosed.Parameters.ParamByName('JobID').Value := FJobID;
  datClosed.Open;

  qryjobInfo.Close;
  qryJobinfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryContractor.Close;
  qryContractor.Parameters.ParamByName('ContractorID').Value := qryJobInfo.FieldByName('ContractorID').AsInteger;
  qryContractor.Open;

  Toolbar1.SetFocus;
  dmSalesDEF.qryBidCloseDetail.Open;
  edResultDate.Enabled := False;
  if cbBidResult.Text = '' then cbBidResult.Enabled := True else cbBidResult.Enabled := False;
  if cbBidCloseDetail.Text = '' then cbBidCloseDetail.Enabled := True else cbBidCloseDetail.Enabled := False;
  if cbAwardedTo.Text = '' then cbAwardedTo.Enabled := True else cbAwardedTo.Enabled := False;
  if memoAwardReason.Text = '' then memoAwardReason.Enabled := True else memoAwardReason.Enabled := False;

  with dmGasBinder.qrySearch do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT AllowCloseBid FROM Users WHERE UserID LIKE '''+GASBinder.UserID+''' ');
    Open;
    if FieldValues['AllowCloseBid'] <> NULL then

    bIsAdmin := FieldValues['AllowCloseBid'];
  end;
  if bIsAdmin = True then btnAdmin.Enabled := True else btnAdmin.Enabled := False;
end;
procedure TfrmCloseBid.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

end.
