unit ufrmCrew;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, ADODB,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, ComCtrls, JvExControls, JvGradient,
  cxDBLookupComboBox, ActnList, ToolWin, DBClient, Provider, cxTextEdit,
  cxCheckBox, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions;

type
  TfrmCrews = class(TPCTSecureForm)
    Panel1: TPanel;
    Panel2: TPanel;
    tvCrew: TcxGridDBTableView;
    lvCrew: TcxGridLevel;
    grdCrew: TcxGrid;
    datCrew: TADODataSet;
    dsCrew: TDataSource;
    tbPCT: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    Separator1: TToolButton;
    alDB: TActionList;
    acPost: TAction;
    acCancel: TAction;
    tvCrewCrewID: TcxGridDBColumn;
    tvCrewCrewName: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvCrewCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure datCrewBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCrews: TfrmCrews;

implementation

uses udmInstallers;

{$R *.dfm}

procedure TfrmCrews.acCancelExecute(Sender: TObject);
begin
  inherited;
  datCrew.CancelUpdates;
end;

procedure TfrmCrews.acPostExecute(Sender: TObject);
begin
  inherited;
  if datCrew.State in [dsEdit, dsInsert] then datCrew.Post;
end;

procedure TfrmCrews.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  if datCrew.Active then
  begin
    acCancel.Enabled := (datCrew.State in [dsEdit, dsInsert]);
    acPost.Enabled := (datCrew.State in [dsEdit, dsInsert]);
  end;
end;

procedure TfrmCrews.datCrewBeforePost(DataSet: TDataSet);
begin
  inherited;
  if Length(Trim(DataSet.FieldByName('CrewName').AsString)) = 0 then Abort;
end;

procedure TfrmCrews.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datCrew.State in [dsEdit, dsInsert] then datCrew.Post;
end;

procedure TfrmCrews.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmCrews.FormShow(Sender: TObject);
begin
  inherited;
  datCrew.Close;
  datCrew.Open;
end;

procedure TfrmCrews.tvCrewCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
