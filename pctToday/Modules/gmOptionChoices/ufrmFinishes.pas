unit ufrmFinishes;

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
  cxDropDownEdit, cxDBLookupComboBox;

type
  TfrmFinishes = class(TForm)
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
    tvFinishes: TcxGridDBTableView;
    lvFinishes: TcxGridLevel;
    grdFinishes: TcxGrid;
    dsFinishes: TDataSource;
    tvFinishesID: TcxGridDBColumn;
    tvFinishesDescription: TcxGridDBColumn;
    datFinishes: TFDQuery;
    qryAlreadyExists: TFDQuery;
    tvFinishesApplication: TcxGridDBColumn;
    tvFinishesGroupID: TcxGridDBColumn;
    qryGroups: TFDQuery;
    dsGroups: TDataSource;
    tvFinishesFinishNumber: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvFinishesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datFinishesBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription, aApplication: String; aGroupID: integer; aFinishNumber: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFinishes: TfrmFinishes;

implementation

uses udmOptionChoices;

{$R *.dfm}

procedure TfrmFinishes.acCancelExecute(Sender: TObject);
begin
  datFinishes.Cancel;
end;

procedure TfrmFinishes.acNewExecute(Sender: TObject);
begin
  if datFinishes.State in [dsEdit, dsInsert] then datFinishes.Post;
  datFinishes.Append;
end;

procedure TfrmFinishes.acPostExecute(Sender: TObject);
begin
  if datFinishes.State in [dsEdit, dsInsert] then datFinishes.Post;
  datFinishes.Close;
  datFinishes.Open();
end;

procedure TfrmFinishes.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datFinishes.Active and (datFinishes.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmFinishes.AlreadyExists(const aDescription, aApplication: String;
  aGroupID: integer; aFinishNumber: String): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.ParamByName('Application').AsString := aApplication;
  qryAlreadyExists.ParamByName('GroupID').AsInteger := aGroupID;
  qryAlreadyExists.ParamByName('FinishNumber').AsString := aFinishNumber;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmFinishes.datFinishesBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists
    (DataSet.FieldByName('Description').AsString,
      DataSet.FieldByName('Application').AsString,
       DataSet.FieldByName('GroupID').Asinteger,
        DataSet.FieldByName('FinishNumber').AsString) then
  begin
    MessageDlg('This Finish / Finish # / Application / Group already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmFinishes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datFinishes.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datFinishes.Post
    else
      datFinishes.Cancel;
  end;
end;

procedure TfrmFinishes.FormShow(Sender: TObject);
begin
  qryGroups.Close;
  qryGroups.Open();

  datFinishes.Close;
  datFinishes.Open;
end;

procedure TfrmFinishes.tvFinishesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
