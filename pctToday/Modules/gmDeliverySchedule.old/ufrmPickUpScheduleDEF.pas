unit ufrmPickUpScheduleDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, System.ImageList, Vcl.ImgList, Data.DB,
  Data.Win.ADODB, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, Vcl.StdCtrls, cxDBEdit, cxCurrencyEdit, cxDropDownEdit,
  cxCalendar, cxTextEdit, cxMaskEdit, cxSpinEdit, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxLabel, cxMemo, cxImageComboBox, cxTimeEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, System.StrUtils, System.UITypes,
  Datasnap.Provider, Datasnap.DBClient, dxUIAClasses;

type
  TfrmPickUpScheduleDEF = class(TForm)
    pnlTop: TPanel;
    ToolBar1: TToolBar;
    tbSeparator1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    Images: TImageList;
    datTruckSchedule: TADODataSet;
    dsTruckSchedule: TDataSource;
    pnlTruckScheduleInfo: TJvCaptionPanel;
    Label4: TLabel;
    edtServiceDate: TcxDBDateEdit;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edtVehicle: TcxDBTextEdit;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    edtLoggedBy: TcxDBTextEdit;
    Label17: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    pnlPOInfo: TJvCaptionPanel;
    datJobInfo: TADODataSet;
    qryPOInfo: TADODataSet;
    dsJobInfo: TDataSource;
    dsPOInfo: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    lbljobnum: TLabel;
    lblpart: TLabel;
    lblcontractor: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    lblcity: TLabel;
    Label23: TLabel;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtStreetNum: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edState: TcxDBTextEdit;
    edZip: TcxDBTextEdit;
    mDeliveryNotes: TcxDBMemo;
    Label22: TLabel;
    edtCommitted_Delivery_Date: TcxDBDateEdit;
    Label68: TLabel;
    edtCustomerExpectedDelivery: TcxDBDateEdit;
    Label24: TLabel;
    Label25: TLabel;
    edtOrderRef: TcxDBTextEdit;
    edtProductLine: TcxDBTextEdit;
    Label27: TLabel;
    edtPONum: TcxDBTextEdit;
    Label29: TLabel;
    edtDescription: TcxDBTextEdit;
    edtDepartureTime: TcxDBTimeEdit;
    edtOnsiteTime: TcxDBTimeEdit;
    cbDriver: TcxDBLookupComboBox;
    cbHelper1: TcxDBLookupComboBox;
    cbHelper2: TcxDBLookupComboBox;
    qryDrivers: TADODataSet;
    qryHelpers: TADODataSet;
    dsDrivers: TDataSource;
    dsHelpers: TDataSource;
    Label1: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    edtPOStreetName: TcxDBTextEdit;
    Label3: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    edtVendor: TcxDBTextEdit;
    Label2: TLabel;
    Label5: TLabel;
    Label12: TLabel;
    edtSuitePOBox: TcxDBTextEdit;
    Label18: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label26: TLabel;
    edtServices: TcxDBComboBox;
    Label28: TLabel;
    qryAddresses: TADODataSet;
    dsAddresses: TDataSource;
    cbAddressID: TcxDBLookupComboBox;
    cdsAddresses: TClientDataSet;
    dspAddresses: TDataSetProvider;
    cbShift: TcxDBComboBox;
    cbStop: TcxDBComboBox;
    cbRoute: TcxDBComboBox;
    cbRegion: TcxDBComboBox;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    edtCompleteBy: TcxDBTextEdit;
    edtCompleteDate: TcxDBDateEdit;
    Label33: TLabel;
    edtLF: TcxDBCurrencyEdit;
    Label34: TLabel;
    edtSplitCount: TcxDBTextEdit;
    Label35: TLabel;
    edtLunchTime: TcxDBTimeEdit;
    Label36: TLabel;
    edtLeaveJobTime: TcxDBTimeEdit;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure datTruckScheduleNewRecord(DataSet: TDataSet);
    procedure datTruckScheduleAfterPost(DataSet: TDataSet);
    procedure datTruckScheduleBeforePost(DataSet: TDataSet);
    procedure qryPOInfoAfterOpen(DataSet: TDataSet);
    procedure edtCompleteDatePropertiesCloseUp(Sender: TObject);
  private
    FJobID: integer;
    FPONum: integer;
    FUserID: String;
    FAddressID: integer;
    FTruckScheduleID: integer;
    { Private declarations }
  public
    { Public declarations }
    property TruckScheduleID: integer read FTruckScheduleID write FTruckScheduleID;
    property JobID: integer read FJobID write FJobID;
    property PONum: integer read FPONum write FPONum;
    property AddressID: integer read FAddressID write FAddressID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmPickUpScheduleDEF: TfrmPickUpScheduleDEF;

implementation

{$R *.dfm}

uses udmDeliverySchedule, ugasBinder;

procedure TfrmPickUpScheduleDEF.acCancelExecute(Sender: TObject);
begin
  datTruckSchedule.Cancel;
  datJobInfo.Cancel;
  Close;
