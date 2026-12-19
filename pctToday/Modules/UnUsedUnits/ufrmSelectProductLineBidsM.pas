unit ufrmSelectProductLineBidsM;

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
  Vcl.DBGrids, System.TypInfo, System.Rtti;

type
  TfrmSelectProductLineBidsM = class(TForm)
    pnlAppliance: TJvCaptionPanel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    cbRequestAppBid: TcxDBImageComboBox;
    mReasonForNoApplianceBid: TcxDBMemo;
    cbNoAppBidReasonID: TcxDBLookupComboBox;
    qryAppSalesReps: TADODataSet;
    dsAppSalesReps: TDataSource;
    cbSalesRepApp: TcxDBLookupComboBox;
    Label3: TLabel;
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
    mReasonForNoCounterTopBid: TcxDBMemo;
    cbNoSSBidReasonID: TcxDBLookupComboBox;
    cbSalesRepSS: TcxDBLookupComboBox;
    qrySSSalesReps: TADODataSet;
    dsSSSalesReps: TDataSource;
    pnlDesignService: TJvCaptionPanel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    cbRequestDSBid: TcxDBImageComboBox;
    mReasonForNoDesignBid: TcxDBMemo;
    cbNoDSBidReasonID: TcxDBLookupComboBox;
    cbSalesRepDS: TcxDBLookupComboBox;
    qryNoDSBidReasons: TADODataSet;
    qryDSSalesReps: TADODataSet;
    dsNoDSBidReasons: TDataSource;
    dsDSSalesReps: TDataSource;
    pnlWindowCovering: TJvCaptionPanel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    cbRequestWCBid: TcxDBImageComboBox;
    mReasonForNoWindowBid: TcxDBMemo;
    cbNoWCBidReasonID: TcxDBLookupComboBox;
    cbSalesRepWC: TcxDBLookupComboBox;
    qryNoWCBidReasons: TADODataSet;
    dsNoWCBidReasons: TDataSource;
    qryWCSalesReps: TADODataSet;
    dsWCSalesReps: TDataSource;
    styFlooring: TcxStyle;
    pnlFlooring: TJvCaptionPanel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    cbRequestFLBid: TcxDBImageComboBox;
    mReasonForNoFloorBid: TcxDBMemo;
    cbNoFLBidReasonID: TcxDBLookupComboBox;
    cbSalesRepFL: TcxDBLookupComboBox;
    qryNoFLBidReasons: TADODataSet;
    qryFLSalesReps: TADODataSet;
    dsNoFLBidReasons: TDataSource;
    dsFLSalesReps: TDataSource;
    cbRequestTileBid: TcxDBImageComboBox;
    cbRequestCarpetBid: TcxDBImageComboBox;
    cbRequestWoodBid: TcxDBImageComboBox;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    ToolButton1: TToolButton;
    mAppliance: TdxMemData;
    dsAppliance: TDataSource;
    mApplianceRequestApplianceBid: TBooleanField;
    mApplianceNoApplianceBidReasonID: TIntegerField;
    mApplianceReasonForNoApplianceBid: TStringField;
    mApplianceSalesRep: TStringField;
    mCounterTop: TdxMemData;
    dsCounterTop: TDataSource;
    mCounterTopRequestCounterTopBid: TBooleanField;
    mCounterTopNoCounterTopBidReasonID: TIntegerField;
    mCounterTopReasonForNoCounterTopBid: TStringField;
    mCounterTopSalesRep: TStringField;
    mDesign: TdxMemData;
    dsDesign: TDataSource;
    mDesignRequestDesignBid: TBooleanField;
    mDesignNoDesignBidReasonID: TIntegerField;
    mDesignReasonForNoDesignBid: TStringField;
    mDesignSalesRep: TStringField;
    mWindow: TdxMemData;
    dsWindow: TDataSource;
    mWindowRequestWindowBid: TBooleanField;
    mWindowNoWindowBidReasonID: TIntegerField;
    mWindowReasonForNoWindowBid: TStringField;
    mWindowSalesRep: TStringField;
    mFloor: TdxMemData;
    dsFloor: TDataSource;
    mFloorRequestFloorBid: TBooleanField;
    mFloorNoFloorBidReasonID: TIntegerField;
    mFloorReasonForNoFloorBid: TStringField;
    mFloorSalesRep: TStringField;
    mFloorRequestTileBid: TBooleanField;
    mFloorRequestCarpetBid: TBooleanField;
    mFloorRequestWoodBid: TBooleanField;
    cmdAppliance: TADOCommand;
    cmdCounterTop: TADOCommand;
    cmdDesign: TADOCommand;
    cmdWindow: TADOCommand;
    cmdFloor: TADOCommand;
    Label1: TLabel;
    Label2: TLabel;
    Label7: TLabel;
    Label11: TLabel;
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
    procedure mApplianceBeforePost(DataSet: TDataSet);
    procedure mCounterTopBeforePost(DataSet: TDataSet);
    procedure mDesignBeforePost(DataSet: TDataSet);
    procedure mWindowBeforePost(DataSet: TDataSet);
    procedure mFloorBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    FUserID: string;
    procedure GetApplianceInfo();
    procedure GetSolidSurfaceInfo();
    procedure GetFlooringInfo();
    procedure GetDesignServiceInfo();
    procedure GetWindowCoveringInfo();
    procedure SetUserID(const Value: string);
    procedure SetStyleDisabled;
    function HasStyleDisabledProp(AControl: TcxControl): Boolean;
    procedure Save;
    procedure Cancel;
  public
    { Public declarations }
    property UserID: string read FUserID write SetUserID;
    procedure UpdateDatabase(const aJobID: integer);
  end;

