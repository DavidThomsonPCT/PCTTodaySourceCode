unit ufrmTaskCategories;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes;

type
  TfrmTaskCategories = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datCategories: TFDQuery;
    dsCategories: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvCategories: TcxGridDBTableView;
    lvCategories: TcxGridLevel;
    grdCategories: TcxGrid;
    tvCategoriesID: TcxGridDBColumn;
    tvCategoriesDescription: TcxGridDBColumn;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTaskCategories: TfrmTaskCategories;

implementation

{$R *.dfm}

uses udmTimeTracking;

procedure TfrmTaskCategories.acCancelExecute(Sender: TObject);
begin
  datCategories.Cancel;
end;

procedure TfrmTaskCategories.acNewExecute(Sender: TObject);
begin
  if datCategories.State in [dsEdit, dsInsert] then datCategories.Post;
  datCategories.Insert;
end;

procedure TfrmTaskCategories.acSaveExecute(Sender: TObject);
begin
  if datCategories.State in [dsEdit, dsInsert] then datCategories.Post;
end;

procedure TfrmTaskCategories.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datCategories.Active and (datCategories.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled :=not(acSave.Enabled);
end;

procedure TfrmTaskCategories.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCategories.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datCategories.Post
    else
      datCategories.Cancel;
  end;
end;

procedure TfrmTaskCategories.FormShow(Sender: TObject);
begin
  datCategories.Close;
  datCategories.Open();
end;

end.
