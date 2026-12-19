unit ufrmDoorConstructionsDEF;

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
  TfrmDoorConstructionsDEF = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    dsDoorConstructions: TDataSource;
    pnlMain: TPanel;
    tvDoorConstructions: TcxGridDBTableView;
    lvDoorConstructions: TcxGridLevel;
    grdDoorConstructions: TcxGrid;
    tvDoorConstructionsID: TcxGridDBColumn;
    tvDoorConstructionsDescription: TcxGridDBColumn;
    datDoorConstructions: TFDQuery;
    qryAlreadyExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvDoorConstructionsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datDoorConstructionsBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDoorConstructionsDEF: TfrmDoorConstructionsDEF;

implementation

uses udmCustomFinishes;

{$R *.dfm}

procedure TfrmDoorConstructionsDEF.acCancelExecute(Sender: TObject);
begin
  datDoorConstructions.Cancel;
end;

procedure TfrmDoorConstructionsDEF.acNewExecute(Sender: TObject);
begin
  if datDoorConstructions.State in [dsEdit, dsInsert] then datDoorConstructions.Post;
  datDoorConstructions.Append;
end;

procedure TfrmDoorConstructionsDEF.acPostExecute(Sender: TObject);
begin
  if datDoorConstructions.State in [dsEdit, dsInsert] then datDoorConstructions.Post;
  datDoorConstructions.Close;
  datDoorConstructions.Open;
end;

procedure TfrmDoorConstructionsDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datDoorConstructions.Active and (datDoorConstructions.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled
end;

function TfrmDoorConstructionsDEF.AlreadyExists(const aDescription: String): boolean;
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

procedure TfrmDoorConstructionsDEF.datDoorConstructionsBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Door Construction already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmDoorConstructionsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datDoorConstructions.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datDoorConstructions.Post
    else
      datDoorConstructions.Cancel;
  end;
end;

procedure TfrmDoorConstructionsDEF.FormShow(Sender: TObject);
begin
  datDoorConstructions.Close;
  datDoorConstructions.Open;
end;

procedure TfrmDoorConstructionsDEF.tvDoorConstructionsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