var
  frmSelectProductLineBidsM: TfrmSelectProductLineBidsM;

implementation

{$R *.dfm}

uses udmPctToday;


procedure TfrmSelectProductLineBidsM.acCancelExecute(Sender: TObject);
begin
  Cancel;
end;

procedure TfrmSelectProductLineBidsM.acSaveExecute(Sender: TObject);
begin
  Save;
end;

procedure TfrmSelectProductLineBidsM.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
     ((mAppliance.Active) and (mAppliance.State in [dsInsert, dsEdit])) or
      ((mCounterTop.Active) and (mCounterTop.State in [dsInsert, dsEdit])) or
       ((mDesign.Active) and (mDesign.State in [dsInsert, dsEdit])) or
        ((mWindow.Active) and (mWindow.State in [dsInsert, dsEdit])) or
          ((mFloor.Active) and (mFloor.State in [dsInsert, dsEdit]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSelectProductLineBidsM.Cancel;
begin
  if (mAppliance.State in [dsInsert, dsEdit]) then mAppliance.Cancel;
  if (mCounterTop.State in [dsInsert, dsEdit]) then mCounterTop.Cancel;
  if (mDesign.State in [dsInsert, dsEdit]) then mDesign.Cancel;
  if (mWindow.State in [dsInsert, dsEdit]) then mWindow.Cancel;
  if (mFloor.State in [dsInsert, dsEdit]) then mFloor.Cancel;
end;

procedure TfrmSelectProductLineBidsM.cbRequestFloorBidPropertiesChange(Sender: TObject);
begin
  if Length(VarToStr(cbRequestFLBid.Properties.Items[cbRequestFLBid.ItemIndex].Value)) <> 0 then
  begin
    cbSalesRepFL.Enabled := cbRequestFLBid.Properties.Items[cbRequestFLBid.ItemIndex].Value;
    cbNoFLBidReasonID.Enabled := not(cbRequestFLBid.Properties.Items[cbRequestFLBid.ItemIndex].Value);
    mReasonForNoFloorBid.Enabled := not(cbRequestFLBid.Properties.Items[cbRequestFLBid.ItemIndex].Value);
  end;

  if ContainsText(cbRequestFLBid.Text,'Yes') then
  begin
    cbRequestTileBid.Enabled := True;
    cbRequestCarpetBid.Enabled := True;
    cbRequestWoodBid.Enabled := True;
  end
  else
  begin
    cbRequestTileBid.Enabled := False;
    cbRequestCarpetBid.Enabled := False;
    cbRequestWoodBid.Enabled := False;
    cbSalesRepFL.ClearSelection;
  end;
end;

procedure TfrmSelectProductLineBidsM.cbRequestApplianceBidPropertiesChange(
  Sender: TObject);
begin
  if Length(VarToStr(cbRequestAppBid.Properties.Items[cbRequestAppBid.ItemIndex].Value)) = 0 then exit;

  cbSalesRepApp.Enabled := cbRequestAppBid.Properties.Items[cbRequestAppBid.ItemIndex].Value;
  cbNoAppBidReasonID.Enabled := not(cbRequestAppBid.Properties.Items[cbRequestAppBid.ItemIndex].Value);
  mReasonForNoApplianceBid.Enabled := not(cbRequestAppBid.Properties.Items[cbRequestAppBid.ItemIndex].Value);

  if ContainsText(cbRequestAppBid.Text,'No') then cbSalesRepApp.ClearSelection;
end;

procedure TfrmSelectProductLineBidsM.edtRequestDSBidPropertiesChange(Sender: TObject);
begin
  if Length(VarToStr(cbRequestDSBid.Properties.Items[cbRequestDSBid.ItemIndex].Value)) = 0 then exit;

  cbSalesRepDS.Enabled := cbRequestDSBid.Properties.Items[cbRequestDSBid.ItemIndex].Value;
  cbNoDSBidReasonID.Enabled := not(cbRequestDSBid.Properties.Items[cbRequestDSBid.ItemIndex].Value);
  mReasonForNoDesignBid.Enabled := not(cbRequestDSBid.Properties.Items[cbRequestDSBid.ItemIndex].Value);

  if ContainsText(cbRequestDSBid.Text,'No') then cbSalesRepDS.ClearSelection;
end;

procedure TfrmSelectProductLineBidsM.edtRequestSSBidPropertiesChange(Sender: TObject);
begin
  if Length(VarToStr(cbRequestSSBid.Properties.Items[cbRequestSSBid.ItemIndex].Value)) = 0 then exit;

  cbSalesRepSS.Enabled := cbRequestSSBid.Properties.Items[cbRequestSSBid.ItemIndex].Value;
  cbNoSSBidReasonID.Enabled := not(cbRequestSSBid.Properties.Items[cbRequestSSBid.ItemIndex].Value);
  mReasonForNoCounterTopBid.Enabled := not(cbRequestSSBid.Properties.Items[cbRequestSSBid.ItemIndex].Value);

  if ContainsText(cbRequestSSBid.Text,'No') then cbSalesRepSS.ClearSelection;
end;

procedure TfrmSelectProductLineBidsM.edtRequestWCBidPropertiesChange(Sender: TObject);
begin
  if Length(VarToStr(cbRequestWCBid.Properties.Items[cbRequestWCBid.ItemIndex].Value)) = 0 then exit;

  cbSalesRepWC.Enabled := cbRequestWCBid.Properties.Items[cbRequestWCBid.ItemIndex].Value;
  cbNoWCBidReasonID.Enabled := not(cbRequestWCBid.Properties.Items[cbRequestWCBid.ItemIndex].Value);
  mReasonForNoWindowBid.Enabled := not(cbRequestWCBid.Properties.Items[cbRequestWCBid.ItemIndex].Value);

  if ContainsText(cbRequestWCBid.Text,'No') then cbSalesRepWC.ClearSelection;
end;

procedure TfrmSelectProductLineBidsM.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (mAppliance.State in [dsInsert, dsEdit]) or
      (mCounterTop.State in [dsInsert, dsEdit]) or
       (mDesign.State in [dsInsert, dsEdit]) or
        (mWindow.State in [dsInsert, dsEdit]) or
          (mFloor.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      Save
    else
      Cancel;
  end;
end;

procedure TfrmSelectProductLineBidsM.FormCreate(Sender: TObject);
begin
  SetStyleDisabled;
end;

procedure TfrmSelectProductLineBidsM.FormShow(Sender: TObject);
begin
  ToolBar1.SetFocus;

  GetApplianceInfo();
  GetSolidSurfaceInfo();
  GetDesignServiceInfo();
  GetWindowCoveringInfo();
  GetFlooringInfo();

  pnlAppliance.CaptionColor := styAppliances.Color;
  pnlSolidSurface.CaptionColor := stySolidSurface.Color;
  pnlDesignService.CaptionColor := styDesignService.Color;
  pnlWindowCovering.CaptionColor := styWindow.Color;
  pnlFlooring.CaptionColor := styFlooring.Color;

end;

procedure TfrmSelectProductLineBidsM.GetApplianceInfo();
begin
  qryAppSalesReps.Close;
  qryAppSalesReps.Open;

  qryNoAppBidReasons.Close;
  qryNoAppBidReasons.Open;

  if not(mAppliance.Active) then mAppliance.Open;
end;

procedure TfrmSelectProductLineBidsM.GetDesignServiceInfo();
begin
  qryDSSalesReps.Close;
  qryDSSalesReps.Open;

  qryNoDSBidReasons.Close;
  qryNoDSBidReasons.Open;

  if not(mDesign.Active) then mDesign.Open;
end;

procedure TfrmSelectProductLineBidsM.GetFlooringInfo();
begin
  qryFLSalesReps.Close;
  qryFLSalesReps.Open;

  qryNoFLBidReasons.Close;
  qryNoFLBidReasons.Open;

  if not(mFloor.Active) then mFloor.Open;
end;

procedure TfrmSelectProductLineBidsM.GetSolidSurfaceInfo();
begin
  qrySSSalesReps.Close;
  qrySSSalesReps.Open;

  qryNoSSBidReasons.Close;
  qryNoSSBidReasons.Open;

  if not(mCounterTop.Active) then mCounterTop.Open;
end;

procedure TfrmSelectProductLineBidsM.GetWindowCoveringInfo();
begin
  qryWCSalesReps.Close;
  qryWCSalesReps.Open;

  qryNoWCBidReasons.Close;
  qryNoWCBidReasons.Open;

  if not(mWindow.Active) then mWindow.Open;
end;

function TfrmSelectProductLineBidsM.HasStyleDisabledProp(AControl: TcxControl): Boolean;
var
  Ctx: TRttiContext;
  Prop: TRttiProperty;
begin
  Prop := Ctx.GetType(aControl.ClassType).GetProperty('StyleDisabled');
  Result := (Prop <> nil) and (Prop.Visibility in [mvPublic, mvPublished]);
end;

procedure TfrmSelectProductLineBidsM.mApplianceBeforePost(DataSet: TDataSet);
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

    if Length(DataSet.FieldByName('ReasonForNoApplianceBid').AsString) = 0 then
    begin
      MessageDlg('Please enter some comments for no Appliance bid.', mtError, [mbOK], 0);
      mReasonForNoApplianceBid.SetFocus;
      Abort;
    end;
  end;

  if DataSet.FieldByName('RequestApplianceBid').AsBoolean then
  begin
    DataSet.FieldByName('NoApplianceBidReasonID').Clear;
    DataSet.FieldByName('ReasonForNoApplianceBid').Clear;
  end;
end;

procedure TfrmSelectProductLineBidsM.mCounterTopBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('RequestCounterTopBid').IsNull) and
      not(DataSet.FieldByName('RequestCounterTopBid').AsBoolean) then
  begin
    if DataSet.FieldByName('NoCounterTopBidReasonID').IsNull then
    begin
      MessageDlg('Please select a reason for no Solid Surface bid.', mtError, [mbOK], 0);
      cbNoSSBidReasonID.SetFocus;
      Abort;
    end;

    if Length(DataSet.FieldByName('ReasonForNoCounterTopBid').AsString) = 0 then
    begin
      MessageDlg('Please enter some comments for no Solid Surface bid.', mtError, [mbOK], 0);
      mReasonForNoCounterTopBid.SetFocus;
      Abort;
    end;
  end;

  if DataSet.FieldByName('RequestCounterTopBid').AsBoolean then
  begin
    DataSet.FieldByName('NoCounterTopBidReasonID').Clear;
    DataSet.FieldByName('ReasonForNoCounterTopBid').Clear;
  end;
end;

procedure TfrmSelectProductLineBidsM.mDesignBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('RequestDesignBid').IsNull) and
      not(DataSet.FieldByName('RequestDesignBid').AsBoolean) then
  begin
    if DataSet.FieldByName('NoDesignBidReasonID').IsNull then
    begin
      MessageDlg('Please select a reason for no Design Service bid.', mtError, [mbOK], 0);
      cbNoDSBidReasonID.SetFocus;
      Abort;
    end;

    if Length(DataSet.FieldByName('ReasonForNoDesignBid').AsString) = 0 then
    begin
      MessageDlg('Please enter some comments for no Design Service bid.', mtError, [mbOK], 0);
      mReasonForNoDesignBid.SetFocus;
      Abort;
    end;
  end;

  if DataSet.FieldByName('RequestDesignBid').AsBoolean then
  begin
    DataSet.FieldByName('NoDesignBidReasonID').Clear;
    DataSet.FieldByName('ReasonForNoDesignBid').Clear;
  end;
end;

procedure TfrmSelectProductLineBidsM.mFloorBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('RequestFloorBid').IsNull) and
      not(DataSet.FieldByName('RequestFloorBid').AsBoolean) then
  begin
    if DataSet.FieldByName('NoFloorBidReasonID').IsNull then
    begin
      MessageDlg('Please select a reason for no Flooring bid.', mtError, [mbOK], 0);
      cbNoFLBidReasonID.SetFocus;
      Abort;
    end;

    if Length(DataSet.FieldByName('ReasonForNoFloorBid').AsString) = 0 then
    begin
      MessageDlg('Please enter some comments for no Flooring bid.', mtError, [mbOK], 0);
      mReasonForNoFloorBid.SetFocus;
      Abort;
    end;
  end;

  if DataSet.FieldByName('RequestFloorBid').AsBoolean then
  begin
    DataSet.FieldByName('NoFloorBidReasonID').Clear;
    DataSet.FieldByName('ReasonForNoFloorBid').Clear;
  end;
