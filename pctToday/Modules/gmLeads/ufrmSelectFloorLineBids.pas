unit ufrmSelectFloorLineBids;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, Data.DB, Data.Win.ADODB, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxDBEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxMemo, cxImageComboBox, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ToolWin, System.ImageList, Vcl.ImgList, System.Actions, Vcl.ActnList,
  cxStyles, cxClasses, System.StrUtils, System.UITypes, dxmdaset, Vcl.Grids,
  Vcl.DBGrids, System.TypInfo, System.Rtti, cxCheckBox, cxCalendar;

type
  TfrmSelectFloorLineBids = class(TForm)
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Name: TLabel;
    Location: TLabel;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ButtonImageList: TImageList;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styTile: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styFlooring: TcxStyle;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    qryCanBid: TADODataSet;
    datProductLineBids: TADODataSet;
    dsProductLineBids: TDataSource;
    gbAudit: TGroupBox;
    cbAuditComplete: TcxCheckBox;
    datAudit: TADODataSet;
    dsAudit: TDataSource;
    edtAuditBy: TcxDBTextEdit;
    edtAuditDate: TcxDBDateEdit;
    pnlTile: TJvCaptionPanel;
    Label3: TLabel;
    Label7: TLabel;
    Label11: TLabel;
    cbRequestTLBid: TcxDBImageComboBox;
    mTileBidComment: TcxDBMemo;
    cbNoTLBidReasonID: TcxDBLookupComboBox;
    pnlWood: TJvCaptionPanel;
    Label15: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    cbRequestWDBid: TcxDBImageComboBox;
    mWoodBidComment: TcxDBMemo;
    cbNoWDBidReasonID: TcxDBLookupComboBox;
    pnlCarpet: TJvCaptionPanel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    cbRequestCPBid: TcxDBImageComboBox;
    mCarpetBidComment: TcxDBMemo;
    cbNoCPBidReasonID: TcxDBLookupComboBox;
    dsTile: TDataSource;
    datTile: TADODataSet;
    dsWood: TDataSource;
    datWood: TADODataSet;
    dsCarpet: TDataSource;
    datCarpet: TADODataSet;
    qryNoTLBidReasons: TADODataSet;
    dsNoTLBidReasons: TDataSource;
    qryNoWDBidReasons: TADODataSet;
    dsNoWDBidReasons: TDataSource;
    qryNoCPBidReasons: TADODataSet;
    dsNoCPBidReasons: TDataSource;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure datProductLineBidsAfterPost(DataSet: TDataSet);
    procedure datProductLineBidsBeforePost(DataSet: TDataSet);
    procedure datProductLineBidsNewRecord(DataSet: TDataSet);
    procedure datProductLineBidsAfterOpen(DataSet: TDataSet);
    procedure cbAuditCompleteClick(Sender: TObject);
    procedure cbRequestTLBidExit(Sender: TObject);
    procedure cbRequestWDBidExit(Sender: TObject);
    procedure cbRequestCPBidExit(Sender: TObject);
    procedure cbRequestTLBidPropertiesChange(Sender: TObject);
    procedure cbRequestWDBidPropertiesChange(Sender: TObject);
    procedure cbRequestCPBidPropertiesChange(Sender: TObject);
    procedure cbNoTLBidReasonIDExit(Sender: TObject);
    procedure cbNoWDBidReasonIDExit(Sender: TObject);
    procedure cbNoCPBidReasonIDExit(Sender: TObject);
    procedure datTileNewRecord(DataSet: TDataSet);
    procedure datAuditNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    FJobID: integer;
    FUserID: string;
    IsAdmin: boolean;
    FRequiredMode: boolean;
    FCanBid: boolean;
    FIsAudit: boolean;
    FShowCarpet: boolean;
    FShowWood: boolean;
    FShowTile: boolean;
    procedure GetAudit(const aJobID: integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetProductLineBids(const aJobID: integer);
    procedure GetTileInfo(const aJobID: integer);
    procedure GetWoodInfo(const aJobID: integer);
    procedure GetCarpetInfo(const aJobID: integer);
    procedure Save;
    Procedure Cancel;
    procedure SetStyleDisabled;
    function HasStyleDisabledProp(AControl: TcxControl): Boolean;
    procedure Lockdown;
    procedure GetLookups;
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
    property ShowTile: boolean read FShowTile write FShowTile;
    property ShowWood: boolean read FShowWood write FShowWood;
    property ShowCarpet: boolean read FShowCarpet write FShowCarpet;
    property RequiredMode: boolean read FRequiredMode write FRequiredMode;
    property IsAudit: boolean read FIsAudit write FIsAudit;
  end;

var
  frmSelectFloorLineBids: TfrmSelectFloorLineBids;

implementation

{$R *.dfm}

uses udmProductLines;

procedure TfrmSelectFloorLineBids.acCancelExecute(Sender: TObject);
begin
  Cancel;
end;

procedure TfrmSelectFloorLineBids.acSaveExecute(Sender: TObject);
begin
  Save;
end;

procedure TfrmSelectFloorLineBids.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datProductLineBids.Active) and (datProductLineBids.State in [dsInsert, dsEdit])) or
     ((datTile.Active) and (datTile.State in [dsInsert, dsEdit])) or
      ((datWood.Active) and (datWood.State in [dsInsert, dsEdit])) or
       ((datCarpet.Active) and (datCarpet.State in [dsInsert, dsEdit])) or
        ((datAudit.Active) and (datAudit.State in [dsInsert, dsEdit]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSelectFloorLineBids.btnAdminClick(Sender: TObject);
begin
  IsAdmin := btnAdmin.Down;
  LockDown;
end;

procedure TfrmSelectFloorLineBids.Cancel;
begin
  if (datProductLineBids.State in [dsInsert, dsEdit]) then datProductLineBids.Cancel;
  if (datTile.State in [dsInsert, dsEdit]) then datTile.Cancel;
  if (datWood.State in [dsInsert, dsEdit]) then datWood.Cancel;
  if (datCarpet.State in [dsInsert, dsEdit]) then datCarpet.Cancel;
  if (datAudit.State in [dsInsert, dsEdit]) then datAudit.Cancel;
  cbAuditComplete.Checked := False;
end;

procedure TfrmSelectFloorLineBids.datAuditNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('AuditBy').AsString := FUserID;
  DataSet.FieldByName('AuditDate').AsDateTime := Now;
end;

procedure TfrmSelectFloorLineBids.datProductLineBidsAfterOpen(
  DataSet: TDataSet);
begin
  if (DataSet.FieldByName('RequestTileBid').AsBoolean) then
  begin
    cbRequestTLBid.Enabled := False;
    cbNoTLBidReasonID.Enabled := False;
    mTileBidComment.Properties.ReadOnly := True;
    mTileBidComment.Properties.ReadOnly := True;
    if mTileBidComment.Properties.ReadOnly then
      mTileBidComment.Style.Color := clbtnFace
    else
      mTileBidComment.Style.Color := clWindow;
  end;

  if (DataSet.FieldByName('RequestWoodBid').AsBoolean) then
  begin
    cbRequestWDBid.Enabled := False;
    cbNoWDBidReasonID.Enabled := False;
    mWoodBidComment.Properties.ReadOnly := True;
    mWoodBidComment.Properties.ReadOnly := True;
    if mWoodBidComment.Properties.ReadOnly then
      mWoodBidComment.Style.Color := clbtnFace
    else
      mWoodBidComment.Style.Color := clWindow;
  end;

  if (DataSet.FieldByName('RequestCarpetBid').AsBoolean) then
  begin
    cbRequestCPBid.Enabled := False;
    cbNoCPBidReasonID.Enabled := False;
    mCarpetBidComment.Properties.ReadOnly := True;
    mCarpetBidComment.Properties.ReadOnly := True;
    if mCarpetBidComment.Properties.ReadOnly then
      mCarpetBidComment.Style.Color := clbtnFace
    else
      mCarpetBidComment.Style.Color := clWindow;
  end;
end;

procedure TfrmSelectFloorLineBids.datProductLineBidsAfterPost(
  DataSet: TDataSet);
begin
  if (datProductLineBids.State in [dsInsert, dsEdit]) then datProductLineBids.Post;
  if (datTile.State in [dsInsert, dsEdit]) then datTile.Post;
  if (datWood.State in [dsInsert, dsEdit]) then datWood.Post;
  if (datCarpet.State in [dsInsert, dsEdit]) then datCarpet.Post;

  if (DataSet.FieldByName('RequestTileBid').AsBoolean) and (datTile.RecordCount = 0) then
    datTile.Insert;

  if (DataSet.FieldByName('RequestWoodBid').AsBoolean) and (datWood.RecordCount = 0) then
    datWood.Insert;

  if (DataSet.FieldByName('RequestCarpetBid').AsBoolean) and (datCarpet.RecordCount = 0) then
    datCarpet.Insert;
  Save;
end;

procedure TfrmSelectFloorLineBids.datProductLineBidsBeforePost(
  DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('RequestTileBid').IsNull) and
      not(DataSet.FieldByName('RequestTileBid').AsBoolean) then
  begin
    if DataSet.FieldByName('NoTileBidReasonID').IsNull then
    begin
      MessageDlg('Please select a reason for no Tileing bid.', mtError, [mbOK], 0);
      cbNoTLBidReasonID.SetFocus;
      Abort;
    end;
  end;

  if not(DataSet.FieldByName('RequestWoodBid').IsNull) and
      not(DataSet.FieldByName('RequestWoodBid').AsBoolean) then
  begin
    if DataSet.FieldByName('NoWoodBidReasonID').IsNull then
    begin
      MessageDlg('Please select a reason for no Wooding bid.', mtError, [mbOK], 0);
      cbNoWDBidReasonID.SetFocus;
      Abort;
    end;
  end;

  if not(DataSet.FieldByName('RequestCarpetBid').IsNull) and
      not(DataSet.FieldByName('RequestCarpetBid').AsBoolean) then
  begin
    if DataSet.FieldByName('NoCarpetBidReasonID').IsNull then
    begin
      MessageDlg('Please select a reason for no Carpeting bid.', mtError, [mbOK], 0);
      cbNoCPBidReasonID.SetFocus;
      Abort;
    end;
  end;

  if DataSet.FieldByName('RequestTileBid').AsBoolean then
  begin
    DataSet.FieldByName('NoTileBidReasonID').Clear;
  end;
  if DataSet.FieldByName('RequestWoodBid').AsBoolean then
  begin
    DataSet.FieldByName('NoWoodBidReasonID').Clear;
  end;
end;

procedure TfrmSelectFloorLineBids.datProductLineBidsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmSelectFloorLineBids.datTileNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedIn_By').AsString := FUserID;
  DataSet.FieldByName('LoggedIn_Date').AsDateTime := Now;
  DataSet.FieldByName('AccountManagerID').AsInteger := qryJobInfo.FieldByName('AccountManagerID').AsInteger;
end;

procedure TfrmSelectFloorLineBids.cbRequestTLBidExit(Sender: TObject);
begin
  if ContainsText(cbRequestTLBid.Text, 'No') then
  begin
    cbNoTLBidReasonID.Style.Color := $00B3B3FF;
    mTileBidComment.Style.Color := $00B3B3FF;
  end
  else
  begin
    cbNoTLBidReasonID.Style.Color := clWindow;
    mTileBidComment.Style.Color := clWindow;
  end;

  if not(FRequiredMode) then exit;

  if Length(cbNoTLBidReasonID.Text) = 0 then
    cbNoTLBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoTLBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectFloorLineBids.cbRequestTLBidPropertiesChange(
  Sender: TObject);
begin
  if IsAdmin then exit;
  if Length(VarToStr(cbRequestTLBid.Properties.Items[cbRequestTLBid.ItemIndex].Value)) = 0 then exit;

  cbNoTLBidReasonID.Enabled := not(cbRequestTLBid.Properties.Items[cbRequestTLBid.ItemIndex].Value);
  if ContainsText(cbRequestTLBid.Text, 'Yes') then cbNoTLBidReasonID.Clear;
end;

procedure TfrmSelectFloorLineBids.cbRequestWDBidExit(Sender: TObject);
begin
  if ContainsText(cbRequestWDBid.Text, 'No') then
  begin
    cbNoWDBidReasonID.Style.Color := $00B3B3FF;
    mWoodBidComment.Style.Color := $00B3B3FF;
  end
  else
  begin
    cbNoWDBidReasonID.Style.Color := clWindow;
    mWoodBidComment.Style.Color := clWindow;
  end;

  if not(FRequiredMode) then exit;

  if Length(cbNoWDBidReasonID.Text) = 0 then
    cbNoWDBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoWDBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectFloorLineBids.cbRequestWDBidPropertiesChange(
  Sender: TObject);
begin
  if IsAdmin then exit;
  if Length(VarToStr(cbRequestWDBid.Properties.Items[cbRequestWDBid.ItemIndex].Value)) = 0 then exit;

  cbNoWDBidReasonID.Enabled := not(cbRequestWDBid.Properties.Items[cbRequestWDBid.ItemIndex].Value);
  if ContainsText(cbRequestWDBid.Text, 'Yes') then cbNoWDBidReasonID.Clear;
end;

procedure TfrmSelectFloorLineBids.cbAuditCompleteClick(Sender: TObject);
begin
  if not(cbAuditComplete.Enabled) then exit;

  if cbAuditComplete.Checked then
  begin
    datAudit.Insert;
  end
  else
  begin
    datAudit.Cancel;
  end;
end;

procedure TfrmSelectFloorLineBids.cbNoCPBidReasonIDExit(Sender: TObject);
begin
  if Length(cbNoCPBidReasonID.Text) = 0 then
    cbNoCPBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoCPBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectFloorLineBids.cbNoTLBidReasonIDExit(Sender: TObject);
begin
  if Length(cbNoTLBidReasonID.Text) = 0 then
    cbNoTLBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoTLBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectFloorLineBids.cbNoWDBidReasonIDExit(Sender: TObject);
begin
  if Length(cbNoWDBidReasonID.Text) = 0 then
    cbNoWDBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoWDBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectFloorLineBids.cbRequestCPBidExit(Sender: TObject);
begin
  if ContainsText(cbRequestCPBid.Text, 'No') then
  begin
    cbNoCPBidReasonID.Style.Color := $00B3B3FF;
    mCarpetBidComment.Style.Color := $00B3B3FF;
  end
  else
  begin
    cbNoCPBidReasonID.Style.Color := clWindow;
    mCarpetBidComment.Style.Color := clWindow;
  end;

  if not(FRequiredMode) then exit;

  if Length(cbNoCPBidReasonID.Text) = 0 then
    cbNoCPBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoCPBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectFloorLineBids.cbRequestCPBidPropertiesChange(
  Sender: TObject);
begin
  if IsAdmin then exit;
  if Length(VarToStr(cbRequestCPBid.Properties.Items[cbRequestCPBid.ItemIndex].Value)) = 0 then exit;

  cbNoCPBidReasonID.Enabled := not(cbRequestCPBid.Properties.Items[cbRequestCPBid.ItemIndex].Value);
  if ContainsText(cbRequestCPBid.Text, 'Yes') then cbNoCPBidReasonID.Clear;
end;

procedure TfrmSelectFloorLineBids.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datProductLineBids.State in [dsInsert, dsEdit]) or
      (datTile.State in [dsInsert, dsEdit]) or
       (datWood.State in [dsInsert, dsEdit]) or
        (datCarpet.State in [dsInsert, dsEdit]) or
         (datAudit.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      Save
    else
      Cancel;
  end;
end;

procedure TfrmSelectFloorLineBids.FormCreate(Sender: TObject);
begin
  SetStyleDisabled;
  IsAdmin := False;
  FShowTile := True;
  FShowWood := True;
  FShowCarpet := True;
end;

procedure TfrmSelectFloorLineBids.FormShow(Sender: TObject);
begin
  ToolBar1.SetFocus;
  gbAudit.Visible := FIsAudit;

  GetLookups;

  GetJobInfo(FJobID);
  GetProductLineBids(FJobID);
  GetTileInfo(FJobID);
  GetWoodInfo(FJobID);
  GetCarpetInfo(FJobID);
  GetAudit(FJobID);

  pnlTile.CaptionColor := styTile.Color;
  pnlWood.CaptionColor := styWood.Color;
  pnlCarpet.CaptionColor := styCarpet.Color;

  pnlTile.Enabled := FShowTile;
  pnlWood.Enabled := FShowWood;
  pnlCarpet.Enabled := FShowCarpet;
end;

procedure TfrmSelectFloorLineBids.GetAudit(const aJobID: integer);
begin
  datAudit.Close;
  datAudit.Parameters.ParamByName('JobID').Value := aJobID;
  datAudit.Open;
  if datAudit.FieldByName('AuditDate').IsNull then
  begin
    cbAuditComplete.Enabled := True;
    cbAuditComplete.Checked := False;
  end
  else
  begin
    cbAuditComplete.Enabled := False;
    cbAuditComplete.Checked := True;
  end;
end;

procedure TfrmSelectFloorLineBids.GetCarpetInfo(const aJobID: integer);
begin
  datCarpet.Close;
  datCarpet.Parameters.ParamByName('JobID').Value := aJobID;
  datCarpet.Open;
end;

procedure TfrmSelectFloorLineBids.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
  Lockdown;
end;

procedure TfrmSelectFloorLineBids.GetLookups;
begin
  qryNoTLBidReasons.Close;
  qryNoTLBidReasons.Open;
  qryNoWDBidReasons.Close;
  qryNoWDBidReasons.Open;
  qryNoCPBidReasons.Close;
  qryNoCPBidReasons.Open;
end;

procedure TfrmSelectFloorLineBids.GetProductLineBids(const aJobID: integer);
begin
  datProductLineBids.Close;
  datProductLineBids.Parameters.ParamByName('JobID').Value := aJobID;
  datProductLineBids.Open;
end;

procedure TfrmSelectFloorLineBids.GetTileInfo(const aJobID: integer);
begin
  datTile.Close;
  datTile.Parameters.ParamByName('JobID').Value := aJobID;
  datTile.Open;
end;

procedure TfrmSelectFloorLineBids.GetWoodInfo(const aJobID: integer);
begin
  datWood.Close;
  datWood.Parameters.ParamByName('JobID').Value := aJobID;
  datWood.Open;
end;

function TfrmSelectFloorLineBids.HasStyleDisabledProp(AControl: TcxControl): Boolean;
var
  Ctx: TRttiContext;
  Prop: TRttiProperty;
begin
  Prop := Ctx.GetType(aControl.ClassType).GetProperty('StyleDisabled');
  Result := (Prop <> nil) and (Prop.Visibility in [mvPublic, mvPublished]);
end;

procedure TfrmSelectFloorLineBids.Lockdown;
begin
  if datProductLineBids.Active then
  begin
    cbRequestTLBid.Enabled := IsAdmin or not(datProductLineBids.FieldByName('RequestTileBid').AsBoolean);
    cbRequestWDBid.Enabled := IsAdmin or not(datProductLineBids.FieldByName('RequestWoodBid').AsBoolean);
    cbRequestCPBid.Enabled := IsAdmin or not(datProductLineBids.FieldByName('RequestCarpetBid').AsBoolean);
  end;
end;

procedure TfrmSelectFloorLineBids.Save;
begin
  if (datProductLineBids.State in [dsInsert, dsEdit]) then datProductLineBids.Post;
  if (datTile.State in [dsInsert, dsEdit]) then datTile.Post;
  if (datWood.State in [dsInsert, dsEdit]) then datWood.Post;
  if (datCarpet.State in [dsInsert, dsEdit]) then datCarpet.Post;
  if (datAudit.State in [dsInsert, dsEdit]) then datAudit.Post;

  if (datProductLineBids.FieldByName('RequestTileBid').AsBoolean) then
  begin
    cbRequestTLBid.Enabled := False;
    cbNoTLBidReasonID.Enabled := False;
    mTileBidComment.Enabled := False;
  end;

  if (datProductLineBids.FieldByName('RequestWoodBid').AsBoolean) then
  begin
    cbRequestWDBid.Enabled := False;
    cbNoWDBidReasonID.Enabled := False;
    mWoodBidComment.Enabled := False;
  end;

  if (datProductLineBids.FieldByName('RequestCarpetBid').AsBoolean) then
  begin
    cbRequestCPBid.Enabled := False;
    cbNoCPBidReasonID.Enabled := False;
    mCarpetBidComment.Enabled := False;
  end;
end;

procedure TfrmSelectFloorLineBids.SetStyleDisabled;
var
  I: Integer;
  Ctrl: TcxControl;
begin
  for I := 0 to ComponentCount - 1 do
  begin
    if (components[i] is TcxControl) then
    begin
      Ctrl := (components[i] as TcxControl);
      if HasStyleDisabledProp(Ctrl) then
      begin
        (Ctrl as TcxCustomEdit).StyleDisabled.Color := clBtnFace;
        (Ctrl as TcxCustomEdit).StyleDisabled.TextColor := clWindowText;
      end;
    end;
  end;
end;

end.
