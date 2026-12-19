unit ufrmLeadCategory;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  cxCurrencyEdit, cxDBLookupComboBox, cxTextEdit, PCTExpandAll, PCTCollapseAll;

type
  TfrmLeadCategory = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    datCategories: TFDQuery;
    dsCategories: TDataSource;
    qryTypes: TFDQuery;
    dsTypes: TDataSource;
    tvCategories: TcxGridDBTableView;
    lvCategories: TcxGridLevel;
    grdCategories: TcxGrid;
    tvCategoriesCatID: TcxGridDBColumn;
    tvCategoriesTypeID: TcxGridDBColumn;
    tvCategoriesName: TcxGridDBColumn;
    tvCategoriesUsed: TcxGridDBColumn;
    ToolButton2: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvCategoriesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FCategoryID: integer;
    { Private declarations }
  public
    { Public declarations }
    property CategoryID: integer read FCategoryID write FCategoryID;
  end;

var
  frmLeadCategory: TfrmLeadCategory;

implementation

{$R *.dfm}

uses udmLeadTypeCategorySource;

procedure TfrmLeadCategory.acCancelExecute(Sender: TObject);
begin
  datCategories.Cancel;
end;

procedure TfrmLeadCategory.acNewExecute(Sender: TObject);
begin
  if datCategories.State in [dsEdit, dsInsert] then datCategories.Post;
  datCategories.Insert;
end;

procedure TfrmLeadCategory.acSaveExecute(Sender: TObject);
begin
  if datCategories.State in [dsEdit, dsInsert] then datCategories.Post;
end;

procedure TfrmLeadCategory.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datCategories.Active and (datCategories.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmLeadCategory.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datCategories.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datCategories.Post;
    end;
  end;
end;

procedure TfrmLeadCategory.FormShow(Sender: TObject);
begin
  qryTypes.Close;
  qryTypes.Open;

  datCategories.Close;
  datCategories.Open;

  btnExpandAll.Click;
end;

procedure TfrmLeadCategory.tvCategoriesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