end;

procedure TfrmSelectProductLineBidsM.mWindowBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('RequestWindowBid').IsNull) and
      not(DataSet.FieldByName('RequestWindowBid').AsBoolean) then
  begin
    if DataSet.FieldByName('NoWindowBidReasonID').IsNull then
    begin
      MessageDlg('Please select a reason for no Window Covering bid.', mtError, [mbOK], 0);
      cbNoWCBidReasonID.SetFocus;
      Abort;
    end;

    if Length(DataSet.FieldByName('ReasonForNoWindowBid').AsString) = 0 then
    begin
      MessageDlg('Please enter some comments for no Window Covering bid.', mtError, [mbOK], 0);
      mReasonForNoWindowBid.SetFocus;
      Abort;
    end;
  end;
end;

procedure TfrmSelectProductLineBidsM.Save;
begin
  if (mAppliance.State in [dsInsert, dsEdit]) then mAppliance.Post;
  if (mCounterTop.State in [dsInsert, dsEdit]) then mCounterTop.Post;
  if (mDesign.State in [dsInsert, dsEdit]) then mDesign.Post;
  if (mWindow.State in [dsInsert, dsEdit]) then mWindow.Post;
  if (mFloor.State in [dsInsert, dsEdit]) then mFloor.Post;
end;

