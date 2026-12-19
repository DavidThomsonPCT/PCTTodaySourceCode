unit ufrmSelectProductLineBids;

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
  TfrmSelectProductLineBids = class(TForm)
    pnlAppliance: TJvCaptionPanel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    cbRequestAppBid: TcxDBImageComboBox;
    mApplianceBidComment: TcxDBMemo;
    cbNoAppBidReasonID: TcxDBLookupComboBox;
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
    datAppliance: TADODataSet;
    dsAppliance: TDataSource;
    qryNoSSBidReasons: TADODataSet;
    dsNoSSBidReasons: TDataSource;
    qryNoAppBidReasons: TADODataSet;
    dsNoAppBidReasons: TDataSource;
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
    pnlSolidSurface: TJvCaptionPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    cbRequestSSBid: TcxDBImageComboBox;
    mCounterTopBidComment: TcxDBMemo;
    cbNoSSBidReasonID: TcxDBLookupComboBox;
    datCounterTop: TADODataSet;
    dsCounterTop: TDataSource;
    pnlDesignService: TJvCaptionPanel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    cbRequestDSBid: TcxDBImageComboBox;
    mDesignBidComment: TcxDBMemo;
    cbNoDSBidReasonID: TcxDBLookupComboBox;
    datDesign: TADODataSet;
    qryNoDSBidReasons: TADODataSet;
    dsDesign: TDataSource;
    dsNoDSBidReasons: TDataSource;
    pnlWindowCovering: TJvCaptionPanel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    cbRequestWCBid: TcxDBImageComboBox;
    mWindowBidComment: TcxDBMemo;
    cbNoWCBidReasonID: TcxDBLookupComboBox;
    datWindow: TADODataSet;
    dsWindow: TDataSource;
    qryNoWCBidReasons: TADODataSet;
    dsNoWCBidReasons: TDataSource;
    styFlooring: TcxStyle;
    pnlFlooring: TJvCaptionPanel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    cbRequestFLBid: TcxDBImageComboBox;
    mFloorBidComment: TcxDBMemo;
    cbNoFLBidReasonID: TcxDBLookupComboBox;
    datFloor: TADODataSet;
    qryNoFLBidReasons: TADODataSet;
    dsFloor: TDataSource;
    dsNoFLBidReasons: TDataSource;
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
    qryProductSalesReps: TADODataSet;
    procedure datApplianceNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cbRequestApplianceBidPropertiesChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edtRequestDSBidPropertiesChange(Sender: TObject);
    procedure edtRequestWCBidPropertiesChange(Sender: TObject);
    procedure edtRequestSSBidPropertiesChange(Sender: TObject);
    procedure cbRequestFloorBidPropertiesChange(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure cbRequestAppBidExit(Sender: TObject);
    procedure cbRequestSSBidExit(Sender: TObject);
    procedure cbRequestFLBidExit(Sender: TObject);
    procedure cbRequestDSBidExit(Sender: TObject);
    procedure cbRequestWCBidExit(Sender: TObject);
    procedure cbNoAppBidReasonIDExit(Sender: TObject);
    procedure cbNoSSBidReasonIDExit(Sender: TObject);
    procedure cbNoFLBidReasonIDExit(Sender: TObject);
    procedure cbNoDSBidReasonIDExit(Sender: TObject);
    procedure cbNoWCBidReasonIDExit(Sender: TObject);
    procedure datProductLineBidsAfterPost(DataSet: TDataSet);
    procedure datProductLineBidsBeforePost(DataSet: TDataSet);
    procedure datProductLineBidsNewRecord(DataSet: TDataSet);
    procedure datProductLineBidsAfterOpen(DataSet: TDataSet);
    procedure cbAuditCompleteClick(Sender: TObject);
    procedure datAuditNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    FJobID: integer;
    FUserID: string;
    FShowAppliance: boolean;
    FShowDesign: boolean;
    FShowWindow: boolean;
    FShowCounterTop: boolean;
    FShowFloor: boolean;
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
    procedure GetApplianceInfo(const aJobID: integer);
    procedure GetSolidSurfaceInfo(const aJobID: integer);
    procedure GetFlooringInfo(const aJobID: integer);
    procedure GetDesignServiceInfo(const aJobID: integer);
    procedure GetWindowCoveringInfo(const aJobID: integer);
    procedure Save;
    Procedure Cancel;
    procedure SetStyleDisabled;
    function HasStyleDisabledProp(AControl: TcxControl): Boolean;
    procedure Lockdown;
    procedure GetProductSalesReps(const aSalesRep:string);
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
    property ShowAppliance: boolean read FShowAppliance write FShowAppliance;
    property ShowCounterTop: boolean read FShowCounterTop write FShowCounterTop;
    property ShowDesign: boolean read FShowDesign write FShowDesign;
    property ShowWindow: boolean read FShowWindow write FShowWindow;
    property ShowFloor: boolean read FShowFloor write FShowFloor;
    property ShowTile: boolean read FShowTile write FShowTile;
    property ShowWood: boolean read FShowWood write FShowWood;
    property ShowCarpet: boolean read FShowCarpet write FShowCarpet;
    property RequiredMode: boolean read FRequiredMode write FRequiredMode;
    property IsAudit: boolean read FIsAudit write FIsAudit;
  end;

var
  frmSelectProductLineBids: TfrmSelectProductLineBids;

implementation

{$R *.dfm}

uses udmJobDataEntry;

procedure TfrmSelectProductLineBids.acCancelExecute(Sender: TObject);
begin
  Cancel;
end;

procedure TfrmSelectProductLineBids.acSaveExecute(Sender: TObject);
begin
  Save;
end;

procedure TfrmSelectProductLineBids.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datProductLineBids.Active) and (datProductLineBids.State in [dsInsert, dsEdit])) or
     ((datAppliance.Active) and (datAppliance.State in [dsInsert, dsEdit])) or
      ((datCounterTop.Active) and (datCounterTop.State in [dsInsert, dsEdit])) or
       ((datFloor.Active) and (datFloor.State in [dsInsert, dsEdit])) or
        ((datDesign.Active) and (datDesign.State in [dsInsert, dsEdit])) or
         ((datWindow.Active) and (datWindow.State in [dsInsert, dsEdit])) or
          ((datAudit.Active) and (datAudit.State in [dsInsert, dsEdit]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSelectProductLineBids.btnAdminClick(Sender: TObject);
begin
  IsAdmin := btnAdmin.Down;
  LockDown;
end;

procedure TfrmSelectProductLineBids.Cancel;
begin
  if (datProductLineBids.State in [dsInsert, dsEdit]) then datProductLineBids.Cancel;
  if (datAppliance.State in [dsInsert, dsEdit]) then datAppliance.Cancel;
  if (datCounterTop.State in [dsInsert, dsEdit]) then datCounterTop.Cancel;
  if (datFloor.State in [dsInsert, dsEdit]) then datFloor.Cancel;
  if (datDesign.State in [dsInsert, dsEdit]) then datDesign.Cancel;
  if (datWindow.State in [dsInsert, dsEdit]) then datWindow.Cancel;
  if (datAudit.State in [dsInsert, dsEdit]) then datAudit.Cancel;
  cbAuditComplete.Checked := False;
end;

procedure TfrmSelectProductLineBids.datApplianceNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedIn_By').AsString := FUserID;
  DataSet.FieldByName('LoggedIn_Date').AsDateTime := Now;
  DataSet.FieldByName('AccountManagerID').AsInteger := qryJobInfo.FieldByName('AccountManagerID').AsInteger;
  if DataSet.Name = 'datAppliance' then
    DataSet.FieldByName('SalesRep').AsString := qryProductSalesReps.FieldByName('ApplianceRep').AsString;
  if DataSet.Name = 'datCounterTop' then
    DataSet.FieldByName('SalesRep').AsString := qryProductSalesReps.FieldByName('CounterTopRep').AsString;
  if DataSet.Name = 'datFloor' then
    DataSet.FieldByName('SalesRep').AsString := qryProductSalesReps.FieldByName('FloorRep').AsString;
  if DataSet.Name = 'datDesign' then
    DataSet.FieldByName('SalesRep').AsString := qryProductSalesReps.FieldByName('DesignRep').AsString;
  if DataSet.Name = 'datWindow' then
    DataSet.FieldByName('SalesRep').AsString := qryProductSalesReps.FieldByName('WindowRep').AsString;
end;

procedure TfrmSelectProductLineBids.datAuditNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('AuditBy').AsString := FUserID;
  DataSet.FieldByName('AuditDate').AsDateTime := Now;
end;

procedure TfrmSelectProductLineBids.datProductLineBidsAfterOpen(
  DataSet: TDataSet);
begin
  if (DataSet.FieldByName('RequestApplianceBid').AsBoolean) then
  begin
    cbRequestAppBid.Enabled := False;
    cbNoAppBidReasonID.Enabled := False;
//    mApplianceBidComment.Enabled := False;
    mApplianceBidComment.Properties.ReadOnly := True;
    if mApplianceBidComment.Properties.ReadOnly then
      mApplianceBidComment.Style.Color := clbtnFace
    else
      mApplianceBidComment.Style.Color := clWindow;
  end;

  if (DataSet.FieldByName('RequestCounterTopBid').AsBoolean) then
  begin
    cbRequestSSBid.Enabled := False;
    cbNoSSBidReasonID.Enabled := False;
//    mCounterTopBidComment.Enabled := False;
    mCounterTopBidComment.Properties.ReadOnly := True;
    mCounterTopBidComment.Properties.ReadOnly := True;
    if mCounterTopBidComment.Properties.ReadOnly then
      mCounterTopBidComment.Style.Color := clbtnFace
    else
      mCounterTopBidComment.Style.Color := clWindow;
  end;

  if (DataSet.FieldByName('RequestFloorBid').AsBoolean) then
  begin
    cbRequestFLBid.Enabled := False;
    cbNoFLBidReasonID.Enabled := False;
//    mFloorBidComment.Enabled := False;
    mFloorBidComment.Properties.ReadOnly := True;
    mFloorBidComment.Properties.ReadOnly := True;
    if mFloorBidComment.Properties.ReadOnly then
      mFloorBidComment.Style.Color := clbtnFace
    else
      mFloorBidComment.Style.Color := clWindow;
  end;

  if (DataSet.FieldByName('RequestDesignBid').AsBoolean) then
  begin
    cbRequestDSBid.Enabled := False;
    cbNoDSBidReasonID.Enabled := False;
//    mDesignBidComment.Enabled := False;
    mDesignBidComment.Properties.ReadOnly := True;
    mDesignBidComment.Properties.ReadOnly := True;
    if mDesignBidComment.Properties.ReadOnly then
      mDesignBidComment.Style.Color := clbtnFace
    else
      mDesignBidComment.Style.Color := clWindow;
  end;

  if (DataSet.FieldByName('RequestWindowBid').AsBoolean) then
  begin
    cbRequestWCBid.Enabled := False;
    cbNoWCBidReasonID.Enabled := False;
//    mWindowBidComment.Enabled := False;
    mWindowBidComment.Properties.ReadOnly := True;
    if mWindowBidComment.Properties.ReadOnly then
      mWindowBidComment.Style.Color := clbtnFace
    else
      mWindowBidComment.Style.Color := clWindow;
  end;
end;

procedure TfrmSelectProductLineBids.datProductLineBidsAfterPost(
  DataSet: TDataSet);
begin
  if (datProductLineBids.State in [dsInsert, dsEdit]) then datProductLineBids.Post;
  if (datAppliance.State in [dsInsert, dsEdit]) then datAppliance.Post;
  if (datCounterTop.State in [dsInsert, dsEdit]) then datCounterTop.Post;
  if (datFloor.State in [dsInsert, dsEdit]) then datFloor.Post;
  if (datDesign.State in [dsInsert, dsEdit]) then datDesign.Post;
  if (datWindow.State in [dsInsert, dsEdit]) then datWindow.Post;

  if (DataSet.FieldByName('RequestApplianceBid').AsBoolean) and (datAppliance.RecordCount = 0) then
    datAppliance.Insert;

  if (DataSet.FieldByName('RequestCounterTopBid').AsBoolean) and (datCounterTop.RecordCount = 0) then
    datCounterTop.Insert;

  if (DataSet.FieldByName('RequestFloorBid').AsBoolean) and (datFloor.RecordCount = 0) then
    datFloor.Insert;

  if (DataSet.FieldByName('RequestDesignBid').AsBoolean) and (datDesign.RecordCount = 0) then
    datDesign.Insert;

  if (DataSet.FieldByName('RequestWindowBid').AsBoolean) and (datWindow.RecordCount = 0) then
    datWindow.Insert;

  Save;
end;

procedure TfrmSelectProductLineBids.datProductLineBidsBeforePost(
  DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('RequestApplianceBid').IsNull) and
      not(DataSet.FieldByName('RequestApplianceBid').AsBoolean) then
  begin
    if DataSet.FieldByName('NoApplianceBidReasonID').IsNull then
    begin
      MessageDlg('Please select a reason for no Appliance bid.', mtError, [mbOK], 0);
      cbNoAppBidReasonID.SetFocus;
      Abort;
    end;
  end;

//  if (mApplianceBidComment.Enabled) and not(DataSet.FieldByName('RequestApplianceBid').IsNull) and
//    (Length(DataSet.FieldByName('ApplianceBidComment').AsString) < 3) then
//  begin
//    MessageDlg('Please enter some comments for Appliance bid.', mtError, [mbOK], 0);
//    mApplianceBidComment.SetFocus;
//    Abort;
//  end;

  if not(DataSet.FieldByName('RequestCounterTopBid').IsNull) and
      not(DataSet.FieldByName('RequestCounterTopBid').AsBoolean) then
  begin
    if DataSet.FieldByName('NoCounterTopBidReasonID').IsNull then
    begin
      MessageDlg('Please select a reason for no Solid Surface bid.', mtError, [mbOK], 0);
      cbNoSSBidReasonID.SetFocus;
      Abort;
    end;
  end;

//  if (mCounterTopBidComment.Enabled) and not(DataSet.FieldByName('RequestCounterTopBid').IsNull) and
//    (Length(DataSet.FieldByName('CounterTopBidComment').AsString) < 3) then
//  begin
//    MessageDlg('Please enter some comments for Solid Surface bid.', mtError, [mbOK], 0);
//    mCounterTopBidComment.SetFocus;
//    Abort;
//  end;

  if not(DataSet.FieldByName('RequestDesignBid').IsNull) and
      not(DataSet.FieldByName('RequestDesignBid').AsBoolean) then
  begin
    if DataSet.FieldByName('NoDesignBidReasonID').IsNull then
    begin
      MessageDlg('Please select a reason for no Design Service bid.', mtError, [mbOK], 0);
      cbNoDSBidReasonID.SetFocus;
      Abort;
    end;
  end;

//  if (mDesignBidComment.Enabled) and not(DataSet.FieldByName('RequestDesignBid').IsNull) and
//    (Length(DataSet.FieldByName('DesignBidComment').AsString) < 3) then
//  begin
//    MessageDlg('Please enter some comments for Design Service bid.', mtError, [mbOK], 0);
//    mDesignBidComment.SetFocus;
//    Abort;
//  end;

  if not(DataSet.FieldByName('RequestWindowBid').IsNull) and
      not(DataSet.FieldByName('RequestWindowBid').AsBoolean) then
  begin
    if DataSet.FieldByName('NoWindowBidReasonID').IsNull then
    begin
      MessageDlg('Please select a reason for no Window Covering bid.', mtError, [mbOK], 0);
      cbNoWCBidReasonID.SetFocus;
      Abort;
    end;
  end;

//  if (mWindowBidComment.Enabled) and not(DataSet.FieldByName('RequestWindowBid').IsNull) and
//    (Length(DataSet.FieldByName('WindowBidComment').AsString) < 3) then
//  begin
//    MessageDlg('Please enter some comments for Window Covering bid.', mtError, [mbOK], 0);
//    mWindowBidComment.SetFocus;
//    Abort;
//  end;

  if not(DataSet.FieldByName('RequestFloorBid').IsNull) and
      not(DataSet.FieldByName('RequestFloorBid').AsBoolean) then
  begin
    if DataSet.FieldByName('NoFloorBidReasonID').IsNull then
    begin
      MessageDlg('Please select a reason for no Flooring bid.', mtError, [mbOK], 0);
      cbNoFLBidReasonID.SetFocus;
      Abort;
    end;
  end;

//  if (mFloorBidComment.Enabled) and not(DataSet.FieldByName('RequestFloorBid').IsNull) and
//    (Length(DataSet.FieldByName('FloorBidComment').AsString) < 3) then
//  begin
//    MessageDlg('Please enter some comments for Flooring bid.', mtError, [mbOK], 0);
//    mFloorBidComment.SetFocus;
//    Abort;
//  end;

  if DataSet.FieldByName('RequestApplianceBid').AsBoolean then
  begin
    DataSet.FieldByName('NoApplianceBidReasonID').Clear;
  end;
  if DataSet.FieldByName('RequestCounterTopBid').AsBoolean then
  begin
    DataSet.FieldByName('NoCounterTopBidReasonID').Clear;
  end;
  if DataSet.FieldByName('RequestDesignBid').AsBoolean then
  begin
    DataSet.FieldByName('NoDesignBidReasonID').Clear;
  end;
  if DataSet.FieldByName('RequestDesignBid').AsBoolean then
  begin
    DataSet.FieldByName('NoDesignBidReasonID').Clear;
  end;
  if DataSet.FieldByName('RequestFloorBid').AsBoolean then
  begin
    DataSet.FieldByName('NoFloorBidReasonID').Clear;
  end;
end;

procedure TfrmSelectProductLineBids.datProductLineBidsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmSelectProductLineBids.cbRequestFLBidExit(Sender: TObject);
begin
  if ContainsText(cbRequestFLBid.Text, 'No') then
  begin
    cbNoFLBidReasonID.Style.Color := $00B3B3FF;
    mFloorBidComment.Style.Color := $00B3B3FF;
  end
  else
  begin
    cbNoFLBidReasonID.Style.Color := clWindow;
    mFloorBidComment.Style.Color := clWindow;
  end;

  if not(FRequiredMode) then exit;

  if Length(cbNoFLBidReasonID.Text) = 0 then
    cbNoFLBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoFLBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectProductLineBids.cbRequestFloorBidPropertiesChange(Sender: TObject);
begin
  if IsAdmin then exit;
  if Length(VarToStr(cbRequestFLBid.Properties.Items[cbRequestFLBid.ItemIndex].Value)) = 0 then exit;

  cbNoFLBidReasonID.Enabled := not(cbRequestFLBid.Properties.Items[cbRequestFLBid.ItemIndex].Value);
  if ContainsText(cbRequestFLBid.Text, 'Yes') then cbNoFLBidReasonID.Clear;
end;

procedure TfrmSelectProductLineBids.cbRequestSSBidExit(Sender: TObject);
begin
  if ContainsText(cbRequestSSBid.Text, 'No') then
  begin
    cbNoSSBidReasonID.Style.Color := $00B3B3FF;
    mCounterTopBidComment.Style.Color := $00B3B3FF;
  end
  else
  begin
    cbNoSSBidReasonID.Style.Color := clWindow;
    mCounterTopBidComment.Style.Color := clWindow;
  end;

  if not(FRequiredMode) then exit;

  if Length(cbNoSSBidReasonID.Text) = 0 then
    cbNoSSBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoSSBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectProductLineBids.cbRequestWCBidExit(Sender: TObject);
begin
  if ContainsText(cbRequestWCBid.Text, 'No') then
  begin
    cbNoWCBidReasonID.Style.Color := $00B3B3FF;
    mWindowBidComment.Style.Color := $00B3B3FF;
  end
  else
  begin
    cbNoWCBidReasonID.Style.Color := clWindow;
    mWindowBidComment.Style.Color := clWindow;
  end;

  if not(FRequiredMode) then exit;

  if Length(cbNoWCBidReasonID.Text) = 0 then
    cbNoWCBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoWCBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectProductLineBids.cbAuditCompleteClick(Sender: TObject);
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

procedure TfrmSelectProductLineBids.cbNoAppBidReasonIDExit(Sender: TObject);
begin
  if Length(cbNoAppBidReasonID.Text) = 0 then
    cbNoAppBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoAppBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectProductLineBids.cbNoDSBidReasonIDExit(Sender: TObject);
begin
  if Length(cbNoDSBidReasonID.Text) = 0 then
    cbNoDSBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoDSBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectProductLineBids.cbNoFLBidReasonIDExit(Sender: TObject);
begin
  if Length(cbNoFLBidReasonID.Text) = 0 then
    cbNoFLBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoFLBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectProductLineBids.cbNoSSBidReasonIDExit(Sender: TObject);
begin
  if Length(cbNoSSBidReasonID.Text) = 0 then
    cbNoSSBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoSSBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectProductLineBids.cbNoWCBidReasonIDExit(Sender: TObject);
begin
  if Length(cbNoWCBidReasonID.Text) = 0 then
    cbNoWCBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoWCBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectProductLineBids.cbRequestAppBidExit(Sender: TObject);
begin
  if ContainsText(cbRequestAppBid.Text, 'No') then
  begin
    cbNoAppBidReasonID.Style.Color := $00B3B3FF;
    mApplianceBidComment.Style.Color := $00B3B3FF;
  end
  else
  begin
    cbNoAppBidReasonID.Style.Color := clWindow;
    mApplianceBidComment.Style.Color := clWindow;
  end;

  if not(FRequiredMode) then exit;

  if Length(cbNoAppBidReasonID.Text) = 0 then
    cbNoAppBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoAppBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectProductLineBids.cbRequestApplianceBidPropertiesChange(
  Sender: TObject);
begin
  if IsAdmin then exit;
  if Length(VarToStr(cbRequestAppBid.Properties.Items[cbRequestAppBid.ItemIndex].Value)) = 0 then exit;

  cbNoAppBidReasonID.Enabled := not(cbRequestAppBid.Properties.Items[cbRequestAppBid.ItemIndex].Value);
  if ContainsText(cbRequestAppBid.Text, 'Yes') then cbNoAppBidReasonID.Clear;
end;

procedure TfrmSelectProductLineBids.cbRequestDSBidExit(Sender: TObject);
begin
  if ContainsText(cbRequestDSBid.Text, 'No') then
  begin
    cbNoDSBidReasonID.Style.Color := $00B3B3FF;
    mDesignBidComment.Style.Color := $00B3B3FF;
  end
  else
  begin
    cbNoDSBidReasonID.Style.Color := clWindow;
    mDesignBidComment.Style.Color := clWindow;
  end;

  if not(FRequiredMode) then exit;

  if Length(cbNoDSBidReasonID.Text) = 0 then
    cbNoDSBidReasonID.Style.Color := $00B3B3FF
  else
    cbNoDSBidReasonID.Style.Color := clWindow;
end;

procedure TfrmSelectProductLineBids.edtRequestDSBidPropertiesChange(Sender: TObject);
begin
  if IsAdmin then exit;
  if Length(VarToStr(cbRequestDSBid.Properties.Items[cbRequestDSBid.ItemIndex].Value)) = 0 then exit;

  cbNoDSBidReasonID.Enabled := not(cbRequestDSBid.Properties.Items[cbRequestDSBid.ItemIndex].Value);
  if ContainsText(cbRequestDSBid.Text, 'Yes') then cbNoDSBidReasonID.Clear;
end;

procedure TfrmSelectProductLineBids.edtRequestSSBidPropertiesChange(Sender: TObject);
begin
  if IsAdmin then exit;
  if Length(VarToStr(cbRequestSSBid.Properties.Items[cbRequestSSBid.ItemIndex].Value)) = 0 then exit;

  cbNoSSBidReasonID.Enabled := not(cbRequestSSBid.Properties.Items[cbRequestSSBid.ItemIndex].Value);
  if ContainsText(cbRequestSSBid.Text, 'Yes') then cbNoSSBidReasonID.Clear;
end;

procedure TfrmSelectProductLineBids.edtRequestWCBidPropertiesChange(Sender: TObject);
begin
  if IsAdmin then exit;
  if Length(VarToStr(cbRequestWCBid.Properties.Items[cbRequestWCBid.ItemIndex].Value)) = 0 then exit;

  cbNoWCBidReasonID.Enabled := not(cbRequestWCBid.Properties.Items[cbRequestWCBid.ItemIndex].Value);
  if ContainsText(cbRequestWCBid.Text, 'Yes') then cbNoWCBidReasonID.Clear;
end;

procedure TfrmSelectProductLineBids.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datProductLineBids.State in [dsInsert, dsEdit]) or
      (datAppliance.State in [dsInsert, dsEdit]) or
       (datCounterTop.State in [dsInsert, dsEdit]) or
        (datFloor.State in [dsInsert, dsEdit]) or
         (datDesign.State in [dsInsert, dsEdit]) or
          (datWindow.State in [dsInsert, dsEdit]) or
           (datAudit.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      Save
    else
      Cancel;
  end;
end;

procedure TfrmSelectProductLineBids.FormCreate(Sender: TObject);
begin
  SetStyleDisabled;
  IsAdmin := False;

  FShowAppliance := True;
  FShowCounterTop := True;
  FShowDesign := True;
  FShowWindow := True;
  FShowFloor := True;
end;

procedure TfrmSelectProductLineBids.FormShow(Sender: TObject);
begin
  ToolBar1.SetFocus;
  gbAudit.Visible := FIsAudit;

  GetJobInfo(FJobID);
  GetProductLineBids(FJobID);
  GetApplianceInfo(FJobID);
  GetSolidSurfaceInfo(FJobID);
  GetDesignServiceInfo(FJobID);
  GetWindowCoveringInfo(FJobID);
  GetFlooringInfo(FJobID);
  GetAudit(FJobID);

  if FRequiredMode then
  begin
    if Length(cbRequestAppBid.Text) = 0 then
      cbRequestAppBid.Style.Color := $00B3B3FF
    else
      cbRequestAppBid.Style.Color := clWindow;

    if Length(cbRequestSSBid.Text) = 0 then
      cbRequestSSBid.Style.Color := $00B3B3FF
    else
      cbRequestSSBid.Style.Color := clWindow;
  end;

  pnlAppliance.CaptionColor := styAppliances.Color;
  pnlSolidSurface.CaptionColor := stySolidSurface.Color;
  pnlFlooring.CaptionColor := styFlooring.Color;
  pnlDesignService.CaptionColor := styDesignService.Color;
  pnlWindowCovering.CaptionColor := styWindow.Color;

  pnlAppliance.Enabled := FShowAppliance;
  pnlSolidSurface.Enabled := FShowCounterTop;
  pnlFlooring.Enabled := FShowFloor;
  pnlDesignService.Enabled := FShowDesign;
  pnlWindowCovering.Enabled := FShowWindow;
end;

procedure TfrmSelectProductLineBids.GetApplianceInfo(const aJobID: integer);
begin
  qryNoAppBidReasons.Close;
  qryNoAppBidReasons.Open;

  datAppliance.Close;
  datAppliance.Parameters.ParamByName('JobID').Value := aJobID;
  datAppliance.Open;
end;

procedure TfrmSelectProductLineBids.GetAudit(const aJobID: integer);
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

procedure TfrmSelectProductLineBids.GetDesignServiceInfo(const aJobID: integer);
begin
  qryNoDSBidReasons.Close;
  qryNoDSBidReasons.Open;

  datDesign.Close;
  datDesign.Parameters.ParamByName('JobID').Value := aJobID;
  datDesign.Open;
end;

procedure TfrmSelectProductLineBids.GetFlooringInfo(const aJobID: integer);
begin
  qryNoFLBidReasons.Close;
  qryNoFLBidReasons.Open;

  datFloor.Close;
  datFloor.Parameters.ParamByName('JobID').Value := aJobID;
  datFloor.Open;
end;

procedure TfrmSelectProductLineBids.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
  GetProductSalesReps(qryJobInfo.FieldByName('Sales_Initial').AsString);
  Lockdown;
end;

procedure TfrmSelectProductLineBids.GetProductLineBids(const aJobID: integer);
begin
  datProductLineBids.Close;
  datProductLineBids.Parameters.ParamByName('JobID').Value := aJobID;
  datProductLineBids.Open;
end;

procedure TfrmSelectProductLineBids.GetProductSalesReps(
  const aSalesRep: string);
begin
  qryProductSalesReps.Close;
  qryProductSalesReps.Parameters.ParamByName('SalesRep').Value := aSalesRep;
  qryProductSalesReps.Open;
end;

procedure TfrmSelectProductLineBids.GetSolidSurfaceInfo(const aJobID: integer);
begin
  qryNoSSBidReasons.Close;
  qryNoSSBidReasons.Open;

  datCounterTop.Close;
  datCounterTop.Parameters.ParamByName('JobID').Value := aJobID;
  datCounterTop.Open;
end;

procedure TfrmSelectProductLineBids.GetWindowCoveringInfo(const aJobID: integer);
begin
  qryNoWCBidReasons.Close;
  qryNoWCBidReasons.Open;

  datWindow.Close;
  datWindow.Parameters.ParamByName('JobID').Value := aJobID;
  datWindow.Open;
end;

function TfrmSelectProductLineBids.HasStyleDisabledProp(AControl: TcxControl): Boolean;
var
  Ctx: TRttiContext;
  Prop: TRttiProperty;
begin
  Prop := Ctx.GetType(aControl.ClassType).GetProperty('StyleDisabled');
  Result := (Prop <> nil) and (Prop.Visibility in [mvPublic, mvPublished]);
end;

procedure TfrmSelectProductLineBids.Lockdown;
begin
  if datProductLineBids.Active then
  begin
    cbRequestAppBid.Enabled := IsAdmin or not(datProductLineBids.FieldByName('RequestApplianceBid').AsBoolean);
    cbRequestSSBid.Enabled := IsAdmin or not(datProductLineBids.FieldByName('RequestCounterTopBid').AsBoolean);
    cbRequestDSBid.Enabled := IsAdmin or not(datProductLineBids.FieldByName('RequestDesignBid').AsBoolean);
    cbRequestFLBid.Enabled := IsAdmin or not(datProductLineBids.FieldByName('RequestFloorBid').AsBoolean);
    cbRequestWCBid.Enabled := IsAdmin or not(datProductLineBids.FieldByName('RequestWindowBid').AsBoolean);
  end;
end;

procedure TfrmSelectProductLineBids.Save;
begin
  if (datProductLineBids.State in [dsInsert, dsEdit]) then datProductLineBids.Post;
  if (datAppliance.State in [dsInsert, dsEdit]) then datAppliance.Post;
  if (datCounterTop.State in [dsInsert, dsEdit]) then datCounterTop.Post;
  if (datFloor.State in [dsInsert, dsEdit]) then datFloor.Post;
  if (datDesign.State in [dsInsert, dsEdit]) then datDesign.Post;
  if (datWindow.State in [dsInsert, dsEdit]) then datWindow.Post;
  if (datAudit.State in [dsInsert, dsEdit]) then datAudit.Post;

  if (datProductLineBids.FieldByName('RequestApplianceBid').AsBoolean) then
  begin
    cbRequestAppBid.Enabled := False;
    cbNoAppBidReasonID.Enabled := False;
    mApplianceBidComment.Enabled := False;
  end;

  if (datProductLineBids.FieldByName('RequestCounterTopBid').AsBoolean) then
  begin
    cbRequestSSBid.Enabled := False;
    cbNoSSBidReasonID.Enabled := False;
    mCounterTopBidComment.Enabled := False;
  end;

  if (datProductLineBids.FieldByName('RequestFloorBid').AsBoolean) then
  begin
    cbRequestFLBid.Enabled := False;
    cbNoFLBidReasonID.Enabled := False;
    mFloorBidComment.Enabled := False;
  end;

  if (datProductLineBids.FieldByName('RequestDesignBid').AsBoolean) then
  begin
    cbRequestDSBid.Enabled := False;
    cbNoDSBidReasonID.Enabled := False;
    mDesignBidComment.Enabled := False;
  end;

  if (datProductLineBids.FieldByName('RequestWindowBid').AsBoolean) then
  begin
    cbRequestWCBid.Enabled := False;
    cbNoWCBidReasonID.Enabled := False;
    mWindowBidComment.Enabled := False;
  end;

end;

procedure TfrmSelectProductLineBids.SetStyleDisabled;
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
