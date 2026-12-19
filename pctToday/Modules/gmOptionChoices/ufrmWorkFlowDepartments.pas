unit ufrmWorkFlowDepartments;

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
  cxDropDownEdit;

type
  TfrmWorkFlowDepartments = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    dsWorkFlowDepartments: TDataSource;
    pnlMain: TPanel;
    tvWorkFlowDepartments: TcxGridDBTableView;
    lvWorkFlowDepartments: TcxGridLevel;
    grdWorkFlowDepartments: TcxGrid;
    tvWorkFlowDepartmentsID: TcxGridDBColumn;
    tvWorkFlowDepartmentsDescription: TcxGridDBColumn;
    datWorkFlowDepartments: TFDQuery;
    qryAlreadyExists: TFDQuery;
    tvWorkFlowDepartmentsApplication: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvWorkFlowDepartmentsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datWorkFlowDepartmentsBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription, aApplication: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWorkFlowDepartments: TfrmWorkFlowDepartments;

implementation

uses udmWorkFlows;

{$R *.dfm}

procedure TfrmWorkFlowDepartments.acCancelExecute(Sender: TObject);
begin
  datWorkFlowDepartments.Cancel;
end;

procedure TfrmWorkFlowDepartments.acNewExecute(Sender: TObject);
begin
  if datWorkFlowDepartments.State in [dsEdit, dsInsert] then datWorkFlowDepartments.Post;
  datWorkFlowDepartments.Append;
end;

procedure TfrmWorkFlowDepartments.acPostExecute(Sender: TObject);
begin
  if datWorkFlowDepartments.State in [dsEdit, dsInsert] then datWorkFlowDepartments.Post;
  datWorkFlowDepartments.Close;
  datWorkFlowDepartments.Open;
end;

procedure TfrmWorkFlowDepartments.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datWorkFlowDepartments.Active and (datWorkFlowDepartments.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled
end;

function TfrmWorkFlowDepartments.AlreadyExists(const aDescription, aApplication: String): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('Description').Value := aDescription;
  qryAlreadyExists.ParamByName('Application').Value := aApplication;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmWorkFlowDepartments.datWorkFlowDepartmentsBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString, DataSet.FieldByName('Application').AsString) then
  begin
    MessageDlg('This Wood Type already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmWorkFlowDepartments.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datWorkFlowDepartments.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datWorkFlowDepartments.Post
    else
      datWorkFlowDepartments.Cancel;
  end;
end;

procedure TfrmWorkFlowDepartments.FormShow(Sender: TObject);
begin
  datWorkFlowDepartments.Close;
  datWorkFlowDepartments.Open;
end;

procedure TfrmWorkFlowDepartments.tvWorkFlowDepartmentsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