procedure TfrmSelectProductLineBidsM.SetStyleDisabled;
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

procedure TfrmSelectProductLineBidsM.SetUserID(const Value: string);
begin
  FUserID := Value;
end;

procedure TfrmSelectProductLineBidsM.UpdateDatabase(const aJobID: integer);
begin
  if (mAppliance.Active) and (mAppliance.RecordCount = 1) then
  begin
    mAppliance.First;
    while not mAppliance.eof do
    begin
      if not(mAppliance.FieldByName('RequestApplianceBid').IsNull) then
      begin
        cmdAppliance.Parameters.ParamByName('JobID').Value := aJobID;
        cmdAppliance.Parameters.ParamByName('UserID').Value := FUserID;

        cmdAppliance.Parameters.ParamByName('RequestApplianceBid').Value :=
          mAppliance.FieldByName('RequestApplianceBid').AsBoolean;

        cmdAppliance.Parameters.ParamByName('NoApplianceBidReasonID').Value :=
          mAppliance.FieldByName('NoApplianceBidReasonID').AsInteger;

        cmdAppliance.Parameters.ParamByName('ReasonForNoApplianceBid').Value :=
          mAppliance.FieldByName('ReasonForNoApplianceBid').AsString;

        cmdAppliance.Parameters.ParamByName('SalesRep').Value :=
          mAppliance.FieldByName('SalesRep').AsString;

        cmdAppliance.Execute;
      end;

      mAppliance.Next;
    end;
  end;

  if (mCounterTop.Active) and (mCounterTop.RecordCount = 1) then
  begin
    mCounterTop.First;
    while not mCounterTop.eof do
    begin
      if not(mCounterTop.FieldByName('RequestCounterTopBid').IsNull) then
      begin
        cmdCounterTop.Parameters.ParamByName('JobID').Value := aJobID;
        cmdCounterTop.Parameters.ParamByName('UserID').Value := FUserID;

        cmdCounterTop.Parameters.ParamByName('RequestCounterTopBid').Value :=
          mCounterTop.FieldByName('RequestCounterTopBid').AsBoolean;

        cmdCounterTop.Parameters.ParamByName('NoCounterTopBidReasonID').Value :=
          mCounterTop.FieldByName('NoCounterTopBidReasonID').AsInteger;

        cmdCounterTop.Parameters.ParamByName('ReasonForNoCounterTopBid').Value :=
          mCounterTop.FieldByName('ReasonForNoCounterTopBid').AsString;

        cmdCounterTop.Parameters.ParamByName('SalesRep').Value :=
          mCounterTop.FieldByName('SalesRep').AsString;

        cmdCounterTop.Execute;
      end;

      mCounterTop.Next;
    end;
  end;

  if (mDesign.Active) and (mDesign.RecordCount = 1) then
  begin
    mDesign.First;
    while not mDesign.eof do
    begin
      if not(mDesign.FieldByName('RequestDesignBid').IsNull) then
      begin
        cmdDesign.Parameters.ParamByName('JobID').Value := aJobID;
        cmdDesign.Parameters.ParamByName('UserID').Value := FUserID;

        cmdDesign.Parameters.ParamByName('RequestDesignBid').Value :=
          mDesign.FieldByName('RequestDesignBid').AsBoolean;

        cmdDesign.Parameters.ParamByName('NoDesignBidReasonID').Value :=
          mDesign.FieldByName('NoDesignBidReasonID').AsInteger;

        cmdDesign.Parameters.ParamByName('ReasonForNoDesignBid').Value :=
          mDesign.FieldByName('ReasonForNoDesignBid').AsString;

        cmdDesign.Parameters.ParamByName('SalesRep').Value :=
          mDesign.FieldByName('SalesRep').AsString;

        cmdDesign.Execute;
      end;

      mDesign.Next;
    end;
  end;

  if (mWindow.Active) and (mWindow.RecordCount = 1) then
  begin
    mWindow.First;
    while not mWindow.eof do
    begin
      if not(mWindow.FieldByName('RequestWindowBid').IsNull) then
      begin
        cmdWindow.Parameters.ParamByName('JobID').Value := aJobID;
        cmdWindow.Parameters.ParamByName('UserID').Value := FUserID;

        cmdWindow.Parameters.ParamByName('RequestWindowBid').Value :=
          mWindow.FieldByName('RequestWindowBid').AsBoolean;

        cmdWindow.Parameters.ParamByName('NoWindowBidReasonID').Value :=
          mWindow.FieldByName('NoWindowBidReasonID').AsInteger;

        cmdWindow.Parameters.ParamByName('ReasonForNoWindowBid').Value :=
          mWindow.FieldByName('ReasonForNoWindowBid').AsString;

        cmdWindow.Parameters.ParamByName('SalesRep').Value :=
          mWindow.FieldByName('SalesRep').AsString;

        cmdWindow.Execute;
      end;

      mWindow.Next;
    end;
  end;

  if (mFloor.Active) and (mFloor.RecordCount = 1) then
  begin
    mFloor.First;
    while not mFloor.eof do
    begin
      if not(mFloor.FieldByName('RequestFloorBid').IsNull) then
      begin
        cmdFloor.Parameters.ParamByName('JobID').Value := aJobID;
        cmdFloor.Parameters.ParamByName('UserID').Value := FUserID;

        cmdFloor.Parameters.ParamByName('RequestFloorBid').Value :=
          mFloor.FieldByName('RequestFloorBid').AsBoolean;

        cmdFloor.Parameters.ParamByName('RequestTileBid').Value :=
          mFloor.FieldByName('RequestTileBid').AsBoolean;
        cmdFloor.Parameters.ParamByName('RequestCarpetBid').Value :=
          mFloor.FieldByName('RequestCarpetBid').AsBoolean;
        cmdFloor.Parameters.ParamByName('RequestWoodBid').Value :=
          mFloor.FieldByName('RequestWoodBid').AsBoolean;

        cmdFloor.Parameters.ParamByName('NoFloorBidReasonID').Value :=
          mFloor.FieldByName('NoFloorBidReasonID').AsInteger;

        cmdFloor.Parameters.ParamByName('ReasonForNoFloorBid').Value :=
          mFloor.FieldByName('ReasonForNoFloorBid').AsString;

        cmdFloor.Parameters.ParamByName('TLSalesRep').Value :=
          mFloor.FieldByName('SalesRep').AsString;
        cmdFloor.Parameters.ParamByName('CRSalesRep').Value :=
          mFloor.FieldByName('SalesRep').AsString;
        cmdFloor.Parameters.ParamByName('WCSalesRep').Value :=
          mFloor.FieldByName('SalesRep').AsString;

        cmdFloor.Execute;
      end;

      mFloor.Next;
    end;
  end;

  mAppliance.Close;
  mCounterTop.Close;
  mDesign.Close;
  mWindow.Close;
  mFloor.Close;
end;

end.
