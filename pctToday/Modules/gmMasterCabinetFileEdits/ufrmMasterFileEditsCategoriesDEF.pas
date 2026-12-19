unit ufrmMasterFileEditsCategoriesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, Data.DB, cxDBData, cxCurrencyEdit,
  cxTextEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmMasterFileEditsCategoriesDEF = class(TForm)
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
    JvCaptionPanel1: TJvCaptionPanel;
    grdCategories: TcxGrid;
    tvCategories: TcxGridDBTableView;
    tvCategoriesID: TcxGridDBColumn;
    tvCategoriesDescription: TcxGridDBColumn;
    lvCategories: TcxGridLevel;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure tvCategoriesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMasterFileEditsCategoriesDEF: TfrmMasterFileEditsCategoriesDEF;

implementation

{$R *.dfm}

uses udmMasterCabinetFileEdits;

procedure TfrmMasterFileEditsCategoriesDEF.acCancelExecute(Sender: TObject);
begin
  datCategories.Cancel;
end;

procedure TfrmMasterFileEditsCategoriesDEF.acNewExecute(Sender: TObject);
begin
  if datCategories.State in dsEditModes then datCategories.Post;
  datCategories.Insert;
end;

procedure TfrmMasterFileEditsCategoriesDEF.acSaveExecute(Sender: TObject);
begin
  if datCategories.State in dsEditModes then datCategories.Post;
end;

procedure TfrmMasterFileEditsCategoriesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datCategories.Active and (datCategories.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmMasterFileEditsCategoriesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCategories.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datCategories.Post
    else
      datCategories.Cancel;
  end;
end;

procedure TfrmMasterFileEditsCategoriesDEF.FormShow(Sender: TObject);
begin
  datCategories.Close;
  datCategories.Open();
end;

procedure TfrmMasterFileEditsCategoriesDEF.tvCategoriesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

end.
