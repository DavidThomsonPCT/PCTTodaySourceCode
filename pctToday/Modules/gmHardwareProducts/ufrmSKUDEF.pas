unit ufrmSKUDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ComCtrls, Vcl.ToolWin, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit,
  cxTextEdit, cxLabel, cxMaskEdit, cxDropDownEdit, cxCalendar, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, System.UITypes;

type
  TfrmSKUDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    qryProductInfo: TFDQuery;
    datSKU: TFDQuery;
    dsProductInfo: TDataSource;
    dsSKU: TDataSource;
    pnlRight: TPanel;
    pnlMain: TPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    edtVendor: TcxDBTextEdit;
    edtProductName: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    mProductDescription: TcxDBMemo;
    cxLabel3: TcxLabel;
    JvCaptionPanel2: TJvCaptionPanel;
    cxLabel4: TcxLabel;
    edtHardwareType: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edtPartNumber: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    edtFinish: TcxDBTextEdit;
    cxLabel8: TcxLabel;
    edtOverAll: TcxDBTextEdit;
    cxLabel9: TcxLabel;
    edtCenterToCenter: TcxDBTextEdit;
    cxLabel10: TcxLabel;
    edtDiscontinuedDate: TcxDBDateEdit;
    JvCaptionPanel3: TJvCaptionPanel;
    datCosts: TFDQuery;
    dsCosts: TDataSource;
    tvCosts: TcxGridDBTableView;
    lvCosts: TcxGridLevel;
    grdCosts: TcxGrid;
    tvCostsID: TcxGridDBColumn;
    tvCostsSKUID: TcxGridDBColumn;
    tvCostsCost: TcxGridDBColumn;
    tvCostsExpireDate: TcxGridDBColumn;
    tvCostsEffectiveDate: TcxGridDBColumn;
    tvCostsComments: TcxGridDBColumn;
    tvCostsLoggedBy: TcxGridDBColumn;
    tvCostsLoggedDate: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datSKUBeforePost(DataSet: TDataSet);
    procedure datCostsNewRecord(DataSet: TDataSet);
  private
    FProductID: integer;
    FSKUID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property SKUID: integer read FSKUID write FSKUID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmSKUDEF: TfrmSKUDEF;

implementation

{$R *.dfm}

uses udmHardwareProducts;

procedure TfrmSKUDEF.acCancelExecute(Sender: TObject);
begin
  datSKU.Cancel;
  datCosts.Cancel;
end;

procedure TfrmSKUDEF.acSaveExecute(Sender: TObject);
begin
  if datSKU.State in dsEditModes then datSKU.Post;
  if datCosts.State in dsEditModes then datCosts.Post;
end;

procedure TfrmSKUDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSKU.Active and (datSKU.State in dsEditModes)) or
     (datCosts.Active and (datCosts.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSKUDEF.datCostsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('SKUID').AsInteger := FSKUID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmSKUDEF.datSKUBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('DiscontinuedBy').IsNull and not(DataSet.FieldByName('DiscontinuedDate').IsNull) then
    DataSet.FieldByName('DiscontinuedBy').AsString := FUserID;
end;

procedure TfrmSKUDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datSKU.State in dsEditModes) or (datCosts.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datSKU.State in dsEditModes) then datSKU.Post;
      if (datCosts.State in dsEditModes) then datCosts.Post;
    end
    else
    begin
      datSKU.Cancel;
      datCosts.Cancel;
    end;
  end;
end;

procedure TfrmSKUDEF.FormShow(Sender: TObject);
begin
  qryProductInfo.Close;
  qryProductInfo.ParamByName('ProductID').AsInteger := FProductID;
  qryProductInfo.Open();

  datSKU.Close;
  datSKU.ParamByName('SKUID').AsInteger := FSKUID;
  datSKU.Open();

  datCosts.Close;
  datCosts.ParamByName('SKUID').AsInteger := FSKUID;
  datCosts.Open();
end;

end.
