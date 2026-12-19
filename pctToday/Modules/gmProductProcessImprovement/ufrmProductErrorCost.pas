unit ufrmProductErrorCost;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxCurrencyEdit,
  cxDBEdit, cxLabel, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin,
  JvExControls, JvLabel, JvDBControls, dxUIAClasses, System.UITypes;

type
  TfrmProductErrorCost = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    edtVendorMaterialCost: TcxDBCurrencyEdit;
    edtVendorLaborCost: TcxDBCurrencyEdit;
    edtOfficeAdminCost: TcxDBCurrencyEdit;
    edtDeliveryCost: TcxDBCurrencyEdit;
    edtOnSiteLaborCost: TcxDBCurrencyEdit;
    datRework: TFDQuery;
    dsRework: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    edtTotalCost: TcxCurrencyEdit;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datReworkBeforePost(DataSet: TDataSet);
    procedure datReworkAfterOpen(DataSet: TDataSet);
    procedure edtVendorMaterialCostExit(Sender: TObject);
  private
    FReWorkID: integer;
    FUserID: String;
    procedure CheckTotal(const aMaterial, aLabor, aOffice, aDelivery, aOnSite, aTotal: real);
    { Private declarations }
  public
    { Public declarations }
    property ReWorkID: integer read FReWorkID write FReWorkID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProductErrorCost: TfrmProductErrorCost;

implementation

{$R *.dfm}

uses udmProductReworks;

procedure TfrmProductErrorCost.acCancelExecute(Sender: TObject);
begin
  datRework.Cancel;
  ToolBar1.SetFocus;
end;

procedure TfrmProductErrorCost.acSaveExecute(Sender: TObject);
begin
  if datRework.State in [dsInsert, dsEdit] then datRework.Post;
  ToolBar1.SetFocus;
end;

procedure TfrmProductErrorCost.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datRework.Active and (datRework.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProductErrorCost.CheckTotal(const aMaterial, aLabor, aOffice,
  aDelivery, aOnSite, aTotal: real);
var
  CalcTotal : real;
begin
  CalcTotal := aMaterial + aLabor + aOffice + aDelivery + aOnSite;

  edtTotalCost.Value := CalcTotal;
//  if CalcTotal <> aTotal then
//    edtCost.Style.Color := dmProductReworks.styRed.Color
//  else
//    edtCost.Style.Color := clWindow;
end;

procedure TfrmProductErrorCost.datReworkAfterOpen(DataSet: TDataSet);
begin
  CheckTotal
    (Dataset.FieldByName('VendorMaterialCost').AsCurrency,
     Dataset.FieldByName('VendorLaborCost').AsCurrency,
      Dataset.FieldByName('OfficeAdminCost').AsCurrency,
       Dataset.FieldByName('DeliveryCost').AsCurrency,
        Dataset.FieldByName('OnSiteLaborCost').AsCurrency,
         DataSet.FieldByName('Cost').AsCurrency);
end;

procedure TfrmProductErrorCost.datReworkBeforePost(DataSet: TDataSet);
begin
  if datRework.State in [dsEdit, dsInsert] then
  begin
    datRework.FieldByName('CostBy').AsString := FUserID;
    datRework.FieldByName('CostDate').AsDateTime := Now;
  end;
end;

procedure TfrmProductErrorCost.edtVendorMaterialCostExit(Sender: TObject);
begin
  CheckTotal
    (datRework.FieldByName('VendorMaterialCost').AsCurrency,
     datRework.FieldByName('VendorLaborCost').AsCurrency,
      datRework.FieldByName('OfficeAdminCost').AsCurrency,
       datRework.FieldByName('DeliveryCost').AsCurrency,
        datRework.FieldByName('OnSiteLaborCost').AsCurrency,
         datRework.FieldByName('Cost').AsCurrency);
end;

procedure TfrmProductErrorCost.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datRework.State in [dsInsert, dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then datRework.Post;
  end;
end;

procedure TfrmProductErrorCost.FormShow(Sender: TObject);
begin
  datRework.Close;
  datRework.ParamByName('ReWorkID').AsInteger := FReWorkID;
  datRework.Open();
end;

end.
