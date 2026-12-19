unit ufrmWoodType;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, DB, DBClient,
  Provider, ActnList, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxTextEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, udmFinishes,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts, System.UITypes, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmWoodType = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    dsWoodType: TDataSource;
    pnlMain: TPanel;
    tvWoodType: TcxGridDBTableView;
    lvWoodType: TcxGridLevel;
    grdWoodType: TcxGrid;
    tvWoodTypeWoodTypeID: TcxGridDBColumn;
    tvWoodTypeDescription: TcxGridDBColumn;
    tvWoodTypeActive: TcxGridDBColumn;
    datWoodType: TFDQuery;
    qryAlreadyExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvWoodTypeCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datWoodTypeBeforePost(DataSet: TDataSet);
  private
    FdmFinishes: TdmFinishes;
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property dmFinishes: TdmFinishes read FdmFinishes write FdmFinishes;
  end;

var
  frmWoodType: TfrmWoodType;

implementation

{$R *.dfm}

procedure TfrmWoodType.acCancelExecute(Sender: TObject);
begin
  datWoodType.Cancel;
end;

procedure TfrmWoodType.acNewExecute(Sender: TObject);
begin
  if datWoodType.State in [dsEdit, dsInsert] then datWoodType.Post;
  datWoodType.Append;
end;

procedure TfrmWoodType.acPostExecute(Sender: TObject);
begin
  if datWoodType.State in [dsEdit, dsInsert] then datWoodType.Post;
  datWoodType.Close;
  datWoodType.Open;
end;

procedure TfrmWoodType.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datWoodType.Active and (datWoodType.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled
end;

function TfrmWoodType.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmWoodType.datWoodTypeBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Wood Type already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmWoodType.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datWoodType.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datWoodType.Post
    else
      datWoodType.Cancel;
  end;
end;

procedure TfrmWoodType.FormShow(Sender: TObject);
begin
  datWoodType.Close;
  datWoodType.Open;
end;

procedure TfrmWoodType.tvWoodTypeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
