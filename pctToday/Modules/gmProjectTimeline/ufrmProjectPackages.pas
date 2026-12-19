unit ufrmProjectPackages;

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
  cxCurrencyEdit, cxDBLookupComboBox;

type
  TfrmProjectPackages = class(TForm)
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
    tvProjectPackages: TcxGridDBTableView;
    lvProjectPackages: TcxGridLevel;
    grdProjectPackages: TcxGrid;
    dsProjectPackages: TDataSource;
    tvProjectPackagesID: TcxGridDBColumn;
    tvProjectPackagesDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    datProjectPackages: TFDQuery;
    qryOptionsCategories: TFDQuery;
    dsOptionsCategories: TDataSource;
    tvProjectPackagesOptionsCategoryID: TcxGridDBColumn;
    tvProjectPackagesAdjustment: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvProjectPackagesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datProjectPackagesBeforePost(DataSet: TDataSet);
    procedure datProjectPackagesNewRecord(DataSet: TDataSet);
  private
    FProjectID: integer;
    function AlreadyExists(const aDescription: String;
      aOptionsCategoryID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmProjectPackages: TfrmProjectPackages;

implementation

uses udmOptionChoices;

{$R *.dfm}

procedure TfrmProjectPackages.acCancelExecute(Sender: TObject);
begin
  datProjectPackages.Cancel;
end;

procedure TfrmProjectPackages.acNewExecute(Sender: TObject);
begin
  if datProjectPackages.State in [dsEdit, dsInsert] then datProjectPackages.Post;
  datProjectPackages.Append;
end;

procedure TfrmProjectPackages.acPostExecute(Sender: TObject);
begin
  if datProjectPackages.State in [dsEdit, dsInsert] then datProjectPackages.Post;
  datProjectPackages.Close;
  datProjectPackages.Open;
end;

procedure TfrmProjectPackages.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datProjectPackages.Active and (datProjectPackages.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmProjectPackages.AlreadyExists(const aDescription: String;
  aOptionsCategoryID: integer): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.ParamByName('OptionsCategoryID').AsInteger := aOptionsCategoryID;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmProjectPackages.datProjectPackagesBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString, DataSet.FieldByName('OptionsCategoryID').AsInteger) then
  begin
    MessageDlg('This Project Package already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmProjectPackages.datProjectPackagesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('OptionsCategoryID').AsInteger := 12;
end;

procedure TfrmProjectPackages.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProjectPackages.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datProjectPackages.Post
    else
      datProjectPackages.Cancel;
  end;
end;

procedure TfrmProjectPackages.FormShow(Sender: TObject);
begin
  qryOptionsCategories.Close;
  qryOptionsCategories.Open();

  datProjectPackages.Close;
  datProjectPackages.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectPackages.Open;
end;

procedure TfrmProjectPackages.tvProjectPackagesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
