unit ufrmApplianceDeliveryScheduleDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ExtCtrls, cxContainer, Vcl.StdCtrls, cxMemo, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxTextEdit, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  System.UITypes, udmApplianceTracking;

type
  TfrmApplianceDeliveryScheduleDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsApplianceDelivery: TDataSource;
    pnlPRiceschedule: TJvCaptionPanel;
    edtComments: TcxDBMemo;
    Label5: TLabel;
    edtRequestDate: TcxDBDateEdit;
    edtAvailableDate: TcxDBDateEdit;
    edtCommittedSiteInspection: TcxDBDateEdit;
    edtSiteInspectionComplete: TcxDBDateEdit;
    edtCommittedDeliveryDate: TcxDBDateEdit;
    edtShipDate: TcxDBDateEdit;
    edtInstallCompleteDate: TcxDBDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    qryAppliance: TFDQuery;
    qryApplianceDelivery: TFDQuery;
    datApplianceDelivery: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datApplianceDeliveryNewRecord(DataSet: TDataSet);
  private
    FDeliveryScheduleID: integer;
    FUserID: string;
    FPONum: integer;
    FReferenceNumber: String;
    FApplianceID: integer;
    FdmApplianceTracking: TdmApplianceTracking;
    procedure SetDeliverySchedule(const Value: integer);
    procedure SetUserID(const Value: string);
    procedure SetPONum(const Value: integer);
    procedure SetReferenceNumber(const Value: String);
    procedure SetApplianceID(const Value: integer);
    procedure InsertDeliveryRecord(const aAppID: integer);
    { Private declarations }
  public
    { Public declarations }
    property DeliveryScheduleID: integer read FDeliveryScheduleID write SetDeliverySchedule;
    property UserID: string read FUserID write SetUserID;
    property PONum: integer read FPONum write SetPONum;
    property ReferenceNumber: String read FReferenceNumber write SetReferenceNumber;
    property ApplianceID: integer read FApplianceID write SetApplianceID;
    property dmApplianceTracking: TdmApplianceTracking read FdmApplianceTracking write FdmApplianceTracking;
  end;

var
  frmApplianceDeliveryScheduleDEF: TfrmApplianceDeliveryScheduleDEF;

implementation

{$R *.dfm}

procedure TfrmApplianceDeliveryScheduleDEF.acCancelExecute(Sender: TObject);
begin
  datApplianceDelivery.Cancel;
end;

procedure TfrmApplianceDeliveryScheduleDEF.acSaveExecute(Sender: TObject);
begin
  if datApplianceDelivery.State in [dsEdit, dsInsert] then datApplianceDelivery.Post;
end;

procedure TfrmApplianceDeliveryScheduleDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datApplianceDelivery.Active and (datApplianceDelivery.State in [dsEdit, dsInsert]);
  acCancel.Enabled := datApplianceDelivery.Active and (datApplianceDelivery.State in [dsEdit, dsInsert]);
end;

procedure TfrmApplianceDeliveryScheduleDEF.datApplianceDeliveryNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PONum').Asinteger := FPONum;
  DataSet.FieldByName('AppID').Asinteger := FApplianceID;
end;

procedure TfrmApplianceDeliveryScheduleDEF.SetPONum(const Value: integer);
begin
  FPONum := Value;
end;

procedure TfrmApplianceDeliveryScheduleDEF.SetReferenceNumber(
  const Value: String);
begin
  FReferenceNumber := Value;
end;

procedure TfrmApplianceDeliveryScheduleDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datApplianceDelivery.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datApplianceDelivery.Post;
    end
    else
    begin
      datApplianceDelivery.Cancel;
    end;
  end;
end;

procedure TfrmApplianceDeliveryScheduleDEF.FormShow(Sender: TObject);
begin
  datApplianceDelivery.Close;
  datApplianceDelivery.ParamByName('DeliveryScheduleID').AsInteger := FDeliveryScheduleID;
  datApplianceDelivery.Open;

  if (FDeliveryScheduleID = 0) then
  begin
    qryApplianceDelivery.Close;
    qryApplianceDelivery.ParamByName('ApplianceID').AsInteger := FApplianceID;
    qryApplianceDelivery.Open;

    if qryApplianceDelivery.RecordCount = 0 then
      InsertDeliveryRecord(FApplianceID)
    else
      datApplianceDelivery.Insert();
    edtRequestDate.SetFocus;
  end;
  qryApplianceDelivery.Close;
end;

procedure TfrmApplianceDeliveryScheduleDEF.InsertDeliveryRecord(
  const aAppID: integer);
begin
  qryAppliance.Close;
  qryAppliance.ParamByName('ApplianceID').AsInteger := FApplianceID;
  qryAppliance.Open;

  datApplianceDelivery.Insert;
//  datApplianceDelivery.FieldByName('AppID').AsInteger;
//  datApplianceDelivery.FieldByName('PONum').AsInteger;

  if not(qryAppliance.FieldByName('Order_Requested_Date').IsNull) then
    datApplianceDelivery.FieldByName('RequestDate').AsDateTime :=
      qryAppliance.FieldByName('Order_Requested_Date').AsDateTime;

  if not(qryAppliance.FieldByName('Order_Available_Date').IsNull) then
    datApplianceDelivery.FieldByName('AvailableDate').AsDateTime :=
      qryAppliance.FieldByName('Order_Available_Date').AsDateTime;

  if not(qryAppliance.FieldByName('SiteInspection_Scheduled').IsNull) then
    datApplianceDelivery.FieldByName('CommittedSiteInspection').AsDateTime :=
      qryAppliance.FieldByName('SiteInspection_Scheduled').AsDateTime;

  if not(qryAppliance.FieldByName('SiteInspection_Complete').IsNull) then
    datApplianceDelivery.FieldByName('SiteInspectionComplete').AsDateTime :=
      qryAppliance.FieldByName('SiteInspection_Complete').AsDateTime;

  if not(qryAppliance.FieldByName('DeliveryInstall_Scheduled').IsNull) then
    datApplianceDelivery.FieldByName('CommittedDeliveryDate').AsDateTime :=
      qryAppliance.FieldByName('DeliveryInstall_Scheduled').AsDateTime;

  if not(qryAppliance.FieldByName('DeliveryInstall_Complete').IsNull) then
    datApplianceDelivery.FieldByName('ShipDate').AsDateTime :=
      qryAppliance.FieldByName('DeliveryInstall_Complete').AsDateTime;

  if not(qryAppliance.FieldByName('InstallInspected_Complete').IsNull) then
    datApplianceDelivery.FieldByName('InstallCompleteDate').AsDateTime :=
      qryAppliance.FieldByName('InstallInspected_Complete').AsDateTime;

  qryAppliance.Close;
end;

procedure TfrmApplianceDeliveryScheduleDEF.SetApplianceID(const Value: integer);
begin
  FApplianceID := Value;
end;

procedure TfrmApplianceDeliveryScheduleDEF.SetDeliverySchedule(const Value: integer);
begin
  FDeliveryScheduleID := Value;
end;

procedure TfrmApplianceDeliveryScheduleDEF.SetUserID(const Value: string);
begin
  FUserID := Value;
end;

end.
