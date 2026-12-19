unit ufrmHardwareSKUDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Vcl.ExtCtrls, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan,
  Vcl.ActnCtrls, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxCurrencyEdit, cxDBEdit,
  cxTextEdit, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, System.UITypes,
  cxMemo;

type
  TfrmHardwareSKUDEF = class(TForm)
    datSKU: TFDQuery;
    dsSKU: TDataSource;
    ActionToolBar1: TActionToolBar;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtSKU: TcxDBTextEdit;
    edtPrice: TcxDBCurrencyEdit;
    qryChoices: TFDQuery;
    dsChoices: TDataSource;
    cbHardwareChoiceID: TcxDBLookupComboBox;
    cbHardwareFinishID: TcxDBLookupComboBox;
    qryFinishes: TFDQuery;
    dsFinishes: TDataSource;
    cxLabel5: TcxLabel;
    cbStandardCustom: TcxDBComboBox;
    qryHardware1: TFDQuery;
    dsHardware1: TDataSource;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cbHardwareID1: TcxDBLookupComboBox;
    cbHardwareID2: TcxDBLookupComboBox;
    qryHardware2: TFDQuery;
    dsHardware2: TDataSource;
    cxLabel8: TcxLabel;
    edtPCTFinishType: TcxDBTextEdit;
    qryVendorInfo: TFDQuery;
    dsVendorInfo: TDataSource;
    JvCaptionPanel2: TJvCaptionPanel;
    cxLabel9: TcxLabel;
    edtVendor: TcxDBTextEdit;
    cxLabel10: TcxLabel;
    edtProductName: TcxDBTextEdit;
    cxLabel11: TcxLabel;
    cxLabel12: TcxLabel;
    edtHardwareType: TcxDBTextEdit;
    cxLabel13: TcxLabel;
    edtHardwareFinish: TcxDBTextEdit;
    cxLabel14: TcxLabel;
    edtCenterToCenter: TcxDBTextEdit;
    cxLabel15: TcxLabel;
    edtOverall: TcxDBTextEdit;
    mProductDescription: TcxDBMemo;
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datSKUAfterOpen(DataSet: TDataSet);
    procedure cbHardwareID1PropertiesChange(Sender: TObject);
  private
    FID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
  end;

var
  frmHardwareSKUDEF: TfrmHardwareSKUDEF;

implementation

{$R *.dfm}

uses udmOptionChoices;

procedure TfrmHardwareSKUDEF.acCancelExecute(Sender: TObject);
begin
  datSKU.Cancel;
end;

procedure TfrmHardwareSKUDEF.acNewExecute(Sender: TObject);
begin
  if datSKU.State in [dsInsert, dsEdit] then datSKU.Post;
  cbHardwareChoiceID.SetFocus;
end;

procedure TfrmHardwareSKUDEF.acSaveExecute(Sender: TObject);
begin
  if datSKU.State in [dsInsert, dsEdit] then datSKU.Post;
end;

procedure TfrmHardwareSKUDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datSKU.Active and (datSKU.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmHardwareSKUDEF.cbHardwareID1PropertiesChange(Sender: TObject);
var
  FHardwareID: integer;
begin
  FHardwareID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
  qryVendorInfo.Close;
  qryVendorInfo.ParamByName('HardwareID1').AsInteger := FHardwareID;
  qryVendorInfo.Open();
end;

procedure TfrmHardwareSKUDEF.datSKUAfterOpen(DataSet: TDataSet);
begin
  qryVendorInfo.Close;
  qryVendorInfo.ParamByName('HardwareID1').AsInteger := DataSet.FieldByName('HArdwareID1').AsInteger;
  qryVendorInfo.Open();
end;

procedure TfrmHardwareSKUDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datSKU.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datSKU.Post
    else
      datSKU.Cancel;
  end;
end;

procedure TfrmHardwareSKUDEF.FormShow(Sender: TObject);
begin
  qryChoices.Close;
  qryChoices.Open();

  qryFinishes.Close;
  qryFinishes.Open();

  qryHardware1.Close;
  qryHardware1.Open();

  qryHardware2.Close;
  qryHardware2.Open();

  datSKU.Close;
  datSKU.ParamByName('ID').AsInteger := FID;
  datSKU.Open();
end;

end.
