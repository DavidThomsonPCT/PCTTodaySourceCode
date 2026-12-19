unit ufrmPurchasingItemsMainCategories;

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
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox;

type
  TfrmPurchasingItemsMainCategories = class(TForm)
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
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPurchasingItemsMainCategories: TfrmPurchasingItemsMainCategories;

implementation

{$R *.dfm}

uses udmPurchasingItems;

procedure TfrmPurchasingItemsMainCategories.acCancelExecute(Sender: TObject);
begin
  datMain.Cancel;
end;

procedure TfrmPurchasingItemsMainCategories.acSaveExecute(Sender: TObject);
begin
  if datMain.State in dsEditModes then datMain.Post;
end;

procedure TfrmPurchasingItemsMainCategories.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datMain.Active) and (datMain.State in dsEditModes));
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmPurchasingItemsMainCategories.datMainBeforePost(
  DataSet: TDataSet);
begin
  if (Dataset.FieldByName('Description').IsNull) or (Length(Dataset.FieldByName('Description').AsString) = 0) then
  begin
    MessageDlg('Please enter a Main Category.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmPurchasingItemsMainCategories.FormShow(Sender: TObject);
begin
  datMain.Close;
  datMain.Open();
end;

end.


