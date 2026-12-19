unit ufrmCabinetPOQtys;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, Data.DB, cxDBData,
  cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit,
  cxTextEdit, cxLabel, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Data.Win.ADODB, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxCurrencyEdit, System.UITypes;

type
  TfrmCabinetPOQtys = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    datPOHeader: TADODataSet;
    dsPOHeader: TDataSource;
    datPOItems: TADODataSet;
    dsPOItems: TDataSource;
    tvItems: TcxGridDBTableView;
    lvItems: TcxGridLevel;
    grdItems: TcxGrid;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    edtJobNumPart: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtPONumber: TcxDBTextEdit;
    edtVendor: TcxDBTextEdit;
    edtReadyBy: TcxDBTextEdit;
    edtCreatedDate: TcxDBDateEdit;
    edtReadyDate: TcxDBDateEdit;
    tvItemsID: TcxGridDBColumn;
    tvItemsPOHeaderID: TcxGridDBColumn;
    tvItemsPartNumber: TcxGridDBColumn;
    tvItemsQty: TcxGridDBColumn;
    tvItemsCost: TcxGridDBColumn;
    tvItemsTotal: TcxGridDBColumn;
    tvItemsQtyEnteredBy: TcxGridDBColumn;
    tvItemsQtyEnteredDate: TcxGridDBColumn;
    tvItemsProductName: TcxGridDBColumn;
    tvItemsMaterial: TcxGridDBColumn;
    tvItemsType: TcxGridDBColumn;
    tvItemsCenterToCenter: TcxGridDBColumn;
    datPOItemsID: TAutoIncField;
    datPOItemsPOHeaderID: TIntegerField;
    datPOItemsPartNumber: TStringField;
    datPOItemsQty: TBCDField;
    datPOItemsCost: TBCDField;
    datPOItemsExtCost: TFMTBCDField;
    datPOItemsQtyEnteredBy: TStringField;
    datPOItemsQtyEnteredDate: TDateTimeField;
    datPOItemsProductName: TStringField;
    datPOItemsMaterial: TStringField;
    datPOItemsType: TStringField;
    datPOItemsCenterToCenter: TFloatField;
    datPOItemsTotal: TCurrencyField;
    procedure tvItemsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvItemsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datPOItemsCalcFields(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datPOItemsAfterOpen(DataSet: TDataSet);
    procedure datPOItemsAfterPost(DataSet: TDataSet);
    procedure edtReadyDatePropertiesChange(Sender: TObject);
  private
    FPOHeaderID: integer;
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property POHeaderID: integer read FPOHeaderID write FPOHeaderID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmCabinetPOQtys: TfrmCabinetPOQtys;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmCabinetPOQtys.acCancelExecute(Sender: TObject);
begin
  datPOHeader.Cancel;
  datPOItems.Cancel;
end;

procedure TfrmCabinetPOQtys.acSaveExecute(Sender: TObject);
begin
  if (datPOHeader.State in dsEditModes) then datPOHeader.Post;
  if (datPOItems.State in dsEditModes) then datPOItems.Post;
end;

procedure TfrmCabinetPOQtys.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datPOHeader.Active and (datPOHeader.State in dsEditModes)) or
     (datPOItems.Active and (datPOItems.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCabinetPOQtys.datPOItemsAfterOpen(DataSet: TDataSet);
begin
  DataSet.DisableControls;
  DataSet.Filter := 'Qty = 0';
  DataSet.Filtered := True;
  edtReadyDate.Enabled := (DataSet.RecordCount = 0);
  DataSet.Filtered := False;
  DataSet.EnableControls;
end;

procedure TfrmCabinetPOQtys.datPOItemsAfterPost(DataSet: TDataSet);
begin
  DataSet.DisableControls;
  DataSet.Filter := 'Qty = 0';
  DataSet.Filtered := True;
  edtReadyDate.Enabled := (DataSet.RecordCount = 0);
  DataSet.Filtered := False;
  DataSet.EnableControls;
end;

procedure TfrmCabinetPOQtys.datPOItemsCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Total').AsCurrency :=
    DataSet.FieldByName('Qty').AsInteger * DataSet.FieldByName('Cost').AsCurrency;
end;

procedure TfrmCabinetPOQtys.edtReadyDatePropertiesChange(Sender: TObject);
begin
  if datPOHeader.State in dsEditModes then
  begin
    if Length(VarToStr(edtReadyDate.EditingValue)) <> 0 then
    begin
      edtReadyBy.Text := FUserID;
    end
    else
    begin
      edtReadyBy.Clear;
    end;
  end;
end;

procedure TfrmCabinetPOQtys.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datPOHeader.State in dsEditModes) or (datPOItems.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datPOHeader.State in dsEditModes) then datPOHeader.Post;
      if (datPOItems.State in dsEditModes) then datPOItems.Post;
    end
    else
    begin
      datPOHeader.Cancel;
      datPOItems.Cancel;
    end;
  end;
end;

procedure TfrmCabinetPOQtys.FormShow(Sender: TObject);
begin
  datPOHeader.Close;
  datPOHeader.Parameters.ParamByName('HeaderID').Value := FPOHeaderID;
  datPOHeader.Open;

  datPOItems.Close;
  datPOItems.Parameters.ParamByName('HeaderID').Value := FPOHeaderID;
  datPOItems.Open;
end;

procedure TfrmCabinetPOQtys.tvItemsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmCabinetPOQtys.tvItemsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if AItem = tvItemsQty then
    AAllow := True
  else
    AAllow := False;
end;

end.
