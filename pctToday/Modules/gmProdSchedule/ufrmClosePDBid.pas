unit ufrmClosePDBid;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxGraphics, dxSkinsCore,
  cxMemo, cxDBEdit,
  cxDropDownEdit, cxCalendar, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxLabel, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, StdCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, ToolWin, DB, cxLookAndFeels,
  cxLookAndFeelPainters;

type
  TfrmClosePDBid = class(TPCTSecureForm)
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
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbBidResultClick(Sender: TObject);
    procedure cbBidResultPropertiesChange(Sender: TObject);
    procedure cbBidCloseDetailExit(Sender: TObject);
    procedure cbAwardedToEditing(Sender: TObject; var CanEdit: Boolean);
    procedure cbAwardedToPropertiesPopup(Sender: TObject);
    procedure edResultDatePropertiesChange(Sender: TObject);
    procedure cbBidResultPropertiesEditValueChanged(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID : string;
  end;

var
  frmClosePDBid: TfrmClosePDBid;

implementation
uses udmProdSchedule, ufrmProdSchedule, ufrmProposalsForm;

{$R *.dfm}

procedure TfrmClosePDBid.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmProdSchedule.qryGrid.Cancel;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmClosePDBid.btnPostClick(Sender: TObject);
begin
  inherited;
  toolbar1.setfocus;
  with dmProdSchedule.qryGrid do begin
    Post;
  end;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmClosePDBid.cbAwardedToEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  if (cbBidResult.Text = '') then
    CanEdit:= False;
end;

procedure TfrmClosePDBid.cbAwardedToPropertiesPopup(Sender: TObject);
begin
  inherited;
  if (cbBidResult.Text = '') then
    TcxComboBox(Sender).DroppedDown:= False
  else if TcxComboBox(Sender).Properties.ReadOnly then
    TcxComboBox(Sender).DroppedDown:= False;
end;

procedure TfrmClosePDBid.cbBidCloseDetailExit(Sender: TObject);
var
  bLockDown: Boolean;
  iIndex: Integer;
begin
  inherited;
  bLockDown := False;
  // dont do anything if no close reason
  if cbBidResult.Text = '' then
    exit;
  //Make sure the 'Awarded to' list comes from Contractors.
  if cbBidCloseDetail.Text = 'Lost to another contractor' then begin
    with cbAwardedTo.Properties do begin
      iIndex:= Items.IndexOf('NA');
      if iIndex <> -1 then
        Items.Delete(iIndex);
      ReadOnly:= False;
    end;
    if cbAwardedTo.DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
      cbAwardedTo.DataBinding.Field.Value:= NULL;
    cbAwardedTo.Properties.Items.Clear();
    cbAwardedTo.Properties.Items.Add('Unknown');
    cbAwardedTo.Properties.Items.Add('Add to Contractors List');
    with dmProdSchedule.qryContractors do begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT Name FROM Contractor ORDER BY Name');
        Open;
        while not Eof do begin
          cbAwardedTo.Properties.Items.Add(Trim(FieldByName('Name').AsString));
          Next;
        end;
    end; //With
  end
  else if (cbBidCloseDetail.Text <> 'Lost to another contractor') and (cbBidResult.Text <> 'Lost') then begin
    //cbAwardedTo.Properties.Items.Clear();
  end;

  with cbBidResult do begin
    if (cbBidCloseDetail.Text <> 'Lost to another contractor') and (cbBidResult.Text <> 'Lost') and (cbBidCloseDetail.Text <> 'Transferred to another salesrep') then
      bLockDown:= True;
  end;
  if bLockDown then begin
    with cbAwardedTo.Properties do begin
      Items.Add('NA');
      ReadOnly:= True;
    end;
    if cbAwardedTo.DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
      cbAwardedTo.DataBinding.Field.AsString:= 'NA';
  end;
end;


procedure TfrmClosePDBid.cbBidResultClick(Sender: TObject);
var bLockDown : boolean; iIndex: Integer;
begin
  inherited;

  bLockDown:= False;
  with cbBidResult do begin
    if (Text = 'Never Built') or (Text = 'Never Bid') or (Text = 'Infill Sales') or (Text = 'Cont. Not Awarded') or (Text = 'Production Sales')then
      bLockDown:= True;
  end;
  if bLockDown then begin
    with cbAwardedTo.Properties do begin
      Items.Add('NA');
      ReadOnly:= True;
    end;
    if cbAwardedTo.DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
      cbAwardedTo.DataBinding.Field.AsString:= 'NA';
  end
  else if (cbBidResult.Text = 'Transferred') then begin
    cbAwardedTo.Properties.Items.Clear();
    with dmProdSchedule.qrySearch do begin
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
  
  else begin
    with cbAwardedTo.Properties do begin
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
  if cbBidresult.Text <> '' then begin
    cbBidCloseDetail.Properties.ListSource := dmProdSchedule.dsCloseDetail;
  end
  else begin
    cbBidCloseDetail.Text := '';
  end;


  with dmProdSchedule.qryCloseDetail do begin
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
  if cbBidCloseDetail.Text = 'Lost to another contractor' then begin
    cbAwardedTo.Properties.Items.Clear();
    cbAwardedTo.Properties.Items.Add('Unknown');
    cbAwardedTo.Properties.Items.Add('Add to Contractors List');
    with dmProdSchedule.qryContractors do begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT Name FROM Contractor ORDER BY Name');
        Open;
        while not Eof do begin
          cbAwardedTo.Properties.Items.Add(Trim(FieldByName('Name').AsString));
          Next;
        end;
    end; //With
  end 
  else if (cbBidCloseDetail.Text <> 'Lost to another contractor') and 
          (cbBidResult.Text <> 'Lost')  and 
          (cbBidResult.Text <> 'Transferred') then begin
    cbAwardedTo.Properties.Items.Clear();
  end;
end;

procedure TfrmClosePDBid.cbBidResultPropertiesChange(Sender: TObject);
begin
  inherited;
//Make sure the 'Awarded to' list comes from Competitors.
  if cbBidResult.Text = 'Lost' then begin
   cbAwardedTo.Properties.Items.Clear();
   cbAwardedTo.Properties.Items.Add('Unknown');
   cbAwardedTo.Properties.Items.Add('Add to Competitors List');
   with dmProdSchedule.qryCompetitors do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT CompanyName FROM Competitors ORDER BY CompanyName');
      Open;
      while not Eof do begin
        cbAwardedTo.Properties.Items.Add(Trim(FieldByName('CompanyName').AsString));
        Next;
      end;
      Close;
    end;   //With
  //Or the 'Awarded to' list comes from Contractors.
  end 
  else if (cbBidResult.Text = 'Cont. Not Awarded') and (cbBidCloseDetail.Text = 'Lost to another contractor') then begin
    cbAwardedTo.Properties.Items.Clear();
    cbAwardedTo.Properties.Items.Add('Unknown');
    cbAwardedTo.Properties.Items.Add('Add to Contractors List');
    with dmProdSchedule.qryContractors do begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT Name FROM Contractor ORDER BY Name');
        Open;
        while not Eof do begin
          cbAwardedTo.Properties.Items.Add(Trim(FieldByName('Name').AsString));
          Next;
        end;
        Close;
    end; //With
  end 
  else if (cbBidResult.Text = 'Cont. Not Awarded') and (cbBidCloseDetail.Text <> 'Lost to another contractor') then begin
    cbAwardedTo.Properties.Items.Clear();
  end

  else if (cbBidResult.Text = '') then begin
    cbBidCloseDetail.Properties.Items.Clear;
//    cbBidCloseDetail.Text := '';
    edResultDate.Clear;
    cbAwardedTo.Text := '';
    cbAwardedTo.Properties.Items.Clear;
    memoAwardReason.Lines.Clear;
    memoAwardReason.Text := '';
  end;
  edResultDate.Text   := DateTimeToStr(Now);
end;


procedure TfrmClosePDBid.cbBidResultPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled    := True;
  btnCancel.Enabled  := True;
//  edResultDate.Text   := DateTimeToStr(Now);
end;

procedure TfrmClosePDBid.edResultDatePropertiesChange(Sender: TObject);
begin
  inherited;
//  with dmProdSchedule.qryGrid do
//    if (State = dsEdit) or (State = dsInsert) then begin
//      FieldValues['StaticStatus']       := FieldValues['AcctStatus'];
//      FieldValues['StaticStatusDetail'] := FieldValues['StatusDetail'];
//    end;
end;

procedure TfrmClosePDBid.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;

end;

procedure TfrmClosePDBid.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  dmProdSchedule.qryBidCloseDetail.Open;
  edResultDate.Enabled := False;


  with dmProdSchedule.qryGrid do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM BidLog WHERE ID = ''' + sJobID + ''' ');
    Open;
  end;



  if cbBidResult.Text = '' then cbBidResult.Enabled := True else cbBidResult.Enabled := False;
  if cbBidCloseDetail.Text = '' then cbBidCloseDetail.Enabled := True else cbBidCloseDetail.Enabled := False;
  if cbAwardedTo.Text = '' then cbAwardedTo.Enabled := True else cbAwardedTo.Enabled := False;
  if memoAwardReason.Text = '' then memoAwardReason.Enabled := True else memoAwardReason.Enabled := False;
end;

end.
