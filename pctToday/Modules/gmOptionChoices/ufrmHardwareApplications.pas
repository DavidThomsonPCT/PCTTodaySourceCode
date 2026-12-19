unit ufrmHardwareApplications;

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
  TfrmHardwareApplications = class(TForm)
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
    tvHardwareApplications: TcxGridDBTableView;
    lvHardwareApplications: TcxGridLevel;
    grdHardwareApplications: TcxGrid;
    dsHardwareApplications: TDataSource;
    tvHardwareApplicationsID: TcxGridDBColumn;
    tvHardwareApplicationsDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    datHardwareApplications: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvHardwareApplicationsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datHardwareApplicationsBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHardwareApplications: TfrmHardwareApplications;

implementation

uses udmOptionChoices;

{$R *.dfm}

procedure TfrmHardwareApplications.acCancelExecute(Sender: TObject);
begin
  datHardwareApplications.Cancel;
end;

procedure TfrmHardwareApplications.acNewExecute(Sender: TObject);
begin
  if datHardwareApplications.State in [dsEdit, dsInsert] then datHardwareApplications.Post;
  datHardwareApplications.Append;
end;

procedure TfrmHardwareApplications.acPostExecute(Sender: TObject);
begin
  if datHardwareApplications.State in [dsEdit, dsInsert] then datHardwareApplications.Post;
  datHardwareApplications.Close;
  datHardwareApplications.Open;
end;

procedure TfrmHardwareApplications.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datHardwareApplications.Active and (datHardwareApplications.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmHardwareApplications.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('Description').Value := aDescription;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmHardwareApplications.datHardwareApplicationsBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Hardware Application already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmHardwareApplications.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datHardwareApplications.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datHardwareApplications.Post
    else
      datHardwareApplications.Cancel;
  end;
end;

procedure TfrmHardwareApplications.FormShow(Sender: TObject);
begin
  datHardwareApplications.Close;
  datHardwareApplications.Open;
end;

procedure TfrmHardwareApplications.tvHardwareApplicationsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
