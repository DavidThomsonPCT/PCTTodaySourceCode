unit ufrmLocationsDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, DB, DBClient,
  Provider, ActnList, ADODB, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxTextEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxContainer, cxLabel;

type
  TfrmLocationsDEF = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    dsLocations: TDataSource;
    pnlMain: TPanel;
    tvLocations: TcxGridDBTableView;
    lvLocations: TcxGridLevel;
    grdLocations: TcxGrid;
    tvLocationsID: TcxGridDBColumn;
    tvLocationsDescription: TcxGridDBColumn;
    datLocations: TFDQuery;
    qryAlreadyExists: TFDQuery;
    cxLabel1: TcxLabel;
    cxTextEdit1: TcxTextEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvLocationsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datLocationsBeforePost(DataSet: TDataSet);
    procedure datLocationsNewRecord(DataSet: TDataSet);
  private
    FProjectID: integer;
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmLocationsDEF: TfrmLocationsDEF;

implementation

uses udmProjectPlansAmendments;

{$R *.dfm}

procedure TfrmLocationsDEF.acCancelExecute(Sender: TObject);
begin
  datLocations.Cancel;
end;

procedure TfrmLocationsDEF.acNewExecute(Sender: TObject);
begin
  if datLocations.State in [dsEdit, dsInsert] then datLocations.Post;
  datLocations.Append;
end;

procedure TfrmLocationsDEF.acPostExecute(Sender: TObject);
begin
  if datLocations.State in [dsEdit, dsInsert] then datLocations.Post;
  datLocations.Close;
  datLocations.Open;
end;

procedure TfrmLocationsDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datLocations.Active and (datLocations.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled
end;

function TfrmLocationsDEF.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('LocationCount').AsInteger > 0;
  end;
end;

procedure TfrmLocationsDEF.datLocationsBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Location already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmLocationsDEF.datLocationsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
end;

procedure TfrmLocationsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datLocations.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datLocations.Post
    else
      datLocations.Cancel;
  end;
end;

procedure TfrmLocationsDEF.FormShow(Sender: TObject);
begin
  datLocations.Close;
  datLocations.ParamByName('ProjectID').AsInteger := FProjectID;
  datLocations.Open;
end;

procedure TfrmLocationsDEF.tvLocationsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
