unit ufrmMonitor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit, Vcl.StdCtrls,
  cxTextEdit, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls,
  Vcl.Menus, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions,
  Vcl.ActnList, System.ImageList, Vcl.ImgList, cxImageList,
  Vcl.PlatformDefaultStyleActnCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes, cxCalendar,
  System.DateUtils;

type
  TfrmMonitor = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label9: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    cxImageList: TcxImageList;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datMonitor: TFDQuery;
    dsMonitor: TDataSource;
    edtMake: TcxDBTextEdit;
    edtModel: TcxDBTextEdit;
    edtSerialNumner: TcxDBTextEdit;
    edtLocation: TcxDBLookupComboBox;
    edtLocationOther: TcxDBTextEdit;
    edtNotes: TcxDBMemo;
    edtStatus: TcxDBLookupComboBox;
    datEmployeeAssets: TFDQuery;
    dsEmployeeAssets: TDataSource;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    btnAssetID: TButton;
    edtAssetID: TcxDBTextEdit;
    edtAssetUser: TcxDBLookupComboBox;
    btnClearUserAsset: TButton;
    Label5: TLabel;
    edtReceivedDate: TcxDBDateEdit;
    Label6: TLabel;
    edtAge: TcxTextEdit;
    btnWarranty: TButton;
    qryHasWarranty: TFDQuery;
    Label7: TLabel;
    edtServiceTag: TcxDBTextEdit;
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datMonitorNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAssetIDClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure datMonitorAfterOpen(DataSet: TDataSet);
    procedure btnClearUserAssetClick(Sender: TObject);
    procedure datEmployeeAssetsAfterOpen(DataSet: TDataSet);
    procedure datEmployeeAssetsNewRecord(DataSet: TDataSet);
    procedure datEmployeeAssetsBeforePost(DataSet: TDataSet);
    procedure btnWarrantyClick(Sender: TObject);
  private
    FID: integer;
    procedure SetID(const Value: integer);
    { Private declarations }
    procedure OpenLookups;
    procedure GetAge(const aThen: TDateTime);
    function HasWarranty(const aAssetID: integer): boolean;
  public
    { Public declarations }
    property ID: integer read FID write SetID;
  end;

var
  frmMonitor: TfrmMonitor;

implementation

{$R *.dfm}

uses udmAssets, ufrmWarranty;

procedure TfrmMonitor.acCancelExecute(Sender: TObject);
begin
  datMonitor.Cancel;
  datEmployeeAssets.Cancel;
end;

