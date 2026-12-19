unit ufrmPurchasingItemsMainCategoriesDEF;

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
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, System.UITypes,
  udmPurchasingItems;

type
  TfrmPurchasingItemsMainCategoriesDEF = class(TForm)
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
    tvMainCategories: TcxGridDBTableView;
    lvMainCategories: TcxGridLevel;
    grdMainCategories: TcxGrid;
    datMain: TFDQuery;
    dsMain: TDataSource;
    tvMainCategoriesID: TcxGridDBColumn;
    tvMainCategoriesDescription: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datMainBeforePost(DataSet: TDataSet);
  private
    FdmPurchasingItems: TdmPurchasingItems;
    { Private declarations }
  public
    { Public declarations }
    property dmPurchasingItems: TdmPurchasingItems read FdmPurchasingItems write FdmPurchasingItems;
  end;

var
  frmPurchasingItemsMainCategoriesDEF: TfrmPurchasingItemsMainCategoriesDEF;

implementation

{$R *.dfm}

procedure TfrmPurchasingItemsMainCategoriesDEF.acCancelExecute(Sender: TObject);
begin
  datMain.Cancel;
end;

procedure TfrmPurchasingItemsMainCategoriesDEF.acSaveExecute(Sender: TObject);
begin
  if datMain.State in dsEditModes then datMain.Post;
end;

procedure TfrmPurchasingItemsMainCategoriesDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datMain.Active) and (datMain.State in dsEditModes));
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmPurchasingItemsMainCategoriesDEF.datMainBeforePost(
  DataSet: TDataSet);
begin
  if (Dataset.FieldByName('Description').IsNull) or (Length(Dataset.FieldByName('Description').AsString) = 0) then
  begin
    MessageDlg('Please enter a Main Category.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmPurchasingItemsMainCategoriesDEF.FormShow(Sender: TObject);
begin
  datMain.Close;
  datMain.Open();
end;

end.


