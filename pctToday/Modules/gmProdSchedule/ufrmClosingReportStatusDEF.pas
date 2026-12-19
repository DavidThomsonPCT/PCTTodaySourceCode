unit ufrmClosingReportStatusDEF;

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
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmClosingReportStatusDEF = class(TForm)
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
    tvStatus: TcxGridDBTableView;
    lvStatus: TcxGridLevel;
    grdStatus: TcxGrid;
    dsStatus: TDataSource;
    tvStatusID: TcxGridDBColumn;
    tvStatusDescription: TcxGridDBColumn;
    datStatus: TADODataSet;
    qryAlreadyExists: TADODataSet;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvStatusCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datStatusBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmClosingReportStatusDEF: TfrmClosingReportStatusDEF;

implementation

uses udmProdSchedule;

{$R *.dfm}

procedure TfrmClosingReportStatusDEF.acCancelExecute(Sender: TObject);
begin
  datStatus.Cancel;
end;

procedure TfrmClosingReportStatusDEF.acNewExecute(Sender: TObject);
begin
  if datStatus.State in [dsEdit, dsInsert] then datStatus.Post;
  datStatus.Append;
end;

procedure TfrmClosingReportStatusDEF.acPostExecute(Sender: TObject);
begin
  if datStatus.State in [dsEdit, dsInsert] then datStatus.Post;
  datStatus.Close;
  datStatus.Open;
end;

procedure TfrmClosingReportStatusDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datStatus.Active and (datStatus.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmClosingReportStatusDEF.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.Parameters.ParamByName('Description').Value := aDescription;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmClosingReportStatusDEF.datStatusBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Issue Type already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmClosingReportStatusDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datStatus.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datStatus.Post
    else
      datStatus.Cancel;
  end;
end;

procedure TfrmClosingReportStatusDEF.FormShow(Sender: TObject);
begin
  datStatus.Close;
  datStatus.Open;
end;

procedure TfrmClosingReportStatusDEF.tvStatusCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
