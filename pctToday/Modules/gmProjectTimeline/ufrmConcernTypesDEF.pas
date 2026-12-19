unit ufrmConcernTypesDEF;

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
  cxDropDownEdit, cxCurrencyEdit, cxDBLookupComboBox;

type
  TfrmConcernTypesDEF = class(TForm)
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
    tvConcernTypes: TcxGridDBTableView;
    lvConcernTypes: TcxGridLevel;
    grdConcernTypes: TcxGrid;
    dsConcernTypes: TDataSource;
    tvConcernTypesID: TcxGridDBColumn;
    tvConcernTypesDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    datConcernTypes: TFDQuery;
    qryCategories: TFDQuery;
    dsCategories: TDataSource;
    tvConcernTypesCategoryID: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvConcernTypesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datConcernTypesBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmConcernTypesDEF: TfrmConcernTypesDEF;

implementation

uses udmOptionChoices;

{$R *.dfm}

procedure TfrmConcernTypesDEF.acCancelExecute(Sender: TObject);
begin
  datConcernTypes.Cancel;
end;

procedure TfrmConcernTypesDEF.acNewExecute(Sender: TObject);
begin
  if datConcernTypes.State in [dsEdit, dsInsert] then datConcernTypes.Post;
  datConcernTypes.Append;
end;

procedure TfrmConcernTypesDEF.acPostExecute(Sender: TObject);
begin
  if datConcernTypes.State in [dsEdit, dsInsert] then datConcernTypes.Post;
  datConcernTypes.Close;
  datConcernTypes.Open;
end;

procedure TfrmConcernTypesDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datConcernTypes.Active and (datConcernTypes.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmConcernTypesDEF.AlreadyExists(const aDescription: String): boolean;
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

procedure TfrmConcernTypesDEF.datConcernTypesBeforePost(DataSet: TDataSet);
begin
//  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
//  begin
//    MessageDlg('This Concern already exists.', mtError, [mbOK], 0);
//    Abort;
//  end;
end;

procedure TfrmConcernTypesDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datConcernTypes.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datConcernTypes.Post
    else
      datConcernTypes.Cancel;
  end;
end;

procedure TfrmConcernTypesDEF.FormShow(Sender: TObject);
begin
  qryCategories.Close;
  qryCategories.Open();

  datConcernTypes.Close;
  datConcernTypes.Open();
end;

procedure TfrmConcernTypesDEF.tvConcernTypesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
