unit ufrmBuilderOptionSubCategories;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes, dxUIAClasses,
  cxMemo, cxContainer, cxDBEdit, cxLabel;

type
  TfrmBuilderOptionSubCategories = class(TForm)
    ActionToolBar1: TActionToolBar;
    dsCategories: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvCategories: TcxGridDBTableView;
    lvCategories: TcxGridLevel;
    grdCategories: TcxGrid;
    tvCategoriesID: TcxGridDBColumn;
    tvCategoriesDescription: TcxGridDBColumn;
    tvCategoriesSelectionSort: TcxGridDBColumn;
    datCategories: TFDQuery;
    qryAlreadyExists: TFDQuery;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    JvCaptionPanel1: TJvCaptionPanel;
    qryBuilder: TFDQuery;
    dsBuilder: TDataSource;
    cxLabel1: TcxLabel;
    edtBuilderName: TcxDBTextEdit;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datCategoriesBeforePost(DataSet: TDataSet);
    procedure datCategoriesNewRecord(DataSet: TDataSet);
  private
    FBuilderID: integer;
    function AlreadyExists(const aSubCategory: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property BuilderID: integer read FBuilderID write FBuilderID;
  end;

var
  frmBuilderOptionSubCategories: TfrmBuilderOptionSubCategories;

implementation

{$R *.dfm}

uses udmBuilderProgram;

procedure TfrmBuilderOptionSubCategories.acCancelExecute(Sender: TObject);
begin
  datCategories.Cancel;
end;

procedure TfrmBuilderOptionSubCategories.acNewExecute(Sender: TObject);
begin
  if datCategories.State in [dsEdit, dsInsert] then datCategories.Post;
  datCategories.Insert;
end;

procedure TfrmBuilderOptionSubCategories.acSaveExecute(Sender: TObject);
begin
  if datCategories.State in [dsEdit, dsInsert] then datCategories.Post;
end;

procedure TfrmBuilderOptionSubCategories.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datCategories.Active and (datCategories.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled :=not(acSave.Enabled);
end;

function TfrmBuilderOptionSubCategories.AlreadyExists(const aSubCategory: String): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Category').AsString := aSubCategory;
  qryAlreadyExists.Open();
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmBuilderOptionSubCategories.datCategoriesBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsInsert) and (AlreadyExists(DataSet.FieldByName('Description').AsString)) then
  begin
    MessageDlg('The Category already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmBuilderOptionSubCategories.datCategoriesNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('BuilderID').AsInteger := FBuilderID;
end;

procedure TfrmBuilderOptionSubCategories.FormClose(Sender: TObject;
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

procedure TfrmBuilderOptionSubCategories.FormShow(Sender: TObject);
begin
  qryBuilder.Close;
  qryBuilder.ParamByName('BuilderID').AsInteger := FBuilderID;
  qryBuilder.Open();

  datCategories.Close;
  datCategories.ParamByName('BuilderID').AsInteger := FBuilderID;
  datCategories.Open();
end;

end.
