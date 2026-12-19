unit ufrmConcernCategoriesDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, DB, DBClient,
  Provider, ActnList, ADODB, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxTextEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts, System.UITypes, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxDropDownEdit, cxCurrencyEdit;

type
  TfrmConcernCategoriesDEF = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    pnlMain: TPanel;
    tvConcernCategories: TcxGridDBTableView;
    lvConcernCategories: TcxGridLevel;
    grdConcernCategories: TcxGrid;
    dsConcernCategories: TDataSource;
    tvConcernCategoriesID: TcxGridDBColumn;
    tvConcernCategoriesDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    datConcernCategories: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvConcernCategoriesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datConcernCategoriesBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmConcernCategoriesDEF: TfrmConcernCategoriesDEF;

implementation

uses udmOptionChoices;

{$R *.dfm}

procedure TfrmConcernCategoriesDEF.acCancelExecute(Sender: TObject);
begin
  datConcernCategories.Cancel;
end;

procedure TfrmConcernCategoriesDEF.acNewExecute(Sender: TObject);
begin
  if datConcernCategories.State in [dsEdit, dsInsert] then datConcernCategories.Post;
  datConcernCategories.Append;
end;

procedure TfrmConcernCategoriesDEF.acPostExecute(Sender: TObject);
begin
  if datConcernCategories.State in [dsEdit, dsInsert] then datConcernCategories.Post;
  datConcernCategories.Close;
  datConcernCategories.Open;
end;

procedure TfrmConcernCategoriesDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datConcernCategories.Active and (datConcernCategories.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmConcernCategoriesDEF.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmConcernCategoriesDEF.datConcernCategoriesBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Concern already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmConcernCategoriesDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datConcernCategories.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datConcernCategories.Post
    else
      datConcernCategories.Cancel;
  end;
end;

procedure TfrmConcernCategoriesDEF.FormShow(Sender: TObject);
begin
  datConcernCategories.Close;
  datConcernCategories.Open;
end;

procedure TfrmConcernCategoriesDEF.tvConcernCategoriesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
