unit ufrmDoorInsideEdgesDEF;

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
  dxScrollbarAnnotations, Vcl.AppEvnts, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxContainer, cxLabel,
  cxDBLookupComboBox, System.UITypes;

type
  TfrmDoorInsideEdgesDEF = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    dsDoorInsideEdges: TDataSource;
    pnlMain: TPanel;
    tvDoorInsideEdges: TcxGridDBTableView;
    lvDoorInsideEdges: TcxGridLevel;
    grdDoorInsideEdges: TcxGrid;
    tvDoorInsideEdgesID: TcxGridDBColumn;
    tvDoorInsideEdgesDescription: TcxGridDBColumn;
    datDoorInsideEdges: TFDQuery;
    qryAlreadyExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvDoorInsideEdgesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datDoorInsideEdgesBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDoorInsideEdgesDEF: TfrmDoorInsideEdgesDEF;

implementation

uses udmCustomFinishes;

{$R *.dfm}

procedure TfrmDoorInsideEdgesDEF.acCancelExecute(Sender: TObject);
begin
  datDoorInsideEdges.Cancel;
end;

procedure TfrmDoorInsideEdgesDEF.acNewExecute(Sender: TObject);
begin
  if datDoorInsideEdges.State in [dsEdit, dsInsert] then datDoorInsideEdges.Post;
  datDoorInsideEdges.Append;
end;

procedure TfrmDoorInsideEdgesDEF.acPostExecute(Sender: TObject);
begin
  if datDoorInsideEdges.State in [dsEdit, dsInsert] then datDoorInsideEdges.Post;
  datDoorInsideEdges.Close;
  datDoorInsideEdges.Open;
end;

procedure TfrmDoorInsideEdgesDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datDoorInsideEdges.Active and (datDoorInsideEdges.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled
end;

function TfrmDoorInsideEdgesDEF.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('RecordCount').AsInteger > 0;
  end;
end;

procedure TfrmDoorInsideEdgesDEF.datDoorInsideEdgesBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Inside Edge already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmDoorInsideEdgesDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datDoorInsideEdges.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datDoorInsideEdges.Post
    else
      datDoorInsideEdges.Cancel;
  end;
end;

procedure TfrmDoorInsideEdgesDEF.FormShow(Sender: TObject);
begin
  datDoorInsideEdges.Close;
  datDoorInsideEdges.Open;
end;

procedure TfrmDoorInsideEdgesDEF.tvDoorInsideEdgesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