end;

procedure TfrmPickUpScheduleDEF.acNewExecute(Sender: TObject);
begin
  if datTruckSchedule.State in [dsEdit, dsInsert] then datTruckSchedule.Post;
  datJobInfo.Close;
  qryPOInfo.Close;
  FJobID := 0;
  FPONum := 0;
  FAddressID := 0;
  FTruckScheduleID := 0;
end;

procedure TfrmPickUpScheduleDEF.acSaveExecute(Sender: TObject);
begin
  if datTruckSchedule.State in [dsEdit, dsInsert] then datTruckSchedule.Post;
  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
  Close;
end;

procedure TfrmPickUpScheduleDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datTruckSchedule.Active and (datTruckSchedule.State in [dsEdit, dsInsert]) or
      datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmPickUpScheduleDEF.datTruckScheduleAfterPost(DataSet: TDataSet);
begin
  FTruckScheduleID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmPickUpScheduleDEF.datTruckScheduleBeforePost(DataSet: TDataSet);
begin
  if (DataSet.FieldByName('Services').IsNull) then
  begin
    MessageDlg('Please select a Service.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('ServiceDate').IsNull) then
  begin
    MessageDlg('Please select a Pickup Date.', mtError, [mbOK], 0);
    Abort;
  end;
  DataSet.FieldByName('PONum').AsInteger := qryPoInfo.FieldByName('PO_Num').AsInteger;
end;

procedure TfrmPickUpScheduleDEF.datTruckScheduleNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmPickUpScheduleDEF.edtCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datTruckSchedule.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCompleteDate.Text) = 0 then
      datTruckSchedule.FieldByName('CompleteBy').Clear
    else
      datTruckSchedule.FieldByName('CompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmPickUpScheduleDEF.FormShow(Sender: TObject);
begin
  ToolBar1.SetFocus;
  qryDrivers.Close;
  qryDrivers.Open;

  qryHelpers.Close;
  qryHelpers.Open;

  datTruckSchedule.Close;
  datTruckSchedule.Parameters.ParamByName('ID').Value := FTruckScheduleID;
  datTruckSchedule.Open;
  if datTruckSchedule.RecordCount = 1 then
  begin
    FAddressID := datTruckSchedule.FieldByName('AddressID').AsInteger;
    FPONum := datTruckSchedule.FieldByName('PONum').AsInteger;
    FJobID := datTruckSchedule.FieldByName('JobID').AsInteger;
  end;

  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  datJobInfo.Open;

  qryPOInfo.Close;
  qryPOInfo.Parameters.ParamByName('PONum').Value := FPONum;
  qryPOInfo.Open;
end;

procedure TfrmPickUpScheduleDEF.qryPOInfoAfterOpen(DataSet: TDataSet);
var
  ProductLine : String;
begin
  ProductLine := edtProductLine.Text;
  if (ContainsText(ProductLine, 'Manager')) then edtProductLine.Style.Color := gasBinder.styAccountManager.Color;
  if (ContainsText(ProductLine, 'Design Service')) then edtProductLine.Style.Color := gasBinder.styDesign.Color;
  if (ContainsText(ProductLine, 'Cabinet')) then edtProductLine.Style.Color := gasBinder.styCabinets.Color;
  if (ContainsText(ProductLine, 'Solid Surface')) then edtProductLine.Style.Color := gasBinder.stySolidSurface.Color;
  if (ContainsText(ProductLine, 'CounterTop')) then edtProductLine.Style.Color := gasBinder.styCounterTop.Color;
  if (ContainsText(ProductLine, 'Flooring')) then edtProductLine.Style.Color := gasBinder.styFlooring.Color;
  if (ContainsText(ProductLine, 'Tile')) then edtProductLine.Style.Color := gasBinder.styTile.Color;
  if (ContainsText(ProductLine, 'Wood')) then edtProductLine.Style.Color := gasBinder.styWood.Color;
  if (ContainsText(ProductLine, 'Carpet')) then edtProductLine.Style.Color := gasBinder.styCarpet.Color;
  if (ContainsText(ProductLine, 'Appliance')) then edtProductLine.Style.Color := gasBinder.styAppliance.Color;
  if (ContainsText(ProductLine, 'Window Covering')) then edtProductLine.Style.Color := gasBinder.styWindow.Color;

  cdsAddresses.Close;
  qryAddresses.Parameters.ParamByName('VendorID').Value := DataSet.FieldByName('VendorID').AsInteger;
  qryAddresses.Parameters.ParamByName('JobID').Value := FJobID;
  cdsAddresses.Open;

  cdsAddresses.Locate('ID',FAddressID,[]);

  if datTruckSchedule.RecordCount = 0 then
  begin
    datTruckSchedule.Edit;
    datTruckSchedule.FieldByName('AddressID').AsInteger := FAddressID;
  end;
  cbAddressID.ItemIndex := 0;
end;

end.
