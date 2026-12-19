unit ufrmPurchasingItemsSubCategoriesDEF;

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
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, udmPurchasingItems;

type
  TfrmPurchasingItemsSubCategoriesDEF = class(TForm)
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
    tvSubCategories: TcxGridDBTableView;
    lvSubCategories: TcxGridLevel;
    grdSubCategories: TcxGrid;
    datSub: TFDQuery;
    dsSub: TDataSource;
    tvSubCategoriesID: TcxGridDBColumn;
    tvSubCategoriesDescription: TcxGridDBColumn;
    qryMain: TFDQuery;
    dsMain: TDataSource;
    tvSubCategoriesMainCategoryID: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datSubBeforePost(DataSet: TDataSet);
  private
    FdmPurchasingItems: TdmPurchasingItems;
    { Private declarations }
  public
    { Public declarations }
    property dmPurchasingItems: TdmPurchasingItems read FdmPurchasingItems write FdmPurchasingItems;
  end;

var
  frmPurchasingItemsSubCategoriesDEF: TfrmPurchasingItemsSubCategoriesDEF;

implementation

{$R *.dfm}

procedure TfrmPurchasingItemsSubCategoriesDEF.acCancelExecute(Sender: TObject);
begin
  datSub.Cancel;
end;

procedure TfrmPurchasingItemsSubCategoriesDEF.acSaveExecute(Sender: TObject);
begin
  if datSub.State in dsEditModes then datSub.Post;
end;

procedure TfrmPurchasingItemsSubCategoriesDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datSub.Active) and (datSub.State in dsEditModes));
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmPurchasingItemsSubCategoriesDEF.datSubBeforePost(DataSet: TDataSet);
begin
  if Dataset.FieldByName('MainCategoryID').IsNull then
  begin
    MessageDlg('Please select a Main Category.', mtError, [mbOK], 0);
    Abort;
  end;

  if (Dataset.FieldByName('Description').IsNull) or (Length(Dataset.FieldByName('Description').AsString) = 0) then
  begin
    MessageDlg('Please enter a Sub Category.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmPurchasingItemsSubCategoriesDEF.FormShow(Sender: TObject);
begin
  qryMain.Close;
  qryMain.Open();

  datSub.Close;
  datSub.Open();
end;

end.


