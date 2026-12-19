unit ufrmHardwareCenters;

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
  TfrmHardwareCenters = class(TForm)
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
    tvHardwareCenter: TcxGridDBTableView;
    lvHardwareCenter: TcxGridLevel;
    grdHardwareCenters: TcxGrid;
    dsHardwareCenter: TDataSource;
    tvHardwareCenterID: TcxGridDBColumn;
    tvHardwareCenterDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    datHardwareCenters: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvHardwareCenterCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datHardwareCentersBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHardwareCenters: TfrmHardwareCenters;

implementation

uses udmOptionChoices;

{$R *.dfm}

procedure TfrmHardwareCenters.acCancelExecute(Sender: TObject);
begin
  datHardwareCenters.Cancel;
end;

procedure TfrmHardwareCenters.acNewExecute(Sender: TObject);
begin
  if datHardwareCenters.State in [dsEdit, dsInsert] then datHardwareCenters.Post;
  datHardwareCenters.Append;
end;

procedure TfrmHardwareCenters.acPostExecute(Sender: TObject);
begin
  if datHardwareCenters.State in [dsEdit, dsInsert] then datHardwareCenters.Post;
  datHardwareCenters.Close;
  datHardwareCenters.Open;
end;

procedure TfrmHardwareCenters.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datHardwareCenters.Active and (datHardwareCenters.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmHardwareCenters.AlreadyExists(const aDescription: String): boolean;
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

procedure TfrmHardwareCenters.datHardwareCentersBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Hardware Size already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmHardwareCenters.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datHardwareCenters.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datHardwareCenters.Post
    else
      datHardwareCenters.Cancel;
  end;
end;

procedure TfrmHardwareCenters.FormShow(Sender: TObject);
begin
  datHardwareCenters.Close;
  datHardwareCenters.Open;
end;

procedure TfrmHardwareCenters.tvHardwareCenterCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
