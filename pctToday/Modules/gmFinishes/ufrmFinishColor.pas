unit ufrmFinishColor;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, DB, DBClient,
  Provider, ActnList, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, udmFinishes,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts, System.UITypes, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmFinishColor = class(TForm)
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
    tvFinishColor: TcxGridDBTableView;
    lvFinishColor: TcxGridLevel;
    grdFinishColor: TcxGrid;
    dsFinishColor: TDataSource;
    tvFinishColorFinishColorID: TcxGridDBColumn;
    tvFinishColorDescription: TcxGridDBColumn;
    datFinishColor: TFDQuery;
    qryAlreadyExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvFinishColorCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datFinishColorBeforePost(DataSet: TDataSet);
  private
    FdmFinishes: TdmFinishes;
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property dmFinishes: TdmFinishes read FdmFinishes write FdmFinishes;
  end;

var
  frmFinishColor: TfrmFinishColor;

implementation

{$R *.dfm}

procedure TfrmFinishColor.acCancelExecute(Sender: TObject);
begin
  datFinishColor.Cancel;
end;

procedure TfrmFinishColor.acNewExecute(Sender: TObject);
begin
  if datFinishColor.State in [dsEdit, dsInsert] then datFinishColor.Post;
  datFinishColor.Append;
end;

procedure TfrmFinishColor.acPostExecute(Sender: TObject);
begin
  if datFinishColor.State in [dsEdit, dsInsert] then datFinishColor.Post;
  datFinishColor.Close;
  datFinishColor.Open;
end;

procedure TfrmFinishColor.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datFinishColor.Active and (datFinishColor.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmFinishColor.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('ColorCount').AsInteger > 0;
  end;
end;

procedure TfrmFinishColor.datFinishColorBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Finish Color already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmFinishColor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datFinishColor.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datFinishColor.Post
    else
      datFinishColor.Cancel;
  end;
end;

procedure TfrmFinishColor.FormShow(Sender: TObject);
begin
  datFinishColor.Close;
  datFinishColor.Open;
end;

procedure TfrmFinishColor.tvFinishColorCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
