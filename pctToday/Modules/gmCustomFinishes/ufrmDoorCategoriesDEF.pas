unit ufrmDoorCategoriesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Menus, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxDBData,
  cxCurrencyEdit, cxDBLookupComboBox, cxTextEdit, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxHyperLinkEdit,
  System.UITypes;

type
  TfrmDoorCategoriesDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    datDoorCategories: TFDQuery;
    dsDoorCategories: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    tvCate: TcxGridDBTableView;
    lvCate: TcxGridLevel;
    grdCate: TcxGrid;
    tvCateID: TcxGridDBColumn;
    tvCateDoorImageType: TcxGridDBColumn;
    tvCateDescription: TcxGridDBColumn;
    tvCateImageFile: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDoorCategoriesDEF: TfrmDoorCategoriesDEF;

implementation

{$R *.dfm}

uses udmCustomFinishes;

procedure TfrmDoorCategoriesDEF.acCancelExecute(Sender: TObject);
begin
  datDoorCategories.Cancel;
end;

procedure TfrmDoorCategoriesDEF.acSaveExecute(Sender: TObject);
begin
  if datDoorCategories.State in dsEditModes then datDoorCategories.Post;
end;

procedure TfrmDoorCategoriesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datDoorCategories.Active and (datDoorCategories.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmDoorCategoriesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datDoorCategories.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datDoorCategories.Post
    else
      datDoorCategories.Cancel;
  end;
end;

procedure TfrmDoorCategoriesDEF.FormShow(Sender: TObject);
var
  i : integer;
begin
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TFDQuery) then
    begin
      if TFDQuery(components[i]).Active = False then TFDQuery(components[i]).Active := True;
    end;
  end;
end;

end.
