unit ufrmPurchasingManufacturers;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions,
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, cxHyperLinkEdit,
  udmPurchasingItems;

type
  TfrmPurchasingManufacturers = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlLookups: TJvCaptionPanel;
    tvManufacturers: TcxGridDBTableView;
    lvManufacturers: TcxGridLevel;
    grdManufacturers: TcxGrid;
    datManufacturers: TFDQuery;
    dsManufacturers: TDataSource;
    tvManufacturersID: TcxGridDBColumn;
    tvManufacturersDescription: TcxGridDBColumn;
    tvManufacturersWebSite: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datManufacturersBeforePost(DataSet: TDataSet);
  private
    FdmPurchasingItems: TdmPurchasingItems;
    { Private declarations }
  public
    { Public declarations }
    property dmPurchasingItems: TdmPurchasingItems read FdmPurchasingItems write FdmPurchasingItems;
  end;

var
  frmPurchasingManufacturers: TfrmPurchasingManufacturers;

implementation

{$R *.dfm}

procedure TfrmPurchasingManufacturers.acCancelExecute(Sender: TObject);
begin
  datManufacturers.Cancel;
end;

procedure TfrmPurchasingManufacturers.acSaveExecute(Sender: TObject);
begin
  if datManufacturers.State in dsEditModes then datManufacturers.Post;
end;

procedure TfrmPurchasingManufacturers.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datManufacturers.Active) and (datManufacturers.State in dsEditModes));
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmPurchasingManufacturers.datManufacturersBeforePost(
  DataSet: TDataSet);
begin
  if (Dataset.FieldByName('Description').IsNull) or (Length(Dataset.FieldByName('Description').AsString) = 0) then
  begin
    MessageDlg('Please enter a dManufacturer.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmPurchasingManufacturers.FormShow(Sender: TObject);
begin
  datManufacturers.Close;
  datManufacturers.Open();
end;

end.


