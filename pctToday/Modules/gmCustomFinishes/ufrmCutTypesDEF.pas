unit ufrmCutTypesDEF;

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
  dxScrollbarAnnotations, Vcl.AppEvnts, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxContainer, cxLabel,
  cxDBLookupComboBox, System.UITypes;

type
  TfrmCutTypesDEF = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    dsCutTypes: TDataSource;
    pnlMain: TPanel;
    tvCutTypes: TcxGridDBTableView;
    lvCutTypes: TcxGridLevel;
    grdCutTypes: TcxGrid;
    tvCutTypesID: TcxGridDBColumn;
    tvCutTypesDescription: TcxGridDBColumn;
    qryAlreadyExists: TADODataSet;
    datCutTypes: TADODataSet;
    qryWoodTypes: TADODataSet;
    dsWoodTypes: TDataSource;
    tvCutTypesWoodTypeID: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvCutTypesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datCutTypesBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aCutType: String; aWoodTypeID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCutTypesDEF: TfrmCutTypesDEF;

implementation

uses udmCustomFinishes;

{$R *.dfm}

procedure TfrmCutTypesDEF.acCancelExecute(Sender: TObject);
begin
  datCutTypes.Cancel;
end;

procedure TfrmCutTypesDEF.acNewExecute(Sender: TObject);
begin
  if datCutTypes.State in [dsEdit, dsInsert] then datCutTypes.Post;
  datCutTypes.Append;
end;

procedure TfrmCutTypesDEF.acPostExecute(Sender: TObject);
begin
  if datCutTypes.State in [dsEdit, dsInsert] then datCutTypes.Post;
  datCutTypes.Close;
  datCutTypes.Open;
end;

procedure TfrmCutTypesDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datCutTypes.Active and (datCutTypes.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled
end;

function TfrmCutTypesDEF.AlreadyExists(const aCutType: String; aWoodTypeID: integer): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.Parameters.ParamByName('CutType').Value := aCutType;
  qryAlreadyExists.Parameters.ParamByName('WoodTypeID').Value := aWoodTypeID;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('RoomCount').AsInteger > 0;
  end;
end;

procedure TfrmCutTypesDEF.datCutTypesBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString,DataSet.FieldByName('WoodTypeID').AsInteger) then
  begin
    MessageDlg('This Cut Type already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCutTypesDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datCutTypes.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datCutTypes.Post
    else
      datCutTypes.Cancel;
  end;
end;

procedure TfrmCutTypesDEF.FormShow(Sender: TObject);
begin
  qryWoodTypes.Close;
  qryWoodTypes.Open;

  datCutTypes.Close;
  datCutTypes.Open;
end;

procedure TfrmCutTypesDEF.tvCutTypesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
