unit ufrmIssueTypesDEF;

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
  TfrmIssueTypesDEF = class(TForm)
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
    tvIssueTypes: TcxGridDBTableView;
    lvIssueTypes: TcxGridLevel;
    grdIssueTypes: TcxGrid;
    dsIssueTypes: TDataSource;
    tvIssueTypesID: TcxGridDBColumn;
    tvIssueTypesDescription: TcxGridDBColumn;
    datIssueTypes: TFDQuery;
    qryAlreadyExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvIssueTypesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datIssueTypesBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmIssueTypesDEF: TfrmIssueTypesDEF;

implementation

uses udmProductionSiteIssues;

{$R *.dfm}

procedure TfrmIssueTypesDEF.acCancelExecute(Sender: TObject);
begin
  datIssueTypes.Cancel;
end;

procedure TfrmIssueTypesDEF.acNewExecute(Sender: TObject);
begin
  if datIssueTypes.State in [dsEdit, dsInsert] then datIssueTypes.Post;
  datIssueTypes.Append;
end;

procedure TfrmIssueTypesDEF.acPostExecute(Sender: TObject);
begin
  if datIssueTypes.State in [dsEdit, dsInsert] then datIssueTypes.Post;
  datIssueTypes.Close;
  datIssueTypes.Open();
end;

procedure TfrmIssueTypesDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datIssueTypes.Active and (datIssueTypes.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmIssueTypesDEF.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.Open();
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmIssueTypesDEF.datIssueTypesBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Issue Type already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmIssueTypesDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datIssueTypes.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datIssueTypes.Post
    else
      datIssueTypes.Cancel;
  end;
end;

procedure TfrmIssueTypesDEF.FormShow(Sender: TObject);
begin
  datIssueTypes.Close;
  datIssueTypes.Open();
end;

procedure TfrmIssueTypesDEF.tvIssueTypesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