procedure TfrmMonitor.acNewExecute(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  if datMonitor.State in [dsEdit, dsInsert] then datMonitor.Post;
  datMonitor.Insert;
  edtMake.SetFocus;
end;

procedure TfrmMonitor.acSaveExecute(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  if datMonitor.State in [dsEdit, dsInsert] then datMonitor.Post;
end;

procedure TfrmMonitor.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datMonitor.Active and (datMonitor.State in [dsEdit, dsInsert]) or
    (datEmployeeAssets.Active and (datEmployeeAssets.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmMonitor.btnAssetIDClick(Sender: TObject);
begin
  if not(datMonitor.State in [dsEdit, dsinsert]) then datMonitor.Edit;
  datMonitor.FieldByName('AssetID').AsInteger := dmAssets.GetAssetID('Monitor');
end;

procedure TfrmMonitor.btnClearUserAssetClick(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  begin
    datEmployeeAssets.Delete;
  end;
end;

procedure TfrmMonitor.btnWarrantyClick(Sender: TObject);
var
  frmWarranty: TfrmWarranty;
begin
  frmWarranty := TfrmWarranty.Create(Self);
  try
    frmWarranty.AssetID := datMonitor.FieldByName('AssetID').AsInteger;
    frmWarranty.ShowModal;
  finally
    frmWarranty.Release
  end;
end;

procedure TfrmMonitor.datMonitorAfterOpen(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('AssetID').IsNull) then
  begin
    datEmployeeAssets.Close;
    datEmployeeAssets.ParamByName('AssetID').AsInteger := DataSet.FieldByName('AssetID').AsInteger;
    datEmployeeAssets.Open();
  end;

  btnAssetID.Enabled := DataSet.FieldByName('AssetID').IsNull;
  edtAssetUser.Enabled := not(DataSet.FieldByName('AssetID').IsNull);
  if HasWarranty(DataSet.FieldByName('AssetID').AsInteger) then btnWarranty.Font.Style := [fsBold];

  if not(DataSet.FieldByName('ReceivedDate').IsNull) then
    GetAge(DataSet.FieldByName('ReceivedDate').AsDateTime);
end;

procedure TfrmMonitor.datMonitorNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('StatusID').AsInteger := 3;
  DataSet.FieldByName('CreatedBy').AsString := GetEnvironmentVariable('UserName');
  DataSet.FieldByName('CreatedDate').AsDateTime := Now;
end;

procedure TfrmMonitor.datEmployeeAssetsAfterOpen(DataSet: TDataSet);
begin
  btnClearUserAsset.Enabled := DataSet.RecordCount > 1;
end;

procedure TfrmMonitor.datEmployeeAssetsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssignedDate').AsDateTime := Now;
end;

procedure TfrmMonitor.datEmployeeAssetsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssetID').AsInteger := datMonitor.FieldByName('AssetID').AsInteger;
end;

procedure TfrmMonitor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datMonitor.State in [dsEdit, dsInsert]) or
      (datEmployeeAssets.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datMonitor.State in [dsEdit, dsInsert] then datMonitor.Post;
      if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
    end
    else
    begin
      datMonitor.Cancel;
      datEmployeeAssets.Post;
    end;
  end;
end;

procedure TfrmMonitor.FormCreate(Sender: TObject);
begin
  FID := 1;
end;

procedure TfrmMonitor.FormShow(Sender: TObject);
begin
  OpenLookups;
  datMonitor.Close;
  datMonitor.ParamByName('ID').AsInteger := FID;
  datMonitor.Open();
end;

procedure TfrmMonitor.GetAge(const aThen: TDateTime);
var
  dtAge: TDateTime;
  iYears, iMonths, iDays: integer;
  fYears: real;
begin
  iMonths := MonthsBetween(Date,aThen);
  if iMonths > 0 then
  begin
    if iMonths > 24 then
    begin
      fYears := iMonths / 12;
      iYears := YearsBetween(Date,aThen);
      iMonths := Round((fYears - iYears) * 12);
      edtAge.Text := IntToStr(iYears) + ' yrs, '+ IntToStr(iMonths) + ' mths';
    end
    else
      edtAge.Text := IntToStr(iMonths) + ' mths';
  end
  else
  begin
    iDays := MonthsBetween(Date,aThen);
    if iDays > 0 then edtAge.Text := IntToStr(iDays) + ' dys'
  end;
end;

function TfrmMonitor.HasWarranty(const aAssetID: integer): boolean;
begin
  Result := False;
  qryHasWarranty.Close;
  qryHasWarranty.ParamByName('AssetID').AsInteger := aAssetID;
  qryHasWarranty.Open();
  if qryHasWarranty.RecordCount = 1 then
  begin
    Result := qryHasWarranty.FieldByName('HasWarranty').AsInteger > 0;
  end;
  qryHasWarranty.Close;
end;

procedure TfrmMonitor.OpenLookups;
begin
  dmAssets.qryStatus.Close;
  dmAssets.qryStatus.Open();

  dmAssets.qryLocations.Close;
  dmAssets.qryLocations.Open();

  dmAssets.qryEmployees.Close;
  dmAssets.qryEmployees.Open();
end;

procedure TfrmMonitor.SetID(const Value: integer);
begin
  FID := Value;
end;

end.
